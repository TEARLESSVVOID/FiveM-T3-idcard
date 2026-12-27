let hideTimer = null;

// 抓取失败时的兜底剪影（透明底，无背景色）
const DEFAULT_PHOTO = 'data:image/svg+xml;charset=utf-8,' + encodeURIComponent(`
  <svg xmlns="http://www.w3.org/2000/svg" width="256" height="320" viewBox="0 0 256 320">
    <circle cx="128" cy="110" r="52" fill="#9aa7b4"/>
    <path d="M24 320c0-66 47-112 104-112s104 46 104 112z" fill="#9aa7b4"/>
  </svg>`);

const esc = (value) =>
  String(value == null ? '' : value)
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;')
    .replace(/'/g, '&#39;');

// 长姓名自动缩小字号，避免超出字段区
const nameStyle = (value) => {
  const len = String(value || '').length;
  if (len > 16) return ' style="font-size:1.35vh"';
  if (len > 12) return ' style="font-size:1.6vh"';
  return '';
};

// 服务端未下发 DD 时的兜底：16 位字母数字的证件防伪串码（与出生日期无关，不暴露个人信息）
const fallbackDd = (idNumber, dob) => {
  const seed = `${idNumber}|${dob}`;
  const chars = '0123456789ABCDEFGHJKLMNPQRSTUVWXYZ';
  let hash = 2166136261;
  let out = '';
  for (let i = 0; i < 16; i++) {
    hash = (hash ^ (seed.charCodeAt(i % seed.length) + i * 131)) >>> 0;
    hash = Math.imul(hash, 16777619) >>> 0;
    out += chars[(hash >>> 16) % chars.length];
  }
  return out;
};

const cardRoot = document.getElementById('card-root');

const showCard = (data) => {
  const firstname = esc(data.firstname || '');
  const lastname = esc(data.lastname || '');
  const fullName = `${data.firstname || ''} ${data.lastname || ''}`.trim();
  const photo = typeof data.img === 'string' && data.img ? data.img : DEFAULT_PHOTO;
  const duration = Number(data.duration) > 0 ? Number(data.duration) : 6000;
  const isIdCard = data.cardType === 'id';

  const dob = esc(data.dob || '');
  const sex = esc(data.sex || 'M');
  const height = esc(data.height || "5'-10\"");
  const weight = esc(data.weight || '165 lb');
  const hair = esc(data.hair || 'BRN');
  const eyes = esc(data.eyes || 'BRN');
  const address1 = esc(data.address1 || '101 W BROADWAY');
  const address2 = esc(data.address2 || 'SAN DIEGO, CA 92101');
  const idNumber = esc(data.idNumber || 'X1234567');
  const expDate = esc(data.expDate || '');
  const issueDate = esc(data.issueDate || '');
  const dd = esc(data.dd || fallbackDd(idNumber, dob));

  // 长名字缩小签名字号，避免超出照片宽度
  let sigSize = '';
  if (fullName.length > 18) sigSize = ' style="font-size:1.15vh"';
  else if (fullName.length > 13) sigSize = ' style="font-size:1.45vh"';

  const titleHtml = isIdCard
    ? '<div id="card-title" class="id-title">IDENTIFICATION<br>CARD</div>'
    : '<div id="card-title">DRIVER LICENSE</div>';
  const numberLabel = isIdCard ? 'ID' : 'DL';

  const html = `
    <div id="id-card" class="${isIdCard ? 'card-id' : 'card-dl'}">
      ${titleHtml}
      <div id="id-photo">
        <img src="${photo}" alt="PHOTO" id="id-pic" />
      </div>
      <div id="signature"${sigSize}>${esc(fullName)}</div>
      <div id="personal-info">
        <div class="row dl">
          <span class="label">${numberLabel}</span>
          <span class="value red" id="id-number">${idNumber}</span>
        </div>
        <div class="row exp">
          <span class="label">EXP</span>
          <span class="value red" id="exp-date">${expDate}</span>
        </div>
        <div class="row ln">
          <span class="label">LN</span>
          <span class="value" id="last-name"${nameStyle(lastname)}>${lastname}</span>
        </div>
        <div class="row fn">
          <span class="label">FN</span>
          <span class="value" id="first-name"${nameStyle(firstname)}>${firstname}</span>
        </div>
        <div class="row addr">
          <span class="value addr-value" id="address">${address1}<br>${address2}</span>
        </div>
        <div class="row dob">
          <span class="label">DOB</span>
          <span class="value red" id="dob">${dob}</span>
        </div>
        <div class="row rstr">
          <span class="label">RSTR</span>
          <span class="value small" id="restriction">NONE</span>
        </div>
      </div>
      <div id="extra-info">
        <div class="row">
          <span class="label">CLASS</span>
          <span class="value">C</span>
        </div>
        <div class="row">
          <span class="label">END</span>
          <span class="value">NONE</span>
        </div>
      </div>
      <img class="ghost" src="${photo}" alt="" id="ghost-photo" />
      <div id="bottom-info">
        <div class="brow">
          <div class="field">
            <span class="label">SEX</span>
            <span class="value small" id="sex">${sex}</span>
          </div>
          <div class="field">
            <span class="label">HAIR</span>
            <span class="value small" id="hair">${hair}</span>
          </div>
          <div class="field">
            <span class="label">EYES</span>
            <span class="value small" id="eyes">${eyes}</span>
          </div>
        </div>
        <div class="brow">
          <div class="field">
            <span class="label">HGT</span>
            <span class="value small" id="height">${height}</span>
          </div>
          <div class="field">
            <span class="label">WGT</span>
            <span class="value small" id="weight">${weight}</span>
          </div>
          <div class="field">
            <span class="label">ISS</span>
            <span class="value small" id="issue-date">${issueDate}</span>
          </div>
        </div>
        <div class="brow dd">
          <span class="label">DD</span>
          <span class="value dd-value" id="dd">${dd}</span>
        </div>
      </div>
    </div>`;
  cardRoot.innerHTML = html;

  // 头像贴图加载失败时先重试 2 次（避免 NUI 贴图尚未就绪的偶发失败），仍失败再回退为透明剪影
  const bindPhotoFallback = (img, fallback) => {
    if (!img) return;
    let retries = 0;
    img.addEventListener('error', () => {
      if (retries < 2 && img.src.startsWith('https://nui-img/')) {
        retries++;
        const base = img.src.split('?')[0];
        setTimeout(() => { img.src = `${base}?r=${Date.now()}`; }, 150 * retries);
        return;
      }
      if (fallback === null) {
        img.style.display = 'none';
        return;
      }
      if (img.src !== fallback) img.src = fallback;
    });
  };
  bindPhotoFallback(document.getElementById('id-pic'), DEFAULT_PHOTO);
  bindPhotoFallback(document.getElementById('ghost-photo'), null);

  if (hideTimer) clearTimeout(hideTimer);
  hideTimer = setTimeout(() => {
    cardRoot.innerHTML = '';
    hideTimer = null;
  }, duration);
};

/* ========================= 住址选择器 ========================= */

const pickerEl = document.getElementById('address-picker');
const areasEl = document.getElementById('picker-areas');
const listEl = document.getElementById('picker-list');
const searchEl = document.getElementById('picker-search-input');
const currentEl = document.getElementById('picker-current');
const selectedEl = document.getElementById('picker-selected');
const confirmBtn = document.getElementById('picker-confirm');
const cancelBtn = document.getElementById('picker-cancel');

let pickerGroups = [];
let pickerFlat = [];
let pickerActiveArea = 'all';
let pickerSelected = null;
let pickerCurrent = { address1: '', address2: '' };

const postCallback = (name, data) => {
  const resource = typeof GetParentResourceName === 'function' ? GetParentResourceName() : 'T3-idcard';
  return fetch(`https://${resource}/${name}`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json; charset=UTF-8' },
    body: JSON.stringify(data || {}),
  }).catch(() => {});
};

const renderAreas = () => {
  const allBtn = `<button type="button" class="area-btn${pickerActiveArea === 'all' ? ' active' : ''}" data-area="all">
      <span class="area-name">ALL AREAS</span>
      <span class="area-count">${pickerFlat.length}</span>
    </button>`;

  const items = pickerGroups.map((group) => {
    const active = pickerActiveArea === group.index ? ' active' : '';
    return `<button type="button" class="area-btn${active}" data-area="${group.index}">
        <span class="area-name">${esc(group.area)}</span>
        <span class="area-count">${(group.entries || []).length}</span>
      </button>`;
  });

  areasEl.innerHTML = allBtn + items.join('');
};

const getFilteredEntries = () => {
  const query = searchEl.value.trim().toUpperCase();
  if (query) {
    return pickerFlat.filter((entry) =>
      `${entry.address1} ${entry.address2} ${entry.area}`.toUpperCase().includes(query)
    );
  }
  if (pickerActiveArea === 'all') return pickerFlat;

  for (let i = 0; i < pickerGroups.length; i++) {
    if (pickerGroups[i].index === pickerActiveArea) return pickerGroups[i].entries || [];
  }
  return [];
};

const updateSelection = () => {
  if (pickerSelected) {
    selectedEl.textContent = `${pickerSelected.address1} · ${pickerSelected.address2}`;
    selectedEl.classList.add('has-value');
    confirmBtn.disabled = false;
  } else {
    selectedEl.textContent = 'No address selected';
    selectedEl.classList.remove('has-value');
    confirmBtn.disabled = true;
  }
};

const renderList = (scrollToSelected) => {
  const entries = getFilteredEntries();
  if (!entries.length) {
    listEl.innerHTML = '<div class="picker-empty">No matching address found</div>';
    return;
  }

  const html = entries
    .map((entry) => {
      const selected = pickerSelected && pickerSelected.id === entry.id ? ' selected' : '';
      return `<button type="button" class="address-item${selected}" data-id="${esc(entry.id)}">
          <span class="addr-main">
            <span class="addr-street">${esc(entry.address1)}</span>
            <span class="addr-city">${esc(entry.address2)}</span>
          </span>
          <span class="addr-area">${esc(entry.area)}</span>
        </button>`;
    })
    .join('');

  listEl.innerHTML = html;

  if (scrollToSelected && pickerSelected) {
    const active = listEl.querySelector('.address-item.selected');
    if (active) active.scrollIntoView({ block: 'center' });
  }
};

const resetPickerState = () => {
  pickerSelected = null;
  pickerCurrent = { address1: '', address2: '' };
  searchEl.value = '';
};

const openAddressPicker = (msg) => {
  pickerGroups = Array.isArray(msg.groups) ? msg.groups : [];
  pickerFlat = [];
  pickerGroups.forEach((group) => {
    (group.entries || []).forEach((entry) => pickerFlat.push(entry));
  });

  resetPickerState();
  pickerCurrent = msg.current || { address1: '', address2: '' };

  let matched = null;
  for (let i = 0; i < pickerFlat.length; i++) {
    const entry = pickerFlat[i];
    if (entry.address1 === pickerCurrent.address1 && entry.address2 === pickerCurrent.address2) {
      matched = entry;
      break;
    }
  }

  pickerSelected = matched;
  pickerActiveArea = 'all';
  if (matched) {
    for (let i = 0; i < pickerGroups.length; i++) {
      const entries = pickerGroups[i].entries || [];
      for (let j = 0; j < entries.length; j++) {
        if (entries[j].id === matched.id) pickerActiveArea = pickerGroups[i].index;
      }
    }
  }

  currentEl.textContent = pickerCurrent.address1
    ? `Current: ${pickerCurrent.address1}, ${pickerCurrent.address2}`
    : 'Choose a real San Diego area address';

  if (hideTimer) {
    clearTimeout(hideTimer);
    hideTimer = null;
  }
  cardRoot.innerHTML = '';

  renderAreas();
  renderList(true);
  updateSelection();
  pickerEl.classList.remove('hidden');
  setTimeout(() => searchEl.focus(), 0);
};

const closePicker = (cancelled) => {
  pickerEl.classList.add('hidden');
  resetPickerState();
  if (cancelled) postCallback('addressPickerResult', { cancelled: true });
};

const confirmPicker = () => {
  if (!pickerSelected) return;
  const entry = pickerSelected;
  pickerEl.classList.add('hidden');
  resetPickerState();
  postCallback('addressPickerResult', {
    id: entry.id,
    address1: entry.address1,
    address2: entry.address2,
  });
};

areasEl.addEventListener('click', (event) => {
  const btn = event.target.closest('.area-btn');
  if (!btn) return;

  const raw = btn.getAttribute('data-area');
  pickerActiveArea = raw === 'all' ? 'all' : Number(raw);
  searchEl.value = '';
  renderAreas();
  renderList(false);
});

listEl.addEventListener('click', (event) => {
  const item = event.target.closest('.address-item');
  if (!item) return;

  const id = item.getAttribute('data-id');
  for (let i = 0; i < pickerFlat.length; i++) {
    if (pickerFlat[i].id === id) {
      pickerSelected = pickerFlat[i];
      break;
    }
  }

  const items = listEl.querySelectorAll('.address-item');
  items.forEach((node) => {
    node.classList.toggle('selected', node.getAttribute('data-id') === id);
  });
  updateSelection();
});

listEl.addEventListener('dblclick', (event) => {
  const item = event.target.closest('.address-item');
  if (!item) return;
  item.click();
  confirmPicker();
});

searchEl.addEventListener('input', () => {
  renderList(false);
});

confirmBtn.addEventListener('click', confirmPicker);
cancelBtn.addEventListener('click', () => closePicker(true));

window.addEventListener('keydown', (event) => {
  if (pickerEl.classList.contains('hidden')) return;

  if (event.key === 'Escape') {
    event.preventDefault();
    closePicker(true);
  } else if (event.key === 'Enter' && pickerSelected) {
    event.preventDefault();
    confirmPicker();
  }
});

window.addEventListener('message', (event) => {
  const msg = event.data;
  if (!msg || typeof msg !== 'object') return;

  if (msg.action === 'openAddressPicker') {
    openAddressPicker(msg);
    return;
  }

  if (msg.action === 'closeAddressPicker') {
    pickerEl.classList.add('hidden');
    resetPickerState();
    return;
  }

  if (msg.action === 'show' && msg.data) {
    showCard(msg.data);
  }
});
