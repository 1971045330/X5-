package io.github.ybshayu.ns.data;

import android.content.Context;
import android.os.Handler;

import io.github.ybshayu.ns.binder.VehicleClient;

/**
 * 车辆总线桥：长安 OnStyle 车机上改为轮询 CarProperty（见 VehicleClient），
 * 原 HSAE binder 回调在这台车上不存在。
 *
 * <p>普通安装的 APK 没有车辆属性权限时 {@link VehicleClient#isAvailable()} 为 false，
 * 这里不会用默认值覆盖 UI，只记一条日志并保持空闲。
 */
public final class VehicleProvider {

    private static final long POLL_MS = 1000;

    private final DataHub hub;
    private final Handler main;
    private VehicleClient client;
    private boolean registered;
    private boolean warned;

    private final Runnable poll = new Runnable() {
        @Override
        public void run() {
            pollOnce();
            main.postDelayed(this, POLL_MS);
        }
    };

    public VehicleProvider(DataHub hub, Handler main) {
        this.hub = hub;
        this.main = main;
    }

    public void start() {
        main.post(new Runnable() {
            @Override
            public void run() {
                connect();
            }
        });
    }

    private void connect() {
        try {
            client = VehicleClient.connect();
        } catch (Throwable t) {
            client = null;
        }
        if (client == null) {
            hub.car.serviceOnline = false;
            hub.fl().log("VEH", "车辆接口不可用");
            return;
        }
        client.setCallback(new VehicleClient.Callback() {
            @Override
            public void onVehicleData(VehicleClient.VehicleData d) {
                copyFrom(d);
            }
        });
        Context ctx = hubCtx();
        registered = client.register(ctx != null
                ? ctx.getPackageName() : "io.github.ybshayu.ns");
        hub.car.serviceOnline = client.isAvailable();
        hub.fl().log("VEH", client.isAvailable()
                ? "CarProperty 已连接（android.car）"
                : "CarProperty 不可用（普通安装无车辆属性权限）");
        pollOnce();
        main.postDelayed(poll, POLL_MS);
    }

    private Context hubCtx() {
        return AppCtx.get();
    }

    private void pollOnce() {
        if (client == null) return;
        try {
            if (!client.isAvailable()) {
                if (!warned) {
                    warned = true;
                    hub.car.serviceOnline = false;
                }
                return;
            }
            client.refresh();
            copyFrom(client.getData());
        } catch (Throwable ignored) {
        }
    }

    private void copyFrom(VehicleClient.VehicleData d) {
        DataHub.Car c = hub.car;
        synchronized (c) {
            c.speed = d.speed;
            if (d.parkState >= 0) c.parkState = d.parkState;
            c.gear = d.gear;
            c.doors = d.doors;
            c.ign = d.ign;
            c.acc = d.acc;
            if (d.fuelPercent > 0) c.fuelPercent = d.fuelPercent;
            if (d.totalMileage > 0) c.totalMileage = d.totalMileage;
            if (d.batteryPercent > 0) c.batteryPercent = d.batteryPercent;
            c.updatedMs = android.os.SystemClock.elapsedRealtime();
        }
        hub.notifyCarPublic();
    }

    /** 看门狗/自检页用——是否持有连接。 */
    public boolean isBound() {
        return client != null;
    }

    public void stop() {
        main.removeCallbacks(poll);
        if (client != null && registered) {
            try {
                client.unregister();
            } catch (Throwable ignored) {
            }
        }
        client = null;
        registered = false;
        warned = false;
    }

    /** App context holder, set from DataHub.start() path. */
    public static final class AppCtx {
        private static Context sCtx;

        static Context get() {
            return sCtx;
        }

        public static void set(Context c) {
            sCtx = c.getApplicationContext();
        }
    }
}
