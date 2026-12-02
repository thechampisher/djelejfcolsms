package com.portal.viewer;

import android.app.Activity;
import android.net.Uri;
import android.os.Bundle;
import android.util.Log;
import android.webkit.CookieManager;
import android.webkit.JavascriptInterface;
import android.webkit.ValueCallback;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceRequest;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.FrameLayout;
import androidx.core.view.ViewCompat;
import java.util.ArrayList;
import java.util.Iterator;
import org.json.JSONObject;
import org.videolan.libvlc.LibVLC;
import org.videolan.libvlc.Media;
import org.videolan.libvlc.MediaPlayer;
import org.videolan.libvlc.util.VLCVideoLayout;

/* JADX INFO: loaded from: classes3.dex */
public class MainActivity extends Activity {
    private static final String HOST = "portal-gateway.githuba85.workers.dev";
    private boolean closing = false;
    private final int immersiveFlags = 5894;
    private LibVLC libVLC;
    private MediaPlayer player;
    private VLCVideoLayout playerView;
    private FrameLayout root;
    private WebView web;

    void m10lambda$onBackPressed$0$comportalviewerMainActivity(String str) {
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        WebView webView;
        if (this.closing || (webView = this.web) == null) {
            return;
        }
        webView.evaluateJavascript("(function(){if(typeof window.portalHandleBack==='function'){window.portalHandleBack();return true;}return false;})()", new ValueCallback() { // from class: com.portal.viewer.MainActivity.5
            @Override // android.webkit.ValueCallback
            public final void onReceiveValue(Object obj) {
                MainActivity.this.m10lambda$onBackPressed$0$comportalviewerMainActivity((String) obj);
            }
        });
    }

    private void immersive() {
        getWindow().getDecorView().setSystemUiVisibility(5894);
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        getWindow().addFlags(128);
        immersive();
        this.root = new FrameLayout(this);
        this.root.setBackgroundColor(ViewCompat.MEASURED_STATE_MASK);
        this.playerView = new VLCVideoLayout(this);
        this.root.addView(this.playerView, new FrameLayout.LayoutParams(-1, -1));
        initializeVlc();
        this.web = new WebView(this);
        this.web.setBackgroundColor(0);
        this.web.setLayerType(2, null);
        WebSettings settings = this.web.getSettings();
        settings.setJavaScriptEnabled(true);
        settings.setDomStorageEnabled(true);
        settings.setDatabaseEnabled(true);
        settings.setMediaPlaybackRequiresUserGesture(false);
        settings.setMixedContentMode(1);
        CookieManager.getInstance().setAcceptCookie(true);
        CookieManager.getInstance().setAcceptThirdPartyCookies(this.web, true);
        this.web.addJavascriptInterface(new NativeBridge(), "NativeVLC");
        this.web.setWebChromeClient(new WebChromeClient());
        this.web.setWebViewClient(new WebViewClient() { // from class: com.portal.viewer.MainActivity.1
            @Override // android.webkit.WebViewClient
            public boolean shouldOverrideUrlLoading(WebView view, WebResourceRequest request) {
                Uri uri = request.getUrl();
                return uri.getHost() == null || !MainActivity.HOST.equalsIgnoreCase(uri.getHost());
            }

            @Override // android.webkit.WebViewClient
            public void onPageFinished(WebView view, String url) {
                super.onPageFinished(view, url);
                CookieManager.getInstance().flush();
                Uri uri = Uri.parse(url);
                if (!MainActivity.HOST.equalsIgnoreCase(uri.getHost())) {
                    return;
                }
                view.evaluateJavascript("(function(){document.documentElement.style.background='transparent';document.body.style.background='transparent';document.documentElement.classList.add('portal-native-vlc');var st=document.getElementById('stage');if(st)st.style.setProperty('background','transparent','important');var v=document.getElementById('video');if(v){v.style.setProperty('opacity','0','important');v.style.setProperty('pointer-events','none','important');}})()", null);
            }
        });
        this.root.addView(this.web, new FrameLayout.LayoutParams(-1, -1));
        setContentView(this.root);
        immersive();
        this.web.loadUrl("https://portal-gateway.githuba85.workers.dev/");
    }

    private void initializeVlc() {
        try {
            ArrayList<String> options = new ArrayList<>();
            options.add("--no-drop-late-frames");
            options.add("--no-skip-frames");
            options.add("--avcodec-hw=any");
            options.add("--network-caching=1500");
            options.add("--http-reconnect");
            this.libVLC = new LibVLC(this, options);
            this.player = new MediaPlayer(this.libVLC);
            this.player.attachViews(this.playerView, null, false, true);
            this.player.setEventListener(new MediaPlayer.EventListener() { // from class: com.portal.viewer.MainActivity.2
                @Override // org.videolan.libvlc.interfaces.AbstractVLCEvent.Listener
                public final void onEvent(MediaPlayer.Event abstractVLCEvent) {
                    MainActivity.this.m7lambda$initializeVlc$0$comportalviewerMainActivity(abstractVLCEvent);
                }
            });
        } catch (Exception e) {
            Log.e("LibVLCPlayback", "LibVLC başlatılamadı", e);
            notifyPage("error");
        }
    }

    void m7lambda$initializeVlc$0$comportalviewerMainActivity(final MediaPlayer.Event event) {
        runOnUiThread(new Runnable(this) { // from class: com.portal.viewer.MainActivity.3
            final /* synthetic */ MainActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // java.lang.Runnable
            public final void run() {
                this.this$0.m8lambda$initializeVlc$1$comportalviewerMainActivity(event);
            }
        });
    }

    void m8lambda$initializeVlc$1$comportalviewerMainActivity(MediaPlayer.Event event) {
        if (this.closing) {
            return;
        }
        if (event.type == 258) {
            notifyPage("buffering");
            return;
        }
        if (event.type == 259) {
            notifyPage("buffering");
            return;
        }
        if (event.type == 260) {
            notifyPage("playing");
            notifyPage("video");
            return;
        }
        if (event.type == 261) {
            notifyPage("paused");
            return;
        }
        if (event.type == 266) {
            Log.e("LibVLCPlayback", "Yayın açılamadı");
            notifyPage("error");
        } else if (event.type == 265 || event.type == 262) {
            notifyPage("stopped");
        }
    }

    public void notifyPage(final String event) {
        runOnUiThread(new Runnable(this) { // from class: com.portal.viewer.MainActivity.4
            final /* synthetic */ MainActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // java.lang.Runnable
            public final void run() {
                this.this$0.m9lambda$notifyPage$0$comportalviewerMainActivity(event);
            }
        });
    }

    void m9lambda$notifyPage$0$comportalviewerMainActivity(String event) {
        if (this.web == null || this.closing) {
            return;
        }
        this.web.evaluateJavascript("if(window.onNativeVlcEvent)window.onNativeVlcEvent('" + event + "');", null);
    }

    class NativeBridge {
        @JavascriptInterface
        public void exitApp() {
            MainActivity.this.finish();
        }

        private NativeBridge() {
        }

        @JavascriptInterface
        public void play(String url) {
            play(url, "{}", "auto");
        }

        @JavascriptInterface
        public void play(String url, String headers) {
            play(url, headers, "auto");
        }

        void m12lambda$play$0$comportalviewerMainActivity$NativeBridge(String url, String headers) {
            MainActivity.this.playUrl(url, headers, false);
        }

        @JavascriptInterface
        public void play(final String url, final String headers, String streamType) {
            MainActivity.this.runOnUiThread(new Runnable(this) { // from class: com.portal.viewer.MainActivity.NativeBridge.1
                final /* synthetic */ NativeBridge this$1;

                {
                    this.this$1 = this;
                }

                @Override // java.lang.Runnable
                public final void run() {
                    this.this$1.m12lambda$play$0$comportalviewerMainActivity$NativeBridge(url, headers);
                }
            });
        }

        @JavascriptInterface
        public void playSoftware(String url) {
            playSoftware(url, "{}");
        }

        void m13xd9f35756(String url, String headers) {
            MainActivity.this.playUrl(url, headers, true);
        }

        @JavascriptInterface
        public void playSoftware(final String url, final String headers) {
            MainActivity.this.runOnUiThread(new Runnable(this) { // from class: com.portal.viewer.MainActivity.NativeBridge.2
                final /* synthetic */ NativeBridge this$1;

                {
                    this.this$1 = this;
                }

                @Override // java.lang.Runnable
                public final void run() {
                    this.this$1.m13xd9f35756(url, headers);
                }
            });
        }

        @JavascriptInterface
        public void stop() {
            MainActivity.this.runOnUiThread(new Runnable() { // from class: com.portal.viewer.MainActivity.NativeBridge.3
                @Override // java.lang.Runnable
                public final void run() {
                    NativeBridge.this.m17lambda$stop$0$comportalviewerMainActivity$NativeBridge();
                }
            });
        }

        void m17lambda$stop$0$comportalviewerMainActivity$NativeBridge() {
            if (MainActivity.this.player != null) {
                MainActivity.this.player.stop();
            }
            MainActivity.this.notifyPage("stopped");
        }

        @JavascriptInterface
        public void pause() {
            MainActivity.this.runOnUiThread(new Runnable() { // from class: com.portal.viewer.MainActivity.NativeBridge.4
                @Override // java.lang.Runnable
                public final void run() {
                    NativeBridge.this.m11lambda$pause$0$comportalviewerMainActivity$NativeBridge();
                }
            });
        }

        void m11lambda$pause$0$comportalviewerMainActivity$NativeBridge() {
            if (MainActivity.this.player != null) {
                MainActivity.this.player.pause();
            }
        }

        @JavascriptInterface
        public void resume() {
            MainActivity.this.runOnUiThread(new Runnable() { // from class: com.portal.viewer.MainActivity.NativeBridge.5
                @Override // java.lang.Runnable
                public final void run() {
                    NativeBridge.this.m14lambda$resume$0$comportalviewerMainActivity$NativeBridge();
                }
            });
        }

        void m14lambda$resume$0$comportalviewerMainActivity$NativeBridge() {
            if (MainActivity.this.player != null) {
                MainActivity.this.player.play();
            }
        }

        @JavascriptInterface
        public void seekBy(final long milliseconds) {
            MainActivity.this.runOnUiThread(new Runnable(this) { // from class: com.portal.viewer.MainActivity.NativeBridge.6
                final /* synthetic */ NativeBridge this$1;

                {
                    this.this$1 = this;
                }

                @Override // java.lang.Runnable
                public final void run() {
                    this.this$1.m15lambda$seekBy$0$comportalviewerMainActivity$NativeBridge(milliseconds);
                }
            });
        }

        void m15lambda$seekBy$0$comportalviewerMainActivity$NativeBridge(long milliseconds) {
            if (MainActivity.this.player == null) {
                return;
            }
            long current = Math.max(0L, MainActivity.this.player.getTime());
            long length = MainActivity.this.player.getLength();
            long target = Math.max(0L, current + milliseconds);
            if (length > 0) {
                target = Math.min(target, length);
            }
            MainActivity.this.player.setTime(target);
        }

        @JavascriptInterface
        public void seekTo(final long milliseconds) {
            MainActivity.this.runOnUiThread(new Runnable(this) { // from class: com.portal.viewer.MainActivity.NativeBridge.7
                final /* synthetic */ NativeBridge this$1;

                {
                    this.this$1 = this;
                }

                @Override // java.lang.Runnable
                public final void run() {
                    this.this$1.m16lambda$seekTo$0$comportalviewerMainActivity$NativeBridge(milliseconds);
                }
            });
        }

        void m16lambda$seekTo$0$comportalviewerMainActivity$NativeBridge(long milliseconds) {
            if (MainActivity.this.player == null) {
                return;
            }
            long target = Math.max(0L, milliseconds);
            long length = MainActivity.this.player.getLength();
            if (length > 0) {
                target = Math.min(target, length);
            }
            MainActivity.this.player.setTime(target);
        }

        @JavascriptInterface
        public long getTime() {
            if (MainActivity.this.player == null) {
                return 0L;
            }
            return MainActivity.this.player.getTime();
        }

        @JavascriptInterface
        public long getLength() {
            if (MainActivity.this.player == null) {
                return 0L;
            }
            return MainActivity.this.player.getLength();
        }

        @JavascriptInterface
        public boolean isPlaying() {
            return MainActivity.this.player != null && MainActivity.this.player.isPlaying();
        }
    }

    private void playUrl(String address, String headersJson) {
        playUrl(address, headersJson, false);
    }

    public void playUrl(String address, String headersJson, boolean softwareDecode) {
        String str;
        if (this.closing || this.player == null || this.libVLC == null || address == null || address.trim().isEmpty()) {
            notifyPage("error");
            return;
        }
        String url = address.trim();
        Uri uri = Uri.parse(url);
        if (!"http".equalsIgnoreCase(uri.getScheme()) && !"https".equalsIgnoreCase(uri.getScheme())) {
            notifyPage("error");
            return;
        }
        try {
            this.player.stop();
            Media media = new Media(this.libVLC, uri);
            media.addOption(":network-caching=1500");
            media.addOption(":clock-jitter=0");
            media.addOption(":http-reconnect");
            if (softwareDecode) {
                str = ":avcodec-hw=none";
            } else {
                str = ":avcodec-hw=any";
            }
            media.addOption(str);
            JSONObject object = new JSONObject((headersJson == null || headersJson.trim().isEmpty()) ? "{}" : headersJson);
            String sourceCookie = null;
            Iterator<String> keys = object.keys();
            while (keys.hasNext()) {
                String key = keys.next();
                String value = object.optString(key, "");
                if (!value.isEmpty() && value.indexOf(10) < 0 && value.indexOf(13) < 0) {
                    if (key.equalsIgnoreCase("User-Agent")) {
                        media.addOption(":http-user-agent=" + value);
                    } else if (key.equalsIgnoreCase("Referer") || key.equalsIgnoreCase("Referrer")) {
                        media.addOption(":http-referrer=" + value);
                    } else if (key.equalsIgnoreCase("Cookie")) {
                        sourceCookie = value;
                    }
                }
            }
            if (sourceCookie == null) {
                try {
                    sourceCookie = CookieManager.getInstance().getCookie(url);
                } catch (Exception e) {
                }
            }
            if (sourceCookie != null && !sourceCookie.isEmpty()) {
                media.addOption(":http-cookies=" + sourceCookie);
            }
            this.player.setVolume(100);
            this.player.setMedia(media);
            media.release();
            this.player.play();
        } catch (Exception e2) {
            Log.e("LibVLCPlayback", "Yayın başlatma hatası", e2);
            notifyPage("error");
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean hasFocus) {
        super.onWindowFocusChanged(hasFocus);
        if (hasFocus) {
            immersive();
        }
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        immersive();
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        this.closing = true;
        if (this.web != null) {
            this.web.stopLoading();
            this.web.removeJavascriptInterface("NativeVLC");
            this.web.destroy();
            this.web = null;
        }
        if (this.player != null) {
            try {
                this.player.stop();
                this.player.detachViews();
                this.player.release();
            } catch (Exception e) {
            }
            this.player = null;
        }
        if (this.libVLC != null) {
            try {
                this.libVLC.release();
            } catch (Exception e2) {
            }
            this.libVLC = null;
        }
        super.onDestroy();
    }
}
