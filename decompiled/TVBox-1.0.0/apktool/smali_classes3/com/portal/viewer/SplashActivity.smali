.class public Lcom/portal/viewer/SplashActivity;
.super Landroid/app/Activity;
.source "SplashActivity.java"


# static fields
.field private static final MIN_SPLASH_MS:I = 0x1f40

.field private static final UPDATE_URL:Ljava/lang/String; = "https://isatvhd.online/tvbox-update"


# instance fields
.field private animationFinished:Z

.field private checking:Z

.field private final handler:Landroid/os/Handler;

.field private logo:Landroid/widget/ImageView;

.field private navigating:Z

.field private requestFinished:Z

.field private startedAt:J

.field private updateNotes:Ljava/lang/String;

.field private updateUrl:Ljava/lang/String;

.field private waitingForUpdate:Z


# direct methods
.method public static synthetic $r8$lambda$S5Ulm4J4R341o-OOGyeI40GPDB4(Lcom/portal/viewer/SplashActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/portal/viewer/SplashActivity;->checkUpdate()V

    return-void
.end method

.method public static synthetic $r8$lambda$g5Oi9_hbqleM-xbVUr14vOUt-5k(Lcom/portal/viewer/SplashActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/portal/viewer/SplashActivity;->finishIfReady()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 27
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 31
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/portal/viewer/SplashActivity;->handler:Landroid/os/Handler;

    .line 38
    const-string v0, ""

    iput-object v0, p0, Lcom/portal/viewer/SplashActivity;->updateUrl:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lcom/portal/viewer/SplashActivity;->updateNotes:Ljava/lang/String;

    return-void
.end method

.method private checkUpdate()V
    .locals 2

    .line 94
    iget-boolean v0, p0, Lcom/portal/viewer/SplashActivity;->checking:Z

    if-eqz v0, :cond_0

    return-void

    .line 95
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/portal/viewer/SplashActivity;->checking:Z

    .line 96
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/portal/viewer/SplashActivity;->requestFinished:Z

    .line 98
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/portal/viewer/SplashActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/portal/viewer/SplashActivity$$ExternalSyntheticLambda7;-><init>(Lcom/portal/viewer/SplashActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 157
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 158
    return-void
.end method

.method private dp(F)I
    .locals 2
    .param p1, "value"    # F

    .line 43
    invoke-virtual {p0}, Lcom/portal/viewer/SplashActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method private finishIfReady()V
    .locals 6

    .line 161
    iget-boolean v0, p0, Lcom/portal/viewer/SplashActivity;->requestFinished:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/portal/viewer/SplashActivity;->animationFinished:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/portal/viewer/SplashActivity;->waitingForUpdate:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/portal/viewer/SplashActivity;->navigating:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 164
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/portal/viewer/SplashActivity;->startedAt:J

    sub-long/2addr v0, v2

    .line 165
    .local v0, "elapsed":J
    const-wide/16 v2, 0x1f40

    cmp-long v4, v0, v2

    if-gez v4, :cond_1

    .line 166
    iget-object v4, p0, Lcom/portal/viewer/SplashActivity;->handler:Landroid/os/Handler;

    new-instance v5, Lcom/portal/viewer/SplashActivity$$ExternalSyntheticLambda4;

    invoke-direct {v5, p0}, Lcom/portal/viewer/SplashActivity$$ExternalSyntheticLambda4;-><init>(Lcom/portal/viewer/SplashActivity;)V

    sub-long/2addr v2, v0

    invoke-virtual {v4, v5, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 168
    return-void

    .line 171
    :cond_1
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/portal/viewer/SplashActivity;->navigating:Z

    .line 172
    iget-object v2, p0, Lcom/portal/viewer/SplashActivity;->logo:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 173
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 174
    const v3, 0x3f8ccccd    # 1.1f

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 175
    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 176
    const-wide/16 v3, 0x15e

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    new-instance v3, Lcom/portal/viewer/SplashActivity$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0}, Lcom/portal/viewer/SplashActivity$$ExternalSyntheticLambda5;-><init>(Lcom/portal/viewer/SplashActivity;)V

    .line 177
    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 185
    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 186
    return-void

    .line 162
    .end local v0    # "elapsed":J
    :cond_2
    :goto_0
    return-void
.end method

.method private openUpdate()V
    .locals 3

    .line 217
    :try_start_0
    iget-object v0, p0, Lcom/portal/viewer/SplashActivity;->updateUrl:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 218
    .local v0, "uri":Landroid/net/Uri;
    const-string v1, "https"

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 219
    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/portal/viewer/SplashActivity;->updateUrl:Ljava/lang/String;

    .line 220
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 224
    :cond_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v1}, Lcom/portal/viewer/SplashActivity;->startActivity(Landroid/content/Intent;)V

    .line 227
    .end local v0    # "uri":Landroid/net/Uri;
    goto :goto_1

    .line 221
    .restart local v0    # "uri":Landroid/net/Uri;
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/portal/viewer/SplashActivity;->showInvalidUpdate()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 222
    return-void

    .line 225
    .end local v0    # "uri":Landroid/net/Uri;
    :catch_0
    move-exception v0

    .line 226
    .local v0, "e":Ljava/lang/Exception;
    invoke-direct {p0}, Lcom/portal/viewer/SplashActivity;->showInvalidUpdate()V

    .line 228
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1
    return-void
.end method

.method private showInvalidUpdate()V
    .locals 3

    .line 231
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 232
    const-string v1, "G\u00fcncelleme ba\u011flant\u0131s\u0131 a\u00e7\u0131lamad\u0131"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 233
    const-string v1, "G\u00fcvenli g\u00fcncelleme ba\u011flant\u0131s\u0131 ge\u00e7erli de\u011fil."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 234
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/portal/viewer/SplashActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/portal/viewer/SplashActivity$$ExternalSyntheticLambda0;-><init>(Lcom/portal/viewer/SplashActivity;)V

    .line 235
    const-string v2, "TEKRAR DENE"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 237
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 238
    return-void
.end method

.method private showMandatoryUpdate()V
    .locals 5

    .line 189
    invoke-virtual {p0}, Lcom/portal/viewer/SplashActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/portal/viewer/SplashActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 191
    :cond_0
    const-string v0, "Yeni bir s\u00fcr\u00fcm gerekli. Devam etmek i\u00e7in uygulamay\u0131 g\u00fcncelleyin."

    .line 193
    .local v0, "message":Ljava/lang/String;
    iget-object v1, p0, Lcom/portal/viewer/SplashActivity;->updateNotes:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 194
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/portal/viewer/SplashActivity;->updateNotes:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 197
    :cond_1
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 198
    const-string v2, "Zorunlu G\u00fcncelleme"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 199
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 200
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v3, Lcom/portal/viewer/SplashActivity$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0}, Lcom/portal/viewer/SplashActivity$$ExternalSyntheticLambda1;-><init>(Lcom/portal/viewer/SplashActivity;)V

    .line 201
    const-string v4, "G\u00dcNCELLE"

    invoke-virtual {v1, v4, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 203
    const-string v3, "TEKRAR KONTROL ET"

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 204
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 206
    .local v1, "dialog":Landroid/app/AlertDialog;
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 207
    new-instance v2, Lcom/portal/viewer/SplashActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v1}, Lcom/portal/viewer/SplashActivity$$ExternalSyntheticLambda2;-><init>(Lcom/portal/viewer/SplashActivity;Landroid/app/AlertDialog;)V

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 212
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 213
    return-void

    .line 189
    .end local v0    # "message":Ljava/lang/String;
    .end local v1    # "dialog":Landroid/app/AlertDialog;
    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method synthetic lambda$checkUpdate$0$com-portal-viewer-SplashActivity()V
    .locals 12

    .line 99
    const-string v0, ""

    const/4 v1, 0x0

    .line 100
    .local v1, "remoteCode":I
    const-string v2, ""

    .line 101
    .local v2, "remoteUrl":Ljava/lang/String;
    const-string v3, ""

    .line 102
    .local v3, "notes":Ljava/lang/String;
    const/4 v4, 0x0

    .line 105
    .local v4, "connection":Ljava/net/HttpURLConnection;
    :try_start_0
    new-instance v5, Ljava/net/URL;

    const-string v6, "https://isatvhd.online/tvbox-update"

    invoke-direct {v5, v6}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 106
    invoke-virtual {v5}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v5

    check-cast v5, Ljava/net/HttpURLConnection;

    move-object v4, v5

    .line 107
    const-string v5, "GET"

    invoke-virtual {v4, v5}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 108
    const/16 v5, 0x1f40

    invoke-virtual {v4, v5}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 109
    const/16 v5, 0x2710

    invoke-virtual {v4, v5}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 110
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 111
    const-string v6, "Cache-Control"

    const-string v7, "no-cache, no-store"

    invoke-virtual {v4, v6, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    const-string v6, "Pragma"

    const-string v7, "no-cache"

    invoke-virtual {v4, v6, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    const-string v6, "Accept"

    const-string v7, "application/json"

    invoke-virtual {v4, v6, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v6

    const/16 v7, 0xc8

    if-ne v6, v7, :cond_3

    .line 116
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 117
    .local v6, "input":Ljava/io/InputStream;
    :try_start_1
    new-instance v7, Ljava/io/BufferedReader;

    new-instance v8, Ljava/io/InputStreamReader;

    const-string v9, "UTF-8"

    invoke-direct {v8, v6, v9}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v7, v8}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 119
    .local v7, "reader":Ljava/io/BufferedReader;
    :try_start_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 121
    .local v8, "body":Ljava/lang/StringBuilder;
    :goto_0
    invoke-virtual {v7}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v9

    move-object v10, v9

    .local v10, "line":Ljava/lang/String;
    if-eqz v9, :cond_0

    .line 122
    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 125
    :cond_0
    new-instance v9, Lorg/json/JSONObject;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v9, v11}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 126
    .local v9, "json":Lorg/json/JSONObject;
    const-string v11, "ok"

    invoke-virtual {v9, v11, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v11

    if-eqz v11, :cond_1

    .line 127
    const-string v11, "version_code"

    invoke-virtual {v9, v11, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 128
    .end local v1    # "remoteCode":I
    .local v5, "remoteCode":I
    :try_start_3
    const-string v1, "apk_url"

    invoke-virtual {v9, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 129
    .end local v2    # "remoteUrl":Ljava/lang/String;
    .local v1, "remoteUrl":Ljava/lang/String;
    :try_start_4
    const-string v2, "notes"

    invoke-virtual {v9, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-object v3, v0

    move-object v2, v1

    move v1, v5

    .end local v3    # "notes":Ljava/lang/String;
    .local v0, "notes":Ljava/lang/String;
    goto :goto_1

    .line 116
    .end local v0    # "notes":Ljava/lang/String;
    .end local v8    # "body":Ljava/lang/StringBuilder;
    .end local v9    # "json":Lorg/json/JSONObject;
    .end local v10    # "line":Ljava/lang/String;
    .restart local v3    # "notes":Ljava/lang/String;
    :catchall_0
    move-exception v0

    move-object v2, v1

    move v1, v5

    goto :goto_2

    .end local v1    # "remoteUrl":Ljava/lang/String;
    .restart local v2    # "remoteUrl":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move v1, v5

    goto :goto_2

    .line 131
    .end local v5    # "remoteCode":I
    .local v1, "remoteCode":I
    :cond_1
    :goto_1
    :try_start_5
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .end local v7    # "reader":Ljava/io/BufferedReader;
    if-eqz v6, :cond_3

    :try_start_6
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto :goto_5

    .line 116
    .restart local v7    # "reader":Ljava/io/BufferedReader;
    :catchall_2
    move-exception v0

    .local v0, "t$":Ljava/lang/Throwable;
    :goto_2
    :try_start_7
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v5

    .local v5, "x2":Ljava/lang/Throwable;
    :try_start_8
    invoke-virtual {v0, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "remoteCode":I
    .end local v2    # "remoteUrl":Ljava/lang/String;
    .end local v3    # "notes":Ljava/lang/String;
    .end local v4    # "connection":Ljava/net/HttpURLConnection;
    .end local v5    # "x2":Ljava/lang/Throwable;
    .end local v6    # "input":Ljava/io/InputStream;
    :goto_3
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .end local v0    # "t$":Ljava/lang/Throwable;
    .end local v7    # "reader":Ljava/io/BufferedReader;
    .restart local v1    # "remoteCode":I
    .restart local v2    # "remoteUrl":Ljava/lang/String;
    .restart local v3    # "notes":Ljava/lang/String;
    .restart local v4    # "connection":Ljava/net/HttpURLConnection;
    .restart local v6    # "input":Ljava/io/InputStream;
    :catchall_4
    move-exception v0

    .restart local v0    # "t$":Ljava/lang/Throwable;
    if-eqz v6, :cond_2

    :try_start_9
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    goto :goto_4

    :catchall_5
    move-exception v5

    .restart local v5    # "x2":Ljava/lang/Throwable;
    :try_start_a
    invoke-virtual {v0, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "remoteCode":I
    .end local v2    # "remoteUrl":Ljava/lang/String;
    .end local v3    # "notes":Ljava/lang/String;
    .end local v4    # "connection":Ljava/net/HttpURLConnection;
    .end local v5    # "x2":Ljava/lang/Throwable;
    :cond_2
    :goto_4
    throw v0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    .line 136
    .end local v0    # "t$":Ljava/lang/Throwable;
    .end local v6    # "input":Ljava/io/InputStream;
    .restart local v1    # "remoteCode":I
    .restart local v2    # "remoteUrl":Ljava/lang/String;
    .restart local v3    # "notes":Ljava/lang/String;
    .restart local v4    # "connection":Ljava/net/HttpURLConnection;
    :cond_3
    :goto_5
    if-eqz v4, :cond_5

    :goto_6
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_7

    :catchall_6
    move-exception v0

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 137
    :cond_4
    throw v0

    .line 133
    :catch_0
    move-exception v0

    .line 136
    if-eqz v4, :cond_5

    goto :goto_6

    .line 139
    :cond_5
    :goto_7
    move v0, v1

    .line 140
    .local v0, "code":I
    move-object v5, v2

    .line 141
    .local v5, "apk":Ljava/lang/String;
    move-object v6, v3

    .line 143
    .local v6, "description":Ljava/lang/String;
    new-instance v7, Lcom/portal/viewer/SplashActivity$$ExternalSyntheticLambda8;

    invoke-direct {v7, p0, v0, v5, v6}, Lcom/portal/viewer/SplashActivity$$ExternalSyntheticLambda8;-><init>(Lcom/portal/viewer/SplashActivity;ILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v7}, Lcom/portal/viewer/SplashActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 157
    return-void
.end method

.method synthetic lambda$checkUpdate$1$com-portal-viewer-SplashActivity(ILjava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "code"    # I
    .param p2, "apk"    # Ljava/lang/String;
    .param p3, "description"    # Ljava/lang/String;

    .line 144
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/portal/viewer/SplashActivity;->checking:Z

    .line 145
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/portal/viewer/SplashActivity;->requestFinished:Z

    .line 147
    const/4 v2, 0x1

    if-le p1, v2, :cond_0

    .line 148
    iput-object p2, p0, Lcom/portal/viewer/SplashActivity;->updateUrl:Ljava/lang/String;

    .line 149
    iput-object p3, p0, Lcom/portal/viewer/SplashActivity;->updateNotes:Ljava/lang/String;

    .line 150
    iput-boolean v1, p0, Lcom/portal/viewer/SplashActivity;->waitingForUpdate:Z

    .line 151
    iget-boolean v0, p0, Lcom/portal/viewer/SplashActivity;->animationFinished:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/portal/viewer/SplashActivity;->showMandatoryUpdate()V

    goto :goto_0

    .line 153
    :cond_0
    iput-boolean v0, p0, Lcom/portal/viewer/SplashActivity;->waitingForUpdate:Z

    .line 154
    invoke-direct {p0}, Lcom/portal/viewer/SplashActivity;->finishIfReady()V

    .line 156
    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$finishIfReady$0$com-portal-viewer-SplashActivity()V
    .locals 2

    .line 178
    invoke-virtual {p0}, Lcom/portal/viewer/SplashActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 179
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/portal/viewer/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/portal/viewer/SplashActivity;->startActivity(Landroid/content/Intent;)V

    .line 180
    invoke-virtual {p0}, Lcom/portal/viewer/SplashActivity;->finish()V

    .line 181
    const/high16 v0, 0x10a0000

    const v1, 0x10a0001

    invoke-virtual {p0, v0, v1}, Lcom/portal/viewer/SplashActivity;->overridePendingTransition(II)V

    .line 184
    return-void
.end method

.method synthetic lambda$onCreate$0$com-portal-viewer-SplashActivity()V
    .locals 1

    .line 85
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/portal/viewer/SplashActivity;->animationFinished:Z

    .line 86
    invoke-direct {p0}, Lcom/portal/viewer/SplashActivity;->finishIfReady()V

    .line 87
    return-void
.end method

.method synthetic lambda$showInvalidUpdate$0$com-portal-viewer-SplashActivity(Landroid/content/DialogInterface;I)V
    .locals 0
    .param p1, "d"    # Landroid/content/DialogInterface;
    .param p2, "w"    # I

    .line 236
    invoke-direct {p0}, Lcom/portal/viewer/SplashActivity;->checkUpdate()V

    return-void
.end method

.method synthetic lambda$showMandatoryUpdate$0$com-portal-viewer-SplashActivity(Landroid/content/DialogInterface;I)V
    .locals 0
    .param p1, "d"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .line 202
    invoke-direct {p0}, Lcom/portal/viewer/SplashActivity;->openUpdate()V

    return-void
.end method

.method synthetic lambda$showMandatoryUpdate$1$com-portal-viewer-SplashActivity(Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V
    .locals 2
    .param p1, "dialog"    # Landroid/app/AlertDialog;
    .param p2, "d"    # Landroid/content/DialogInterface;

    .line 208
    const/4 v0, -0x2

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Lcom/portal/viewer/SplashActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/portal/viewer/SplashActivity$$ExternalSyntheticLambda3;-><init>(Lcom/portal/viewer/SplashActivity;)V

    .line 209
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 208
    return-void
.end method

.method synthetic lambda$showMandatoryUpdate$2$com-portal-viewer-SplashActivity(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 210
    iget-boolean v0, p0, Lcom/portal/viewer/SplashActivity;->checking:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/portal/viewer/SplashActivity;->checkUpdate()V

    .line 211
    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6
    .param p1, "state"    # Landroid/os/Bundle;

    .line 48
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 49
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/portal/viewer/SplashActivity;->startedAt:J

    .line 51
    invoke-virtual {p0}, Lcom/portal/viewer/SplashActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 52
    .local v0, "window":Landroid/view/Window;
    const/16 v1, 0x400

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 53
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 54
    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 55
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 56
    const/16 v2, 0x80

    invoke-virtual {v0, v2}, Landroid/view/Window;->addFlags(I)V

    .line 58
    const v2, 0x106000d

    invoke-virtual {v0, v2}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 59
    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Landroid/view/Window;->clearFlags(I)V

    .line 60
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 61
    .local v2, "root":Landroid/widget/FrameLayout;
    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 63
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/portal/viewer/SplashActivity;->logo:Landroid/widget/ImageView;

    .line 64
    iget-object v1, p0, Lcom/portal/viewer/SplashActivity;->logo:Landroid/widget/ImageView;

    sget v3, Lcom/portal/viewer/R$drawable;->isa_tv_hd_logo:I

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 65
    iget-object v1, p0, Lcom/portal/viewer/SplashActivity;->logo:Landroid/widget/ImageView;

    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 66
    iget-object v1, p0, Lcom/portal/viewer/SplashActivity;->logo:Landroid/widget/ImageView;

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 67
    iget-object v1, p0, Lcom/portal/viewer/SplashActivity;->logo:Landroid/widget/ImageView;

    const/high16 v3, 0x41900000    # 18.0f

    invoke-direct {p0, v3}, Lcom/portal/viewer/SplashActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setTranslationX(F)V

    .line 69
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 70
    const/high16 v3, 0x43960000    # 300.0f

    invoke-direct {p0, v3}, Lcom/portal/viewer/SplashActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x43520000    # 210.0f

    invoke-direct {p0, v4}, Lcom/portal/viewer/SplashActivity;->dp(F)I

    move-result v4

    const/16 v5, 0x11

    invoke-direct {v1, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 71
    .local v1, "lp":Landroid/widget/FrameLayout$LayoutParams;
    iget-object v3, p0, Lcom/portal/viewer/SplashActivity;->logo:Landroid/widget/ImageView;

    invoke-virtual {v2, v3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 72
    invoke-virtual {p0, v2}, Lcom/portal/viewer/SplashActivity;->setContentView(Landroid/view/View;)V

    .line 75
    iget-object v3, p0, Lcom/portal/viewer/SplashActivity;->logo:Landroid/widget/ImageView;

    const v4, 0x3ee66666    # 0.45f

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setScaleX(F)V

    .line 76
    iget-object v3, p0, Lcom/portal/viewer/SplashActivity;->logo:Landroid/widget/ImageView;

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setScaleY(F)V

    .line 77
    iget-object v3, p0, Lcom/portal/viewer/SplashActivity;->logo:Landroid/widget/ImageView;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 78
    iget-object v3, p0, Lcom/portal/viewer/SplashActivity;->logo:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    .line 79
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    .line 80
    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    .line 81
    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    .line 82
    const-wide/16 v4, 0xfa0

    invoke-virtual {v3, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    new-instance v4, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v4}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    .line 83
    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    new-instance v4, Lcom/portal/viewer/SplashActivity$$ExternalSyntheticLambda6;

    invoke-direct {v4, p0}, Lcom/portal/viewer/SplashActivity$$ExternalSyntheticLambda6;-><init>(Lcom/portal/viewer/SplashActivity;)V

    .line 84
    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    .line 88
    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 90
    invoke-direct {p0}, Lcom/portal/viewer/SplashActivity;->checkUpdate()V

    .line 91
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 250
    iget-object v0, p0, Lcom/portal/viewer/SplashActivity;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 251
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 252
    return-void
.end method

.method protected onResume()V
    .locals 4

    .line 242
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 243
    iget-boolean v0, p0, Lcom/portal/viewer/SplashActivity;->waitingForUpdate:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/portal/viewer/SplashActivity;->checking:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/portal/viewer/SplashActivity;->navigating:Z

    if-nez v0, :cond_0

    .line 244
    iget-object v0, p0, Lcom/portal/viewer/SplashActivity;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/portal/viewer/SplashActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/portal/viewer/SplashActivity$$ExternalSyntheticLambda9;-><init>(Lcom/portal/viewer/SplashActivity;)V

    const-wide/16 v2, 0x2bc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 246
    :cond_0
    return-void
.end method
