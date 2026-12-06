package io.github.ybshayu.ns.data;

import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.net.Uri;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;

import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;

/**
 * X5桌面 OTA：在线检查版本 -> 下载 APK -> 拉起系统安装器。
 *
 * <p>维护者（@Anh）在 {@link #UPDATE_URL}（仓库 1971045330/X5-）托管一个 JSON，格式：
 * <pre>
 * {
 *   "versionCode": 4,
 *   "versionName": "1.2.0",
 *   "note": "1. 修复 xxx\n2. 新增 yyy",
 *   "url": "https://github.com/1971045330/X5-/releases/download/v1.2.0/X5Launcher_v1.2.0.apk"
 * }
 * </pre>
 * 当 {@code versionCode} 大于当前已装版本时即提示更新。换地址只改 {@link #UPDATE_URL}。
 *
 * <p>说明：targetSdk 仍为 19，{@code file://} 安装不会触发 FileUriExposedException；
 * APK 下载到公共 Download 目录，系统安装器可读。首次安装会请求「未知来源」权限。
 */
public final class OtaClient {

    /** 由维护者托管的更新描述 JSON（仓库 1971045330/X5-），换地址只改这里。 */
    public static final String UPDATE_URL =
            "https://raw.githubusercontent.com/1971045330/X5-/main/update.json";

    public static final int STATE_ERROR = -1;
    public static final int STATE_NO_UPDATE = 0;
    public static final int STATE_HAS_UPDATE = 1;
    public static final int STATE_DOWNLOADING = 2;
    public static final int STATE_DOWNLOADED = 3;

    public interface Callback {
        /** 检查完成回调：state 取 STATE_ERROR / STATE_NO_UPDATE / STATE_HAS_UPDATE。 */
        void onChecked(int state, int remoteCode, String remoteName,
                       String note, String apkUrl, String error);

        /** 下载进度回调：state 取 STATE_DOWNLOADING / STATE_DOWNLOADED / STATE_ERROR。 */
        void onDownload(int state, int percent, String error, File apk);
    }

    private OtaClient() {}

    private static Handler main() {
        return new Handler(Looper.getMainLooper());
    }

    /** 当前已安装 versionCode（失败返回 -1）。 */
    public static int currentVersionCode(Context ctx) {
        try {
            PackageInfo pi = ctx.getPackageManager().getPackageInfo(ctx.getPackageName(), 0);
            return pi.versionCode;
        } catch (Throwable t) {
            return -1;
        }
    }

    /** 后台检查更新，结果回调到主线程。 */
    public static void check(final Context ctx, final Callback cb) {
        new Thread(new Runnable() {
            public void run() {
                int state = STATE_ERROR, rc = 0;
                String rn = "", note = "", url = "", err = "";
                HttpURLConnection conn = null;
                try {
                    conn = (HttpURLConnection) new URL(UPDATE_URL).openConnection();
                    conn.setConnectTimeout(8000);
                    conn.setReadTimeout(10000);
                    conn.setRequestProperty("User-Agent", "X5Launcher-OTA");
                    int http = conn.getResponseCode();
                    if (http != 200) {
                        err = "服务器返回 " + http;
                    } else {
                        String body = readAll(conn.getInputStream());
                        JSONObject jo = new JSONObject(body);
                        rc = jo.optInt("versionCode", 0);
                        rn = jo.optString("versionName", "");
                        note = jo.optString("note", jo.optString("changelog", ""));
                        url = jo.optString("url", "");
                        int cur = currentVersionCode(ctx);
                        if (rc > cur && !TextUtils.isEmpty(url)) {
                            state = STATE_HAS_UPDATE;
                        } else {
                            state = STATE_NO_UPDATE;
                        }
                    }
                } catch (Throwable t) {
                    err = t.getMessage() == null ? t.toString() : t.getMessage();
                } finally {
                    if (conn != null) conn.disconnect();
                }
                final int fs = state, frc = rc;
                final String frn = rn, fnote = note, furl = url, ferr = err;
                main().post(new Runnable() {
                    public void run() {
                        if (cb != null) cb.onChecked(fs, frc, frn, fnote, furl, ferr);
                    }
                });
            }
        }, "ota-check").start();
    }

    /** 后台下载 APK，完成后自动拉起安装器；进度回调到主线程。 */
    public static void download(final Context ctx, final String apkUrl, final Callback cb) {
        new Thread(new Runnable() {
            public void run() {
                File out = null;
                HttpURLConnection conn = null;
                try {
                    File dir = Environment.getExternalStoragePublicDirectory(
                            Environment.DIRECTORY_DOWNLOADS);
                    if (dir != null && !dir.exists()) dir.mkdirs();
                    if (dir == null || !dir.canWrite()) {
                        dir = ctx.getExternalFilesDir(null);
                    }
                    out = new File(dir, "X5_update.apk");
                    if (out.exists()) out.delete();

                    conn = (HttpURLConnection) new URL(apkUrl).openConnection();
                    conn.setConnectTimeout(8000);
                    conn.setReadTimeout(30000);
                    conn.setRequestProperty("User-Agent", "X5Launcher-OTA");
                    int total = conn.getContentLength();

                    InputStream is = conn.getInputStream();
                    FileOutputStream fos = new FileOutputStream(out);
                    byte[] buf = new byte[8192];
                    int n, got = 0, last = -1;
                    while ((n = is.read(buf)) > 0) {
                        fos.write(buf, 0, n);
                        got += n;
                        if (total > 0) {
                            int p = (int) (got * 100L / total);
                            if (p != last) {
                                last = p;
                                final int fp = p;
                                main().post(new Runnable() {
                                    public void run() {
                                        if (cb != null) cb.onDownload(STATE_DOWNLOADING, fp, null, null);
                                    }
                                });
                            }
                        }
                    }
                    fos.flush();
                    fos.close();
                    is.close();

                    final File fout = out;
                    main().post(new Runnable() {
                        public void run() {
                            if (cb != null) cb.onDownload(STATE_DOWNLOADED, 100, null, fout);
                        }
                    });
                    install(ctx, out);
                } catch (Throwable t) {
                    final File fout = out;
                    final String msg = t.getMessage() == null ? t.toString() : t.getMessage();
                    main().post(new Runnable() {
                        public void run() {
                            if (cb != null) cb.onDownload(STATE_ERROR, 0, msg, fout);
                        }
                    });
                } finally {
                    if (conn != null) conn.disconnect();
                }
            }
        }, "ota-download").start();
    }

    /** 拉起系统包安装器安装指定 APK。 */
    public static void install(Context ctx, File apk) {
        try {
            Intent i = new Intent(Intent.ACTION_VIEW);
            i.setDataAndType(Uri.fromFile(apk), "application/vnd.android.package-archive");
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            ctx.startActivity(i);
        } catch (Throwable ignored) {
        }
    }

    private static String readAll(InputStream is) throws Exception {
        ByteArrayOutputStream bos = new ByteArrayOutputStream();
        byte[] buf = new byte[4096];
        int n;
        while ((n = is.read(buf)) > 0) bos.write(buf, 0, n);
        return new String(bos.toByteArray(), "UTF-8");
    }
}
