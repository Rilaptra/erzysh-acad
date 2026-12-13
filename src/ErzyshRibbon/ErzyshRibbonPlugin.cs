using System;
using System.Collections.Generic;
using System.IO;
using System.Reflection;
using System.Windows.Controls;
using System.Windows.Input;
using Autodesk.AutoCAD.ApplicationServices;
using Autodesk.AutoCAD.DatabaseServices;
using Autodesk.AutoCAD.Runtime;
using Autodesk.Windows;

[assembly: ExtensionApplication(typeof(Erzysh.Ribbon.ErzyshRibbonPlugin))]
[assembly: CommandClass(typeof(Erzysh.Ribbon.ErzyshRibbonPlugin))]

namespace Erzysh.Ribbon
{
    public class ErzyshRibbonPlugin : IExtensionApplication
    {
        private const string TabId = "ERZYSH_NATIVE_TAB";
        private const string TabTitle = "ERZYSH";

        private static string _lastLspPath;
        private bool _idleHooked;

        // Warna default fallback
        private const string ColViewPlot = "#00A3BF";
        private const string ColDrafting = "#2684FF";
        private const string ColBridge2D = "#FF8B00";
        private const string ColBridge3D = "#7B61FF";
        private const string ColDevTools = "#2E9E6B";

        public void Initialize()
        {
            ComponentManager.ItemInitialized += OnComponentItemInitialized;
            Application.SystemVariableChanged += OnSystemVariableChanged;

            if (ComponentManager.Ribbon != null)
            {
                BuildRibbonTab(forceRebuild: false, activateTab: false, explicitLspPath: null);
            }
            else if (!_idleHooked)
            {
                _idleHooked = true;
                Application.Idle += OnApplicationIdle;
            }
        }

        public void Terminate()
        {
            ComponentManager.ItemInitialized -= OnComponentItemInitialized;
            Application.SystemVariableChanged -= OnSystemVariableChanged;
            if (_idleHooked)
            {
                Application.Idle -= OnApplicationIdle;
                _idleHooked = false;
            }
        }

        private void OnComponentItemInitialized(object sender, RibbonItemEventArgs e)
        {
            if (ComponentManager.Ribbon != null)
            {
                BuildRibbonTab(forceRebuild: false, activateTab: false, explicitLspPath: null);
            }
        }

        private void OnApplicationIdle(object sender, EventArgs e)
        {
            if (ComponentManager.Ribbon != null)
            {
                Application.Idle -= OnApplicationIdle;
                _idleHooked = false;
                BuildRibbonTab(forceRebuild: false, activateTab: false, explicitLspPath: null);
            }
        }

        private void OnSystemVariableChanged(object sender, Autodesk.AutoCAD.ApplicationServices.SystemVariableChangedEventArgs e)
        {
            if (e != null && string.Equals(e.Name, "WSCURRENT", StringComparison.OrdinalIgnoreCase))
            {
                if (ComponentManager.Ribbon != null)
                {
                    BuildRibbonTab(forceRebuild: false, activateTab: false, explicitLspPath: null);
                }
            }
        }

        [CommandMethod("EZRIBBON")]
        public void RebuildRibbonCommand()
        {
            bool fromLsp = BuildRibbonTab(forceRebuild: true, activateTab: true, explicitLspPath: _lastLspPath);
            var doc = Application.DocumentManager.MdiActiveDocument;
            if (doc != null)
            {
                string srcInfo = fromLsp ? "dari manifest @RIBBON di ERZYSH4.lsp" : "dari layout default bawaan";
                doc.Editor.WriteMessage("\n(OK) ERZYSH Native Ribbon berhasil dimuat ulang (" + srcInfo + ").\n");
            }
        }

        [CommandMethod("EZLICENSE")]
        public void ShowLicenseCommand()
        {
            ErzyshSecurity.ShowLicenseStatusDialog();
        }

        [CommandMethod("EZKEYGEN")]
        public void KeyGeneratorCommand()
        {
            ErzyshSecurity.ShowKeyGeneratorDialog();
        }

        [CommandMethod("EZUPDATE")]
        public void CheckUpdateCommand()
        {
            ErzyshUpdater.CheckForUpdatesManual();
        }

        [LispFunction("ez:CheckLicense")]
        public TypedValue CheckLicenseLisp(ResultBuffer args)
        {
            string featureName = string.Empty;
            if (args != null)
            {
                foreach (TypedValue tv in args)
                {
                    if (tv.TypeCode == (int)LispDataType.Text && tv.Value is string s && !string.IsNullOrWhiteSpace(s))
                    {
                        featureName = s;
                        break;
                    }
                }
            }

            bool allowed = ErzyshSecurity.CheckFeatureAccess(featureName);
            return new TypedValue((int)(allowed ? LispDataType.T_atom : LispDataType.Nil));
        }

        [LispFunction("ez:GetLicenseTier")]
        public TypedValue GetLicenseTierLisp(ResultBuffer args)
        {
            return new TypedValue((int)LispDataType.Text, ErzyshSecurity.GetLicenseTier());
        }

        /// <summary>
        /// Dipanggil otomatis oleh perintah RL (Hot-Reload) di ERZYSH4.lsp agar Ribbon langsung update live!
        /// </summary>
        [LispFunction("ez:RefreshRibbonFromLisp")]
        public TypedValue RefreshRibbonFromLisp(ResultBuffer args)
        {
            string customPath = null;
            if (args != null)
            {
                foreach (TypedValue tv in args)
                {
                    if (tv.TypeCode == (int)LispDataType.Text && tv.Value is string s && !string.IsNullOrWhiteSpace(s))
                    {
                        customPath = s;
                        break;
                    }
                }
            }

            if (!string.IsNullOrWhiteSpace(customPath) && File.Exists(customPath))
            {
                _lastLspPath = customPath;
            }

            bool ok = BuildRibbonTab(forceRebuild: true, activateTab: false, explicitLspPath: customPath);
            return new TypedValue((int)(ok ? LispDataType.T_atom : LispDataType.Nil));
        }

        private string ResolveLispPath(string explicitPath)
        {
            if (!string.IsNullOrWhiteSpace(explicitPath) && File.Exists(explicitPath))
                return explicitPath;

            if (!string.IsNullOrWhiteSpace(_lastLspPath) && File.Exists(_lastLspPath))
                return _lastLspPath;

            // Cek ERZYSH4.lsp tepat di sebelah ErzyshRibbon.dll (Contents\ERZYSH4.lsp)
            try
            {
                string dllDir = Path.GetDirectoryName(Assembly.GetExecutingAssembly().Location);
                if (!string.IsNullOrEmpty(dllDir))
                {
                    string sibling = Path.Combine(dllDir, "ERZYSH4.lsp");
                    if (File.Exists(sibling)) return sibling;
                }
            }
            catch { }

            // Cek di AutoCAD Support File Search Path
            try
            {
                string found = HostApplicationServices.Current.FindFile("ERZYSH4.lsp", null, FindFileHint.Default);
                if (!string.IsNullOrEmpty(found) && File.Exists(found)) return found;
            }
            catch { }

            return null;
        }

        private bool BuildRibbonTab(bool forceRebuild, bool activateTab, string explicitLspPath)
        {
            RibbonControl ribbon = ComponentManager.Ribbon;
            if (ribbon == null) return false;

            RibbonTab existing = ribbon.FindTab(TabId);
            bool wasActive = existing != null && existing.IsActive;

            if (existing != null)
            {
                if (!forceRebuild)
                {
                    if (activateTab) existing.IsActive = true;
                    return true;
                }
                ribbon.Tabs.Remove(existing);
            }

            var tab = new RibbonTab
            {
                Title = TabTitle,
                Id = TabId
            };

            string lspPath = ResolveLispPath(explicitLspPath);
            List<RibbonPanel> parsedPanels = null;

            if (!string.IsNullOrEmpty(lspPath))
            {
                _lastLspPath = lspPath;
                parsedPanels = ParsePanelsFromLisp(lspPath);
            }

            bool loadedFromLsp = parsedPanels != null && parsedPanels.Count > 0;
            if (loadedFromLsp)
            {
                foreach (RibbonPanel p in parsedPanels)
                {
                    tab.Panels.Add(p);
                }
            }
            else
            {
                // Fallback jika blok @RIBBON-START belum ada di file LISP
                tab.Panels.Add(CreateFallbackViewPlotPanel());
                tab.Panels.Add(CreateFallbackDevToolsPanel());
            }

            ribbon.Tabs.Add(tab);
            if (activateTab || wasActive)
            {
                tab.IsActive = true;
            }

            ErzyshUpdater.CheckForUpdatesSilentAsync();

            return loadedFromLsp;
        }

        // =========================================================================
        // DATA-DRIVEN PARSER: Membaca blok ;; @RIBBON-START ... ;; @RIBBON-END
        // =========================================================================
        private List<RibbonPanel> ParsePanelsFromLisp(string lspPath)
        {
            var panels = new List<RibbonPanel>();
            try
            {
                string[] lines = File.ReadAllLines(lspPath);
                bool inBlock = false;

                RibbonPanelSource curPanelSrc = null;
                string curColor = ColDrafting;
                RibbonRowPanel curSmallCol = null;
                int smallCountInCol = 0;

                Action flushSmallCol = () =>
                {
                    if (curPanelSrc != null && curSmallCol != null && curSmallCol.Items.Count > 0)
                    {
                        curPanelSrc.Items.Add(curSmallCol);
                    }
                    curSmallCol = null;
                    smallCountInCol = 0;
                };

                Action flushPanel = () =>
                {
                    flushSmallCol();
                    if (curPanelSrc != null && curPanelSrc.Items.Count > 0)
                    {
                        panels.Add(new RibbonPanel { Source = curPanelSrc });
                    }
                    curPanelSrc = null;
                };

                foreach (string rawLine in lines)
                {
                    string trimmed = rawLine.Trim();
                    if (!trimmed.StartsWith(";")) continue;

                    string body = trimmed.TrimStart(';').Trim();
                    if (string.IsNullOrEmpty(body)) continue;

                    if (body.Equals("@RIBBON-START", StringComparison.OrdinalIgnoreCase))
                    {
                        inBlock = true;
                        continue;
                    }
                    if (body.Equals("@RIBBON-END", StringComparison.OrdinalIgnoreCase))
                    {
                        break;
                    }
                    if (!inBlock) continue;

                    string[] parts = body.Split('|');
                    if (parts.Length == 0) continue;

                    string kind = parts[0].Trim().ToUpperInvariant();

                    if (kind == "PANEL" && parts.Length >= 2)
                    {
                        flushPanel();
                        string pTitle = parts[1].Trim();
                        curColor = (parts.Length >= 3 && !string.IsNullOrWhiteSpace(parts[2]))
                            ? parts[2].Trim()
                            : ColDrafting;
                        curPanelSrc = new RibbonPanelSource { Title = pTitle };
                    }
                    else if (kind == "COL")
                    {
                        flushSmallCol();
                    }
                    else if ((kind == "LARGE" || kind == "SMALL") && parts.Length >= 3)
                    {
                        if (curPanelSrc == null)
                        {
                            curPanelSrc = new RibbonPanelSource { Title = "ERZYSH" };
                        }

                        string cmd = parts[1].Trim();
                        string label = parts[2].Trim().Replace("\\n", "\n");
                        string badge = (parts.Length >= 4 && !string.IsNullOrWhiteSpace(parts[3]))
                            ? parts[3].Trim()
                            : (cmd.Length <= 3 ? cmd : cmd.Substring(0, 3));
                        string tooltip = (parts.Length >= 5 && !string.IsNullOrWhiteSpace(parts[4]))
                            ? parts[4].Trim()
                            : ("Jalankan perintah " + cmd);
                        bool keepSel = parts.Length >= 6 &&
                                       parts[5].Trim().IndexOf("KEEPSEL", StringComparison.OrdinalIgnoreCase) >= 0;

                        if (kind == "LARGE")
                        {
                            flushSmallCol();
                            curPanelSrc.Items.Add(MakeLargeButton(cmd, label, badge, curColor, tooltip, keepSel));
                        }
                        else
                        {
                            if (curSmallCol == null || smallCountInCol >= 3)
                            {
                                flushSmallCol();
                                curSmallCol = new RibbonRowPanel();
                                smallCountInCol = 0;
                            }
                            if (smallCountInCol > 0)
                            {
                                curSmallCol.Items.Add(new RibbonRowBreak());
                            }
                            curSmallCol.Items.Add(MakeSmallButton(cmd, label, badge, curColor, tooltip, keepSel));
                            smallCountInCol++;
                        }
                    }
                }

                flushPanel();
            }
            catch
            {
                return null;
            }

            return panels;
        }

        // =========================================================================
        // FALLBACK PANELS (hanya dipakai jika blok @RIBBON-START tidak ditemukan)
        // =========================================================================
        private RibbonPanel CreateFallbackViewPlotPanel()
        {
            var src = new RibbonPanelSource { Title = "View & Auto-Plot" };
            src.Items.Add(MakeLargeButton("EZPLOT", "Auto-Plot\nStudio", "PLT", ColViewPlot, "Smart Auto-Plot Studio (EZPLOT).", true));
            src.Items.Add(MakeLargeButton("EZV", "View\nManager", "VW", ColViewPlot, "Smart View Manager (EZV).", false));
            src.Items.Add(MakeLargeButton("EZVO", "UTM-Safe\nZoom Obj", "ZM", ColViewPlot, "UTM-Safe Zoom Object (EZVO).", true));
            return new RibbonPanel { Source = src };
        }

        private RibbonPanel CreateFallbackDevToolsPanel()
        {
            var src = new RibbonPanelSource { Title = "DevTools" };
            var col = new RibbonRowPanel();
            col.Items.Add(MakeSmallButton("RL", "Hot-Reload", "RL", ColDevTools, "Reload ERZYSH4.lsp + Refresh Ribbon."));
            col.Items.Add(new RibbonRowBreak());
            col.Items.Add(MakeSmallButton("EZRIBBON", "Refresh Ribbon", "RB", ColDevTools, "Muat ulang Ribbon dari ERZYSH4.lsp."));
            col.Items.Add(new RibbonRowBreak());
            col.Items.Add(MakeSmallButton("EZHELP", "Cheat Sheet", "?", ColDevTools, "Tampilkan daftar lengkap perintah."));
            col.Items.Add(new RibbonRowBreak());
            col.Items.Add(MakeSmallButton("EZLICENSE", "Status Lisensi", "LIC", "#D97706", "Status lisensi, HWID perangkat, dan aktivasi Pro."));
            col.Items.Add(new RibbonRowBreak());
            col.Items.Add(MakeSmallButton("EZUPDATE", "Cek Update", "UPD", "#D97706", "Periksa & pasang pembaruan terbaru dari GitHub Releases."));
            src.Items.Add(col);
            return new RibbonPanel { Source = src };
        }

        // =========================================================================
        // BUTTON FACTORY HELPERS
        // =========================================================================
        private RibbonButton MakeLargeButton(
            string cmd, string text, string badge, string hexColor, string tooltip,
            bool preserveSelection = false)
        {
            return new RibbonButton
            {
                Id = "EZ_BTN_" + cmd,
                Text = text,
                ShowText = true,
                ShowImage = true,
                Size = RibbonItemSize.Large,
                Orientation = Orientation.Vertical,
                LargeImage = RibbonIconFactory.CreateBadgeIcon(badge, hexColor, 32),
                Image = RibbonIconFactory.CreateBadgeIcon(badge, hexColor, 16),
                ToolTip = BuildTooltip(cmd, text.Replace("\n", " "), tooltip),
                CommandParameter = cmd,
                CommandHandler = new LispCommandHandler(preserveSelection)
            };
        }

        private RibbonButton MakeSmallButton(
            string cmd, string text, string badge, string hexColor, string tooltip,
            bool preserveSelection = false)
        {
            return new RibbonButton
            {
                Id = "EZ_BTN_" + cmd,
                Text = text,
                ShowText = true,
                ShowImage = true,
                Size = RibbonItemSize.Standard,
                Orientation = Orientation.Horizontal,
                Image = RibbonIconFactory.CreateBadgeIcon(badge, hexColor, 16),
                ToolTip = BuildTooltip(cmd, text, tooltip),
                CommandParameter = cmd,
                CommandHandler = new LispCommandHandler(preserveSelection)
            };
        }

        private RibbonToolTip BuildTooltip(string cmd, string title, string content)
        {
            return new RibbonToolTip
            {
                Command = cmd,
                Title = title,
                Content = content,
                ExpandedContent = "Perintah Command Line: " + cmd
            };
        }
    }

    internal sealed class LispCommandHandler : ICommand
    {
        private readonly bool _preserveSelection;

        public LispCommandHandler(bool preserveSelection)
        {
            _preserveSelection = preserveSelection;
        }

        public event EventHandler CanExecuteChanged { add { } remove { } }

        public bool CanExecute(object parameter) => true;

        public void Execute(object parameter)
        {
            if (!(parameter is RibbonCommandItem item)) return;
            string cmd = item.CommandParameter as string;
            if (string.IsNullOrWhiteSpace(cmd)) return;

            if (!ErzyshSecurity.CheckFeatureAccess(cmd)) return;

            Document doc = Application.DocumentManager.MdiActiveDocument;
            if (doc == null) return;

            int cmdActive = 0;
            try
            {
                cmdActive = Convert.ToInt32(Application.GetSystemVariable("CMDACTIVE"));
            }
            catch
            {
                cmdActive = 0;
            }

            string prefix = (_preserveSelection && cmdActive == 0) ? string.Empty : "\x03\x03";
            doc.SendStringToExecute(prefix + cmd + "\n", true, false, false);
        }
    }
}