package org.videolan.libvlc.util;

import android.net.Uri;
import java.util.ArrayList;
import org.videolan.libvlc.LibVLC;
import org.videolan.libvlc.Media;
import org.videolan.libvlc.MediaPlayer;
import org.videolan.libvlc.interfaces.ILibVLC;
import org.videolan.libvlc.interfaces.IMedia;

/* JADX INFO: loaded from: classes.dex */
public class Dumper {
    private final ILibVLC mILibVLC;
    private final Listener mListener;
    private final MediaPlayer mMediaPlayer;

    public interface Listener {
        void onFinish(boolean z);

        void onProgress(float f);
    }

    public Dumper(Uri uri, String filepath, Listener listener) {
        if (uri == null || filepath == null || listener == null) {
            throw new IllegalArgumentException("arguments shouldn't be null");
        }
        this.mListener = listener;
        ArrayList<String> options = new ArrayList<>(8);
        options.add("--demux");
        options.add("dump2,none");
        options.add("--demuxdump-file");
        options.add(filepath);
        options.add("--no-video");
        options.add("--no-audio");
        options.add("--no-spu");
        options.add("-vv");
        this.mILibVLC = new LibVLC(null, options);
        IMedia media = new Media(this.mILibVLC, uri);
        this.mMediaPlayer = new MediaPlayer(media);
        this.mMediaPlayer.setEventListener(new MediaPlayer.EventListener() { // from class: org.videolan.libvlc.util.Dumper.1
            @Override // org.videolan.libvlc.interfaces.AbstractVLCEvent.Listener
            public void onEvent(MediaPlayer.Event event) {
                switch (event.type) {
                    case MediaPlayer.Event.Buffering /* 259 */:
                        Dumper.this.mListener.onProgress(event.getBuffering());
                        break;
                    case MediaPlayer.Event.EndReached /* 265 */:
                    case MediaPlayer.Event.EncounteredError /* 266 */:
                        Dumper.this.mListener.onFinish(event.type == 265);
                        Dumper.this.cancel();
                        break;
                }
            }
        });
        media.release();
    }

    public void start() {
        this.mMediaPlayer.play();
    }

    public void cancel() {
        this.mMediaPlayer.stop();
        this.mMediaPlayer.release();
        this.mILibVLC.release();
    }
}
