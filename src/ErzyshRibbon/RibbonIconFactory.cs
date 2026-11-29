using System;
using System.Globalization;
using System.Windows;
using System.Windows.Media;
using System.Windows.Media.Imaging;

namespace Erzysh.Ribbon
{
    internal static class RibbonIconFactory
    {
        /// <summary>
        /// Membuat ikon vektor tajam secara dinamis (16x16 atau 32x32) tanpa file PNG eksternal.
        /// </summary>
        public static ImageSource CreateBadgeIcon(string label, string hexBg, int size)
        {
            var visual = new DrawingVisual();
            using (DrawingContext dc = visual.RenderOpen())
            {
                var bgColor = (Color)ColorConverter.ConvertFromString(hexBg);
                var bgBrush = new SolidColorBrush(bgColor);
                var borderBrush = new SolidColorBrush(Color.FromArgb(90, 255, 255, 255));
                var borderPen = new Pen(borderBrush, size >= 32 ? 1.5 : 1.0);

                double margin = size >= 32 ? 2.0 : 1.0;
                double radius = size >= 32 ? 6.0 : 3.0;
                var rect = new Rect(margin, margin, size - margin * 2, size - margin * 2);

                dc.DrawRoundedRectangle(bgBrush, borderPen, rect, radius, radius);

                // Font size proporsional terhadap panjang label dan ukuran ikon
                double fontSize;
                if (size >= 32)
                    fontSize = label.Length <= 2 ? 13.0 : (label.Length == 3 ? 10.5 : 8.5);
                else
                    fontSize = label.Length <= 2 ? 7.5 : (label.Length == 3 ? 6.2 : 5.2);

                var typeface = new Typeface(
                    new FontFamily("Segoe UI"),
                    FontStyles.Normal,
                    FontWeights.Bold,
                    FontStretches.Normal);

                var formattedText = new FormattedText(
                    label,
                    CultureInfo.InvariantCulture,
                    FlowDirection.LeftToRight,
                    typeface,
                    fontSize,
                    Brushes.White,
                    1.0);

                double textX = (size - formattedText.Width) / 2.0;
                double textY = (size - formattedText.Height) / 2.0;
                dc.DrawText(formattedText, new Point(textX, textY));
            }

            var bmp = new RenderTargetBitmap(size, size, 96, 96, PixelFormats.Pbgra32);
            bmp.Render(visual);
            bmp.Freeze();
            return bmp;
        }
    }
}
