package io.github.ybshayu.ns.binder;

/**
 * 音源客户端（长安 OnStyle）。
 *
 * <p>原实现读 HSAE {@code ISource} 的 SourceConst.App 序号；本车没有该服务。
 * 标准 Android 没有“当前音源枚举”公开接口，这里退化为
 * {@code AudioManager.isMusicActive()}：
 * <ul>
 *   <li>有媒体在播 → 归到蓝牙/媒体槽 {@link #SRC_BT_MUSIC}</li>
 *   <li>无法判断     → 返回 -1，调用方保持原状态</li>
 * </ul>
 * 收音机/USB 的曲目信息无法从公开接口取得，因此不再伪造。
 */
public final class SourceClient {

    /** 与旧 SourceConst.App 序号保持一致。 */
    public static final int SRC_EMPTY = 0;
    public static final int SRC_RADIO = 1;
    public static final int SRC_USB_MUSIC = 2;
    public static final int SRC_BT_MUSIC = 4;

    private SourceClient() {
    }

    public static SourceClient connect() {
        return new SourceClient();
    }

    public boolean hasService() {
        return PlatformCar.appContext() != null;
    }

    /** 当前音源；读不到返回 -1。 */
    public int current() {
        return PlatformCar.isMusicActive() ? SRC_BT_MUSIC : -1;
    }

    /** 上一个音源：公开接口拿不到。 */
    public int prev() {
        return -1;
    }

    /** 切换音源：公开接口拿不到，交给系统媒体键/方控。 */
    public boolean trySwitch(int appOrdinal) {
        return false;
    }

    public static String name(int src) {
        switch (src) {
            case SRC_EMPTY: return "无";
            case SRC_RADIO: return "收音机";
            case SRC_USB_MUSIC: return "USB";
            case SRC_BT_MUSIC: return "蓝牙";
            default: return "其它(" + src + ")";
        }
    }
}
