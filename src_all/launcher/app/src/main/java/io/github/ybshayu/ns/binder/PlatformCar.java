package io.github.ybshayu.ns.binder;

import android.content.Context;
import android.media.AudioManager;
import android.os.SystemClock;
import android.util.Log;
import android.view.KeyEvent;

import java.lang.reflect.Method;

/**
 * 长安 OnStyle 车机（MT8666 / Android 9）车辆接口桥。
 *
 * <p>本车没有 HSAE 服务，车辆信号只能走标准 AAOS 通道
 * {@code android.car.Car} + {@code CarPropertyManager}。
 * android.car 不在第三方应用的编译路径里，因此全部用反射访问；
 * 任何一步失败都返回默认值，绝不让桌面崩掉。
 *
 * <p><b>权限说明</b>：普通安装的 APK 没有平台签名/特权，读取厂商属性
 * （0x2xxxxxxx）通常会抛 SecurityException，这里统一吞掉并返回默认值。
 * 只有系统应用才能拿到真实数据，这一点无法靠改代码绕过。
 */
public final class PlatformCar {

    private static final String TAG = "PlatformCar";
    private static final long RETRY_MS = 30000;

    private static PlatformCar sInstance;
    private static Context sCtx;
    private static long sLastTry;
    private static boolean sWarned;

    private final Object car;
    private final Object mgr;

    private PlatformCar(Object car, Object mgr) {
        this.car = car;
        this.mgr = mgr;
    }

    /** Application.onCreate 里注入一次，避免依赖 ActivityThread 隐藏 API。 */
    public static void setContext(Context c) {
        if (c != null) sCtx = c.getApplicationContext();
    }

    public static Context appContext() {
        if (sCtx != null) return sCtx;
        try {
            Class<?> at = Class.forName("android.app.ActivityThread");
            Method m = at.getMethod("currentApplication");
            Object o = m.invoke(null);
            if (o instanceof Context) sCtx = (Context) o;
        } catch (Throwable ignored) {
        }
        return sCtx;
    }

    /** 取车辆接口；不可用时每 30 秒重试一次，返回 null。 */
    public static synchronized PlatformCar get() {
        if (sInstance != null && sInstance.mgr != null) return sInstance;
        long now = SystemClock.elapsedRealtime();
        if (now - sLastTry < RETRY_MS) return sInstance;
        sLastTry = now;
        Context ctx = appContext();
        if (ctx == null) return sInstance;
        try {
            Class<?> carCls = Class.forName("android.car.Car");
            Object car;
            try {
                Method create = carCls.getMethod("createCar", Context.class);
                car = create.invoke(null, ctx);
            } catch (NoSuchMethodException e) {
                Method create = carCls.getMethod("createCar", Context.class,
                        android.os.Handler.class, long.class);
                create.setAccessible(true);
                car = create.invoke(null, ctx, null, 0L);
            }
            if (car == null) return sInstance;
            Method getMgr = carCls.getMethod("getCarManager", String.class);
            Object mgr = getMgr.invoke(car, "property");
            if (mgr != null) {
                sInstance = new PlatformCar(car, mgr);
                Log.i(TAG, "android.car 属性服务已连接: " + mgr.getClass().getName());
            } else if (!sWarned) {
                sWarned = true;
                Log.w(TAG, "android.car 无 property 服务");
            }
        } catch (Throwable t) {
            if (!sWarned) {
                sWarned = true;
                Log.w(TAG, "android.car 不可用: " + t);
            }
        }
        return sInstance;
    }

    public boolean isAvailable() {
        return mgr != null;
    }

    public int getInt(int propertyId, int areaId, int def) {
        Object m = mgr;
        if (m == null) return def;
        try {
            Method mm = m.getClass().getMethod("getIntProperty", int.class, int.class);
            Object r = mm.invoke(m, propertyId, areaId);
            return r instanceof Number ? ((Number) r).intValue() : def;
        } catch (Throwable t) {
            return def;
        }
    }

    public float getFloat(int propertyId, int areaId, float def) {
        Object m = mgr;
        if (m == null) return def;
        try {
            Method mm = m.getClass().getMethod("getFloatProperty", int.class, int.class);
            Object r = mm.invoke(m, propertyId, areaId);
            return r instanceof Number ? ((Number) r).floatValue() : def;
        } catch (Throwable t) {
            return def;
        }
    }

    public boolean setInt(int propertyId, int areaId, int value) {
        Object m = mgr;
        if (m == null) return false;
        try {
            Method mm = m.getClass().getMethod("setIntProperty",
                    int.class, int.class, int.class);
            mm.invoke(m, propertyId, areaId, value);
            return true;
        } catch (Throwable t) {
            Log.w(TAG, "setInt(0x" + Integer.toHexString(propertyId) + ") 失败: " + t);
            return false;
        }
    }

    public boolean setFloat(int propertyId, int areaId, float value) {
        Object m = mgr;
        if (m == null) return false;
        try {
            Method mm = m.getClass().getMethod("setFloatProperty",
                    int.class, int.class, float.class);
            mm.invoke(m, propertyId, areaId, value);
            return true;
        } catch (Throwable t) {
            Log.w(TAG, "setFloat(0x" + Integer.toHexString(propertyId) + ") 失败: " + t);
            return false;
        }
    }

    /** 通过 AudioManager 向当前媒体会话发送标准媒体键（无需 HSAE 服务）。 */
    public static boolean sendMediaKey(int keyCode) {
        Context c = appContext();
        if (c == null) return false;
        try {
            AudioManager am = (AudioManager) c.getSystemService(Context.AUDIO_SERVICE);
            if (am == null) return false;
            am.dispatchMediaKeyEvent(new KeyEvent(KeyEvent.ACTION_DOWN, keyCode));
            am.dispatchMediaKeyEvent(new KeyEvent(KeyEvent.ACTION_UP, keyCode));
            return true;
        } catch (Throwable t) {
            Log.w(TAG, "sendMediaKey(" + keyCode + ") 失败: " + t);
            return false;
        }
    }

    public static boolean isMusicActive() {
        Context c = appContext();
        if (c == null) return false;
        try {
            AudioManager am = (AudioManager) c.getSystemService(Context.AUDIO_SERVICE);
            return am != null && am.isMusicActive();
        } catch (Throwable t) {
            return false;
        }
    }
}
