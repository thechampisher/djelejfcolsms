package org.videolan.libvlc;

import android.os.Handler;
import android.os.Looper;
import org.videolan.libvlc.interfaces.ILibVLC;

/* JADX INFO: loaded from: classes.dex */
public abstract class Dialog {
    public static final int TYPE_ERROR = 0;
    public static final int TYPE_LOGIN = 1;
    public static final int TYPE_PROGRESS = 3;
    public static final int TYPE_QUESTION = 2;
    private Object mContext;
    protected String mText;
    private final String mTitle;
    protected final int mType;
    private static Handler sHandler = null;
    private static Callbacks sCallbacks = null;

    public interface Callbacks {
        void onCanceled(Dialog dialog);

        void onDisplay(ErrorMessage errorMessage);

        void onDisplay(LoginDialog loginDialog);

        void onDisplay(ProgressDialog progressDialog);

        void onDisplay(QuestionDialog questionDialog);

        void onProgressUpdate(ProgressDialog progressDialog);
    }

    private static native void nativeSetCallbacks(ILibVLC iLibVLC, boolean z);

    protected Dialog(int type, String title, String text) {
        this.mType = type;
        this.mTitle = title;
        this.mText = text;
    }

    public int getType() {
        return this.mType;
    }

    public String getTitle() {
        return this.mTitle;
    }

    public String getText() {
        return this.mText;
    }

    public void setContext(Object context) {
        this.mContext = context;
    }

    public Object getContext() {
        return this.mContext;
    }

    public void dismiss() {
    }

    public static void setCallbacks(ILibVLC ILibVLC, Callbacks callbacks) {
        if (callbacks != null && sHandler == null) {
            sHandler = new Handler(Looper.getMainLooper());
        }
        sCallbacks = callbacks;
        nativeSetCallbacks(ILibVLC, callbacks != null);
    }

    public static class ErrorMessage extends Dialog {
        private ErrorMessage(String title, String text) {
            super(0, title, text);
        }
    }

    protected static abstract class IdDialog extends Dialog {
        protected long mId;

        private native void nativeDismiss(long j);

        protected IdDialog(long id, int type, String title, String text) {
            super(type, title, text);
            this.mId = id;
        }

        @Override // org.videolan.libvlc.Dialog
        public void dismiss() {
            if (this.mId != 0) {
                nativeDismiss(this.mId);
                this.mId = 0L;
            }
        }
    }

    public static class LoginDialog extends IdDialog {
        private final boolean mAskStore;
        private final String mDefaultUsername;

        private native void nativePostLogin(long j, String str, String str2, boolean z);

        @Override // org.videolan.libvlc.Dialog.IdDialog, org.videolan.libvlc.Dialog
        public /* bridge */ /* synthetic */ void dismiss() {
            super.dismiss();
        }

        private LoginDialog(long id, String title, String text, String defaultUsername, boolean askStore) {
            super(id, 1, title, text);
            this.mDefaultUsername = defaultUsername;
            this.mAskStore = askStore;
        }

        public String getDefaultUsername() {
            return this.mDefaultUsername;
        }

        public boolean asksStore() {
            return this.mAskStore;
        }

        public void postLogin(String username, String password, boolean store) {
            if (this.mId != 0) {
                nativePostLogin(this.mId, username, password, store);
                this.mId = 0L;
            }
        }
    }

    public static class QuestionDialog extends IdDialog {
        public static final int TYPE_ERROR = 2;
        public static final int TYPE_NORMAL = 0;
        public static final int TYPE_WARNING = 1;
        private final String mAction1Text;
        private final String mAction2Text;
        private final String mCancelText;
        private final int mQuestionType;

        private native void nativePostAction(long j, int i);

        @Override // org.videolan.libvlc.Dialog.IdDialog, org.videolan.libvlc.Dialog
        public /* bridge */ /* synthetic */ void dismiss() {
            super.dismiss();
        }

        private QuestionDialog(long id, String title, String text, int type, String cancelText, String action1Text, String action2Text) {
            super(id, 2, title, text);
            this.mQuestionType = type;
            this.mCancelText = cancelText;
            this.mAction1Text = action1Text;
            this.mAction2Text = action2Text;
        }

        public int getQuestionType() {
            return this.mQuestionType;
        }

        public String getCancelText() {
            return this.mCancelText;
        }

        public String getAction1Text() {
            return this.mAction1Text;
        }

        public String getAction2Text() {
            return this.mAction2Text;
        }

        public void postAction(int action) {
            if (this.mId != 0) {
                nativePostAction(this.mId, action);
                this.mId = 0L;
            }
        }
    }

    public static class ProgressDialog extends IdDialog {
        private final String mCancelText;
        private final boolean mIndeterminate;
        private float mPosition;

        @Override // org.videolan.libvlc.Dialog.IdDialog, org.videolan.libvlc.Dialog
        public /* bridge */ /* synthetic */ void dismiss() {
            super.dismiss();
        }

        private ProgressDialog(long id, String title, String text, boolean indeterminate, float position, String cancelText) {
            super(id, 3, title, text);
            this.mIndeterminate = indeterminate;
            this.mPosition = position;
            this.mCancelText = cancelText;
        }

        public boolean isIndeterminate() {
            return this.mIndeterminate;
        }

        public boolean isCancelable() {
            return this.mCancelText != null;
        }

        public float getPosition() {
            return this.mPosition;
        }

        public String getCancelText() {
            return this.mCancelText;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void update(float position, String text) {
            this.mPosition = position;
            this.mText = text;
        }
    }

    private static void displayErrorFromNative(String title, String text) {
        final ErrorMessage dialog = new ErrorMessage(title, text);
        sHandler.post(new Runnable() { // from class: org.videolan.libvlc.Dialog.1
            @Override // java.lang.Runnable
            public void run() {
                if (Dialog.sCallbacks != null) {
                    Dialog.sCallbacks.onDisplay(dialog);
                }
            }
        });
    }

    private static Dialog displayLoginFromNative(long id, String title, String text, String defaultUsername, boolean askStore) {
        final LoginDialog dialog = new LoginDialog(id, title, text, defaultUsername, askStore);
        sHandler.post(new Runnable() { // from class: org.videolan.libvlc.Dialog.2
            @Override // java.lang.Runnable
            public void run() {
                if (Dialog.sCallbacks != null) {
                    Dialog.sCallbacks.onDisplay(dialog);
                }
            }
        });
        return dialog;
    }

    private static Dialog displayQuestionFromNative(long id, String title, String text, int type, String cancelText, String action1Text, String action2Text) {
        final QuestionDialog dialog = new QuestionDialog(id, title, text, type, cancelText, action1Text, action2Text);
        sHandler.post(new Runnable() { // from class: org.videolan.libvlc.Dialog.3
            @Override // java.lang.Runnable
            public void run() {
                if (Dialog.sCallbacks != null) {
                    Dialog.sCallbacks.onDisplay(dialog);
                }
            }
        });
        return dialog;
    }

    private static Dialog displayProgressFromNative(long id, String title, String text, boolean indeterminate, float position, String cancelText) {
        final ProgressDialog dialog = new ProgressDialog(id, title, text, indeterminate, position, cancelText);
        sHandler.post(new Runnable() { // from class: org.videolan.libvlc.Dialog.4
            @Override // java.lang.Runnable
            public void run() {
                if (Dialog.sCallbacks != null) {
                    Dialog.sCallbacks.onDisplay(dialog);
                }
            }
        });
        return dialog;
    }

    private static void cancelFromNative(Dialog dialog) {
        sHandler.post(new Runnable() { // from class: org.videolan.libvlc.Dialog.5
            @Override // java.lang.Runnable
            public void run() {
                if (Dialog.this instanceof IdDialog) {
                    ((IdDialog) Dialog.this).dismiss();
                }
                if (Dialog.sCallbacks != null && Dialog.this != null) {
                    Dialog.sCallbacks.onCanceled(Dialog.this);
                }
            }
        });
    }

    private static void updateProgressFromNative(Dialog dialog, final float position, final String text) {
        sHandler.post(new Runnable() { // from class: org.videolan.libvlc.Dialog.6
            @Override // java.lang.Runnable
            public void run() {
                if (Dialog.this.getType() != 3) {
                    throw new IllegalArgumentException("dialog is not a progress dialog");
                }
                ProgressDialog progressDialog = (ProgressDialog) Dialog.this;
                progressDialog.update(position, text);
                if (Dialog.sCallbacks != null) {
                    Dialog.sCallbacks.onProgressUpdate(progressDialog);
                }
            }
        });
    }
}
