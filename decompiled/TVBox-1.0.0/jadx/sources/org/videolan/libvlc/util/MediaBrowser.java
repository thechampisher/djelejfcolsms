package org.videolan.libvlc.util;

import android.net.Uri;
import android.os.Handler;
import android.util.Log;
import java.util.ArrayList;
import org.videolan.libvlc.FactoryManager;
import org.videolan.libvlc.MediaDiscoverer;
import org.videolan.libvlc.MediaList;
import org.videolan.libvlc.interfaces.ILibVLC;
import org.videolan.libvlc.interfaces.IMedia;
import org.videolan.libvlc.interfaces.IMediaFactory;
import org.videolan.libvlc.interfaces.IMediaList;

/* JADX INFO: loaded from: classes.dex */
public class MediaBrowser {
    private static final String IGNORE_LIST_OPTION = ":ignore-filetypes=";
    private static final String TAG = "MediaBrowser";
    private boolean mAlive;
    private IMediaList mBrowserMediaList;
    private final IMediaList.EventListener mBrowserMediaListEventListener;
    private final ArrayList<IMedia> mDiscovererMediaArray;
    private final IMediaList.EventListener mDiscovererMediaListEventListener;
    private EventListener mEventListener;
    private IMediaFactory mFactory;
    private Handler mHandler;
    private final ILibVLC mILibVlc;
    private String mIgnoreList;
    private IMedia mMedia;
    private final ArrayList<MediaDiscoverer> mMediaDiscoverers;

    public interface EventListener {
        void onBrowseEnd();

        void onMediaAdded(int i, IMedia iMedia);

        void onMediaRemoved(int i, IMedia iMedia);
    }

    public static class Flag {
        public static final int Interact = 1;
        public static final int NoSlavesAutodetect = 2;
        public static final int ShowHiddenFiles = 4;
    }

    public MediaBrowser(ILibVLC libvlc, EventListener listener) {
        this.mMediaDiscoverers = new ArrayList<>();
        this.mDiscovererMediaArray = new ArrayList<>();
        this.mIgnoreList = "db,nfo,ini,jpg,jpeg,ljpg,gif,png,pgm,pgmyuv,pbm,pam,tga,bmp,pnm,xpm,xcf,pcx,tif,tiff,lbm,sfv,txt,sub,idx,srt,ssa,ass,smi,utf,utf-8,rt,aqt,txt,usf,jss,cdg,psb,mpsub,mpl2,pjs,dks,stl,vtt,ttml";
        this.mBrowserMediaListEventListener = new IMediaList.EventListener() { // from class: org.videolan.libvlc.util.MediaBrowser.1
            @Override // org.videolan.libvlc.interfaces.AbstractVLCEvent.Listener
            public void onEvent(IMediaList.Event event) {
                if (MediaBrowser.this.mEventListener == null) {
                }
                switch (event.type) {
                    case 512:
                        MediaBrowser.this.mEventListener.onMediaAdded(event.index, event.media);
                        break;
                    case IMediaList.Event.ItemDeleted /* 514 */:
                        MediaBrowser.this.mEventListener.onMediaRemoved(event.index, event.media);
                        break;
                    case IMediaList.Event.EndReached /* 516 */:
                        MediaBrowser.this.mEventListener.onBrowseEnd();
                        break;
                }
            }
        };
        this.mDiscovererMediaListEventListener = new IMediaList.EventListener() { // from class: org.videolan.libvlc.util.MediaBrowser.2
            @Override // org.videolan.libvlc.interfaces.AbstractVLCEvent.Listener
            public void onEvent(IMediaList.Event event) {
                if (MediaBrowser.this.mEventListener == null) {
                }
                switch (event.type) {
                    case 512:
                        MediaBrowser.this.mDiscovererMediaArray.add(event.media);
                        MediaBrowser.this.mEventListener.onMediaAdded(-1, event.media);
                        break;
                    case IMediaList.Event.ItemDeleted /* 514 */:
                        int index = MediaBrowser.this.mDiscovererMediaArray.indexOf(event.media);
                        if (index != -1) {
                            MediaBrowser.this.mDiscovererMediaArray.remove(index);
                        }
                        if (index != -1) {
                            MediaBrowser.this.mEventListener.onMediaRemoved(index, event.media);
                        }
                        break;
                    case IMediaList.Event.EndReached /* 516 */:
                        MediaBrowser.this.mEventListener.onBrowseEnd();
                        break;
                }
            }
        };
        this.mFactory = (IMediaFactory) FactoryManager.getFactory(IMediaFactory.factoryId);
        this.mILibVlc = libvlc;
        this.mILibVlc.retain();
        this.mEventListener = listener;
        this.mAlive = true;
    }

    public MediaBrowser(ILibVLC libvlc, EventListener listener, Handler handler) {
        this(libvlc, listener);
        this.mHandler = handler;
    }

    private void reset() {
        for (MediaDiscoverer md : this.mMediaDiscoverers) {
            md.release();
        }
        this.mMediaDiscoverers.clear();
        this.mDiscovererMediaArray.clear();
        if (this.mMedia != null) {
            this.mMedia.release();
            this.mMedia = null;
        }
        if (this.mBrowserMediaList != null) {
            this.mBrowserMediaList.release();
            this.mBrowserMediaList = null;
        }
    }

    public void release() {
        reset();
        if (!this.mAlive) {
            throw new IllegalStateException("MediaBrowser released more than one time");
        }
        this.mILibVlc.release();
        this.mAlive = false;
    }

    public void changeEventListener(EventListener eventListener) {
        reset();
        this.mEventListener = eventListener;
    }

    private void startMediaDiscoverer(String discovererName) {
        MediaDiscoverer md = new MediaDiscoverer(this.mILibVlc, discovererName);
        this.mMediaDiscoverers.add(md);
        MediaList ml = md.getMediaList();
        ml.setEventListener(this.mDiscovererMediaListEventListener, this.mHandler);
        ml.release();
        if (!md.isReleased()) {
            md.start();
        }
    }

    public void discoverNetworkShares() {
        reset();
        MediaDiscoverer.Description[] descriptions = MediaDiscoverer.list(this.mILibVlc, 1);
        if (descriptions == null) {
            return;
        }
        for (MediaDiscoverer.Description description : descriptions) {
            Log.i(TAG, "starting " + description.name + " discover (" + description.longName + ")");
            startMediaDiscoverer(description.name);
        }
    }

    public void discoverNetworkShares(String serviceName) {
        reset();
        startMediaDiscoverer(serviceName);
    }

    public void browse(String path, int flags) {
        IMedia media = this.mFactory.getFromLocalPath(this.mILibVlc, path);
        browse(media, flags);
        media.release();
    }

    public void browse(Uri uri, int flags) {
        IMedia media = this.mFactory.getFromUri(this.mILibVlc, uri);
        browse(media, flags);
        media.release();
    }

    public void browse(IMedia media, int flags) {
        media.retain();
        media.addOption(IGNORE_LIST_OPTION + this.mIgnoreList);
        if ((flags & 2) != 0) {
            media.addOption(":no-sub-autodetect-file");
        }
        if ((flags & 4) != 0) {
            media.addOption(":show-hiddenfiles");
        }
        int mediaFlags = 1;
        if ((flags & 1) != 0) {
            mediaFlags = 1 | 8;
        }
        reset();
        this.mBrowserMediaList = media.subItems();
        this.mBrowserMediaList.setEventListener(this.mBrowserMediaListEventListener, this.mHandler);
        media.parseAsync(mediaFlags, 0);
        this.mMedia = media;
    }

    public int getMediaCount() {
        return this.mBrowserMediaList != null ? this.mBrowserMediaList.getCount() : this.mDiscovererMediaArray.size();
    }

    public IMedia getMediaAt(int index) {
        if (index < 0 || index >= getMediaCount()) {
            throw new IndexOutOfBoundsException();
        }
        IMedia media = this.mBrowserMediaList != null ? this.mBrowserMediaList.getMediaAt(index) : this.mDiscovererMediaArray.get(index);
        media.retain();
        return media;
    }

    public void setIgnoreFileTypes(String list) {
        this.mIgnoreList = list;
    }
}
