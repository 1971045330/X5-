package io.github.ybshayu.ns.binder;

import android.view.KeyEvent;

/**
 * 媒体控制客户端（长安 OnStyle）。
 *
 * <p>原实现是 HSAE {@code IBTMusicManager} binder，可读蓝牙曲目/歌词；
 * 本车没有该服务。第三方应用拿不到 MediaSession（需要
 * MEDIA_CONTENT_CONTROL / 通知使用权），因此这里退化为标准媒体键：
 * 通过 {@code AudioManager.dispatchMediaKeyEvent} 控制当前播放器。
 *
 * <p>能做的：播放/暂停/上一首/下一首，以及“是否有音乐在播”。
 * 做不到的：曲名/歌手/专辑/歌词/进度——这些不再伪造，返回空值。
 * 方控（方向盘 MEDIA_* 键）本来就走标准 KeyEvent，与本类互不影响。
 */
public final class BtMusicClient {

    public interface Listener {
        void onEvent(String what, String detail);
    }

    private final Listener listener;
    private boolean registered;

    private BtMusicClient(Listener listener) {
        this.listener = listener;
    }

    /** 始终返回实例：不需要任何车机服务即可发送媒体键。 */
    public static BtMusicClient connect(Listener listener) {
        return new BtMusicClient(listener);
    }

    public boolean register() {
        registered = true;
        return true;
    }

    public void unregister() {
        registered = false;
    }

    public boolean isConnected() {
        return PlatformCar.isMusicActive();
    }

    public void play() {
        PlatformCar.sendMediaKey(KeyEvent.KEYCODE_MEDIA_PLAY);
    }

    public void pause() {
        PlatformCar.sendMediaKey(KeyEvent.KEYCODE_MEDIA_PAUSE);
    }

    public void prev() {
        PlatformCar.sendMediaKey(KeyEvent.KEYCODE_MEDIA_PREVIOUS);
    }

    public void next() {
        PlatformCar.sendMediaKey(KeyEvent.KEYCODE_MEDIA_NEXT);
    }

    // ---- 元数据：公开接口不可得 ----

    public String getTrackName() {
        return "";
    }

    public String getArtistName() {
        return "";
    }

    public String getAlbumName() {
        return "";
    }

    public String getBtMusicInfoSummary() {
        return "null";
    }
}
