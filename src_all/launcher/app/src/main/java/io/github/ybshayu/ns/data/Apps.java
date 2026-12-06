package io.github.ybshayu.ns.data;

import io.github.ybshayu.ns.ui.IconPaths;

/**
 * 17 个真实应用（UI设计规范 §12）。包名原样保留——桌面按包名启动真应用，
 * 没有包名的项点击提示"开发中"。
 */
public final class Apps {

    private Apps() {
    }

    public static final class App {
        public final String name;
        public final String desc;
        /** null = 本机无此应用，点击提示"开发中"。 */
        public final String pkg;
        public final String icon;

        App(String name, String desc, String pkg, String icon) {
            this.name = name;
            this.desc = desc;
            this.pkg = pkg;
            this.icon = icon;
        }
    }

    /** 桌面设置自己（点它回本应用的设置页）。 */
    public static final String SELF = "io.github.ybshayu.ns";

    public static final App[] ALL = {
            new App("高德导航", "车机版 · 实时路况", "com.autonavi.amapauto", IconPaths.NAV),
            new App("原车音乐", "本地 / USB / 蓝牙", "com.chinatsp.music", IconPaths.NOTE),
            new App("语音助理", "原车语音", "com.chinatsp.ifly", IconPaths.MIC),
            new App("百度 CarLife", "手机互联", null, IconPaths.CAR),
            new App("收音机", "FM / AM · RDS", "com.oushang.radio", IconPaths.RADIO),
            new App("蓝牙音乐", "AVRCP · 设备管理", "com.chinatsp.music", IconPaths.BT),
            new App("USB多媒体", "音乐 / 视频 / 图片", "com.chinatsp.music", IconPaths.USB),
            new App("爱车管家", "车辆状态 · 车联网", "com.chinatsp.drivercenter", IconPaths.SHIELD),
            new App("智行电台", "原车在线电台", null, IconPaths.TOWER),
            new App("墨迹天气", "多城市天气", "com.moji.tvweather", IconPaths.SUNCLOUD),
            new App("iPod", "苹果设备音乐", null, IconPaths.POD),
            new App("空调", "双区 · 自动空调", "com.os.airconditioner", IconPaths.SNOW),
            new App("系统设置", "WLAN / 蓝牙 / 显示 / 声音", "com.chinatsp.settings", IconPaths.GEAR),
            new App("系统诊断", "工厂诊断", "com.chinatsp.tfactoryapp", IconPaths.PULSE),
            new App("文件管理", "TV 文件管理器", null, IconPaths.FOLDER),
            new App("驾驶教学", "新手指导", null, IconPaths.ROAD),
            new App("桌面设置", "本应用设置", SELF, IconPaths.SLIDERS),
    };

    /** 应用是否装在车上。 */
    public static boolean installed(android.content.Context c, App a) {
        if (a.pkg == null) return false;
        try {
            c.getPackageManager().getPackageInfo(a.pkg, 0);
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    /** 按包名查规范 §12 的元数据；未收录返回 null。 */
    public static App byPkg(String pkg) {
        if (pkg == null) return null;
        for (App a : ALL) {
            if (pkg.equals(a.pkg)) return a;
        }
        return null;
    }

    /** 规范 §12 里的顺序索引；未收录返回 -1（排序时排到后面）。 */
    public static int orderOf(String pkg) {
        if (pkg == null) return -1;
        for (int i = 0; i < ALL.length; i++) {
            if (pkg.equals(ALL[i].pkg)) return i;
        }
        return -1;
    }

    public static android.content.Intent launch(android.content.Context c, App a) {
        if (a.pkg == null) return null;
        android.content.Intent i = c.getPackageManager().getLaunchIntentForPackage(a.pkg);
        if (i == null) return null;
        i.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK
                | android.content.Intent.FLAG_ACTIVITY_RESET_TASK_IF_NEEDED);
        return i;
    }
}
