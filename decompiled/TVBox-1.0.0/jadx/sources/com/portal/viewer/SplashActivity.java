package com.portal.viewer;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.Window;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageView;
import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class SplashActivity extends Activity {
    private static final int MIN_SPLASH_MS = 8000;
    private static final String UPDATE_URL = "https://isatvhd.online/tvbox-update";
    private boolean animationFinished;
    private boolean checking;
    private ImageView logo;
    private boolean navigating;
    private boolean requestFinished;
    private long startedAt;
    private boolean waitingForUpdate;
    private final Handler handler = new Handler(Looper.getMainLooper());
    private String updateUrl = "";
    private String updateNotes = "";

    private int dp(float value) {
        return (int) ((getResources().getDisplayMetrics().density * value) + 0.5f);
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        this.startedAt = System.currentTimeMillis();
        Window window = getWindow();
        window.clearFlags(1024);
        window.setStatusBarColor(0);
        window.setNavigationBarColor(0);
        window.getDecorView().setSystemUiVisibility(0);
        window.addFlags(128);
        window.setBackgroundDrawableResource(android.R.color.transparent);
        window.clearFlags(2);
        FrameLayout root = new FrameLayout(this);
        root.setBackgroundColor(0);
        this.logo = new ImageView(this);
        this.logo.setImageResource(R.drawable.isa_tv_hd_logo);
        this.logo.setScaleType(ImageView.ScaleType.FIT_CENTER);
        this.logo.setAdjustViewBounds(true);
        this.logo.setTranslationX(dp(18.0f));
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(dp(300.0f), dp(210.0f), 17);
        root.addView(this.logo, lp);
        setContentView(root);
        this.logo.setScaleX(0.45f);
        this.logo.setScaleY(0.45f);
        this.logo.setAlpha(0.0f);
        this.logo.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).setDuration(4000L).setInterpolator(new AccelerateDecelerateInterpolator()).withEndAction(new Runnable() { // from class: com.portal.viewer.SplashActivity$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m10lambda$onCreate$0$comportalviewerSplashActivity();
            }
        }).start();
        checkUpdate();
    }

    /* JADX INFO: renamed from: lambda$onCreate$0$com-portal-viewer-SplashActivity, reason: not valid java name */
    /* synthetic */ void m10lambda$onCreate$0$comportalviewerSplashActivity() {
        this.animationFinished = true;
        finishIfReady();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void checkUpdate() {
        if (this.checking) {
            return;
        }
        this.checking = true;
        this.requestFinished = false;
        new Thread(new Runnable() { // from class: com.portal.viewer.SplashActivity$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m7lambda$checkUpdate$0$comportalviewerSplashActivity();
            }
        }).start();
    }

    /* JADX INFO: renamed from: lambda$checkUpdate$0$com-portal-viewer-SplashActivity, reason: not valid java name */
    /* synthetic */ void m7lambda$checkUpdate$0$comportalviewerSplashActivity() {
        StringBuilder body;
        int remoteCode = 0;
        String remoteUrl = "";
        String notes = "";
        HttpURLConnection connection = null;
        try {
            connection = (HttpURLConnection) new URL(UPDATE_URL).openConnection();
            connection.setRequestMethod("GET");
            connection.setConnectTimeout(MIN_SPLASH_MS);
            connection.setReadTimeout(10000);
            connection.setUseCaches(false);
            connection.setRequestProperty("Cache-Control", "no-cache, no-store");
            connection.setRequestProperty("Pragma", "no-cache");
            connection.setRequestProperty("Accept", "application/json");
            if (connection.getResponseCode() == 200) {
                InputStream input = connection.getInputStream();
                try {
                    BufferedReader reader = new BufferedReader(new InputStreamReader(input, "UTF-8"));
                    try {
                        body = new StringBuilder();
                    } catch (Throwable th) {
                        t$ = th;
                    }
                    while (true) {
                        String line = reader.readLine();
                        if (line == null) {
                            break;
                        } else {
                            body.append(line);
                        }
                        try {
                            reader.close();
                        } catch (Throwable x2) {
                            t$.addSuppressed(x2);
                        }
                        throw t$;
                    }
                    JSONObject json = new JSONObject(body.toString());
                    if (json.optBoolean("ok", false)) {
                        int remoteCode2 = json.optInt("version_code", 0);
                        try {
                            String remoteUrl2 = json.optString("apk_url", "");
                            try {
                                notes = json.optString("notes", "");
                                remoteUrl = remoteUrl2;
                                remoteCode = remoteCode2;
                            } catch (Throwable th2) {
                                t$ = th2;
                            }
                        } catch (Throwable th3) {
                            t$ = th3;
                        }
                    }
                    reader.close();
                    if (input != null) {
                        input.close();
                    }
                } catch (Throwable t$) {
                    if (input != null) {
                        try {
                            input.close();
                        } catch (Throwable x22) {
                            t$.addSuppressed(x22);
                        }
                    }
                    throw t$;
                }
            }
        } catch (Exception e) {
            if (0 != 0) {
            }
        } catch (Throwable th4) {
            if (0 != 0) {
                connection.disconnect();
            }
            throw th4;
        }
        if (connection != null) {
            connection.disconnect();
        }
        final int code = remoteCode;
        final String apk = remoteUrl;
        final String description = notes;
        runOnUiThread(new Runnable() { // from class: com.portal.viewer.SplashActivity$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m8lambda$checkUpdate$1$comportalviewerSplashActivity(code, apk, description);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$checkUpdate$1$com-portal-viewer-SplashActivity, reason: not valid java name */
    /* synthetic */ void m8lambda$checkUpdate$1$comportalviewerSplashActivity(int code, String apk, String description) {
        this.checking = false;
        this.requestFinished = true;
        if (code > 1) {
            this.updateUrl = apk;
            this.updateNotes = description;
            this.waitingForUpdate = true;
            if (this.animationFinished) {
                showMandatoryUpdate();
                return;
            }
            return;
        }
        this.waitingForUpdate = false;
        finishIfReady();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void finishIfReady() {
        if (!this.requestFinished || !this.animationFinished || this.waitingForUpdate || this.navigating) {
            return;
        }
        long elapsed = System.currentTimeMillis() - this.startedAt;
        if (elapsed < 8000) {
            this.handler.postDelayed(new Runnable() { // from class: com.portal.viewer.SplashActivity$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.finishIfReady();
                }
            }, 8000 - elapsed);
        } else {
            this.navigating = true;
            this.logo.animate().alpha(0.0f).scaleX(1.1f).scaleY(1.1f).setDuration(350L).withEndAction(new Runnable() { // from class: com.portal.viewer.SplashActivity$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m9lambda$finishIfReady$0$comportalviewerSplashActivity();
                }
            }).start();
        }
    }

    /* JADX INFO: renamed from: lambda$finishIfReady$0$com-portal-viewer-SplashActivity, reason: not valid java name */
    /* synthetic */ void m9lambda$finishIfReady$0$comportalviewerSplashActivity() {
        if (isFinishing()) {
            return;
        }
        startActivity(new Intent(this, (Class<?>) MainActivity.class));
        finish();
        overridePendingTransition(android.R.anim.fade_in, android.R.anim.fade_out);
    }

    private void showMandatoryUpdate() {
        if (isFinishing() || isDestroyed()) {
            return;
        }
        String message = this.updateNotes.trim().isEmpty() ? "Yeni bir sürüm gerekli. Devam etmek için uygulamayı güncelleyin." : "Yeni bir sürüm gerekli. Devam etmek için uygulamayı güncelleyin.\n\n" + this.updateNotes.trim();
        final AlertDialog dialog = new AlertDialog.Builder(this).setTitle("Zorunlu Güncelleme").setMessage(message).setCancelable(false).setPositiveButton("GÜNCELLE", new DialogInterface.OnClickListener() { // from class: com.portal.viewer.SplashActivity$$ExternalSyntheticLambda1
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                this.f$0.m12lambda$showMandatoryUpdate$0$comportalviewerSplashActivity(dialogInterface, i);
            }
        }).setNegativeButton("TEKRAR KONTROL ET", (DialogInterface.OnClickListener) null).create();
        dialog.setCanceledOnTouchOutside(false);
        dialog.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.portal.viewer.SplashActivity$$ExternalSyntheticLambda2
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(DialogInterface dialogInterface) {
                this.f$0.m13lambda$showMandatoryUpdate$1$comportalviewerSplashActivity(dialog, dialogInterface);
            }
        });
        dialog.show();
    }

    /* JADX INFO: renamed from: lambda$showMandatoryUpdate$0$com-portal-viewer-SplashActivity, reason: not valid java name */
    /* synthetic */ void m12lambda$showMandatoryUpdate$0$comportalviewerSplashActivity(DialogInterface d, int which) {
        openUpdate();
    }

    /* JADX INFO: renamed from: lambda$showMandatoryUpdate$1$com-portal-viewer-SplashActivity, reason: not valid java name */
    /* synthetic */ void m13lambda$showMandatoryUpdate$1$comportalviewerSplashActivity(AlertDialog dialog, DialogInterface d) {
        dialog.getButton(-2).setOnClickListener(new View.OnClickListener() { // from class: com.portal.viewer.SplashActivity$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m14lambda$showMandatoryUpdate$2$comportalviewerSplashActivity(view);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$showMandatoryUpdate$2$com-portal-viewer-SplashActivity, reason: not valid java name */
    /* synthetic */ void m14lambda$showMandatoryUpdate$2$comportalviewerSplashActivity(View v) {
        if (!this.checking) {
            checkUpdate();
        }
    }

    private void openUpdate() {
        try {
            Uri uri = Uri.parse(this.updateUrl);
            if ("https".equalsIgnoreCase(uri.getScheme()) && uri.getHost() != null && !this.updateUrl.trim().isEmpty()) {
                startActivity(new Intent("android.intent.action.VIEW", uri));
                return;
            }
            showInvalidUpdate();
        } catch (Exception e) {
            showInvalidUpdate();
        }
    }

    private void showInvalidUpdate() {
        new AlertDialog.Builder(this).setTitle("Güncelleme bağlantısı açılamadı").setMessage("Güvenli güncelleme bağlantısı geçerli değil.").setCancelable(false).setPositiveButton("TEKRAR DENE", new DialogInterface.OnClickListener() { // from class: com.portal.viewer.SplashActivity$$ExternalSyntheticLambda0
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                this.f$0.m11lambda$showInvalidUpdate$0$comportalviewerSplashActivity(dialogInterface, i);
            }
        }).show();
    }

    /* JADX INFO: renamed from: lambda$showInvalidUpdate$0$com-portal-viewer-SplashActivity, reason: not valid java name */
    /* synthetic */ void m11lambda$showInvalidUpdate$0$comportalviewerSplashActivity(DialogInterface d, int w) {
        checkUpdate();
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        if (this.waitingForUpdate && !this.checking && !this.navigating) {
            this.handler.postDelayed(new Runnable() { // from class: com.portal.viewer.SplashActivity$$ExternalSyntheticLambda9
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.checkUpdate();
                }
            }, 700L);
        }
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        this.handler.removeCallbacksAndMessages(null);
        super.onDestroy();
    }
}
