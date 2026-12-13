using System;
using System.IO;
using System.Reflection;
using System.Runtime.InteropServices;
using System.Text;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Media;
using Microsoft.Win32;
using AcadApp = Autodesk.AutoCAD.ApplicationServices.Application;

namespace Erzysh.Ribbon
{
    /// <summary>
    /// Hardware-bound licensing and security engine for ERZYSH Toolkit AutoCAD.
    /// Key-compatible with msword-addins modSecurity.bas (HWID + SimpleCryptHash + 24h TTL).
    /// </summary>
    internal static class ErzyshSecurity
    {
        private const string OwnerGitUser = "Rilaptra";
        private const string OwnerEmail = "goodgamerizqi@gmail.com";
        private const string OwnerMachineGuid = "caf503d3-72f4-4d05-86c4-05e5a5a1c477";
        private const string OwnerComputerName = "DESKTOP-9TT7DET";
        private const string OwnerMasterKey = "cihuyyy";
        private const string LicenseSalt = "ERZYSH_SECURE_SALT_9981";
        private const long LicenseTtlSeconds = 86400L;
        private const string AppName = "ERZYSH Toolkit AutoCAD";
        private const string RegistrySubKey = @"Software\Erzysh\AutoCAD\Security";

        private static string _cachedHwid;
        private static string _cachedTier = "COMMUNITY";
        private static bool _isPremiumCached;
        private static bool _isOwnerCached;
        private static bool _isOwnerChecked;
        private static bool _securityInitialized;
        private static long _licenseActivatedAt;

        [DllImport("kernel32.dll", CharSet = CharSet.Auto, SetLastError = true)]
        private static extern bool GetVolumeInformation(
            string rootPathName,
            StringBuilder volumeNameBuffer,
            int volumeNameSize,
            out uint volumeSerialNumber,
            out uint maximumComponentLength,
            out uint fileSystemFlags,
            StringBuilder fileSystemNameBuffer,
            int nFileSystemNameSize);

        private static long GetCurrentUnixSeconds()
        {
            return DateTimeOffset.UtcNow.ToUnixTimeSeconds();
        }

        internal static string GetAppVersion()
        {
            try
            {
                var ver = Assembly.GetExecutingAssembly().GetName().Version;
                if (ver != null)
                {
                    return $"{ver.Major}.{ver.Minor}.{ver.Build}";
                }
            }
            catch { }
            return "4.2.1";
        }

        private static bool IsLicenseExpired()
        {
            if (!_isPremiumCached) return false;
            long nowSec = GetCurrentUnixSeconds();
            return _licenseActivatedAt <= 0
                || (nowSec - _licenseActivatedAt) >= LicenseTtlSeconds
                || nowSec < _licenseActivatedAt;
        }

        private static string ReadRegistryValue(string name)
        {
            try
            {
                using (var key = Registry.CurrentUser.OpenSubKey(RegistrySubKey, writable: false))
                {
                    if (key == null) return string.Empty;
                    return key.GetValue(name) as string ?? string.Empty;
                }
            }
            catch
            {
                return string.Empty;
            }
        }

        private static void WriteRegistryValue(string name, string value)
        {
            using (var key = Registry.CurrentUser.CreateSubKey(RegistrySubKey))
            {
                key?.SetValue(name, value ?? string.Empty, RegistryValueKind.String);
            }
        }

        public static void ClearSessionLicense()
        {
            try
            {
                using (var key = Registry.CurrentUser.OpenSubKey(RegistrySubKey, writable: true))
                {
                    if (key != null)
                    {
                        key.DeleteValue("LicenseKey", throwOnMissingValue: false);
                        key.DeleteValue("LicenseActivatedAt", throwOnMissingValue: false);
                    }
                }
            }
            catch { }

            _securityInitialized = false;
            _isPremiumCached = false;
            _isOwnerChecked = false;
            _isOwnerCached = false;
            _licenseActivatedAt = 0;
            _cachedTier = "COMMUNITY";
        }

        public static void InitSecurityContext()
        {
            if (_securityInitialized) return;

            string hwid = GetLocalHWID();
            string savedKey = ReadRegistryValue("LicenseKey").Trim();

            if (!string.IsNullOrEmpty(savedKey))
            {
                long activatedAt = 0;
                long.TryParse(ReadRegistryValue("LicenseActivatedAt"), out activatedAt);
                long nowSec = GetCurrentUnixSeconds();

                if (activatedAt <= 0 || (nowSec - activatedAt) >= LicenseTtlSeconds || nowSec < activatedAt)
                {
                    ClearSessionLicense();
                    savedKey = string.Empty;
                }
                else
                {
                    _licenseActivatedAt = activatedAt;
                }
            }

            if (string.Equals(savedKey, OwnerMasterKey, StringComparison.Ordinal))
            {
                _cachedTier = "OWNER";
            }
            else if (ValidateLicenseKey(hwid, savedKey))
            {
                _cachedTier = "PRO";
            }
            else
            {
                _cachedTier = "COMMUNITY";
            }

            _isPremiumCached = _cachedTier == "OWNER" || _cachedTier == "PRO";
            _securityInitialized = true;
        }

        public static string GetLicenseTier()
        {
            if (!_securityInitialized || IsLicenseExpired())
            {
                _securityInitialized = false;
                InitSecurityContext();
            }
            return _cachedTier;
        }

        public static bool IsPremiumActive()
        {
            if (!_securityInitialized || IsLicenseExpired())
            {
                _securityInitialized = false;
                InitSecurityContext();
            }
            return _isPremiumCached;
        }

        public static bool ActivateLicenseKey(string inputKey, out string errorMessage)
        {
            errorMessage = string.Empty;
            string trimmed = (inputKey ?? string.Empty).Trim();
            if (string.IsNullOrEmpty(trimmed))
            {
                errorMessage = "Kode lisensi tidak boleh kosong.";
                return false;
            }

            string hwid = GetLocalHWID();
            if (string.Equals(trimmed, OwnerMasterKey, StringComparison.Ordinal) || ValidateLicenseKey(hwid, trimmed))
            {
                long nowSec = GetCurrentUnixSeconds();
                WriteRegistryValue("LicenseKey", trimmed);
                WriteRegistryValue("LicenseActivatedAt", nowSec.ToString());

                _securityInitialized = false;
                _isOwnerChecked = false;
                _isPremiumCached = false;
                InitSecurityContext();
                return true;
            }

            errorMessage = "Kode Lisensi tidak cocok untuk HWID ini!";
            return false;
        }

        public static bool IsOwnerEnvironment()
        {
            if (_isOwnerChecked) return _isOwnerCached;

            bool isOwner = false;

            try
            {
                string compName = (Environment.MachineName ?? string.Empty).Trim().ToUpperInvariant();
                if (string.Equals(compName, OwnerComputerName, StringComparison.Ordinal))
                {
                    isOwner = true;
                }

                if (!isOwner)
                {
                    string regGuid = ReadMachineGuid();
                    if (string.Equals(regGuid.Trim(), OwnerMachineGuid, StringComparison.OrdinalIgnoreCase))
                    {
                        isOwner = true;
                    }
                }

                if (!isOwner && HasOwnerInGitConfig())
                {
                    isOwner = true;
                }

                if (!isOwner)
                {
                    string savedKey = ReadRegistryValue("LicenseKey").Trim();
                    if (string.Equals(savedKey, OwnerMasterKey, StringComparison.Ordinal))
                    {
                        isOwner = true;
                    }
                }
            }
            catch { }

            _isOwnerCached = isOwner;
            _isOwnerChecked = true;
            return isOwner;
        }

        private static bool HasOwnerInGitConfig()
        {
            try
            {
                string userProfile = Environment.GetFolderPath(Environment.SpecialFolder.UserProfile);
                string gitCfgPath = string.IsNullOrEmpty(userProfile) ? string.Empty : Path.Combine(userProfile, ".gitconfig");
                if (string.IsNullOrEmpty(gitCfgPath) || !File.Exists(gitCfgPath))
                {
                    string homeDir = Environment.GetEnvironmentVariable("HOME");
                    if (!string.IsNullOrEmpty(homeDir))
                    {
                        gitCfgPath = Path.Combine(homeDir, ".gitconfig");
                    }
                }

                if (string.IsNullOrEmpty(gitCfgPath) || !File.Exists(gitCfgPath))
                {
                    return false;
                }

                bool inUserSection = false;
                foreach (string rawLine in File.ReadAllLines(gitCfgPath))
                {
                    string line = rawLine.Trim();
                    if (line.StartsWith("[", StringComparison.Ordinal))
                    {
                        inUserSection = string.Equals(line, "[user]", StringComparison.OrdinalIgnoreCase);
                    }
                    else if (inUserSection)
                    {
                        if (line.StartsWith("name", StringComparison.OrdinalIgnoreCase) &&
                            line.IndexOf(OwnerGitUser, StringComparison.OrdinalIgnoreCase) >= 0)
                        {
                            return true;
                        }
                    }
                }
            }
            catch { }
            return false;
        }

        private static string ReadMachineGuid()
        {
            try
            {
                using (var baseKey = RegistryKey.OpenBaseKey(RegistryHive.LocalMachine, RegistryView.Registry64))
                using (var cryptoKey = baseKey.OpenSubKey(@"SOFTWARE\Microsoft\Cryptography", writable: false))
                {
                    return cryptoKey?.GetValue("MachineGuid") as string ?? string.Empty;
                }
            }
            catch
            {
                return string.Empty;
            }
        }

        public static string GetLocalHWID()
        {
            if (!string.IsNullOrEmpty(_cachedHwid)) return _cachedHwid;

            string rawId = ReadMachineGuid();

            if (string.IsNullOrWhiteSpace(rawId))
            {
                try
                {
                    var volName = new StringBuilder(261);
                    var fsName = new StringBuilder(261);
                    if (GetVolumeInformation("C:\\", volName, volName.Capacity, out uint serial, out _, out _, fsName, fsName.Capacity))
                    {
                        rawId = serial.ToString("X");
                    }
                }
                catch { }
            }

            if (string.IsNullOrWhiteSpace(rawId))
            {
                rawId = $"{Environment.MachineName}-{Environment.GetEnvironmentVariable("PROCESSOR_IDENTIFIER")}";
            }

            _cachedHwid = CleanHWID(rawId);
            return _cachedHwid;
        }

        public static string CleanHWID(string raw)
        {
            if (string.IsNullOrWhiteSpace(raw)) return string.Empty;
            string upper = raw.Trim().ToUpperInvariant();
            var sb = new StringBuilder(16);
            foreach (char ch in upper)
            {
                if ((ch >= '0' && ch <= '9') || (ch >= 'A' && ch <= 'Z'))
                {
                    sb.Append(ch);
                    if (sb.Length >= 16) break;
                }
            }
            return sb.ToString();
        }

        public static string GenerateLicenseKeyForHWID(string targetHwid)
        {
            string cleanId = CleanHWID(targetHwid);
            if (string.IsNullOrEmpty(cleanId)) cleanId = "UNKNOWN";

            string hashVal = SimpleCryptHash(cleanId + LicenseSalt);
            string prefix = cleanId.Length >= 6 ? cleanId.Substring(0, 6) : cleanId;
            return $"ERZ-{prefix}-{hashVal.Substring(0, 8)}-PRO";
        }

        public static bool ValidateLicenseKey(string hwid, string key)
        {
            if (string.IsNullOrWhiteSpace(key)) return false;
            if (string.Equals(key.Trim(), OwnerMasterKey, StringComparison.Ordinal)) return true;

            string normalized = key.Trim().ToUpperInvariant();
            string expected = GenerateLicenseKeyForHWID(hwid);
            return string.Equals(normalized, expected, StringComparison.Ordinal);
        }

        private static string SimpleCryptHash(string str)
        {
            long h1 = 5381;
            long h2 = 1777;
            foreach (char ch in str)
            {
                int cVal = ch & 0xFF;
                double d1 = h1 * 33.0;
                h1 = ((long)(d1 - Math.Floor(d1 / 2147483648.0) * 2147483648.0) ^ cVal) & 0x7FFFFFFF;
                double d2 = h2 * 37.0;
                h2 = ((long)(d2 - Math.Floor(d2 / 2147483648.0) * 2147483648.0) ^ (cVal * 11)) & 0x7FFFFFFF;
            }
            return h1.ToString("X8") + h2.ToString("X8");
        }

        private static bool IsUnlockedInCommunity(string featureName)
        {
            if (string.IsNullOrWhiteSpace(featureName)) return false;
            switch (featureName.Trim().ToUpperInvariant())
            {
                case "EZLICENSE":
                case "EZKEYGEN":
                case "EZUPDATE":
                case "EZHELP":
                case "EZSAPHELP":
                case "RL":
                case "RELOAD":
                case "EZAR":
                case "EZRIBBON":
                case "ERZYSH":
                case "EZ":
                case "EZ:RUNMAINMENU":
                    return true;
                default:
                    return false;
            }
        }

        private static string GetFriendlyFeatureName(string featureName)
        {
            if (string.IsNullOrWhiteSpace(featureName)) return "ERZYSH Feature";
            switch (featureName.Trim().ToUpperInvariant())
            {
                case "EZPLOT":
                case "EZ:RUNSMARTPLOT":
                case "PLOT":
                    return "Auto-Plot Studio (EZPLOT)";
                case "EZV":
                case "EZ:RUNVIEWMANAGER":
                case "VIEW":
                    return "Smart View Manager (EZV)";
                case "EZVO":
                case "EZ:RUNSAFEZOOMOBJ":
                case "ZOOMOBJ":
                    return "UTM-Safe Zoom Object (EZVO)";
                case "EZL":
                case "EZ:RUNLAYOUT":
                case "LAYOUT":
                    return "Smart Auto-Layout (EZL)";
                case "EZB":
                case "EZ:RUNBULK":
                case "BULK":
                    return "Bulk Text Synchronizer (EZB)";
                case "EZP":
                case "EZ:RUNPAGE":
                case "PAGE":
                    return "Page Numbering (EZP)";
                case "EZS":
                case "EZ:RUNSCALE":
                case "SCALE":
                    return "Viewport Scale Sync (EZS)";
                case "EZT":
                case "EZ:RUNTITLE":
                case "TITLE":
                    return "Layout Title Sync (EZT)";
                case "EZR":
                case "EZ:RUNREPLACE":
                case "REPLACE":
                    return "Regex Find & Replace (EZR)";
                case "EZN":
                case "EZ:RUNINCREMENT":
                case "INCREMENT":
                    return "Smart Increment (EZN)";
                case "EZF":
                case "EZ:RUNCROSSFIND":
                case "FIND":
                    return "Cross-Layout Finder (EZF)";
                case "EZC":
                case "EZ:RUNCASE":
                case "CASE":
                    return "Text Case Converter (EZC)";
                case "EZVA":
                case "EZ:RUNVPAUDIT":
                case "AUDIT":
                    return "Viewport Audit (EZVA)";
                case "EZAG":
                case "EZ:RUNARCHGEN":
                case "ARCHGEN":
                    return "Arch Generator (EZAG)";
                case "EZA":
                case "EZ:RUNJAGGED":
                case "JAGGED":
                    return "Curve Jagged (EZA)";
                case "EZTZ":
                case "EZ:RUNTRUSSWEB":
                case "TRUSSWEB":
                    return "Arch Truss Web (EZTZ)";
                case "EZH":
                case "EZ:RUNHANGERS":
                case "HANGER":
                    return "Hanger Generator (EZH)";
                case "EZDG":
                case "EZ:RUNDECKGRID3D":
                case "DECKGRID":
                    return "3D Deck Grid (EZDG)";
                case "EZSAP":
                case "EZ:RUNSAPPREP3D":
                case "SAPPREP":
                    return "SAP2000 DXF Studio (EZSAP)";
                case "EZSAPQ":
                case "EZ:RUNSAPPREPQUICK":
                case "SAPQUICK":
                    return "SAP2000 Quick-Run (EZSAPQ)";
                case "EZ3D":
                case "EZ:RUNARCH3D":
                case "ARCH3D":
                    return "Arch 3D Erector (EZ3D)";
                case "EZB3D":
                case "EZ:RUNTOPBRACING3D":
                case "BRACE3D":
                    return "Top Bracing 3D (EZB3D)";
                case "MC":
                case "EZM":
                case "EZ:RUNMACRORECORDER":
                case "MACRO":
                case "PMC":
                    return "Macro Recorder & Player (MC/PMC)";
                default:
                    return featureName;
            }
        }

        public static bool CheckFeatureAccess(string featureName)
        {
            if (IsUnlockedInCommunity(featureName))
            {
                return true;
            }

            if (IsPremiumActive())
            {
                return true;
            }

            string displayFeature = GetFriendlyFeatureName(featureName);
            string hwid = GetLocalHWID();
            string ver = GetAppVersion();

            string msg =
                "FITUR PREMIUM TERKUNCI!\n\n" +
                $"Fitur: [{displayFeature}]\n" +
                $"Add-in: {AppName} v{ver}\n\n" +
                "Fitur ini eksklusif untuk Pemilik (Rilaptra) atau pengguna berlisensi Pro.\n" +
                "Perangkat ini terdeteksi sebagai: COMMUNITY EDITION\n\n" +
                $"ID Perangkat Anda (HWID):\n{hwid}\n\n" +
                "Untuk meminta lisensi, kirimkan HWID di atas ke:\n" +
                $"Email: {OwnerEmail}\n" +
                "GitHub: https://github.com/Rilaptra\n\n" +
                "Ketik EZLICENSE atau klik tombol 'Status Lisensi' di Ribbon untuk aktivasi.";

            MessageBox.Show(msg, "Erzysh Security Gate", MessageBoxButton.OK, MessageBoxImage.Warning);
            return false;
        }

        internal static void ShowDialogSafe(Window window)
        {
            try
            {
                AcadApp.ShowModalWindow(window);
            }
            catch
            {
                window.ShowDialog();
            }
        }

        public static void ShowLicenseStatusDialog()
        {
            _securityInitialized = false;
            InitSecurityContext();

            string hwid = GetLocalHWID();
            string ver = GetAppVersion();

            var win = new Window
            {
                Title = "Status Lisensi & Keamanan Erzysh",
                Width = 470,
                Height = 405,
                WindowStartupLocation = WindowStartupLocation.CenterScreen,
                ResizeMode = ResizeMode.NoResize,
                Topmost = true,
                Background = new SolidColorBrush(Color.FromRgb(24, 24, 27)),
                Foreground = Brushes.White,
                FontFamily = new FontFamily("Segoe UI")
            };

            var root = new StackPanel { Margin = new Thickness(18) };

            var title = new TextBlock
            {
                Text = "STATUS LISENSI & KEAMANAN ERZYSH",
                FontSize = 15,
                FontWeight = FontWeights.Bold,
                Foreground = new SolidColorBrush(Color.FromRgb(251, 191, 36)),
                Margin = new Thickness(0, 0, 0, 10)
            };
            root.Children.Add(title);

            var statusText = new TextBlock
            {
                FontSize = 12.5,
                TextWrapping = TextWrapping.Wrap,
                Margin = new Thickness(0, 0, 0, 12)
            };
            root.Children.Add(statusText);

            var infoText = new TextBlock
            {
                Text = $"Komputer: {Environment.MachineName}   |   Versi: v{ver}",
                FontSize = 11.5,
                Foreground = new SolidColorBrush(Color.FromRgb(161, 161, 170)),
                Margin = new Thickness(0, 0, 0, 8)
            };
            root.Children.Add(infoText);

            root.Children.Add(new TextBlock
            {
                Text = "Hardware ID (HWID):",
                FontSize = 11.5,
                Foreground = new SolidColorBrush(Color.FromRgb(212, 212, 216)),
                Margin = new Thickness(0, 0, 0, 4)
            });

            var hwidRow = new Grid { Margin = new Thickness(0, 0, 0, 12) };
            hwidRow.ColumnDefinitions.Add(new ColumnDefinition { Width = new GridLength(1, GridUnitType.Star) });
            hwidRow.ColumnDefinitions.Add(new ColumnDefinition { Width = GridLength.Auto });

            var hwidBox = new TextBox
            {
                Text = hwid,
                IsReadOnly = true,
                Padding = new Thickness(8, 5, 8, 5),
                FontFamily = new FontFamily("Consolas"),
                FontSize = 12.5,
                Background = new SolidColorBrush(Color.FromRgb(39, 39, 42)),
                Foreground = Brushes.White,
                BorderBrush = new SolidColorBrush(Color.FromRgb(63, 63, 70))
            };
            Grid.SetColumn(hwidBox, 0);
            hwidRow.Children.Add(hwidBox);

            var copyBtn = new Button
            {
                Content = "Salin HWID",
                Padding = new Thickness(12, 5, 12, 5),
                Margin = new Thickness(8, 0, 0, 0),
                Background = new SolidColorBrush(Color.FromRgb(59, 130, 246)),
                Foreground = Brushes.White,
                BorderThickness = new Thickness(0),
                Cursor = System.Windows.Input.Cursors.Hand
            };
            copyBtn.Click += (_, __) =>
            {
                try
                {
                    Clipboard.SetText(hwid);
                    MessageBox.Show("HWID berhasil disalin ke Clipboard.", "Erzysh Lisensi", MessageBoxButton.OK, MessageBoxImage.Information);
                }
                catch { }
            };
            Grid.SetColumn(copyBtn, 1);
            hwidRow.Children.Add(copyBtn);
            root.Children.Add(hwidRow);

            root.Children.Add(new TextBlock
            {
                Text = "Masukkan Kode Lisensi Pro atau Master Key:",
                FontSize = 11.5,
                Foreground = new SolidColorBrush(Color.FromRgb(212, 212, 216)),
                Margin = new Thickness(0, 0, 0, 4)
            });

            var keyInput = new PasswordBox
            {
                Padding = new Thickness(8, 5, 8, 5),
                FontSize = 12.5,
                Background = new SolidColorBrush(Color.FromRgb(39, 39, 42)),
                Foreground = Brushes.White,
                BorderBrush = new SolidColorBrush(Color.FromRgb(63, 63, 70)),
                Margin = new Thickness(0, 0, 0, 14)
            };
            root.Children.Add(keyInput);

            var btnRow = new StackPanel
            {
                Orientation = Orientation.Horizontal,
                HorizontalAlignment = HorizontalAlignment.Right
            };

            var resetBtn = new Button
            {
                Content = "Reset Lisensi",
                Padding = new Thickness(12, 6, 12, 6),
                Margin = new Thickness(0, 0, 8, 0),
                Background = new SolidColorBrush(Color.FromRgb(185, 28, 28)),
                Foreground = Brushes.White,
                BorderThickness = new Thickness(0),
                Cursor = System.Windows.Input.Cursors.Hand
            };

            var activateBtn = new Button
            {
                Content = "Aktivasi",
                Padding = new Thickness(16, 6, 16, 6),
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
                Content = "Tutup",
                Padding = new Thickness(14, 6, 14, 6),
                Background = new SolidColorBrush(Color.FromRgb(63, 63, 70)),
                Foreground = Brushes.White,
                BorderThickness = new Thickness(0),
                IsCancel = true,
                Cursor = System.Windows.Input.Cursors.Hand
            };

            Action refreshUi = () =>
            {
                string tier = GetLicenseTier();
                if (tier == "OWNER" || tier == "PRO")
                {
                    long remSec = LicenseTtlSeconds - (GetCurrentUnixSeconds() - _licenseActivatedAt);
                    if (remSec < 0) remSec = 0;
                    long remHrs = remSec / 3600;
                    long remMins = (remSec % 3600) / 60;
                    string validity = $"Sisa Masa Aktif: {remHrs} jam {remMins} menit (berlaku 24 jam)";

                    statusText.Text = tier == "OWNER"
                        ? $"[OWNER/DEVELOPER] {OwnerGitUser}\nAkses: Penuh Tanpa Batas (Semua Fitur AutoCAD & Ribbon Terbuka)\n{validity}"
                        : $"[PRO] LISENSI PRO AKTIF\nAkses: Penuh (Semua Fitur AutoCAD & Ribbon Terbuka)\n{validity}";
                    statusText.Foreground = new SolidColorBrush(Color.FromRgb(52, 211, 153));
                    resetBtn.Visibility = Visibility.Visible;
                }
                else
                {
                    statusText.Text = "[FREE] COMMUNITY EDITION\nAkses: Fitur Standar (EZHELP, EZRIBBON, RL, EZLICENSE).\nFitur Auto-Plot, Drafting, Bridge 2D/3D, & SAP2000 terkunci.";
                    statusText.Foreground = new SolidColorBrush(Color.FromRgb(251, 146, 60));
                    resetBtn.Visibility = Visibility.Collapsed;
                }
            };

            activateBtn.Click += (_, __) =>
            {
                if (ActivateLicenseKey(keyInput.Password, out string err))
                {
                    keyInput.Clear();
                    refreshUi();
                    MessageBox.Show(
                        "Selamat! Lisensi PRO berhasil diaktifkan untuk perangkat ini (berlaku selama 24 jam).",
                        "Aktivasi Sukses",
                        MessageBoxButton.OK,
                        MessageBoxImage.Information);
                }
                else
                {
                    MessageBox.Show(err, "Aktivasi Gagal", MessageBoxButton.OK, MessageBoxImage.Error);
                }
            };

            resetBtn.Click += (_, __) =>
            {
                ClearSessionLicense();
                refreshUi();
                MessageBox.Show("Sesi lisensi lokal telah dihapus.", "Erzysh Lisensi", MessageBoxButton.OK, MessageBoxImage.Information);
            };

            closeBtn.Click += (_, __) => win.Close();

            btnRow.Children.Add(resetBtn);
            btnRow.Children.Add(activateBtn);
            btnRow.Children.Add(closeBtn);
            root.Children.Add(btnRow);

            refreshUi();
            win.Content = root;
            win.Loaded += (_, __) => keyInput.Focus();
            ShowDialogSafe(win);
        }

        public static void ShowKeyGeneratorDialog()
        {
            if (!IsOwnerEnvironment())
            {
                MessageBox.Show(
                    "Fungsi Key Generator ini hanya dapat diakses oleh Pemilik (Rilaptra)!",
                    "Akses Ditolak",
                    MessageBoxButton.OK,
                    MessageBoxImage.Error);
                return;
            }

            var win = new Window
            {
                Title = "ERZYSH Key Generator (Rilaptra Dev)",
                Width = 440,
                Height = 260,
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
                Text = "KEY GENERATOR (RILAPTRA DEV)",
                FontSize = 14,
                FontWeight = FontWeights.Bold,
                Foreground = new SolidColorBrush(Color.FromRgb(251, 191, 36)),
                Margin = new Thickness(0, 0, 0, 10)
            });

            root.Children.Add(new TextBlock
            {
                Text = "Masukkan HWID komputer target pengguna:",
                FontSize = 11.5,
                Foreground = new SolidColorBrush(Color.FromRgb(212, 212, 216)),
                Margin = new Thickness(0, 0, 0, 4)
            });

            var targetBox = new TextBox
            {
                Padding = new Thickness(8, 5, 8, 5),
                FontFamily = new FontFamily("Consolas"),
                FontSize = 12.5,
                Background = new SolidColorBrush(Color.FromRgb(39, 39, 42)),
                Foreground = Brushes.White,
                BorderBrush = new SolidColorBrush(Color.FromRgb(63, 63, 70)),
                Margin = new Thickness(0, 0, 0, 10)
            };
            root.Children.Add(targetBox);

            root.Children.Add(new TextBlock
            {
                Text = "Generated License Key:",
                FontSize = 11.5,
                Foreground = new SolidColorBrush(Color.FromRgb(212, 212, 216)),
                Margin = new Thickness(0, 0, 0, 4)
            });

            var resultBox = new TextBox
            {
                IsReadOnly = true,
                Padding = new Thickness(8, 5, 8, 5),
                FontFamily = new FontFamily("Consolas"),
                FontSize = 12.5,
                Background = new SolidColorBrush(Color.FromRgb(39, 39, 42)),
                Foreground = new SolidColorBrush(Color.FromRgb(52, 211, 153)),
                BorderBrush = new SolidColorBrush(Color.FromRgb(63, 63, 70)),
                Margin = new Thickness(0, 0, 0, 14)
            };
            root.Children.Add(resultBox);

            var btnRow = new StackPanel
            {
                Orientation = Orientation.Horizontal,
                HorizontalAlignment = HorizontalAlignment.Right
            };

            var genBtn = new Button
            {
                Content = "Generate & Salin",
                Padding = new Thickness(14, 6, 14, 6),
                Margin = new Thickness(0, 0, 8, 0),
                Background = new SolidColorBrush(Color.FromRgb(16, 185, 129)),
                Foreground = Brushes.White,
                FontWeight = FontWeights.SemiBold,
                BorderThickness = new Thickness(0),
                IsDefault = true,
                Cursor = System.Windows.Input.Cursors.Hand
            };
            genBtn.Click += (_, __) =>
            {
                string targetId = (targetBox.Text ?? string.Empty).Trim();
                if (string.IsNullOrEmpty(targetId)) return;

                string key = GenerateLicenseKeyForHWID(targetId);
                resultBox.Text = key;
                try { Clipboard.SetText(key); } catch { }
            };

            var closeBtn = new Button
            {
                Content = "Tutup",
                Padding = new Thickness(14, 6, 14, 6),
                Background = new SolidColorBrush(Color.FromRgb(63, 63, 70)),
                Foreground = Brushes.White,
                BorderThickness = new Thickness(0),
                IsCancel = true,
                Cursor = System.Windows.Input.Cursors.Hand
            };
            closeBtn.Click += (_, __) => win.Close();

            btnRow.Children.Add(genBtn);
            btnRow.Children.Add(closeBtn);
            root.Children.Add(btnRow);

            win.Content = root;
            win.Loaded += (_, __) => targetBox.Focus();
            ShowDialogSafe(win);
        }
    }
}
