(() => {
'use strict';

const $ = id => document.getElementById(id);
const video = $('video');

const state = {
  kind:'live',
  category:'',
  query:'',
  items:[],
  offset:0,
  total:0,
  hasMore:false,
  loading:false,
  selected:null,
  hls:null,
  tsPlayer:null,
  request:0,
  seriesKey:null,
  focusIndex:0,
  playRequest:0
};

const labels = {
  live:'CANLI TV',
  movie:'FİLMLER',
  series:'DİZİLER'
};

function categoryName(item) {
  return String(item.group || item.category_name || item.platform_name || 'Diğer').trim();
}

function titleOf(item) {
  return String(item.title || item.name || 'İsimsiz içerik');
}

function setCount(kind, value) {
  const id = kind === 'live' ? 'count-live' :
             kind === 'movie' ? 'count-movie' : 'count-series';
  $(id).textContent = Number(value || 0).toLocaleString('tr-TR');
}

async function api(path) {
  const response = await fetch(path, {
    credentials:'same-origin',
    cache:'no-store'
  });
  let data = {};
  try { data = await response.json(); } catch (_) {}
  if (response.status === 401 || response.status === 403) {
    throw new Error('Oturum sona erdi. Sayfadan ayrılmadan yeniden giriş yapın.');
  }
  if (!response.ok || data.ok === false)
    throw new Error(data.error || 'İçerik alınamadı.');
  return data;
}

function streamUrl(item) {
  return String(item.url || item.stream_url || '');
}


function panelIsOpen() {
  return !$('portal-panel').classList.contains('portal-panel-hidden');
}

function focusCurrentRow() {
  const selectedIndex = state.items.findIndex(item =>
    state.selected && streamUrl(item) === streamUrl(state.selected)
  );

  const rows = [...$('portal-items').querySelectorAll('.portal-row')];
  if (!rows.length) return;

  // Eski focusIndex yerine oynatılan kanalın gerçek sırasını kullan.
  let index = selectedIndex >= 0
    ? selectedIndex
    : Math.max(0, Math.min(Number(state.focusIndex) || 0, rows.length - 1));

  state.focusIndex = index;

  const applyFocus = () => {
    if (!panelIsOpen()) return;
    const currentRows = [...$('portal-items').querySelectorAll('.portal-row')];
    if (!currentRows.length) return;

    const target = currentRows[Math.min(index, currentRows.length - 1)];
    if (!target) return;

    target.focus({preventScroll:true});
    target.scrollIntoView({block:'center', behavior:'instant'});
  };

  requestAnimationFrame(() => requestAnimationFrame(applyFocus));
  setTimeout(applyFocus, 100);
}


function focusFirstPortalRow() {
  const rows = [...$('portal-items').querySelectorAll('.portal-row')];
  if (!rows.length) return;
  state.focusIndex = 0;
  rows[0].focus({preventScroll:true});
  rows[0].scrollIntoView({block:'nearest'});
}

function focusCurrentPortalTab() {
  const tab = [...document.querySelectorAll('#portal-tabs button')]
    .find(button => button.dataset.kind === state.kind);
  if (tab) tab.focus({preventScroll:true});
}

function openPortalPanel() {
  $('portal-panel').classList.remove('portal-panel-hidden');
}

function closePortalPanel() {
  $('portal-panel').classList.add('portal-panel-hidden');
}

function togglePortalPanel() {
  if (panelIsOpen()) {
    closePortalPanel();
  } else {
    openPortalPanel();
    focusCurrentRow();
  }
}

function handlePortalBack() {
  if (state.seriesKey) {
    state.seriesKey = null;
    renderItems();
    return;
  }
  togglePortalPanel();
}

window.portalHandleBack = handlePortalBack;

function handlePortalBack() {
  if (state.seriesKey) {
    state.seriesKey = null;
    renderItems();
    return;
  }
  togglePortalPanel();
}

window.portalHandleBack = handlePortalBack;

function armBackGuard() {
  history.pushState({portalGuard:true}, '', location.href);
}

history.replaceState({portalGuard:true}, '', location.href);
armBackGuard();

window.addEventListener('popstate', () => {
  if (state.seriesKey) {
    state.seriesKey = null;
    renderItems();
  } else {
    togglePortalPanel();
  }
  armBackGuard();
});

function showStreamLoader(show) {
  const loader = $('stream-loader');
  const stage = $('stage');
  if (loader) loader.classList.toggle('visible', !!show);
  if (stage) stage.classList.toggle('portal-video-ready', !show);
}


let streamStallTimer = null;
let streamStallRecoveries = 0;

function hideNoSignal() {
  const panel = $('no-signal');
  if (panel) panel.hidden = true;
  $('stage').classList.remove('portal-no-signal');
}

function showNoSignal(message = 'Yayın kaynağına ulaşılamıyor.') {
  clearTimeout(streamStallTimer);
  showStreamLoader(false);
  $('play-error').hidden = true;
  const panel = $('no-signal');
  if (panel) {
    panel.hidden = false;
  }
  $('stage').classList.add('portal-no-signal');
}

function armStreamStallTimer() {
  clearTimeout(streamStallTimer);
  streamStallTimer = setTimeout(() => {
    if (video.paused || video.readyState >= 3) return;

    if (state.hls && streamStallRecoveries < 8) {
      streamStallRecoveries++;
      try {
        state.hls.startLoad();
        armStreamStallTimer();
        return;
      } catch (_) {}
    }

    showNoSignal('Sinyal yok');
  }, 15000);
}


let channelBarTimer = null;

function updateChannelBar(item) {
  const stage = $('stage');
  if (!stage || !item) return;

  let bar = $('channel-info-bar');
  if (!bar) {
    bar = document.createElement('div');
    bar.id = 'channel-info-bar';
    bar.innerHTML =
      '<img class="channel-info-logo" alt="">' +
      '<span class="channel-info-name"></span>';
    stage.appendChild(bar);
  }

  const logo = bar.querySelector('img');
  const name = bar.querySelector('.channel-info-name');
  const image = String(item.logo || item.logo_url || '');

  logo.src = image;
  logo.hidden = !image;
  name.textContent = titleOf(item) || 'Kanal';

  bar.classList.add('visible');
  clearTimeout(channelBarTimer);
  channelBarTimer = setTimeout(() => {
    bar.classList.remove('visible');
  }, 6000);
}

function changeLiveChannel(step) {
  if (state.kind !== 'live' || !Array.isArray(state.items) ||
      !state.items.length) return;

  let index = state.items.findIndex(item =>
    state.selected && streamUrl(item) === streamUrl(state.selected)
  );

  if (index < 0) index = 0;
  const next = (index + step + state.items.length) % state.items.length;
  state.focusIndex = next;
  play(state.items[next], {keepPanel:false});
}


let nativeFallbackTimer = null;
let nativeFinalTimer = null;
let nativeSoftwareTried = false;

function fallbackNativePlayback() {
  clearTimeout(nativeFallbackTimer);
  clearTimeout(nativeFinalTimer);

  if (nativeSoftwareTried) {
    showNoSignal('Sinyal yok');
    return;
  }

  nativeSoftwareTried = true;

  if (!window.NativeVLC ||
      typeof window.NativeVLC.playSoftware !== 'function' ||
      !state.selected) {
    showNoSignal('Sinyal yok');
    return;
  }

  showStreamLoader(true);

  try {
    const absoluteUrl = new URL(streamUrl(state.selected), location.href).href;
    window.NativeVLC.playSoftware(absoluteUrl);
  } catch (_) {
    showNoSignal('Sinyal yok');
    return;
  }

  nativeFinalTimer = setTimeout(() => {
    showNoSignal('Sinyal yok');
  }, 15000);
}

function play(item, options = {}) {
  const url = streamUrl(item);
  if (!url || !(/^https?:\/\//i.test(url) || url.startsWith('/'))) return;

  if (window.NativeVLC && typeof window.NativeVLC.play === 'function') {
    const sameNative = state.selected &&
      streamUrl(state.selected) === url;

    state.selected = item;
    updateChannelBar(item);
    $('play-error').hidden = true;
    clearTimeout(streamStallTimer);
    clearTimeout(nativeFallbackTimer);
    clearTimeout(nativeFinalTimer);
    hideNoSignal();

    if (!sameNative) {
      nativeSoftwareTried = false;
      showStreamLoader(true);
      try {
        const absoluteUrl = new URL(url, location.href).href;
        window.NativeVLC.play(absoluteUrl);
        nativeFallbackTimer = setTimeout(fallbackNativePlayback, 10000);
      } catch (_) {
        fallbackNativePlayback();
      }
    }

    renderItems();
    if (!options.keepPanel) closePortalPanel();
    return;
  }

  const sameStream = state.selected &&
    streamUrl(state.selected) === url;

  state.selected = item;
  updateChannelBar(item);
  $('play-error').hidden = true;
  clearTimeout(streamStallTimer);
  streamStallRecoveries = 0;
  hideNoSignal();

  // Aynı kanala tekrar OK: oynatıcıyı yeniden kurma, yalnızca listeyi kapat.
  if (sameStream && !video.paused && video.readyState >= 2) {
    renderItems();
    if (!options.keepPanel) closePortalPanel();
    return;
  }

  const playId = ++state.playRequest;
  showStreamLoader(true);
  streamStallTimer = setTimeout(() => {
    if (playId === state.playRequest && video.readyState < 2) {
      showNoSignal('Sinyal yok');
    }
  }, 20000);

  if (state.hls) {
    try { state.hls.destroy(); } catch (_) {}
    state.hls = null;
  }
  if (state.tsPlayer) {
    try {
      state.tsPlayer.pause();
      state.tsPlayer.unload();
      state.tsPlayer.detachMediaElement();
      state.tsPlayer.destroy();
    } catch (_) {}
    state.tsPlayer = null;
  }

  video.pause();
  video.removeAttribute('src');
  video.load();

  const isHls = item.is_hls === true || /\.m3u8?(?:$|[?#])/i.test(url);
  const isDirectFile = /\.(?:mp4|m4v|mkv|webm|mov|avi|mpg|mpeg|mp3|aac|m4a|ogg|wav)(?:$|[?#])/i.test(url);
  const isTs = /\.ts(?:$|[?#])/i.test(url) || (item.is_live && !isHls && !isDirectFile);

  if (isHls && window.Hls && Hls.isSupported()) {
    const hls = new Hls({
      enableWorker:true,
      lowLatencyMode:false,
      backBufferLength:60,
      maxBufferLength:60,
      maxMaxBufferLength:120,
      liveSyncDurationCount:4,
      liveMaxLatencyDurationCount:12,
      maxLiveSyncPlaybackRate:1.5,
      manifestLoadingTimeOut:20000,
      manifestLoadingMaxRetry:10,
      manifestLoadingRetryDelay:1000,
      levelLoadingTimeOut:20000,
      levelLoadingMaxRetry:10,
      levelLoadingRetryDelay:1000,
      fragLoadingTimeOut:25000,
      fragLoadingMaxRetry:12,
      fragLoadingRetryDelay:1000,
      fragLoadingMaxRetryTimeout:15000
    });

    state.hls = hls;
    let networkRecoveries = 0;
    let mediaRecoveries = 0;

    hls.on(Hls.Events.FRAG_BUFFERED, () => {
      if (playId !== state.playRequest) return;
      networkRecoveries = 0;
      mediaRecoveries = 0;
      streamStallRecoveries = 0;
      clearTimeout(streamStallTimer);
      hideNoSignal();
      showStreamLoader(false);
    });

    hls.on(Hls.Events.ERROR, (_, data) => {
      if (playId !== state.playRequest || !data.fatal) return;

      // Uzantısız canlı adres HLS manifesti değilse yerel video motorunu dene.
      if (video.canPlayType('application/vnd.apple.mpegurl')) {
        try { hls.destroy(); } catch (_) {}
        if (state.hls === hls) state.hls = null;
        video.src = url;
        video.load();
        video.play().then(() => {
          if (playId === state.playRequest) hideNoSignal();
        }).catch(() => {
          if (playId === state.playRequest)
            showNoSignal('Sinyal yok');
        });
        return;
      }

      if (data.type === Hls.ErrorTypes.NETWORK_ERROR && networkRecoveries < 12) {
        networkRecoveries++;
        showStreamLoader(true);
        try {
          hls.startLoad();
          armStreamStallTimer();
          return;
        } catch (_) {}
      }

      if (data.type === Hls.ErrorTypes.MEDIA_ERROR && mediaRecoveries < 5) {
        mediaRecoveries++;
        try {
          hls.recoverMediaError();
          return;
        } catch (_) {}
      }

      showNoSignal('Sinyal yok');
    });

    hls.on(Hls.Events.MANIFEST_PARSED, () => {
      if (playId === state.playRequest) {
        hideNoSignal();
        video.play().then(() => {
          if (playId === state.playRequest) hideNoSignal();
        }).catch(() => {
          if (playId === state.playRequest)
            showNoSignal('Sinyal yok');
        });
      }
    });

    hls.loadSource(url);
    hls.attachMedia(video);
  } else if (isTs && window.mpegts && mpegts.isSupported()) {
    const player = mpegts.createPlayer({
      type:'mpegts',
      isLive:!!item.is_live,
      url:url
    }, {
      enableWorker:true,
      enableStashBuffer:true,
      stashInitialSize:128,
      liveBufferLatencyChasing:true,
      liveBufferLatencyMaxLatency:5,
      liveBufferLatencyMinRemain:1
    });

    state.tsPlayer = player;
    player.attachMediaElement(video);
    player.on(mpegts.Events.ERROR, () => {
      if (playId === state.playRequest)
        showNoSignal('Sinyal yok');
    });
    player.load();
    Promise.resolve(player.play()).catch(() => {
      if (playId === state.playRequest)
        showNoSignal('Sinyal yok');
    });
  } else {
    video.src = url;
    video.load();
    video.play().then(() => {
      if (playId === state.playRequest) hideNoSignal();
    }).catch(() => {
      if (playId === state.playRequest)
        showNoSignal('Sinyal yok');
    });
  }

  renderItems();
  if (!options.keepPanel) closePortalPanel();
}

function makeRow(item, index) {
  const row = document.createElement('button');
  row.type = 'button';
  row.className = 'portal-row' +
    (state.selected && streamUrl(state.selected) === streamUrl(item) ? ' active' : '');
  row.dataset.index = String(index);
  row.addEventListener('focus', () => { state.focusIndex = index; });

  const logo = document.createElement('img');
  logo.alt = '';
  logo.loading = 'lazy';
  logo.src = item.logo || item.logo_url || item.cover || '';
  logo.onerror = () => { logo.style.visibility = 'hidden'; };

  const text = document.createElement('span');
  text.className = 'portal-row-text';

  const name = document.createElement('strong');
  name.textContent = titleOf(item);

  const sub = document.createElement('small');
  sub.textContent = categoryName(item);

  text.append(name, sub);
  row.append(logo, text);

  row.addEventListener('click', () => {
    state.focusIndex = index;
    if (state.kind === 'series') {
      openSeries(item);
    } else {
      play(item);
    }
  });
  return row;
}

function renderItems() {
  const box = $('portal-items');
  const focused = document.activeElement;
  const selectedIndex = state.items.findIndex(item =>
    state.selected && streamUrl(item) === streamUrl(state.selected)
  );

  const oldIndex = focused && focused.classList &&
    focused.classList.contains('portal-row')
      ? Number(focused.dataset.index)
      : (selectedIndex >= 0 ? selectedIndex : state.focusIndex);

  box.replaceChildren();

  state.items.forEach((item, index) => {
    box.appendChild(makeRow(item, index));
  });

  if (state.items.length) {
    state.focusIndex = Math.max(0, Math.min(
      Number.isFinite(oldIndex) ? oldIndex : 0,
      state.items.length - 1
    ));
  } else {
    state.focusIndex = 0;
  }

  $('portal-list-title').textContent =
    state.seriesKey ? 'BÖLÜMLER' : labels[state.kind];

  $('portal-total').textContent =
    Number(state.total).toLocaleString('tr-TR') + ' içerik';

  $('portal-more').hidden = !state.hasMore || !!state.seriesKey;

  // Liste açıkken yenileme yapılırsa odağı aynı sıradaki öğede tut.
  if (panelIsOpen() && focused && focused.classList &&
      focused.classList.contains('portal-row')) {
    const rows = [...box.querySelectorAll('.portal-row')];
    if (rows[state.focusIndex]) {
      rows[state.focusIndex].focus({preventScroll:true});
      rows[state.focusIndex].scrollIntoView({block:'nearest'});
    }
  }
}

async function loadPage(reset = true) {
  if (!reset && state.loading) return;

  if (reset) {
    state.request++;
    state.loading = false;
    state.items = [];
    state.offset = 0;
    state.total = 0;
    state.hasMore = false;
    state.seriesKey = null;
    $('portal-items').replaceChildren();
  }

  const requestId = state.request;
  const kind = state.kind;
  const category = state.category;
  const query = state.query;
  const offset = state.offset;

  state.loading = true;

  try {
    const params = new URLSearchParams({
      kind,
      group:category,
      query,
      offset:String(offset),
      limit:'100'
    });

    const result = await api('/api/catalog/search?' + params.toString());

    if (requestId !== state.request || kind !== state.kind) return;

    const items = Array.isArray(result.items) ? result.items : [];
    state.items.push(...items);
    state.offset = offset + items.length;
    state.total = Number(result.total || 0);
    state.hasMore = !!result.has_more;

    renderItems();

    if (kind === 'live' && !state.selected && state.items.length) {
      play(state.items[0], {keepPanel:true});
    }
  } catch (error) {
    if (requestId === state.request) {
      $('portal-total').textContent = error.message || 'Bağlantı kurulamadı.';
    }
  } finally {
    if (requestId === state.request) state.loading = false;
  }
}
async function loadCategories(kind) {
  const result = await api('/api/catalog/categories?kind=' + encodeURIComponent(kind));
  const categories = Array.isArray(result.categories) ? result.categories : [];

  setCount(kind, result.total);

  if (kind !== state.kind) return;

  const select = $('portal-category');
  const previous = state.category;
  select.replaceChildren();

  const all = document.createElement('option');
  all.value = '';
  all.textContent = 'TÜM KATEGORİLER';
  select.appendChild(all);

  categories.forEach(value => {
    const name = typeof value === 'string'
      ? value
      : String(value.name || value.title || value.group || '');
    if (!name) return;
    const option = document.createElement('option');
    option.value = name;
    option.textContent = name;
    select.appendChild(option);
  });

  select.value = [...select.options].some(x => x.value === previous)
    ? previous : '';
  state.category = select.value;
}

async function switchKind(kind) {
  state.request++;
  state.loading = false;
  if (!['live','movie','series'].includes(kind)) return;

  state.kind = kind;
  state.category = '';
  state.query = '';
  $('portal-search').value = '';
  state.selected = null;
  state.seriesKey = null;
  state.focusIndex = 0;

  document.querySelectorAll('#portal-tabs button').forEach(button => {
    button.classList.toggle('active', button.dataset.kind === kind);
  });

  $('portal-search').placeholder =
    kind === 'live' ? 'Kanal ara...' :
    kind === 'movie' ? 'Film ara...' : 'Dizi ara...';

  try {
    await loadCategories(kind);
  } catch (_) {}
  await loadPage(true);
}

async function openSeries(item) {
  state.request++;
  const requestId = state.request;
  const key = Number(item.series_id || item.series_key || item.id || 0);
  if (!key) return;

  state.seriesKey = key;
  $('portal-items').replaceChildren();
  $('portal-list-title').textContent = titleOf(item);
  $('portal-total').textContent = 'SEZONLAR';

  try {
    const result = await api('/api/catalog/seasons?series_key=' + encodeURIComponent(key));
    if (requestId !== state.request || state.seriesKey !== key) return;
    const box = $('portal-items');

    (result.seasons || []).forEach(season => {
      const row = document.createElement('button');
      row.type = 'button';
      row.className = 'portal-row';
      const icon = document.createElement('span');
      icon.className = 'portal-season-icon';
      icon.textContent = '▶';
      const text = document.createElement('span');
      text.className = 'portal-row-text';
      const name = document.createElement('strong');
      name.textContent = season.label || ('Sezon ' + season.season);
      const small = document.createElement('small');
      small.textContent = Number(season.count || 0) + ' bölüm';
      text.append(name,small);
      row.append(icon,text);
      row.onclick = () => openEpisodes(key, Number(season.season || 1), item);
      box.appendChild(row);
    });

    const back = document.createElement('button');
    back.className = 'portal-back';
    back.textContent = '← DİZİ LİSTESİ';
    back.onclick = () => {
      state.request++;
      state.seriesKey = null;
      renderItems();
    };
    box.prepend(back);
  } catch (_) {
    $('portal-total').textContent = 'Sezonlar alınamadı.';
  }
}

async function openEpisodes(key, season, series) {
  state.request++;
  const requestId = state.request;
  $('portal-items').replaceChildren();
  $('portal-list-title').textContent = titleOf(series);
  $('portal-total').textContent = 'BÖLÜMLER';

  try {
    const result = await api(
      '/api/catalog/episodes?series_key=' + encodeURIComponent(key) +
      '&season=' + encodeURIComponent(season)
    );
    if (requestId !== state.request || state.seriesKey !== key) return;

    const box = $('portal-items');
    (result.episodes || []).forEach(episode => {
      const row = document.createElement('button');
      row.type = 'button';
      row.className = 'portal-row';
      const icon = document.createElement('span');
      icon.className = 'portal-season-icon';
      icon.textContent = '▶';
      const text = document.createElement('span');
      text.className = 'portal-row-text';
      const name = document.createElement('strong');
      name.textContent = episode.title || episode.name || ('Bölüm ' + episode.episode);
      const small = document.createElement('small');
      small.textContent = 'Sezon ' + season + ' · Bölüm ' + (episode.episode_num || episode.episode || '');
      text.append(name,small);
      row.append(icon,text);
      row.onclick = () => play({
        ...episode,
        title:episode.title || episode.name,
        is_live:false
      });
      box.appendChild(row);
    });

    const back = document.createElement('button');
    back.className = 'portal-back';
    back.textContent = '← SEZONLAR';
    back.onclick = () => openSeries(series);
    box.prepend(back);
  } catch (_) {
    $('portal-total').textContent = 'Bölümler alınamadı.';
  }
}


const searchInput = $('portal-search');
let searchKeyboardRequested = false;
searchInput.readOnly = true;

searchInput.addEventListener('pointerdown', () => {
  searchInput.readOnly = false;
});

searchInput.addEventListener('blur', () => {
  if (!searchKeyboardRequested) searchInput.readOnly = true;
});

function activateSearchKeyboard() {
  searchKeyboardRequested = true;
  searchInput.readOnly = false;
  searchInput.blur();
  setTimeout(() => {
    searchInput.focus();
    searchKeyboardRequested = false;
  }, 80);
}

let searchTimer = null;
$('portal-search').addEventListener('input', event => {
  state.query = event.target.value.trim();
  clearTimeout(searchTimer);
  searchTimer = setTimeout(() => loadPage(true), 300);
});

$('portal-category').addEventListener('change', event => {
  state.category = event.target.value;
  loadPage(true);
});

$('portal-more').addEventListener('click', () => loadPage(false));

document.querySelectorAll('#portal-tabs button').forEach(button => {
  button.addEventListener('click', () => switchKind(button.dataset.kind));
});

document.addEventListener('keydown', event => {
  const key = event.key || '';
  const code = event.keyCode || event.which || 0;
  const panelOpen = panelIsOpen();
  const active = document.activeElement;
  const tabs = [...document.querySelectorAll('#portal-tabs button')];
  const rows = [...$('portal-items').querySelectorAll('.portal-row')];
  const tabIndex = tabs.indexOf(active);
  const rowIndex = rows.indexOf(active);
  const category = $('portal-category');
  const search = $('portal-search');

  const backKey = key === 'Escape' || key === 'Backspace' ||
    key === 'BrowserBack' || key === 'GoBack' ||
    code === 4 || code === 166;

  if (backKey) {
    event.preventDefault();
    event.stopPropagation();
    event.stopImmediatePropagation();
    handlePortalBack();
    return;
  }

  const okKey = key === 'Enter' || key === 'Select' ||
    key === 'NumpadEnter' || code === 13 || code === 23 || code === 66;

  if (okKey && !panelOpen) {
    event.preventDefault();
    event.stopPropagation();
    openPortalPanel();
    focusCurrentRow();
    return;
  }

  if (okKey && panelOpen) {
    if (active === search) {
      event.preventDefault();
      event.stopPropagation();
      if (search.readOnly) activateSearchKeyboard();
      return;
    }

    if (active === category) return;

    if (rowIndex >= 0) {
      event.preventDefault();
      event.stopPropagation();
      const item = state.items[Number(active.dataset.index)];
      if (item) {
        if (state.kind === 'series') openSeries(item);
        else if (state.selected &&
          streamUrl(item) === streamUrl(state.selected)) closePortalPanel();
        else active.click();
      }
      return;
    }

    if (tabIndex >= 0) {
      event.preventDefault();
      event.stopPropagation();
      active.click();
      return;
    }

    event.preventDefault();
    event.stopPropagation();
    focusFirstPortalRow();
    return;
  }

  if (key === 'ArrowLeft' || key === 'ArrowRight') {
    if (!panelOpen) return;

    if (tabIndex >= 0) {
      event.preventDefault();
      event.stopPropagation();
      const delta = key === 'ArrowRight' ? 1 : -1;
      const next = Math.max(0, Math.min(tabs.length - 1, tabIndex + delta));
      tabs[next].focus();
      return;
    }

    // Kategori ve arama alanında sol/sağ sekme değiştirmez.
    // Kanal satırlarında da sol/sağ sekmelere atlamaz.
    if (rowIndex >= 0) {
      event.preventDefault();
      event.stopPropagation();
    }
    return;
  }

  if (key === 'ArrowUp' || key === 'ArrowDown') {
    if (!panelOpen) {
      if (state.kind === 'live') {
        event.preventDefault();
        event.stopPropagation();
        changeLiveChannel(key === 'ArrowUp' ? 1 : -1);
      }
      return;
    }

    const down = key === 'ArrowDown';
    event.preventDefault();
    event.stopPropagation();

    // Sekmelerden aşağı: doğrudan kanal/içerik listesi.
    if (tabIndex >= 0) {
      if (down) focusFirstPortalRow();
      return;
    }

    // Tüm kategorilerden yukarı: aktif sekme.
    if (active === category) {
      if (!down) focusCurrentPortalTab();
      else focusFirstPortalRow();
      return;
    }

    // Arama alanından aşağı listeye; yukarı kategoriye.
    if (active === search) {
      if (down) focusFirstPortalRow();
      else category.focus();
      return;
    }

    if (!rows.length) {
      if (!down) focusCurrentPortalTab();
      return;
    }

    let current = rowIndex;
    if (current < 0) {
      current = Math.max(0, Math.min(
        Number(state.focusIndex) || 0, rows.length - 1
      ));
    }

    if (!down && current === 0) {
      focusCurrentPortalTab();
      return;
    }

    const next = down
      ? Math.min(rows.length - 1, current + 1)
      : Math.max(0, current - 1);

    state.focusIndex = next;
    rows[next].focus();
    rows[next].scrollIntoView({block:'nearest'});
  }
}, true);


video.addEventListener('loadstart', () => {
  showStreamLoader(true);
});

video.addEventListener('playing', () => {
  clearTimeout(streamStallTimer);
  streamStallRecoveries = 0;
  hideNoSignal();
  showStreamLoader(false);
});

video.addEventListener('canplay', () => {
  clearTimeout(streamStallTimer);
  hideNoSignal();
  showStreamLoader(false);
});

video.addEventListener('loadeddata', () => {
  clearTimeout(streamStallTimer);
  hideNoSignal();
  showStreamLoader(false);
});

video.addEventListener('waiting', () => {
  showStreamLoader(true);
  armStreamStallTimer();
});

video.addEventListener('stalled', () => {
  showStreamLoader(true);
  armStreamStallTimer();
});

video.addEventListener('error', () => {
  if (video.currentSrc) {
    showNoSignal('Sinyal yok');
  }
});


let channelSwipeStartX = 0;
let channelSwipeStartY = 0;

const channelSwipeArea = $('stage');
if (channelSwipeArea) {
  channelSwipeArea.addEventListener('touchstart', event => {
    if (state.kind !== 'live' || !event.touches || !event.touches.length) return;
    channelSwipeStartX = event.touches[0].clientX;
    channelSwipeStartY = event.touches[0].clientY;
  }, {passive:true});

  channelSwipeArea.addEventListener('touchend', event => {
    if (state.kind !== 'live' || !event.changedTouches ||
        !event.changedTouches.length) return;

    const dx = event.changedTouches[0].clientX - channelSwipeStartX;
    const dy = event.changedTouches[0].clientY - channelSwipeStartY;

    if (Math.abs(dx) < 55 || Math.abs(dx) < Math.abs(dy) * 1.25) return;

    // Sağa kaydır: önceki kanal. Sola kaydır: sonraki kanal.
    changeLiveChannel(dx < 0 ? 1 : -1);
  }, {passive:true});
}


window.onNativeVlcEvent = function (event) {
  if (event === 'video') {
    clearTimeout(nativeFallbackTimer);
    clearTimeout(nativeFinalTimer);
    clearTimeout(streamStallTimer);
    hideNoSignal();
    showStreamLoader(false);
  } else if (event === 'playing') {
    // VLC'nin Playing olayı sesin başladığını gösterebilir.
    // Görüntü doğrulaması Vout/video olayıyla yapılır.
  } else if (event === 'buffering') {
    showStreamLoader(true);
  } else if (event === 'error') {
    if (!nativeSoftwareTried) fallbackNativePlayback();
    else showNoSignal('Sinyal yok');
  } else if (event === 'paused' || event === 'stopped') {
    showStreamLoader(false);
  }
};



function removeStrayEscapedNewline() {
  const walker = document.createTreeWalker(document.body, NodeFilter.SHOW_TEXT);
  const remove = [];
  while (walker.nextNode()) {
    if (walker.currentNode.nodeValue.trim() === '\\n') remove.push(walker.currentNode);
  }
  remove.forEach(node => node.parentNode && node.parentNode.removeChild(node));
}
removeStrayEscapedNewline();

async function start() {
  showStreamLoader(true);
  // Sayaçlar arka planda alınır; bekleme ekranı gösterilmez.
  await Promise.allSettled([
    loadCategories('live'),
    loadCategories('movie'),
    loadCategories('series')
  ]);

  await loadPage(true);

  if (state.kind === 'live' && state.items.length && !state.selected) {
    play(state.items[0], {keepPanel:true});
  }
}

start();
})();
