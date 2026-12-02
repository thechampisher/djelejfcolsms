package org.videolan.libvlc.util;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.net.Uri;
import android.os.Build;
import java.io.File;

/* JADX INFO: loaded from: classes.dex */
public class AndroidUtil {
    public static final boolean isJellyBeanMR2OrLater;
    public static final boolean isKitKatOrLater;
    public static final boolean isLolliPopOrLater;
    public static final boolean isMarshMallowOrLater;
    public static final boolean isNougatMR1OrLater;
    public static final boolean isNougatOrLater;
    public static final boolean isOOrLater;
    public static final boolean isPOrLater;
    public static final boolean isROrLater;

    static {
        isROrLater = Build.VERSION.SDK_INT >= 30;
        isPOrLater = Build.VERSION.SDK_INT >= 28;
        isOOrLater = isPOrLater || Build.VERSION.SDK_INT >= 26;
        isNougatMR1OrLater = isOOrLater || Build.VERSION.SDK_INT >= 25;
        isNougatOrLater = isNougatMR1OrLater || Build.VERSION.SDK_INT >= 24;
        boolean z = isNougatOrLater;
        isMarshMallowOrLater = true;
        boolean z2 = isMarshMallowOrLater;
        isLolliPopOrLater = true;
        boolean z3 = isLolliPopOrLater;
        isKitKatOrLater = true;
        boolean z4 = isKitKatOrLater;
        isJellyBeanMR2OrLater = true;
    }

    public static File UriToFile(Uri uri) {
        return new File(uri.getPath().replaceFirst("file://", ""));
    }

    public static Uri PathToUri(String path) {
        return Uri.fromFile(new File(path));
    }

    public static Uri LocationToUri(String location) {
        Uri uri = Uri.parse(location);
        if (uri.getScheme() == null) {
            throw new IllegalArgumentException("location has no scheme");
        }
        return uri;
    }

    public static Uri FileToUri(File file) {
        return Uri.fromFile(file);
    }

    public static Activity resolveActivity(Context context) {
        if (context instanceof Activity) {
            return (Activity) context;
        }
        if (context instanceof ContextWrapper) {
            return resolveActivity(((ContextWrapper) context).getBaseContext());
        }
        return null;
    }
}
