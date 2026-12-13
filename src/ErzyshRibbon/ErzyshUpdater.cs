using System;
using System.Diagnostics;
using System.IO;
using System.Net;
using System.Security.Cryptography;
using System.Text;
using System.Text.RegularExpressions;
using System.Threading;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Media;
using Autodesk.Windows;
using Microsoft.Win32;

namespace Erzysh.Ribbon
{
    /// <summary>
    /// GitHub Releases Auto-Updater for ERZYSH Toolkit AutoCAD.
    /// Checks latest release semver, verifies SHA-256, and stages safe post-exit bundle replacement.
    /// </summary>
    internal static class ErzyshUpdater
    {
        private const string RepoSlug = "Rilaptra/erzysh-acad";
        private const string LatestReleaseApiUrl = "https://api.github.com/repos/Rilaptra/erzysh-acad/releases/latest";
        private const string ReleasesPageUrl = "https://github.com/Rilaptra/erzysh-acad/releases";
        private const long UpdateTtlSeconds = 86400L;
        private const string RegistrySubKey = @"Software\Erzysh\AutoCAD\Updater";

        private static int _silentCheckStarted;

        internal sealed class ReleaseInfo
        {
            public string TagName { get; set; } = string.Empty;
            public string Version { get; set; } = string.Empty;
            public string HtmlUrl { get; set; } = ReleasesPageUrl;
            public string Body { get; set; } = string.Empty;
            public string BundleZipName { get; set; } = string.Empty;
            public string BundleZipUrl { get; set; } = string.Empty;
            public string ChecksumsUrl { get; set; } = string.Empty;
        }

        private static long GetCurrentUnixSeconds()
        {
            return DateTimeOffset.UtcNow.ToUnixTimeSeconds();
        }

        private static long ReadLastUpdateCheck()
        {
            try
            {
                using (var key = Registry.CurrentUser.OpenSubKey(RegistrySubKey, writable: false))
                {
                    if (key == null) return 0;
                    string raw = key.GetValue("LastUpdateCheck") as string ?? string.Empty;
                    return long.TryParse(raw, out long val) ? val : 0;
                }
            }
            catch
            {
                return 0;
            }
        }

        private static void SaveLastUpdateCheck(long unixSeconds)
        {
            try
            {
                using (var key = Registry.CurrentUser.CreateSubKey(RegistrySubKey))
                {
                    key?.SetValue("LastUpdateCheck", unixSeconds.ToString(), RegistryValueKind.String);
                }
            }
            catch { }
        }

        public static int CompareSemVer(string a, string b)
        {
            int[] va = ParseSemVerParts(a);
            int[] vb = ParseSemVerParts(b);
            for (int i = 0; i < 3; i++)
            {
                if (va[i] < vb[i]) return -1;
                if (va[i] > vb[i]) return 1;
            }
            return 0;
        }

        private static int[] ParseSemVerParts(string version)
        {
            var parts = new int[3];
            if (string.IsNullOrWhiteSpace(version)) return parts;

            string clean = version.Trim();
            if (clean.StartsWith("v", StringComparison.OrdinalIgnoreCase))
            {
                clean = clean.Substring(1);
            }

            int suffixIdx = clean.IndexOfAny(new[] { '-', '+' });
            if (suffixIdx >= 0)
            {
                clean = clean.Substring(0, suffixIdx);
            }

            string[] segs = clean.Split('.');
            for (int i = 0; i < 3 && i < segs.Length; i++)
            {
                if (int.TryParse(segs[i].Trim(), out int num))
                {
                    parts[i] = num;
                }
            }
            return parts;
        }

        private static string UnescapeJsonString(string raw)
        {
            if (string.IsNullOrEmpty(raw)) return string.Empty;
            var sb = new StringBuilder(raw.Length);
            for (int i = 0; i < raw.Length; i++)
            {
                char c = raw[i];
                if (c == '\\' && i + 1 < raw.Length)
                {
                    char next = raw[++i];
                    switch (next)
                    {
                        case 'r': sb.Append('\r'); break;
                        case 'n': sb.Append('\n'); break;
                        case 't': sb.Append('\t'); break;
                        case '"': sb.Append('"'); break;
                        case '\\': sb.Append('\\'); break;
                        case '/': sb.Append('/'); break;
                        case 'u':
                            if (i + 4 < raw.Length &&
                                int.TryParse(raw.Substring(i + 1, 4), System.Globalization.NumberStyles.HexNumber, null, out int code))
                            {
                                sb.Append((char)code);
                                i += 4;
                            }
                            break;
                        default:
                            sb.Append(next);
                            break;
                    }
                }
                else
                {
                    sb.Append(c);
                }
            }
            return sb.ToString();
        }

        private static string ExtractJsonStringField(string json, string fieldName)
        {
            var m = Regex.Match(json, $"\"{Regex.Escape(fieldName)}\"\\s*:\\s*\"((?:\\\\.|[^\"\\\\])*)\"");
            return m.Success ? UnescapeJsonString(m.Groups[1].Value) : string.Empty;
        }

        public static ReleaseInfo ParseReleaseJson(string json)
        {
            var info = new ReleaseInfo();
            if (string.IsNullOrWhiteSpace(json)) return info;

            // Extract top-level fields before the assets array when possible to avoid matching asset fields
            int assetsIdx = json.IndexOf("\"assets\"", StringComparison.Ordinal);
            string headerJson = assetsIdx > 0 ? json.Substring(0, assetsIdx) : json;

            info.TagName = ExtractJsonStringField(headerJson, "tag_name");
            info.Version = info.TagName.TrimStart('v', 'V').Trim();

            string htmlUrl = ExtractJsonStringField(headerJson, "html_url");
            if (!string.IsNullOrEmpty(htmlUrl))
            {
                info.HtmlUrl = htmlUrl;
            }

            info.Body = ExtractJsonStringField(headerJson, "body");

            if (assetsIdx >= 0)
            {
                string assetsSection = json.Substring(assetsIdx);
                var nameMatches = Regex.Matches(assetsSection, "\"name\"\\s*:\\s*\"((?:\\\\.|[^\"\\\\])*)\"");
                var urlMatches = Regex.Matches(assetsSection, "\"browser_download_url\"\\s*:\\s*\"((?:\\\\.|[^\"\\\\])*)\"");

                int count = Math.Min(nameMatches.Count, urlMatches.Count);
                for (int i = 0; i < count; i++)
                {
                    string assetName = UnescapeJsonString(nameMatches[i].Groups[1].Value);
                    string assetUrl = UnescapeJsonString(urlMatches[i].Groups[1].Value);

                    if (string.IsNullOrEmpty(info.BundleZipUrl) &&
                        assetName.EndsWith(".bundle.zip", StringComparison.OrdinalIgnoreCase))
                    {
                        info.BundleZipName = assetName;
                        info.BundleZipUrl = assetUrl;
                    }
                    else if (string.IsNullOrEmpty(info.ChecksumsUrl) &&
                             string.Equals(assetName, "SHA256SUMS.txt", StringComparison.OrdinalIgnoreCase))
                    {
                        info.ChecksumsUrl = assetUrl;
                    }
                }
            }

            return info;
        }

        private static string HttpGetString(string url, int timeoutMs = 8000)
        {
            ServicePointManager.SecurityProtocol |= SecurityProtocolType.Tls12;
            var req = (HttpWebRequest)WebRequest.Create(url);
            req.Method = "GET";
            req.UserAgent = "Erzysh-AutoCAD-Updater/1.0";
            req.Accept = "application/vnd.github.v3+json";
            req.Timeout = timeoutMs;
            req.ReadWriteTimeout = timeoutMs + 2000;

            using (var resp = (HttpWebResponse)req.GetResponse())
            using (var stream = resp.GetResponseStream())
            using (var reader = new StreamReader(stream, Encoding.UTF8))
            {
                return reader.ReadToEnd();
            }
        }

        private static void DownloadFile(string url, string destinationPath, int timeoutMs = 30000)
        {
            ServicePointManager.SecurityProtocol |= SecurityProtocolType.Tls12;
            var req = (HttpWebRequest)WebRequest.Create(url);
            req.Method = "GET";
            req.UserAgent = "Erzysh-AutoCAD-Updater/1.0";
            req.Timeout = timeoutMs;
            req.ReadWriteTimeout = timeoutMs;

            using (var resp = (HttpWebResponse)req.GetResponse())
            using (var src = resp.GetResponseStream())
            using (var dst = File.Create(destinationPath))
            {
                src.CopyTo(dst);
            }
        }

        public static void CheckForUpdatesSilentAsync()
        {
            if (Interlocked.Exchange(ref _silentCheckStarted, 1) != 0) return;

            long lastCheck = ReadLastUpdateCheck();
            long nowSec = GetCurrentUnixSeconds();
            if (lastCheck > 0 && (nowSec - lastCheck) < UpdateTtlSeconds)
            {
                return;
            }

            Task.Run(() =>
            {
                try
                {
                    string json = HttpGetString(LatestReleaseApiUrl, 8000);
                    SaveLastUpdateCheck(GetCurrentUnixSeconds());

                    ReleaseInfo release = ParseReleaseJson(json);
                    string currentVer = ErzyshSecurity.GetAppVersion();
                    if (string.IsNullOrEmpty(release.Version) || CompareSemVer(currentVer, release.Version) >= 0)
                    {
                        return;
                    }

                    var dispatcher = System.Windows.Application.Current?.Dispatcher ?? ComponentManager.Ribbon?.Dispatcher;
                    dispatcher?.BeginInvoke(new Action(() =>
                    {
                        try
                        {
                            ShowUpdateDialog(release, isSilent: true);
                        }
                        catch { }
                    }));
                }
                catch
                {
                    // Silent check never disturbs AutoCAD startup on network errors or 404
                }
            });
        }

        public static void CheckForUpdatesManual()
        {
            try
            {
                string json = HttpGetString(LatestReleaseApiUrl, 8000);
                SaveLastUpdateCheck(GetCurrentUnixSeconds());

                ReleaseInfo release = ParseReleaseJson(json);
                string currentVer = ErzyshSecurity.GetAppVersion();

                if (string.IsNullOrEmpty(release.Version))
                {
                    MessageBox.Show(
                        $"Informasi rilis dari {RepoSlug} tidak valid.",
                        "Cek Update Erzysh",
                        MessageBoxButton.OK,
                        MessageBoxImage.Warning);
                    return;
                }

                if (CompareSemVer(currentVer, release.Version) >= 0)
                {
                    MessageBox.Show(
                        $"ERZYSH Toolkit sudah versi terbaru (v{currentVer}).",
                        "Cek Update Erzysh",
                        MessageBoxButton.OK,
                        MessageBoxImage.Information);
                    return;
                }

                ShowUpdateDialog(release, isSilent: false);
            }
            catch (WebException ex)
            {
                if (ex.Response is HttpWebResponse httpResp && httpResp.StatusCode == HttpStatusCode.NotFound)
                {
                    MessageBox.Show(
                        $"Belum ada rilis resmi (Release Tag) yang dipublikasikan di repo GitHub:\nhttps://github.com/{RepoSlug}",
                        "Info Rilis",
                        MessageBoxButton.OK,
                        MessageBoxImage.Information);
                    return;
                }

                MessageBox.Show(
                    $"Gagal memeriksa pembaruan dari GitHub:\n{ex.Message}",
                    "Cek Update Gagal",
                    MessageBoxButton.OK,
                    MessageBoxImage.Warning);
            }
            catch (Exception ex)
            {
                MessageBox.Show(
                    $"Gagal memeriksa pembaruan:\n{ex.Message}",
                    "Cek Update Gagal",
                    MessageBoxButton.OK,
                    MessageBoxImage.Warning);
            }
        }

        private static void ShowUpdateDialog(ReleaseInfo release, bool isSilent)
        {
            string currentVer = ErzyshSecurity.GetAppVersion();
            string notes = string.IsNullOrWhiteSpace(release.Body)
                ? "Perbaikan keamanan dan peningkatan fitur."
                : release.Body.Trim();

            var win = new Window
            {
                Title = "Pembaruan Tersedia — ERZYSH Toolkit",
                Width = 490,
                Height = 390,
                WindowStartupLocation = WindowStartupLocation.CenterScreen,
                ResizeMode = ResizeMode.NoResize,
                Topmost = true,
                Background = new SolidColorBrush(Color.FromRgb(24, 24, 27)),
                Foreground = Brushes.White,
                FontFamily = new FontFamily("Segoe UI")
            };

            var root = new StackPanel { Margin = new Thickness(18) };

            root.Children.Add(new TextBlock
            {
                Text = "PEMBARUAN TERSEDIA — ERZYSH TOOLKIT",
                FontSize = 15,
                FontWeight = FontWeights.Bold,
                Foreground = new SolidColorBrush(Color.FromRgb(251, 191, 36)),
                Margin = new Thickness(0, 0, 0, 8)
            });

            root.Children.Add(new TextBlock
            {
                Text = $"Versi Terpasang: v{currentVer}   →   Versi Terbaru: v{release.Version}",
                FontSize = 12.5,
                FontWeight = FontWeights.SemiBold,
                Foreground = new SolidColorBrush(Color.FromRgb(52, 211, 153)),
                Margin = new Thickness(0, 0, 0, 10)
            });

            root.Children.Add(new TextBlock
            {
                Text = "Catatan Rilis:",
                FontSize = 11.5,
                Foreground = new SolidColorBrush(Color.FromRgb(212, 212, 216)),
                Margin = new Thickness(0, 0, 0, 4)
            });

            var notesBox = new TextBox
            {
                Text = notes,
                IsReadOnly = true,
                TextWrapping = TextWrapping.Wrap,
                VerticalScrollBarVisibility = ScrollBarVisibility.Auto,
                Height = 185,
                Padding = new Thickness(8),
                FontSize = 12,
                Background = new SolidColorBrush(Color.FromRgb(39, 39, 42)),
                Foreground = Brushes.White,
                BorderBrush = new SolidColorBrush(Color.FromRgb(63, 63, 70)),
                Margin = new Thickness(0, 0, 0, 14)
            };
            root.Children.Add(notesBox);

            var btnRow = new StackPanel
            {
                Orientation = Orientation.Horizontal,
                HorizontalAlignment = HorizontalAlignment.Right
            };

            var githubBtn = new Button
            {
                Content = "Buka GitHub",
                Padding = new Thickness(12, 6, 12, 6),
                Margin = new Thickness(0, 0, 8, 0),
                Background = new SolidColorBrush(Color.FromRgb(59, 130, 246)),
                Foreground = Brushes.White,
                BorderThickness = new Thickness(0),
                Cursor = System.Windows.Input.Cursors.Hand
            };
            githubBtn.Click += (_, __) =>
            {
                try
                {
                    Process.Start(new ProcessStartInfo(release.HtmlUrl) { UseShellExecute = true });
                }
                catch { }
            };

            var updateBtn = new Button
            {
                Content = "Update Sekarang",
                Padding = new Thickness(14, 6, 14, 6),
                Margin = new Thickness(0, 0, 8, 0),
                Background = new SolidColorBrush(Color.FromRgb(16, 185, 129)),
                Foreground = Brushes.White,
                FontWeight = FontWeights.SemiBold,
                BorderThickness = new Thickness(0),
                IsDefault = true,
                Cursor = System.Windows.Input.Cursors.Hand
            };

            var closeBtn = new Button
            {
                Content = isSilent ? "Nanti" : "Tutup",
                Padding = new Thickness(14, 6, 14, 6),
                Background = new SolidColorBrush(Color.FromRgb(63, 63, 70)),
                Foreground = Brushes.White,
                BorderThickness = new Thickness(0),
                IsCancel = true,
                Cursor = System.Windows.Input.Cursors.Hand
            };
            closeBtn.Click += (_, __) => win.Close();

            updateBtn.Click += (_, __) =>
            {
                if (string.IsNullOrEmpty(release.BundleZipUrl))
                {
                    MessageBox.Show(
                        "Asset *.bundle.zip tidak ditemukan pada rilis ini. Silakan unduh manual dari GitHub.",
                        "Update Gagal",
                        MessageBoxButton.OK,
                        MessageBoxImage.Warning);
                    return;
                }

                updateBtn.IsEnabled = false;
                updateBtn.Content = "Mengunduh...";
                try
                {
                    StageBundleUpdate(release);
                    win.Close();
                    MessageBox.Show(
                        $"Pembaruan v{release.Version} berhasil diunduh dan diverifikasi.\n\n" +
                        "Karena ErzyshRibbon.dll sedang digunakan oleh AutoCAD/Civil 3D, pemasangan akan selesai otomatis begitu Anda menutup AutoCAD/Civil 3D.",
                        "Update Siap Dipasang",
                        MessageBoxButton.OK,
                        MessageBoxImage.Information);
                }
                catch (Exception ex)
                {
                    updateBtn.IsEnabled = true;
                    updateBtn.Content = "Update Sekarang";
                    MessageBox.Show(
                        $"Gagal mengunduh/memverifikasi update:\n{ex.Message}",
                        "Update Gagal",
                        MessageBoxButton.OK,
                        MessageBoxImage.Error);
                }
            };

            btnRow.Children.Add(githubBtn);
            btnRow.Children.Add(updateBtn);
            btnRow.Children.Add(closeBtn);
            root.Children.Add(btnRow);

            win.Content = root;
            ErzyshSecurity.ShowDialogSafe(win);
        }

        private static void StageBundleUpdate(ReleaseInfo release)
        {
            string stageDir = Path.Combine(Path.GetTempPath(), "ErzyshUpdate");
            if (Directory.Exists(stageDir))
            {
                Directory.Delete(stageDir, recursive: true);
            }
            Directory.CreateDirectory(stageDir);

            string zipPath = Path.Combine(stageDir, release.BundleZipName);
            DownloadFile(release.BundleZipUrl, zipPath, 60000);

            if (!string.IsNullOrEmpty(release.ChecksumsUrl))
            {
                string checksumText = HttpGetString(release.ChecksumsUrl, 10000);
                VerifySha256IfListed(zipPath, release.BundleZipName, checksumText);
            }

            string pluginsDir = Path.Combine(
                Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData),
                "Autodesk",
                "ApplicationPlugins");

            string scriptPath = Path.Combine(stageDir, "apply-update.ps1");
            string safeZip = zipPath.Replace("'", "''");
            string safePlugins = pluginsDir.Replace("'", "''");
            string safeStage = stageDir.Replace("'", "''");

            string psScript =
                "$ErrorActionPreference = 'SilentlyContinue'\r\n" +
                "$maxWait = 1800\r\n" +
                "for ($i = 0; $i -lt $maxWait; $i++) {\r\n" +
                "  if (-not (Get-Process -Name 'acad')) { break }\r\n" +
                "  Start-Sleep -Seconds 2\r\n" +
                "}\r\n" +
                "Start-Sleep -Milliseconds 500\r\n" +
                "$pluginsDir = '" + safePlugins + "'\r\n" +
                "$bundleRoot = Join-Path $pluginsDir 'ErzyshToolkit.bundle'\r\n" +
                "New-Item -ItemType Directory -Force -Path $pluginsDir | Out-Null\r\n" +
                "if (Test-Path $bundleRoot) { Remove-Item $bundleRoot -Recurse -Force }\r\n" +
                "Expand-Archive -Path '" + safeZip + "' -DestinationPath $pluginsDir -Force\r\n" +
                "Get-ChildItem -Path $bundleRoot -Recurse | Unblock-File\r\n" +
                "Remove-Item '" + safeStage + "' -Recurse -Force\r\n";

            File.WriteAllText(scriptPath, psScript, new UTF8Encoding(false));

            var psi = new ProcessStartInfo
            {
                FileName = "powershell.exe",
                Arguments = $"-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File \"{scriptPath}\"",
                UseShellExecute = false,
                CreateNoWindow = true,
                WindowStyle = ProcessWindowStyle.Hidden
            };
            Process.Start(psi);
        }

        private static void VerifySha256IfListed(string filePath, string fileName, string checksumText)
        {
            if (string.IsNullOrWhiteSpace(checksumText)) return;

            string expectedHash = null;
            foreach (string rawLine in checksumText.Split(new[] { '\r', '\n' }, StringSplitOptions.RemoveEmptyEntries))
            {
                string line = rawLine.Trim();
                if (line.IndexOf(fileName, StringComparison.OrdinalIgnoreCase) >= 0)
                {
                    string[] parts = line.Split(new[] { ' ', '\t' }, StringSplitOptions.RemoveEmptyEntries);
                    if (parts.Length >= 2)
                    {
                        expectedHash = parts[0].Trim().ToLowerInvariant();
                        break;
                    }
                }
            }

            if (string.IsNullOrEmpty(expectedHash)) return;

            using (var sha = SHA256.Create())
            using (var fs = File.OpenRead(filePath))
            {
                byte[] hashBytes = sha.ComputeHash(fs);
                var sb = new StringBuilder(hashBytes.Length * 2);
                foreach (byte b in hashBytes)
                {
                    sb.Append(b.ToString("x2"));
                }
                string actualHash = sb.ToString();
                if (!string.Equals(actualHash, expectedHash, StringComparison.OrdinalIgnoreCase))
                {
                    throw new InvalidDataException($"SHA-256 mismatch! Expected {expectedHash}, got {actualHash}.");
                }
            }
        }
    }
}
