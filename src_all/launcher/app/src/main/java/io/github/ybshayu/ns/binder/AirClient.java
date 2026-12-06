package io.github.ybshayu.ns.binder;

/**
 * 空调客户端（长安 OnStyle）。
 *
 * <p>原实现是 HSAE {@code com.hsae.autosdk.air.IAir} binder；本车改用标准
 * CarProperty（android.car）：
 * <pre>
 *   HVAC_POWER_ON        0x15400510  area 75
 *   HVAC_FAN_SPEED       0x15400500  area 1
 *   HVAC_FAN_DIRECTION   0x15400501  area 1
 *   HVAC_TEMPERATURE_SET 0x25400503  area 75(左) / 1(右)，17~33 ℃
 *   HVAC_AC_ON           0x15400505  area 75
 *   HVAC_MAX_AC_ON       0x15400506  area 75
 *   HVAC_RECIRC_ON       0x15400508  area 1
 *   HVAC_DUAL_ON         0x15400509  area 1
 *   HVAC_AUTO_ON         0x1540050a  area 75
 *   HVAC_DEFROSTER       0x13400504  area 1(前) / 2(后)
 * </pre>
 * 普通安装无 HVAC 权限时所有读写都会失败，界面按“不可用”处理。
 */
public final class AirClient {

    private static final int P_POWER = 0x15400510;
    private static final int P_FAN_SPEED = 0x15400500;
    private static final int P_FAN_DIR = 0x15400501;
    private static final int P_TEMP = 0x25400503;
    private static final int P_AC = 0x15400505;
    private static final int P_MAX_AC = 0x15400506;
    private static final int P_RECIRC = 0x15400508;
    private static final int P_DUAL = 0x15400509;
    private static final int P_AUTO = 0x1540050a;
    private static final int P_DEFROST = 0x13400504;

    private static final int AREA_DRIVER = 75;
    private static final int AREA_PASSENGER = 1;
    private static final int AREA_FRONT = 1;
    private static final int AREA_REAR = 2;

    public static final class AirData {
        public boolean connected;
        public boolean onOff;
        public boolean ac;
        public boolean maxAc;
        public boolean auto;
        public boolean dual;
        public boolean internalRecycle;
        public boolean outerCirculation;
        public boolean frontDefrost;
        public boolean rearDefrost;
        public int leftTemp;      // tenths of a degree (240 = 24.0C)
        public int rightTemp;
        public int windSpeed;     // 0=off 1..7
        public int mode;          // raw HVAC_FAN_DIRECTION
        public int panelType;
    }

    public interface Callback {
        void onAirData(AirData d);
    }

    private final AirData data = new AirData();
    private Callback callback;

    private AirClient() {
    }

    public static AirClient connect() {
        return new AirClient();
    }

    public AirData getData() {
        return data;
    }

    public void setCallback(Callback cb) {
        this.callback = cb;
    }

    public boolean isAvailable() {
        PlatformCar p = PlatformCar.get();
        return p != null && p.isAvailable();
    }

    public boolean register() {
        refresh();
        return isAvailable();
    }

    /** Pull every readable value once. */
    public void refresh() {
        PlatformCar p = PlatformCar.get();
        if (p == null || !p.isAvailable()) {
            data.connected = false;
            return;
        }
        boolean avail = true;
        int fan = p.getInt(P_FAN_SPEED, AREA_FRONT, -1);
        data.windSpeed = fan > 0 ? fan : 0;
        int power = p.getInt(P_POWER, AREA_DRIVER, -1);
        data.onOff = power == 1 || data.windSpeed > 0;
        data.ac = p.getInt(P_AC, AREA_DRIVER, -1) == 1;
        data.maxAc = p.getInt(P_MAX_AC, AREA_DRIVER, -1) == 1;
        data.auto = p.getInt(P_AUTO, AREA_DRIVER, -1) == 1;
        data.dual = p.getInt(P_DUAL, AREA_FRONT, -1) == 1;
        data.internalRecycle = p.getInt(P_RECIRC, AREA_FRONT, -1) == 1;
        data.outerCirculation = !data.internalRecycle;
        data.frontDefrost = p.getInt(P_DEFROST, AREA_FRONT, -1) == 1;
        data.rearDefrost = p.getInt(P_DEFROST, AREA_REAR, -1) == 1;
        data.mode = p.getInt(P_FAN_DIR, AREA_FRONT, 0);

        int lt = p.getInt(P_TEMP, AREA_DRIVER, -1);
        int rt = p.getInt(P_TEMP, AREA_PASSENGER, -1);
        data.leftTemp = lt >= 0 ? lt * 10 : -1;
        data.rightTemp = rt >= 0 ? rt * 10 : -1;
        data.panelType = 0;
        data.connected = avail;
        if (callback != null) callback.onAirData(data);
    }

    // ---- write side ----

    public void setOnOff(boolean on) {
        if (set(P_POWER, AREA_DRIVER, on)) data.onOff = on;
    }

    public void setAc(boolean on) {
        if (set(P_AC, AREA_DRIVER, on)) data.ac = on;
    }

    public void setAutoMode(boolean on) {
        if (set(P_AUTO, AREA_DRIVER, on)) data.auto = on;
    }

    public void setDual(boolean on) {
        if (set(P_DUAL, AREA_FRONT, on)) data.dual = on;
    }

    public void setInternalRecycle(boolean on) {
        if (set(P_RECIRC, AREA_FRONT, on)) {
            data.internalRecycle = on;
            data.outerCirculation = !on;
        }
    }

    public void setOuterCirculation(boolean on) {
        setInternalRecycle(!on);
    }

    public void setFrontDefrost(boolean on) {
        if (set(P_DEFROST, AREA_FRONT, on)) data.frontDefrost = on;
    }

    public void setRearDefrost(boolean on) {
        if (set(P_DEFROST, AREA_REAR, on)) data.rearDefrost = on;
    }

    public void setMaxAc(boolean on) {
        if (set(P_MAX_AC, AREA_DRIVER, on)) data.maxAc = on;
    }

    public void setMode(int mode) {
        PlatformCar p = PlatformCar.get();
        if (p != null && p.setInt(P_FAN_DIR, AREA_FRONT, mode)) data.mode = mode;
    }

    public void setLeftTemperature(int tenthDegree) {
        int v = toCelsius(tenthDegree);
        PlatformCar p = PlatformCar.get();
        if (p != null && p.setInt(P_TEMP, AREA_DRIVER, v)) data.leftTemp = v * 10;
    }

    public void setRightTemperature(int tenthDegree) {
        int v = toCelsius(tenthDegree);
        PlatformCar p = PlatformCar.get();
        if (p != null && p.setInt(P_TEMP, AREA_PASSENGER, v)) data.rightTemp = v * 10;
    }

    /** @param direction 0 = left/driver, 1 = right/passenger */
    public void stepTemperature(int direction, boolean increment) {
        int area = direction == 0 ? AREA_DRIVER : AREA_PASSENGER;
        PlatformCar p = PlatformCar.get();
        if (p == null || !p.isAvailable()) return;
        int cur = p.getInt(P_TEMP, area, -1);
        if (cur < 0) return;
        int next = Math.max(17, Math.min(33, cur + (increment ? 1 : -1)));
        p.setInt(P_TEMP, area, next);
        if (direction == 0) data.leftTemp = next * 10;
        else data.rightTemp = next * 10;
    }

    private static boolean set(int prop, int area, boolean on) {
        PlatformCar p = PlatformCar.get();
        return p != null && p.setInt(prop, area, on ? 1 : 0);
    }

    private static int toCelsius(int tenth) {
        int v = Math.round(tenth / 10.0f);
        return Math.max(17, Math.min(33, v));
    }

    /** Formats raw tenth-degree temperature for display. */
    public static String formatTemp(int raw) {
        if (raw <= 0) return "--";
        if (raw > 100) {
            float c = raw / 10.0f;
            return String.format("%.1f", c);
        }
        return String.valueOf(raw);
    }
}
