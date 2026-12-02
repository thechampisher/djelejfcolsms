package androidx.core.content;

/* JADX INFO: loaded from: classes.dex */
public final class ContentResolverCompat {
    private ContentResolverCompat() {
    }

    /* JADX WARN: Removed duplicated region for block: B:18:0x002f  */
    /* JADX WARN: Removed duplicated region for block: B:20:0x0035  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static android.database.Cursor query(android.content.ContentResolver r9, android.net.Uri r10, java.lang.String[] r11, java.lang.String r12, java.lang.String[] r13, java.lang.String r14, androidx.core.os.CancellationSignal r15) throws java.lang.Exception {
        /*
            if (r15 == 0) goto L10
            java.lang.Object r0 = r15.getCancellationSignalObject()     // Catch: java.lang.Exception -> L8
            goto L11
        L8:
            r0 = move-exception
            r2 = r9
            r3 = r10
            r4 = r11
            r5 = r12
            r6 = r13
            r7 = r14
            goto L2b
        L10:
            r0 = 0
        L11:
            android.os.CancellationSignal r0 = (android.os.CancellationSignal) r0     // Catch: java.lang.Exception -> L24
            r1 = r0
            android.os.CancellationSignal r1 = (android.os.CancellationSignal) r1     // Catch: java.lang.Exception -> L24
            r8 = r0
            r2 = r9
            r3 = r10
            r4 = r11
            r5 = r12
            r6 = r13
            r7 = r14
            android.database.Cursor r9 = r2.query(r3, r4, r5, r6, r7, r8)     // Catch: java.lang.Exception -> L22
            return r9
        L22:
            r0 = move-exception
            goto L2b
        L24:
            r0 = move-exception
            r2 = r9
            r3 = r10
            r4 = r11
            r5 = r12
            r6 = r13
            r7 = r14
        L2b:
            boolean r9 = r0 instanceof android.os.OperationCanceledException
            if (r9 == 0) goto L35
            androidx.core.os.OperationCanceledException r9 = new androidx.core.os.OperationCanceledException
            r9.<init>()
            throw r9
        L35:
            throw r0
        */
        throw new UnsupportedOperationException("Method not decompiled: androidx.core.content.ContentResolverCompat.query(android.content.ContentResolver, android.net.Uri, java.lang.String[], java.lang.String, java.lang.String[], java.lang.String, androidx.core.os.CancellationSignal):android.database.Cursor");
    }
}
