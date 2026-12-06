package io.github.ybshayu.ns.binder;

import java.util.HashSet;
import java.util.Set;

/**
 * 长安 OnStyle 车辆数据客户端。
 *
 * <p>原实现是 HSAE {@code com.hsae.autosdk.vehicle.IVehicle} 的手写 AIDL 代理；
 * 本车没有该服务，现改为读取标准 AAOS 车辆属性：
 *
 * <pre>
 *   车速        PERF_VEHICLE_SPEED       0x11600207  float(m/s, ×3.6=km/h)
 *   档位        GEAR_SELECTION           0x11400400  VehicleGear 1=N 2=R 4=P 8=D
 *   当前档位    CURRENT_GEAR             0x11400401
 *   手刹        PARKING_BRAKE_ON         0x11200402
 *   点火        IGNITION_STATE           0x11400409
 *   油量百分比  IP_FUELLEVELPERCENT      0x2160f3a2
 *   里程        PERF_ODOMETER            0x11600204  float km
 *   车门位置    DOOR_POS                 0x16400b00  area 1/4/16/64
 *   尾门        BODY_DOOR_TRUNK_DOOR_STATE 0x2140096d
 *   安全带      SAFE_BELT_STATUS         0x25400805
 *   转向灯      BODY_TURN_LEFT/RIGHT_SIGNAL_STATE 0x21400a35/0x21400a37
 * </pre>
 *
 * 全部经 {@link PlatformCar} 反射访问，权限不足时返回默认值。
 */
public final class VehicleClient {

    private static final int P_SPEED = 0x11600207;
    private static final int P_GEAR = 0x11400400;
    private static final int P_CURRENT_GEAR = 0x11400401;
    private static final int P_PARK = 0x11200402;
    private static final int P_IGNITION = 0x11400409;
    private static final int P_FUEL_PERCENT = 0x2160f3a2;
    private static final int P_ODOMETER = 0x11600204;
    private static final int P_DOOR_POS = 0x16400b00;
    private static final int P_TRUNK = 0x2140096d;
    private static final int P_BELT = 0x25400805;
    private static final int P_TURN_LEFT = 0x21400a35;
    private static final int P_TURN_RIGHT = 0x21400a37;

    /** Snapshot of everything the vehicle service has told us. */
    public static final class VehicleData {
        public int speed;              // km/h
        public int rpm;                // engine rpm
        public int fuelPercent;        // remaining fuel %
        public int avgFuel;            // average fuel consumption (x10 L/100km on most HSAE units)
        public int lowFuelWarning;
        public float mileage;          // trip mileage km
        public long totalMileage;      // odometer km
        public int batteryPercent;     // 12V battery level %
        public int gear;               // 0=P 1=R 2=N 3=D
        public int parkState;          // 1 = parking brake engaged
        public int turnLight;          // 0 none 1 left 2 right
        public int wiper;
        public int throttle;           // %
        public int brakeForce;
        public float steerAngle;
        public boolean ign;            // ignition on
        public boolean acc;            // ACC on
        public boolean beamLight, highBeam, rearLight, frontFog;
        public boolean[] doors = new boolean[5]; // FL, FR, RL, RR, trunk
        public int[] saftBelt = new int[0];
        public boolean keyLeaveCar;
        public boolean illReceived;   // set when CB_ILL_STATE arrives

        /** Crude range estimate: fuel% * tank size / avg consumption. */
        public int estimateRangeKm() {
            if (avgFuel <= 0) return -1;
            float litres = (fuelPercent / 100.0f) * TANK_LITRES;
            float per100 = avgFuel / 10.0f;
            if (per100 <= 0) return -1;
            return (int) (litres / per100 * 100.0f);
        }

        /** Approximate battery voltage from charge percentage. */
        public float estimateVoltage() {
            // 11.8V at 0%, 14.4V while charging at 100%
            return 11.8f + (batteryPercent / 100.0f) * 2.6f;
        }

        private static final float TANK_LITRES = 65.0f;
    }

    /** Codes this car actually delivers (kept for compatibility). */
    public final Set<Integer> seenCodes = new HashSet<Integer>();

    public interface Callback {
        void onVehicleData(VehicleData d);
    }

    private final VehicleData data = new VehicleData();
    private Callback callback;
    private boolean registered = false;

    private VehicleClient() {
    }

    public static VehicleClient connect() {
        return new VehicleClient();
    }

    public VehicleData getData() {
        return data;
    }

    public void setCallback(Callback cb) {
        this.callback = cb;
    }

    /** 兼容原接口：始终注册成功，实际能力由 CarProperty 权限决定。 */
    public boolean register(String packageName) {
        registered = true;
        return isAvailable();
    }

    public void unregister() {
        registered = false;
    }

    public boolean isAvailable() {
        PlatformCar p = PlatformCar.get();
        return p != null && p.isAvailable();
    }

    /** 从车辆属性读一遍，填进 {@link #data}。 */
    public void refresh() {
        PlatformCar p = PlatformCar.get();
        if (p == null || !p.isAvailable()) return;

        float ms = p.getFloat(P_SPEED, 0, -1f);
        if (ms >= 0f) data.speed = Math.round(ms * 3.6f);

        int gear = mapGear(p.getInt(P_GEAR, 0, -1));
        if (gear < 0) gear = mapGear(p.getInt(P_CURRENT_GEAR, 0, -1));
        if (gear >= 0) data.gear = gear;

        int park = p.getInt(P_PARK, 0, -1);
        if (park >= 0) data.parkState = park;

        int ign = p.getInt(P_IGNITION, 0, -1);
        if (ign >= 0) {
            // 本车实测：0=OFF 1=ACC >=2=ON
            data.acc = ign >= 1;
            data.ign = ign >= 2;
        }

        int fuel = p.getInt(P_FUEL_PERCENT, 0, -1);
        if (fuel >= 0) data.fuelPercent = fuel;

        float odo = p.getFloat(P_ODOMETER, 0, -1f);
        if (odo >= 0f) data.totalMileage = (long) odo;

        int left = p.getInt(P_TURN_LEFT, 0, -1);
        int right = p.getInt(P_TURN_RIGHT, 0, -1);
        if (left == 1) data.turnLight = 1;
        else if (right == 1) data.turnLight = 2;
        else if (left == 0 && right == 0) data.turnLight = 0;

        readDoors(p);
        readBelts(p);
    }

    private void readDoors(PlatformCar p) {
        int[] areas = {1, 4, 16, 64};
        for (int i = 0; i < 4; i++) {
            int v = p.getInt(P_DOOR_POS, areas[i], -1);
            if (v >= 0) data.doors[i] = v > 0;
        }
        int trunk = p.getInt(P_TRUNK, 0, -1);
        if (trunk >= 0) data.doors[4] = trunk > 0;
    }

    private void readBelts(PlatformCar p) {
        int[] areas = {1, 2, 4, 16, 32, 64};
        int[] belt = new int[areas.length];
        boolean any = false;
        for (int i = 0; i < areas.length; i++) {
            int v = p.getInt(P_BELT, areas[i], -1);
            belt[i] = v < 0 ? 0 : v;
            if (v >= 0) any = true;
        }
        if (any) data.saftBelt = belt;
    }

    private static int mapGear(int v) {
        switch (v) {
            case 1: return 2;   // N
            case 2: return 1;   // R
            case 4: return 0;   // P
            case 8: return 3;   // D
            default: return -1;
        }
    }

    // ---- 兼容旧调用点的轮询 getter ----

    public int getSpeed() {
        PlatformCar p = PlatformCar.get();
        if (p == null) return -1;
        float ms = p.getFloat(P_SPEED, 0, -1f);
        return ms < 0f ? -1 : Math.round(ms * 3.6f);
    }

    public boolean isAccOn() {
        PlatformCar p = PlatformCar.get();
        if (p == null) return false;
        int ign = p.getInt(P_IGNITION, 0, -1);
        return ign >= 1;
    }

    public boolean getIgnState() {
        PlatformCar p = PlatformCar.get();
        if (p == null) return false;
        return p.getInt(P_IGNITION, 0, -1) >= 2;
    }

    public int getParkState() {
        PlatformCar p = PlatformCar.get();
        return p == null ? -1 : p.getInt(P_PARK, 0, -1);
    }

    public int getTurnLight() {
        PlatformCar p = PlatformCar.get();
        if (p == null) return 0;
        if (p.getInt(P_TURN_LEFT, 0, -1) == 1) return 1;
        if (p.getInt(P_TURN_RIGHT, 0, -1) == 1) return 2;
        return 0;
    }

    public int getVehicleType() {
        return -1;
    }

    public boolean[] getDoorState() {
        PlatformCar p = PlatformCar.get();
        if (p == null) return new boolean[0];
        readDoors(p);
        return data.doors;
    }

    public int[] getSaftBelt() {
        PlatformCar p = PlatformCar.get();
        if (p == null) return new int[0];
        readBelts(p);
        return data.saftBelt;
    }
}
