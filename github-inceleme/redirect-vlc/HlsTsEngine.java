package com.portal.viewer;

import android.app.Activity;
import android.net.Uri;
import android.util.Log;

import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Method;
import java.net.HttpURLConnection;
import java.net.URL;

public final class HlsTsEngine {

    private static final String TAG = "HlsTsEngine";
    private static final String BASE = "http://127.0.0.1:8090";
    private static final ThreadLocal<Boolean> BYPASS =
            new ThreadLocal<Boolean>();

    private HlsTsEngine() {}

    public static boolean intercept(
            final Activity activity,
            final String url,
            final String headersJson,
            final boolean softwareDecode
    ) {
        if (Boolean.TRUE.equals(BYPASS.get())) return false;
        if (activity == null || url == null) return false;

        if (!url.startsWith("http://") && !url.startsWith("https://")) {
            return false;
        }

        if (isLocal(url)) return false;

        // Localhost motoru çalışmıyorsa mevcut doğrudan VLC yolu korunur.
        if (!serverAvailable()) return false;

        Thread worker = new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    JSONObject request = new JSONObject();
                    request.put("url", url);
                    request.put("name", getName(url));
                    request.put("kind", "live");

                    JSONObject headers = new JSONObject();
                    if (headersJson != null && !headersJson.trim().isEmpty()) {
                        try {
                            headers = new JSONObject(headersJson);
                        } catch (Exception ignored) {
                        }
                    }
                    request.put("headers", headers);

                    JSONObject selected = post("/select-url", request);
                    String mode = selected.optString("mode", "");

                    String localPath;

                    if ("hls".equals(mode)) {
                        long deadline = System.currentTimeMillis() + 180000L;
                        boolean ready = false;

                        while (System.currentTimeMillis() < deadline) {
                            JSONObject status = get("/status");

                            if ("hls".equals(status.optString("mode"))
                                    && status.optBoolean("ready")
                                    && status.optInt("segments") > 0) {
                                ready = true;
                                break;
                            }

                            String error = status.optString("error", "");
                            if (!error.isEmpty()) {
                                Log.w(TAG, "HLS: " + error);
                            }

                            Thread.sleep(300);
                        }

                        if (!ready) {
                            throw new Exception("HLS ilk TS segmenti hazır olmadı.");
                        }

                        localPath = BASE + "/live.m3u8";

                    } else if ("ts".equals(mode) || "media".equals(mode)) {
                        localPath = BASE + "/stream";

                    } else {
                        throw new Exception("Bilinmeyen yayın türü: " + mode);
                    }

                    play(activity, localPath, "{}", softwareDecode);

                } catch (final Exception e) {
                    Log.e(TAG, "Localhost oynatma hatası", e);

                    // Localhost hatasında mevcut doğrudan LibVLC yoluna dön.
                    play(activity, url,
                            headersJson == null ? "{}" : headersJson,
                            softwareDecode);
                }
            }
        }, "HLS-VLC-Bridge");

        worker.setDaemon(true);
        worker.start();

        return true;
    }

    private static boolean isLocal(String value) {
        try {
            String host = Uri.parse(value).getHost();
            return "127.0.0.1".equals(host)
                    || "localhost".equalsIgnoreCase(host)
                    || "::1".equals(host);
        } catch (Exception e) {
            return false;
        }
    }

    private static String getName(String value) {
        try {
            String name = Uri.parse(value).getLastPathSegment();
            if (name != null && !name.isEmpty()) return name;
        } catch (Exception ignored) {
        }
        return "WebApp yayını";
    }

    private static boolean serverAvailable() {
        HttpURLConnection c = null;
        try {
            c = (HttpURLConnection)
                    new URL(BASE + "/status").openConnection();
            c.setConnectTimeout(500);
            c.setReadTimeout(500);
            c.setRequestMethod("GET");
            return c.getResponseCode() == 200;
        } catch (Exception e) {
            return false;
        } finally {
            if (c != null) c.disconnect();
        }
    }

    private static JSONObject post(String path, JSONObject body)
            throws Exception {
        HttpURLConnection c = null;
        try {
            c = (HttpURLConnection)
                    new URL(BASE + path).openConnection();
            c.setRequestMethod("POST");
            c.setConnectTimeout(10000);
            c.setReadTimeout(15000);
            c.setDoOutput(true);
            c.setRequestProperty(
                    "Content-Type", "application/json; charset=utf-8");

            byte[] bytes = body.toString().getBytes("UTF-8");
            c.setFixedLengthStreamingMode(bytes.length);

            OutputStream out = c.getOutputStream();
            out.write(bytes);
            out.flush();
            out.close();

            int code = c.getResponseCode();
            InputStream in = code >= 200 && code < 300
                    ? c.getInputStream() : c.getErrorStream();

            JSONObject result = new JSONObject(read(in));
            if (code < 200 || code >= 300) {
                throw new Exception(result.optString(
                        "error", "Localhost seçim hatası: " + code));
            }
            return result;
        } finally {
            if (c != null) c.disconnect();
        }
    }

    private static JSONObject get(String path) throws Exception {
        HttpURLConnection c = null;
        try {
            c = (HttpURLConnection)
                    new URL(BASE + path).openConnection();
            c.setConnectTimeout(3000);
            c.setReadTimeout(5000);
            return new JSONObject(read(c.getInputStream()));
        } finally {
            if (c != null) c.disconnect();
        }
    }

    private static String read(InputStream in) throws Exception {
        if (in == null) throw new Exception("Localhost yanıtı boş.");
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] buffer = new byte[4096];
        int n;
        while ((n = in.read(buffer)) != -1) {
            out.write(buffer, 0, n);
        }
        in.close();
        return new String(out.toByteArray(), "UTF-8");
    }

    private static void play(
            final Activity activity,
            final String url,
            final String headers,
            final boolean softwareDecode
    ) {
        activity.runOnUiThread(new Runnable() {
            @Override
            public void run() {
                try {
                    BYPASS.set(Boolean.TRUE);
                    Method method = activity.getClass().getMethod(
                            "playUrl",
                            String.class,
                            String.class,
                            boolean.class
                    );
                    method.invoke(activity, url, headers, softwareDecode);
                } catch (Exception e) {
                    Log.e(TAG, "Mevcut LibVLC metoduna erişilemedi.", e);
                } finally {
                    BYPASS.remove();
                }
            }
        });
    }
}
