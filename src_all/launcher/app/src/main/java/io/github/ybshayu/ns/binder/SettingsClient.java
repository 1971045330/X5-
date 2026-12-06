package io.github.ybshayu.ns.binder;

/**
 * 昼夜模式客户端（长安 OnStyle）。
 *
 * <p>原实现是 HSAE {@code com.hsae.autosdk.settings.IAutoSettings} binder；
 * 本车改用 CarProperty：
 * <pre>
 *   NIGHT_MODE                 0x11200407  1=夜间 0=日间（实测事件值 1）
 *   BODY_LIGHT_DAY_NIGHT_ON    0x21400a24
 *   VENDOR_LIGHT_NIGHT_MODE_STATE 0x2140f05c
 * </pre>
 * 取不到时返回 -1，调用方保持原状态。
 */
public final class SettingsClient {

    private static final int P_NIGHT_MODE = 0x11200407;
    private static final int P_DAY_NIGHT = 0x21400a24;
    private static final int P_VENDOR_NIGHT = 0x2140f05c;

    public interface Listener {
        /** @param night true = NIGHT */
        void onDayNight(boolean night);
    }

    private final Listener listener;
    private boolean registered;

    private SettingsClient(Listener listener) {
        this.listener = listener;
    }

    public static SettingsClient connect(Listener listener) {
        return new SettingsClient(listener);
    }

    public boolean register() {
        registered = true;
        return true;
    }

    public void unregister() {
        registered = false;
    }

    public boolean isAvailable() {
        PlatformCar p = PlatformCar.get();
        return p != null && p.isAvailable();
    }

    /** @return 0 = DAY, 1 = NIGHT, -1 = unavailable */
    public int getDayNightIndex() {
        PlatformCar p = PlatformCar.get();
        if (p == null || !p.isAvailable()) return -1;
        int v = p.getInt(P_NIGHT_MODE, 0, -1);
        if (v >= 0) return v == 0 ? 0 : 1;
        v = p.getInt(P_DAY_NIGHT, 0, -1);
        if (v >= 0) return v == 0 ? 0 : 1;
        v = p.getInt(P_VENDOR_NIGHT, 0, -1);
        if (v >= 0) return v == 0 ? 0 : 1;
        return -1;
    }
}
