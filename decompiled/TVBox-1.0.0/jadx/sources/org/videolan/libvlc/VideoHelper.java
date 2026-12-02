package org.videolan.libvlc;

import android.app.Activity;
import android.os.Handler;
import android.util.Log;
import android.view.SurfaceView;
import android.view.TextureView;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewStub;
import android.widget.FrameLayout;
import org.videolan.R;
import org.videolan.libvlc.MediaPlayer;
import org.videolan.libvlc.interfaces.IMedia;
import org.videolan.libvlc.interfaces.IVLCVout;
import org.videolan.libvlc.util.AndroidUtil;
import org.videolan.libvlc.util.DisplayManager;
import org.videolan.libvlc.util.VLCVideoLayout;

/* JADX INFO: loaded from: classes.dex */
class VideoHelper implements IVLCVout.OnNewVideoLayoutListener {
    private static final String TAG = "LibVLC/VideoHelper";
    private DisplayManager mDisplayManager;
    private MediaPlayer mMediaPlayer;
    private FrameLayout mVideoSurfaceFrame;
    private MediaPlayer.ScaleType mCurrentScaleType = MediaPlayer.ScaleType.SURFACE_BEST_FIT;
    private int mVideoHeight = 0;
    private int mVideoWidth = 0;
    private int mVideoVisibleHeight = 0;
    private int mVideoVisibleWidth = 0;
    private int mVideoSarNum = 0;
    private int mVideoSarDen = 0;
    private SurfaceView mVideoSurface = null;
    private SurfaceView mSubtitlesSurface = null;
    private TextureView mVideoTexture = null;
    private final Handler mHandler = new Handler();
    private View.OnLayoutChangeListener mOnLayoutChangeListener = null;

    VideoHelper(MediaPlayer player, VLCVideoLayout surfaceFrame, DisplayManager dm, boolean subtitles, boolean textureView) {
        init(player, surfaceFrame, dm, subtitles, !textureView);
    }

    private void init(MediaPlayer player, VLCVideoLayout surfaceFrame, DisplayManager dm, boolean subtitles, boolean useSurfaceView) {
        this.mMediaPlayer = player;
        this.mDisplayManager = dm;
        boolean isPrimary = this.mDisplayManager == null || this.mDisplayManager.isPrimary();
        if (isPrimary) {
            this.mVideoSurfaceFrame = (FrameLayout) surfaceFrame.findViewById(R.id.player_surface_frame);
            FrameLayout frameLayout = this.mVideoSurfaceFrame;
            if (useSurfaceView) {
                ViewStub stub = (ViewStub) frameLayout.findViewById(R.id.surface_stub);
                this.mVideoSurface = (SurfaceView) (stub != null ? stub.inflate() : this.mVideoSurfaceFrame.findViewById(R.id.surface_video));
                if (subtitles) {
                    ViewStub stub2 = (ViewStub) this.mVideoSurfaceFrame.findViewById(R.id.subtitles_surface_stub);
                    this.mSubtitlesSurface = (SurfaceView) (stub2 != null ? stub2.inflate() : this.mVideoSurfaceFrame.findViewById(R.id.surface_subtitles));
                    this.mSubtitlesSurface.setZOrderMediaOverlay(true);
                    this.mSubtitlesSurface.getHolder().setFormat(-3);
                    return;
                }
                return;
            }
            ViewStub stub3 = (ViewStub) frameLayout.findViewById(R.id.texture_stub);
            this.mVideoTexture = (TextureView) (stub3 != null ? stub3.inflate() : this.mVideoSurfaceFrame.findViewById(R.id.texture_video));
            return;
        }
        if (this.mDisplayManager.getPresentation() != null) {
            this.mVideoSurfaceFrame = this.mDisplayManager.getPresentation().getSurfaceFrame();
            this.mVideoSurface = this.mDisplayManager.getPresentation().getSurfaceView();
            this.mSubtitlesSurface = this.mDisplayManager.getPresentation().getSubtitlesSurfaceView();
        }
    }

    void release() {
        if (this.mMediaPlayer.getVLCVout().areViewsAttached()) {
            detachViews();
        }
        this.mMediaPlayer = null;
        this.mVideoSurfaceFrame = null;
        this.mHandler.removeCallbacks(null);
        this.mVideoSurface = null;
        this.mSubtitlesSurface = null;
        this.mVideoTexture = null;
    }

    void attachViews() {
        if (this.mVideoSurface == null && this.mVideoTexture == null) {
            return;
        }
        IVLCVout vlcVout = this.mMediaPlayer.getVLCVout();
        if (this.mVideoSurface != null) {
            vlcVout.setVideoView(this.mVideoSurface);
            if (this.mSubtitlesSurface != null) {
                vlcVout.setSubtitlesView(this.mSubtitlesSurface);
            }
        } else if (this.mVideoTexture != null) {
            vlcVout.setVideoView(this.mVideoTexture);
        } else {
            return;
        }
        vlcVout.attachViews(this);
        if (this.mOnLayoutChangeListener == null) {
            this.mOnLayoutChangeListener = new View.OnLayoutChangeListener() { // from class: org.videolan.libvlc.VideoHelper.1
                private final Runnable runnable = new Runnable() { // from class: org.videolan.libvlc.VideoHelper.1.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (VideoHelper.this.mVideoSurfaceFrame == null || VideoHelper.this.mOnLayoutChangeListener == null) {
                            return;
                        }
                        VideoHelper.this.updateVideoSurfaces();
                    }
                };

                @Override // android.view.View.OnLayoutChangeListener
                public void onLayoutChange(View v, int left, int top, int right, int bottom, int oldLeft, int oldTop, int oldRight, int oldBottom) {
                    if (left != oldLeft || top != oldTop || right != oldRight || bottom != oldBottom) {
                        VideoHelper.this.mHandler.removeCallbacks(this.runnable);
                        VideoHelper.this.mHandler.post(this.runnable);
                    }
                }
            };
        }
        this.mVideoSurfaceFrame.addOnLayoutChangeListener(this.mOnLayoutChangeListener);
        this.mMediaPlayer.setVideoTrackEnabled(true);
    }

    void detachViews() {
        if (this.mOnLayoutChangeListener != null && this.mVideoSurfaceFrame != null) {
            this.mVideoSurfaceFrame.removeOnLayoutChangeListener(this.mOnLayoutChangeListener);
            this.mOnLayoutChangeListener = null;
        }
        this.mMediaPlayer.setVideoTrackEnabled(false);
        this.mMediaPlayer.getVLCVout().detachViews();
    }

    private void changeMediaPlayerLayout(int displayW, int displayH) {
        float scale;
        if (this.mMediaPlayer.isReleased()) {
        }
        switch (this.mCurrentScaleType) {
            case SURFACE_BEST_FIT:
                this.mMediaPlayer.setAspectRatio(null);
                this.mMediaPlayer.setScale(0.0f);
                break;
            case SURFACE_FIT_SCREEN:
            case SURFACE_FILL:
                IMedia.VideoTrack vtrack = this.mMediaPlayer.getCurrentVideoTrack();
                if (vtrack != null) {
                    boolean videoSwapped = vtrack.orientation == 5 || vtrack.orientation == 6;
                    if (this.mCurrentScaleType == MediaPlayer.ScaleType.SURFACE_FIT_SCREEN) {
                        int videoW = vtrack.width;
                        int videoH = vtrack.height;
                        if (videoSwapped) {
                            videoW = videoH;
                            videoH = videoW;
                        }
                        int swap = vtrack.sarNum;
                        if (swap != vtrack.sarDen) {
                            videoW = (vtrack.sarNum * videoW) / vtrack.sarDen;
                        }
                        float ar = videoW / videoH;
                        float dar = displayW / displayH;
                        if (dar >= ar) {
                            scale = displayW / videoW;
                        } else {
                            float scale2 = displayH;
                            scale = scale2 / videoH;
                        }
                        this.mMediaPlayer.setScale(scale);
                        this.mMediaPlayer.setAspectRatio(null);
                    } else {
                        this.mMediaPlayer.setScale(0.0f);
                        this.mMediaPlayer.setAspectRatio(!videoSwapped ? "" + displayW + ":" + displayH : "" + displayH + ":" + displayW);
                    }
                    break;
                }
                break;
            case SURFACE_16_9:
                this.mMediaPlayer.setAspectRatio("16:9");
                this.mMediaPlayer.setScale(0.0f);
                break;
            case SURFACE_16_10:
                this.mMediaPlayer.setAspectRatio("16:10");
                this.mMediaPlayer.setScale(0.0f);
                break;
            case SURFACE_2_1:
                this.mMediaPlayer.setAspectRatio("2:1");
                this.mMediaPlayer.setScale(0.0f);
                break;
            case SURFACE_221_1:
                this.mMediaPlayer.setAspectRatio("2.21:1");
                this.mMediaPlayer.setScale(0.0f);
                break;
            case SURFACE_235_1:
                this.mMediaPlayer.setAspectRatio("2.35:1");
                this.mMediaPlayer.setScale(0.0f);
                break;
            case SURFACE_239_1:
                this.mMediaPlayer.setAspectRatio("2.39:1");
                this.mMediaPlayer.setScale(0.0f);
                break;
            case SURFACE_5_4:
                this.mMediaPlayer.setAspectRatio("5:4");
                this.mMediaPlayer.setScale(0.0f);
                break;
            case SURFACE_4_3:
                this.mMediaPlayer.setAspectRatio("4:3");
                this.mMediaPlayer.setScale(0.0f);
                break;
            case SURFACE_ORIGINAL:
                this.mMediaPlayer.setAspectRatio(null);
                this.mMediaPlayer.setScale(1.0f);
                break;
        }
    }

    void updateVideoSurfaces() {
        Activity activity;
        int sw;
        int sh;
        double vw;
        double ar;
        double ar2;
        if (this.mMediaPlayer == null || this.mMediaPlayer.isReleased() || !this.mMediaPlayer.getVLCVout().areViewsAttached()) {
            return;
        }
        boolean isPortrait = false;
        boolean isPrimary = this.mDisplayManager == null || this.mDisplayManager.isPrimary();
        if (isPrimary) {
            activity = AndroidUtil.resolveActivity(this.mVideoSurfaceFrame.getContext());
        } else {
            activity = null;
        }
        if (activity != null) {
            sw = this.mVideoSurfaceFrame.getWidth();
            sh = this.mVideoSurfaceFrame.getHeight();
        } else if (this.mDisplayManager != null && this.mDisplayManager.getPresentation() != null && this.mDisplayManager.getPresentation().getWindow() != null) {
            sw = this.mDisplayManager.getPresentation().getWindow().getDecorView().getWidth();
            sh = this.mDisplayManager.getPresentation().getWindow().getDecorView().getHeight();
        } else {
            return;
        }
        if (sw * sh == 0) {
            Log.e(TAG, "Invalid surface size");
            return;
        }
        this.mMediaPlayer.getVLCVout().setWindowSize(sw, sh);
        View videoView = this.mVideoSurface;
        if (videoView == null) {
            videoView = this.mVideoTexture;
        }
        ViewGroup.LayoutParams lp = videoView.getLayoutParams();
        if (this.mVideoWidth * this.mVideoHeight == 0 || (AndroidUtil.isNougatOrLater && activity != null && activity.isInPictureInPictureMode())) {
            lp.width = -1;
            lp.height = -1;
            videoView.setLayoutParams(lp);
            if (this.mSubtitlesSurface != null) {
                this.mSubtitlesSurface.setLayoutParams(lp);
            }
            ViewGroup.LayoutParams lp2 = this.mVideoSurfaceFrame.getLayoutParams();
            lp2.width = -1;
            lp2.height = -1;
            this.mVideoSurfaceFrame.setLayoutParams(lp2);
            if (this.mVideoWidth * this.mVideoHeight == 0) {
                changeMediaPlayerLayout(sw, sh);
                return;
            }
            return;
        }
        if (lp.width == lp.height && lp.width == -1) {
            this.mMediaPlayer.setAspectRatio(null);
            this.mMediaPlayer.setScale(0.0f);
        }
        double dw = sw;
        double dh = sh;
        boolean consideredPortrait = this.mVideoSurfaceFrame.getResources().getConfiguration().orientation == 1;
        if (this.mMediaPlayer.useOrientationFromBounds().booleanValue()) {
            consideredPortrait = sh > sw;
        }
        if (isPrimary && consideredPortrait) {
            isPortrait = true;
        }
        if ((sw > sh && isPortrait) || (sw < sh && !isPortrait)) {
            dw = sh;
            dh = sw;
        }
        int i = this.mVideoSarDen;
        int i2 = this.mVideoSarNum;
        int i3 = this.mVideoVisibleWidth;
        if (i != i2) {
            vw = (((double) i3) * ((double) this.mVideoSarNum)) / ((double) this.mVideoSarDen);
            ar = vw / ((double) this.mVideoVisibleHeight);
        } else {
            vw = i3;
            ar = ((double) this.mVideoVisibleWidth) / ((double) this.mVideoVisibleHeight);
        }
        double dar = dw / dh;
        double ar3 = ar;
        switch (this.mCurrentScaleType) {
            case SURFACE_BEST_FIT:
                if (dar < ar3) {
                    dh = dw / ar3;
                    ar2 = ar3;
                } else {
                    dw = dh * ar3;
                    ar2 = ar3;
                }
                break;
            case SURFACE_FIT_SCREEN:
                if (dar >= ar3) {
                    dh = dw / ar3;
                    ar2 = ar3;
                } else {
                    dw = dh * ar3;
                    ar2 = ar3;
                }
                break;
            case SURFACE_FILL:
                ar2 = ar3;
                break;
            case SURFACE_ORIGINAL:
                dh = this.mVideoVisibleHeight;
                dw = vw;
                ar2 = ar3;
                break;
            default:
                ar2 = this.mCurrentScaleType.getRatio().floatValue();
                if (dar < ar2) {
                    dh = dw / ar2;
                } else {
                    dw = dh * ar2;
                }
                break;
        }
        double ar4 = this.mVideoWidth;
        lp.width = (int) Math.ceil((ar4 * dw) / ((double) this.mVideoVisibleWidth));
        lp.height = (int) Math.ceil((((double) this.mVideoHeight) * dh) / ((double) this.mVideoVisibleHeight));
        videoView.setLayoutParams(lp);
        if (this.mSubtitlesSurface != null) {
            this.mSubtitlesSurface.setLayoutParams(lp);
        }
        videoView.invalidate();
        if (this.mSubtitlesSurface != null) {
            this.mSubtitlesSurface.invalidate();
        }
    }

    @Override // org.videolan.libvlc.interfaces.IVLCVout.OnNewVideoLayoutListener
    public void onNewVideoLayout(IVLCVout vlcVout, int width, int height, int visibleWidth, int visibleHeight, int sarNum, int sarDen) {
        this.mVideoWidth = width;
        this.mVideoHeight = height;
        this.mVideoVisibleWidth = visibleWidth;
        this.mVideoVisibleHeight = visibleHeight;
        this.mVideoSarNum = sarNum;
        this.mVideoSarDen = sarDen;
        updateVideoSurfaces();
    }

    void setVideoScale(MediaPlayer.ScaleType type) {
        this.mCurrentScaleType = type;
        updateVideoSurfaces();
    }

    MediaPlayer.ScaleType getVideoScale() {
        return this.mCurrentScaleType;
    }
}
