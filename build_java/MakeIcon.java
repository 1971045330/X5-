import java.awt.*;
import java.awt.geom.*;
import java.awt.image.*;
import javax.imageio.*;
import java.io.*;

/** 生成 X5桌面 图标：渐变圆角底 + 白色 X5。 */
public class MakeIcon {
    public static void main(String[] args) throws Exception {
        int s = 192;
        BufferedImage img = new BufferedImage(s, s, BufferedImage.TYPE_INT_ARGB);
        Graphics2D g = img.createGraphics();
        g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
        g.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON);
        g.setRenderingHint(RenderingHints.KEY_RENDERING, RenderingHints.VALUE_RENDER_QUALITY);

        // 圆角矩形裁剪 + 对角渐变底
        RoundRectangle2D rr = new RoundRectangle2D.Float(0, 0, s, s, 44, 44);
        GradientPaint bg = new GradientPaint(0, 0, new Color(0x2E6BF0), s, s, new Color(0x7A3FF0));
        g.setPaint(bg);
        g.fill(rr);

        // 顶部高光
        GradientPaint hl = new GradientPaint(0, 0, new Color(0x55FFFFFF, true),
                                              0, s * 0.55f, new Color(0x00FFFFFF, true));
        g.setPaint(hl);
        g.fill(rr);

        // X5 文字（先阴影后白字）
        String t = "X5";
        Font f = new Font("Segoe UI", Font.BOLD, 84);
        g.setFont(f);
        FontMetrics fm = g.getFontMetrics(f);
        int tw = fm.stringWidth(t);
        int x = (s - tw) / 2;
        int y = (s - fm.getHeight()) / 2 + fm.getAscent();
        g.setColor(new Color(0x66000000, true));
        g.drawString(t, x + 2, y + 3);
        g.setColor(Color.WHITE);
        g.drawString(t, x, y);
        g.dispose();

        String out = args.length > 0 ? args[0] : "ic_launcher.png";
        ImageIO.write(img, "png", new File(out));
        System.out.println("icon saved: " + new File(out).length());
    }
}
