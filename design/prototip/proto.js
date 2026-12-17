/* =========================================================================
   Jocul Carlei — prototip clicabil (fără build, fără server; merge din file://)
   - rutare pe hash: #ecran=<id>[&profil=matei][&pauza=1][&apel=ursulet][&tab=avatar][&pas=2]
   - „ascultă, apoi apasă”: prima atingere armează + rostește, a doua (în fereastră) activează
   - voce: Web Speech API (ro-RO, voce feminină dacă există), altfel subtitrare
   - sunete: sintetizate cu WebAudio (5 seturi + „fără sunete”)
   - setări + profiluri: localStorage
   ========================================================================= */
(function () {
'use strict';

const $ = (s, r = document) => r.querySelector(s);
const $$ = (s, r = document) => Array.from(r.querySelectorAll(s));
const BAZA = 'personaje/';   // copii curățate ale desenelor din ../personaje/ (fără path-ul alb de fundal și fără metadatele C2PA)
const LS = 'jc-proto-v1';
const ic = (n, c = '') => `<svg class="ico ${c}" aria-hidden="true"><use href="#i-${n}"/></svg>`;
const rand = (a, b) => a + Math.floor(Math.random() * (b - a + 1));
const amesteca = a => { a = a.slice(); for (let i = a.length - 1; i > 0; i--) { const j = Math.floor(Math.random() * (i + 1)); [a[i], a[j]] = [a[j], a[i]]; } return a; };
const fara = s => s.normalize('NFD').replace(/[̀-ͯ]/g, '').toLowerCase();
const esc = s => String(s).replace(/[&<>"]/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));

/* ---------------------------------------------------------------- date */
const NUME_EDU = ['Ana', 'Maria', 'Elena', 'Ioana', 'Andreea', 'Cristina', 'Diana', 'Irina', 'Laura', 'Mihaela',
  'Raluca', 'Simona', 'Alina', 'Camelia', 'Daniela', 'Gabriela', 'Oana', 'Teodora'];
const NUME_COPII = ['Carla', 'Matei', 'Ana', 'Andrei', 'Antonia', 'Alexandru', 'Bianca', 'Bogdan', 'Clara', 'Daria',
  'David', 'Denisa', 'Eduard', 'Elena', 'Emma', 'Erik', 'Filip', 'Gabriel', 'Ianis', 'Ilinca', 'Ioana', 'Iris',
  'Luca', 'Mara', 'Maria', 'Mihai', 'Natalia', 'Patricia', 'Petra', 'Radu', 'Rareș', 'Sara', 'Sofia', 'Ștefan',
  'Ștefania', 'Teodor', 'Tudor', 'Vlad', 'Victor', 'Zoe'];
const CUL = {
  piersica: { v: '--primary', n: 'piersică' }, galben: { v: '--tertiary', n: 'galben' },
  menta: { v: '--secondary', n: 'verde mentă' }, verde: { v: '--accent-5', n: 'verde' },
  turcoaz: { v: '--accent-4', n: 'turcoaz' }, albastru: { v: '--accent-2', n: 'albastru' },
  mov: { v: '--accent-3', n: 'mov' }, roz: { v: '--accent-6', n: 'roz' }
};
/* cx, cy = centrul capului (fracții din imagine); k = zoom pentru portret */
const AV = {
  fetita:   { src: 'fetita.svg',     n: 'Fetița',    cx: .52, cy: .21, k: 2.5 },
  baietel:  { src: 'baietel.svg',    n: 'Băiețelul', cx: .51, cy: .23, k: 2.5 },
  vulpita:  { src: 'vulpita.svg',  n: 'Vulpița',   cx: .46, cy: .31, k: 2.0 },
  iepuras:  { src: 'iepuras.svg',  n: 'Iepurașul', cx: .49, cy: .27, k: 2.0 },
  ursulet:  { src: 'ursulet.svg',  n: 'Ursulețul', cx: .48, cy: .31, k: 2.0 },
  pisicuta: { src: 'pisicuta.svg', n: 'Pisicuța',  cx: .48, cy: .28, k: 2.0 }
};
const EDU = {
  1: { src: 'educatoare-1.svg', cx: .52, cy: .33, k: 1.55 },
  2: { src: 'educatoare-2.svg', cx: .50, cy: .34, k: 1.55 },
  3: { src: 'educatoare-3.svg', cx: .53, cy: .30, k: 1.55 },
  4: { src: 'educatoare-4.svg', cx: .49, cy: .36, k: 1.55 }
};
const SETURI = [['bule', 'Bule'], ['xilofon', 'Xilofon'], ['animalute', 'Animăluțe'], ['boing', 'Boing'], ['clopotei', 'Clopoței'], ['fara', 'Fără sunete']];
const CIFRE = ['zero', 'unu', 'doi', 'trei', 'patru', 'cinci', 'șase', 'șapte', 'opt', 'nouă'];
const ORDINAL = ['prima', 'a doua', 'a treia', 'a patra', 'a cincea', 'a șasea', 'a șaptea'];
const LITERE = { A: 'a', Ă: 'ă', Â: 'â', B: 'be', C: 'ce', D: 'de', E: 'e', F: 'fe', G: 'ge', H: 'haș', I: 'i', Î: 'î', J: 'je', K: 'ca',
  L: 'le', M: 'me', N: 'ne', O: 'o', P: 'pe', Q: 'chiu', R: 're', S: 'se', Ș: 'șe', T: 'te', Ț: 'țe', U: 'u', V: 've', W: 'dublu ve',
  X: 'ics', Y: 'i grec', Z: 'ze', '-': 'cratimă' };
const TASTE = ['A', 'Ă', 'Â', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I',
  'Î', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S',
  'Ș', 'T', 'Ț', 'U', 'V', 'W', 'X', 'Y', 'Z', '-', '⌫'];
const PRIETENI = {
  iepuras:  { n: 'Iepurilă',  nr: '234', pitch: 1.5, rate: 1.05,
    s: c => [`Alo! Bună, ${c}! Sunt Iepurilă.`, 'Azi am găsit un morcov mare și crocant! Tu ce ai mâncat bun azi?'], fin: c => `Ce frumos! Pa-pa, ${c}! Mai sună-mă!` },
  ursulet:  { n: 'Ursulețul', nr: '567', pitch: .7, rate: .85,
    s: c => [`Alo! Bună, ${c}! Sunt Ursulețul.`, 'Afară ninge și eu mă pregătesc de somn. Tu ai văzut zăpada?'], fin: c => `Mi-a plăcut să vorbim. Somn ușor mai încolo, ${c}! Pa-pa!` },
  pisicuta: { n: 'Pisicuța',  nr: '891', pitch: 1.3, rate: .95,
    s: c => [`Alo! Miau! Bună, ${c}! Sunt Pisicuța.`, 'Hai să numărăm împreună până la cinci: unu, doi, trei, patru, cinci! Bravo!'], fin: c => `Miau! Pa-pa, ${c}!` }
};
const STATII = [
  { dom: 'grafisme', ic: 'grafism', n: 'Grafisme' }, { dom: 'litere', ic: 'litere', n: 'Litera săptămânii' },
  { dom: 'numere', ic: 'cifre', n: 'Numără clopoțeii' }, { dom: 'logica', ic: 'forme', n: 'Forme' },
  { dom: 'colorat', ic: 'pensula', n: 'Desenul zilei' }, { dom: 'lumea', ic: 'harta', n: 'Harta' },
  { dom: 'grafisme', ic: 'labirint', n: 'Labirint' }
];

/* ---------------------------------------------------------------- stare */
function implicit() {
  return {
    setari: { mod: 'doua', fereastra: 4, viteza: .9, ton: 1.05, volVoce: .9, volButoane: .7, volMuzica: .3, muzica: false, memento: true },
    profiluri: [
      { id: 'carla', nume: 'Carla', varsta: 5, gen: 'f', avatar: 'fetita', culoare: 'piersica', edu: { look: 1, nume: 'Ana' }, sunete: 'bule', limita: 25 },
      { id: 'matei', nume: 'Matei', varsta: 3, gen: 'm', avatar: 'baietel', culoare: 'menta', edu: { look: 3, nume: 'Ioana' }, sunete: 'xilofon', limita: 15 }
    ],
    curent: 'carla', introVazut: false
  };
}
let S = null;
try { S = JSON.parse(localStorage.getItem(LS)); } catch (e) { S = null; }
if (!S || !Array.isArray(S.profiluri) || !S.profiluri.length) S = implicit();
else S.setari = Object.assign(implicit().setari, S.setari || {});
function salveaza() { try { localStorage.setItem(LS, JSON.stringify(S)); } catch (e) { /* file:// fără stocare: ignorăm */ } }

const rt = { ecran: null, overlay: null, statie: 2, fisaGata: false, unJocRamas: false, pauzaUrm: false,
  apel: { tip: 'animal', k: 'iepuras' }, setTab: 'edu', albumPag: 0, pn: null, scrie: null, parSec: 'interactiune',
  fisa: null, colorat: null, telNr: '', dialog: null };

const P = () => S.profiluri.find(p => p.id === S.curent) || S.profiluri[0];
const g = (f, m) => (P().gen === 'f' ? f : m);

/* ---------------------------------------------------------------- voce */
const Voce = {
  voce: null, blocheaza: false, seq: 0, tBloc: null, tVizual: null,
  init() {
    if (!('speechSynthesis' in window)) { actualizeazaStareVoce(); return; }
    const alege = () => {
      const vs = speechSynthesis.getVoices();
      const ro = vs.filter(v => /^ro/i.test(v.lang));
      const fem = /(ioana|alina|carmen|emilia|andreea|elena|maria|female|femeie|woman)/i;
      const masc = /(andrei|\bmale\b)/i;
      this.voce = ro.find(v => fem.test(v.name) && !masc.test(v.name)) || ro.find(v => !masc.test(v.name)) || ro[0] || null;
      actualizeazaStareVoce();
    };
    alege();
    speechSynthesis.addEventListener('voiceschanged', alege);
  },
  durata(t, rate) { return Math.max(900, t.length * 68 / (rate || S.setari.viteza)) + 300; },
  /* spune(text, {coada, pitch, rate, onend}) — onend vine și în modul fără voce (după durata estimată) */
  spune(text, o = {}) {
    if (!text) return;
    const my = ++this.seq;
    const rate = o.rate || S.setari.viteza, pitch = o.pitch || S.setari.ton;
    const est = this.durata(text, rate);
    $('#rostit').textContent = text;
    vizualVorbire(true, est);
    const activ = !navigator.userActivation || navigator.userActivation.hasBeenActive;
    const poate = this.voce && activ && S.setari.volVoce > 0 && 'speechSynthesis' in window;
    if (!poate) {
      subtitrare(text, est);
      this.blocheaza = false;
      if (o.onend) setTimeout(() => { if (my === this.seq || o.coada) o.onend(); }, est);
      return;
    }
    if (!o.coada) speechSynthesis.cancel();
    const u = new SpeechSynthesisUtterance(text);
    u.lang = 'ro-RO'; u.voice = this.voce; u.rate = rate; u.pitch = pitch; u.volume = S.setari.volVoce;
    this.blocheaza = true;
    clearTimeout(this.tBloc);
    this.tBloc = setTimeout(() => { if (my === this.seq) this.blocheaza = false; }, est * 2 + 2500);
    const gata = (ev) => {
      if (my === this.seq) { this.blocheaza = false; vizualVorbire(false); }
      const intrerupt = ev && ev.type === 'error' && /interrupted|canceled/.test(ev.error || '');
      if (!intrerupt && o.onend) o.onend();
    };
    u.onend = gata; u.onerror = gata;
    speechSynthesis.speak(u);
  },
  taci() { this.seq++; this.blocheaza = false; vizualVorbire(false); if ('speechSynthesis' in window) speechSynthesis.cancel(); }
};
function vizualVorbire(on, ms) {
  clearTimeout(Voce.tVizual);
  $$('.ecran.activ .bula, .ecran.activ .buton-fix--repeta').forEach(e => e.classList.toggle('is-speaking', !!on));
  if (on && ms) Voce.tVizual = setTimeout(() => vizualVorbire(false), ms);
}
let tSub = null;
function subtitrare(text, ms) {
  const el = $('#subtitrare');
  el.textContent = text; el.classList.add('vizibil');
  clearTimeout(tSub); tSub = setTimeout(() => el.classList.remove('vizibil'), ms + 600);
}
function actualizeazaStareVoce() {
  const el = $('#stareVoce'); if (!el) return;
  el.innerHTML = Voce.voce
    ? `Voce: <b>${esc(Voce.voce.name)}</b>`
    : 'Nu există voce română în acest browser: textul rostit apare ca subtitrare în cadru.';
  if (rt.ecran === 'parinte' && rt.parSec === 'voce') randeazaParinte();
}

/* ---------------------------------------------------------------- sunete (WebAudio) */
const Sunet = {
  ctx: null,
  asigura() {
    if (navigator.userActivation && !navigator.userActivation.hasBeenActive) return null;  /* fără gest real: tăcere, fără avertismente */
    if (!this.ctx) { const AC = window.AudioContext || window.webkitAudioContext; if (!AC) return null; this.ctx = new AC(); }
    if (this.ctx.state === 'suspended') this.ctx.resume();
    return this.ctx;
  },
  ton(c, { tip = 'sine', f0, f1, t = 0, d = .15, g = .4, a = .005, vib = 0, vibF = 12 }) {
    const t0 = c.currentTime + t, o = c.createOscillator(), gn = c.createGain();
    o.type = tip; o.frequency.setValueAtTime(f0, t0);
    if (f1) o.frequency.exponentialRampToValueAtTime(f1, t0 + d * .8);
    if (vib) { const l = c.createOscillator(), lg = c.createGain(); l.frequency.value = vibF; lg.gain.value = vib; l.connect(lg).connect(o.frequency); l.start(t0); l.stop(t0 + d + .05); }
    const v = g * S.setari.volButoane;
    gn.gain.setValueAtTime(0.0001, t0);
    gn.gain.exponentialRampToValueAtTime(Math.max(v, .0002), t0 + a);
    gn.gain.exponentialRampToValueAtTime(0.0001, t0 + d);
    o.connect(gn).connect(c.destination); o.start(t0); o.stop(t0 + d + .05);
  },
  clopot(c, f, t, g = .25) { [[1, 1, .9], [2.76, .35, .45], [5.4, .15, .25]].forEach(([m, gg, d]) => this.ton(c, { f0: f * m, t, d, g: g * gg, a: .003 })); },
  canta(set, fel = 'arm') {
    if (!set || set === 'fara' || S.setari.volButoane <= 0) return;
    const c = this.asigura(); if (!c) return;
    const go = fel === 'go';
    switch (set) {
      case 'bule':
        this.ton(c, { f0: 380, f1: 980, d: .1, g: .5 });
        if (go) this.ton(c, { f0: 520, f1: 1350, t: .09, d: .1, g: .45 });
        break;
      case 'xilofon': {
        const n = [523.25, 587.33, 659.25, 783.99, 880];
        const f = go ? 1046.5 : n[rand(0, 4)];
        this.ton(c, { tip: 'triangle', f0: f, d: .45, g: .5, a: .002 }); this.ton(c, { f0: f * 4, d: .12, g: .08, a: .002 });
        if (go) this.ton(c, { tip: 'triangle', f0: 1318.5, t: .11, d: .5, g: .45, a: .002 });
        break; }
      case 'animalute':
        this.ton(c, { f0: 1800, f1: 2700, d: .07, g: .25 }); this.ton(c, { f0: 1900, f1: 2900, t: .1, d: .07, g: .25 });
        if (go) this.ton(c, { f0: 2100, f1: 3200, t: .2, d: .08, g: .25 });
        break;
      case 'boing':
        this.ton(c, { f0: 130, f1: 420, d: .32, g: .5, vib: 28, vibF: 14 });
        if (go) this.ton(c, { f0: 200, f1: 620, t: .2, d: .3, g: .4, vib: 30, vibF: 16 });
        break;
      case 'clopotei':
        this.clopot(c, go ? 1568 : 1318.5, 0);
        if (go) this.clopot(c, 2093, .12, .2);
        break;
    }
  },
  bravo() {
    const set = P().sunete; if (set === 'fara' || S.setari.volButoane <= 0) return;
    const c = this.asigura(); if (!c) return;
    [523.25, 659.25, 783.99, 1046.5].forEach((f, i) => this.ton(c, { tip: 'triangle', f0: f, t: i * .1, d: .5, g: .35, a: .004 }));
  }
};

/* ---------------------------------------------------------------- „ascultă, apoi apasă” */
let armat = null, armatLa = 0, tArm = null;
function dezarmeaza() { if (armat) armat.classList.remove('is-armed'); armat = null; clearTimeout(tArm); }
function armeaza(el) {
  dezarmeaza();
  armat = el; armatLa = performance.now();
  el.style.setProperty('--arm-duration', S.setari.fereastra + 's');
  el.classList.remove('is-armed'); void el.offsetWidth; el.classList.add('is-armed');
  tArm = setTimeout(() => { if (armat === el) dezarmeaza(); }, S.setari.fereastra * 1000);
}
function eticheta(el) { return el.dataset.say || el.getAttribute('aria-label') || el.textContent.trim(); }
function apasaNav(el) {
  if (el.classList.contains('is-disabled')) return;
  const set = P().sunete;
  const mod = el.hasAttribute('data-imediat') ? 'imediat' : S.setari.mod;
  if (mod === 'imediat') { dezarmeaza(); Sunet.canta(set, 'go'); activeaza(el, {}); return; }
  if (mod === 'o') { dezarmeaza(); Sunet.canta(set, 'go'); Voce.taci(); activeaza(el, {}); return; }
  if (mod === 'o+rostire') { dezarmeaza(); Sunet.canta(set, 'go'); Voce.spune(eticheta(el)); activeaza(el, { coada: true }); return; }
  /* două atingeri */
  if (armat === el) {
    if (performance.now() - armatLa < 450 || Voce.blocheaza) return;  /* anti-atingeri rapide / încă vorbește */
    dezarmeaza(); Sunet.canta(set, 'go'); activeaza(el, {});
    return;
  }
  armeaza(el); Sunet.canta(set, 'arm');
  Voce.spune(eticheta(el) + (el.dataset.sayExtra ? ' ' + el.dataset.sayExtra : ''));
}
function activeaza(el, o) {
  const d = el.dataset;
  if (d.fn) { FN[d.fn](el, o); return; }
  const opt = Object.assign({}, o);
  if (d.inapoi) opt.inapoi = d.inapoi;
  if (d.inainte) opt.inainte = d.inainte;
  go(d.nav, opt);
}

/* ---------------------------------------------------------------- rutare */
const ECR = {};
const ACTIVITATI = ['traseu', 'fisa', 'colorat', 'telefon', 'joaca', 'album', 'apel'];
function seteazaHash(id) {
  try { history.replaceState(null, '', '#ecran=' + id); } catch (e) { /* file:// în unele browsere */ }
  $$('#meniu a').forEach(a => a.classList.toggle('is-selected', a.dataset.id === id));
}
function afiseaza(id, o = {}) {
  const def = ECR[id], el = $('#ecran-' + id);
  if (def.overlay) { rt.overlay = id; }
  else { $$('.ecran.activ').forEach(e => e.classList.remove('activ')); rt.overlay = null; rt.ecran = id; }
  el.innerHTML = def.render(o);
  el.classList.add('activ');
  if (def.dupa) def.dupa(el, o);
  seteazaHash(id);
  if (!o.tacut && def.vorbeste) { const t = def.vorbeste(o); if (t) Voce.spune(t, { coada: !!o.coada }); }
}
function go(id, o = {}) {
  if (!ECR[id]) id = 'profiluri';
  dezarmeaza();
  if (!o.coada) Voce.taci();
  if (id === 'acasa' && rt.pauzaUrm) { rt.pauzaUrm = false; rt.unJocRamas = false; id = 'pauza'; }
  if (rt.unJocRamas && ACTIVITATI.includes(id)) rt.pauzaUrm = true;
  const def = ECR[id];
  if (def.overlay && (!rt.ecran || o.dinHash)) afiseaza(o.inapoi || 'profiluri', { tacut: true });
  if (def.overlay && rt.overlay && rt.overlay !== id) $('#ecran-' + rt.overlay).classList.remove('activ');
  afiseaza(id, o);
}
function repeta() { const def = ECR[rt.overlay || rt.ecran]; if (def && def.instr) Voce.spune(def.instr()); }

/* ---------------------------------------------------------------- bucăți comune */
const portret = (key, cls = '') => {
  const a = AV[key] || EDU[key]; if (!a) return '';
  return `<span class="portret ${cls}" style="--cx:${a.cx};--cy:${a.cy};--k:${a.k}"><img src="${BAZA + a.src}" alt="" draggable="false"></span>`;
};
const eduSrc = () => BAZA + EDU[P().edu.look].src;
const butAcasa = (c = 'colt-st') => `<button class="buton-fix armabil ${c}" data-nav="acasa" data-say="Acasă" aria-label="Acasă">${ic('acasa')}</button>`;
const butRepeta = (c = 'colt-dr') => `<button class="buton-fix buton-fix--repeta ${c}" data-fn="repeta" data-imediat aria-label="Repetă">${ic('repeta')}</button>`;
const unde = '<span class="unde"><i></i><i></i><i></i></span>';
const vorbireMica = (text, stil = '') => `<div class="vorbire abs" style="--avatar-size:104px;align-items:center;${stil}">
  <span class="avatar-edu">${portret(P().edu.look)}</span><div class="bula">${text}${unde}</div></div>`;
function decorIarna() {
  return `<div class="deal" style="left:-220px;bottom:-300px;width:980px;height:440px"></div>
  <div class="deal" style="right:-260px;bottom:-330px;width:1100px;height:440px"></div>
  <div class="brad" style="left:470px;bottom:96px"></div><div class="brad mic" style="left:560px;bottom:110px"></div>
  <div class="fulg" style="left:300px;top:250px"></div><div class="fulg m" style="left:420px;top:330px"></div><div class="fulg l" style="left:660px;top:46px"></div>
  <div class="fulg m" style="left:860px;top:72px"></div><div class="fulg" style="left:1060px;top:300px"></div><div class="fulg m" style="left:380px;top:80px"></div>
  <div class="fulg l" style="left:1180px;top:420px"></div><div class="fulg m" style="left:720px;top:560px"></div>`;
}
function tastatura(fn) {
  return `<div class="tastatura-mare">${TASTE.map(t => t === '⌫'
    ? `<button class="tasta tasta--sterge" data-tap="${fn}" data-k="⌫" aria-label="Șterge">${ic('inapoi')}</button>`
    : `<button class="tasta" data-tap="${fn}" data-k="${t}">${t}</button>`).join('')}</div>`;
}
function scrieTasta(val, k) {
  if (k === '⌫') return val.slice(0, -1);
  if (val.length >= 14) return val;
  const lit = val.length === 0 || /[\s-]$/.test(val) ? k : k.toLocaleLowerCase('ro');
  return val + lit;
}
function confetti() {
  if (matchMedia('(prefers-reduced-motion: reduce)').matches) return;
  const loc = $('.ecrane'), cul = ['--primary', '--secondary', '--tertiary', '--hint', '--accent-2', '--accent-3', '--accent-6', '--accent-5'];
  for (let i = 0; i < 46; i++) {
    const d = document.createElement('i');
    d.className = 'confetti';
    d.style.left = rand(200, 1080) + 'px'; d.style.top = rand(-40, 120) + 'px';
    d.style.background = `var(${cul[i % cul.length]})`;
    d.style.animationDelay = (Math.random() * .35).toFixed(2) + 's';
    d.style.setProperty('--dx', rand(-120, 120) + 'px');
    loc.appendChild(d);
    setTimeout(() => d.remove(), 2200);
  }
}

/* ================================================================ ECRANE */

/* 1 · Alege profilul */
ECR.profiluri = {
  render() {
    const ps = S.profiluri;
    return `<div class="s1 fundal"></div>${decorIarna()}
    <img class="figura mascota-start" src="${BAZA}vulpita.svg" alt="">
    <div class="titlu-start"><div class="t-display-l">Jocul Carlei</div><div class="t-headline-s t-variant">Cine se joacă azi?</div></div>
    ${butRepeta()}
    <div class="carduri-profil ${ps.length > 3 ? 'multe' : ''}">
      ${ps.map(p => `<button class="profil-card armabil" data-fn="alegeProfil" data-id="${p.id}" data-say="${esc(p.nume)}">
        <span class="avatar" style="--fav:var(${CUL[p.culoare].v})">${portret(p.avatar)}</span>
        <span class="nume">${esc(p.nume)}</span><span class="t-label-m t-variant">${p.varsta} ani</span></button>`).join('')}
      ${ps.length < 6 ? `<button class="profil-card profil-card--nou armabil" data-nav="poarta" data-inapoi="profiluri" data-inainte="profil-nou" data-say="Profil nou">
        <span class="avatar">${ic('plus')}</span><span class="nume">Profil nou</span><span class="t-label-m t-variant">cu un adult</span></button>` : ''}
    </div>
    <button class="buton-fix armabil colt-dj" data-nav="poarta" data-inapoi="profiluri" data-inainte="parinte" data-say="Pentru părinți" aria-label="Pentru părinți">${ic('lacat')}</button>`;
  },
  vorbeste() { return 'Bună! Cine se joacă azi? Atinge poza ta.'; },
  instr() { return 'Atinge poza ta o dată ca să auzi numele, apoi încă o dată ca să intri.'; }
};

/* 2 · Poarta pentru părinte (suprapusă peste ecranul de unde vine) */
ECR.poarta = {
  overlay: true,
  render(o) {
    rt.poarta = { inainte: o.inainte || 'parinte', inapoi: o.inapoi || rt.ecran || 'profiluri' };
    const a = rand(11, 49), b = rand(11, 49), c = a + b;
    const dist = amesteca([c + 1, c - 1, c + 10, c - 10, c + 11, c - 11].filter(v => v > 0)).slice(0, 3);
    rt.poarta.q = `${a} plus ${b}`;
    return `<div class="poarta-loc"><div class="poarta">
      <div class="poarta-cap">${ic('lacat', 'ico--inline')} Pentru părinți</div>
      <div class="poarta-intrebare">${a} + ${b} = ?</div>
      <div class="poarta-variante">${amesteca([c, ...dist]).map(v =>
        `<button class="buton-mare" data-tap="raspunsPoarta" data-ok="${v === c ? 1 : 0}"><span class="cifra">${v}</span></button>`).join('')}</div>
      <div class="poarta-nota">Roagă un adult să te ajute.</div></div></div>
      <button class="buton-fix colt-dr" data-fn="inchidePoarta" data-imediat aria-label="Închide">${ic('inchide')}</button>`;
  },
  vorbeste() { return `Roagă un adult să te ajute. Cât fac ${rt.poarta.q}?`; },
  instr() { return `Roagă un adult să te ajute. Cât fac ${rt.poarta.q}?`; }
};

/* 3 · Profil nou (după poartă) — 3 pași; tot aici se editează un profil din zona părintelui */
function pnNou(edit) {
  const p = edit ? S.profiluri.find(x => x.id === edit) : null;
  rt.pn = p ? { pas: 1, editId: p.id, nume: p.nume, varsta: p.varsta, gen: p.gen, avatar: p.avatar, culoare: p.culoare }
           : { pas: 1, editId: null, nume: '', varsta: null, gen: null, avatar: null, culoare: 'piersica' };
}
ECR['profil-nou'] = {
  render(o) {
    if (!rt.pn || o.inainte || o.dinHash || o.nou) pnNou(o.edit);
    if (o.pas) { rt.pn.pas = +o.pas; if (rt.pn.pas > 1 && !rt.pn.nume) Object.assign(rt.pn, { nume: 'Ilinca', varsta: 4, gen: 'f' }); }
    return `<div id="pnLoc"></div>`;
  },
  dupa() { randeazaPN(); },
  vorbeste() { return PN_INSTR[rt.pn.pas]; },
  instr() { return PN_INSTR[rt.pn.pas]; }
};
const PN_INSTR = { 1: 'Scrie numele copilului sau alege-l din listă.', 2: 'Câți ani are? Și este băiețel sau fetiță?', 3: 'Alege un avatar și culoarea preferată.' };
function randeazaPN() {
  const d = rt.pn, loc = $('#pnLoc');
  const titlu = d.editId ? 'Schimbă profilul' : 'Profil nou';
  const pasi = [1, 2, 3].map(i => `<span class="pn-punct ${i === d.pas ? 'is-on' : i < d.pas ? 'is-done' : ''}"></span>`).join('');
  const poateUrm = d.pas === 1 ? d.nume.trim().length > 0 : d.pas === 2 ? (d.varsta && d.gen) : true;
  const urm = d.pas < 3
    ? `<button class="buton-mare colt-dr pn-urm ${poateUrm ? '' : 'is-disabled'}" data-fn="pnUrm" data-imediat data-say="Mai departe">${ic('dreapta')}Mai departe</button>`
    : `<button class="buton-mare colt-dr pn-urm" data-fn="pnSalveaza" data-imediat data-say="Salvează">${ic('bifa')}Salvează</button>`;
  let corp = '';
  if (d.pas === 1) {
    corp = `<div class="search-bar pn-camp">${ic('cauta', 'ico--lg')}<span class="q ${d.nume ? 'has-value' : ''}" id="pnNume">${d.nume ? esc(d.nume) : 'Scrie sau alege un nume'}</span></div>
      <div class="pn-sugestii" id="pnSug"></div>${tastatura('pnTasta')}`;
  } else if (d.pas === 2) {
    corp = `<div class="pn-sec" style="top:184px"><div class="t-headline-s">Câți ani are?</div>
      <div class="pn-rand">${[3, 4, 5, 6].map(v => `<button class="buton-mare buton-mare--160 buton-mare--suprafata ${d.varsta === v ? 'ales' : ''}" data-tap="pnVarsta" data-v="${v}"><span class="cifra">${v}</span>ani</button>`).join('')}</div></div>
      <div class="pn-sec" style="top:440px"><div class="t-headline-s">Băiețel sau fetiță?</div>
      <div class="pn-rand">${[['m', 'baietel', 'Băiețel'], ['f', 'fetita', 'Fetiță']].map(([v, a, l]) =>
        `<button class="buton-mare buton-mare--suprafata pn-gen ${d.gen === v ? 'ales' : ''}" data-tap="pnGen" data-v="${v}">${portret(a)}<span>${l}</span></button>`).join('')}
        <span class="t-body-s t-variant pn-nota">Doar pentru cum îl laudă educatoarea<br>(„harnic” / „harnică”). Culorile și jocurile sunt aceleași.</span></div></div>`;
  } else {
    if (!d.avatar) d.avatar = d.gen === 'm' ? 'baietel' : 'fetita';
    corp = `<div class="pn-sec" style="top:184px"><div class="t-headline-s">Avatarul</div>
      <div class="pn-rand">${Object.keys(AV).map(k => `<button class="pn-avatar ${d.avatar === k ? 'ales' : ''}" data-tap="pnAvatar" data-v="${k}" aria-label="${AV[k].n}" style="--fav:var(${CUL[d.culoare].v})">${portret(k)}</button>`).join('')}</div></div>
      <div class="pn-sec" style="top:440px"><div class="t-headline-s">Culoarea preferată</div>
      <div class="pn-rand pn-culori">${Object.keys(CUL).map(k => `<button class="bulina ${d.culoare === k ? 'is-selected' : ''}" data-tap="pnCuloare" data-v="${k}" aria-label="${CUL[k].n}" style="--sw:var(${CUL[k].v})"><span class="pata"></span><span class="bifa">${ic('bifa')}</span></button>`).join('')}</div></div>`;
  }
  loc.innerHTML = `<button class="buton-fix colt-st" data-fn="pnInapoi" data-imediat aria-label="Înapoi">${ic('inapoi')}</button>
    <div class="pn-cap"><div class="t-headline-m">${titlu}</div><div class="pn-pasi">${pasi}</div></div>${urm}${corp}`;
  if (d.pas === 1) randeazaSugestii();
}
function randeazaSugestii() {
  const q = fara(rt.pn.nume.trim());
  const l = NUME_COPII.filter(n => !q || fara(n).startsWith(q));
  const lista = l.length ? l : [];
  $('#pnSug').innerHTML = lista.map(n => `<button class="buton-mare buton-mare--suprafata pn-sug ${n === rt.pn.nume ? 'ales' : ''}" data-tap="pnAlegeNume" data-v="${n}">${n}</button>`).join('')
    || `<div class="t-body-l t-variant pn-gol">Niciun nume din listă. Numele scris se păstrează așa.</div>`;
  const n = $('#pnNume'); n.textContent = rt.pn.nume || 'Scrie sau alege un nume'; n.classList.toggle('has-value', !!rt.pn.nume);
  const u = $('.pn-urm'); if (u) u.classList.toggle('is-disabled', !rt.pn.nume.trim());
}

/* 4 · Intro (prima pornire) */
ECR.intro = {
  render() {
    return `<div class="s1 fundal"></div>${decorIarna()}
    <img class="figura edu-intro" src="${eduSrc()}" alt="">
    ${butRepeta()}
    <div class="abs intro-bula"><div class="bula">Bună! Eu sunt doamna educatoare ${esc(P().edu.nume)}.<span class="bula-sub">Atinge o dată ca să auzi, încă o dată ca să intri!</span>${unde}</div></div>
    <div class="abs intro-demo">
      <button class="buton-mare buton-mare--160 armabil" data-fn="introGata" data-say="Hai să ne jucăm!" data-say-extra="Acum mai atinge o dată!">${ic('stea')}Hai să ne jucăm!</button>
      <div class="mana" aria-hidden="true"><i class="unda u1"></i><i class="unda u2"></i>
        <svg viewBox="0 0 140 152"><path d="M46 12c0-6 5-10 10-10s10 4 10 10v52l6-2c5-14 22-12 22 0l4-1c6-10 20-7 20 4v4c8-5 17 0 17 9v26c0 26-18 44-44 44H78c-18 0-30-8-38-22L16 86c-4-8 2-16 10-15 5 0 9 3 12 7l8 10z"/></svg>
      </div>
    </div>`;
  },
  vorbeste() { return `Bună, ${P().nume}! Eu sunt doamna educatoare ${P().edu.nume}. Atinge o dată ca să auzi, încă o dată ca să intri!`; },
  instr() { return 'Atinge butonul o dată ca să auzi ce face. Apoi încă o dată ca să intri!'; }
};

/* 5 · Acasă */
ECR.acasa = {
  sub() {
    if (rt.unJocRamas) return 'Încă un joc și apoi facem pauză.';
    if (rt.fisaGata) return `Ești foarte ${g('harnică', 'harnic')}! Ce facem acum?`;
    return 'Ce vrei să facem azi?';
  },
  render() {
    return `<div class="s1 fundal"></div>${decorIarna()}
    <div class="abs bula-acasa"><div class="bula">Bună, ${esc(P().nume)}!<span class="bula-sub">${this.sub()}</span>${unde}</div></div>
    <img class="figura edu-acasa" src="${eduSrc()}" alt="">
    ${butRepeta()}
    <div class="intrari">
      <div class="rand">
        <button class="buton-mare buton-mare--160 armabil" data-nav="traseu" data-say="Fișele zilei">${ic('fise')}Fișele zilei</button>
        <button class="buton-mare buton-mare--160 buton-mare--tonal armabil" data-nav="colorat" data-say="Colorează">${ic('pensula')}Colorează</button>
        <button class="buton-mare buton-mare--160 buton-mare--tonal armabil" data-nav="joaca" data-say="Joacă-te">${ic('joc')}Joacă-te</button>
      </div>
      <div class="rand r2">
        <button class="buton-mare buton-mare--160 buton-mare--tonal armabil" data-nav="telefon" data-say="Telefonul">${ic('telefon')}Telefonul</button>
        <button class="buton-mare buton-mare--160 buton-mare--tonal armabil" data-nav="album" data-say="Albumul meu">${ic('album')}Albumul meu</button>
      </div>
    </div>
    <div class="colt-jos">
      <button class="buton-mare buton-mare--suprafata armabil" data-nav="profiluri" data-say="Schimbă copilul">${ic('schimba')}Schimbă copilul</button>
      <button class="buton-mare buton-mare--suprafata armabil" data-nav="setari" data-say="Setările mele">${ic('setari')}Setările mele</button>
    </div>`;
  },
  vorbeste() { return `Bună, ${P().nume}! ${this.sub()}`; },
  instr() { return `${this.sub()} Atinge un buton o dată ca să auzi, încă o dată ca să intri.`; }
};

/* 6 · Setările mele (copil, fără poartă) */
ECR.setari = {
  render(o) {
    if (o.tab) rt.setTab = o.tab;
    return `${butAcasa()}${butRepeta()}
    <div class="set-titlu t-headline-l">Setările mele</div>
    <div class="set-file">
      ${[['edu', 'Doamna educatoare', 'profil'], ['avatar', 'Avatarul meu', 'stea'], ['sunete', 'Sunetele', 'repeta']].map(([k, l, i]) =>
        `<button class="buton-mare ${rt.setTab === k ? '' : 'buton-mare--suprafata'}" data-tap="setTab" data-v="${k}" data-say="${l}">${ic(i)}${l}</button>`).join('')}
    </div>
    <div class="set-panou" id="setPanou"></div>`;
  },
  dupa() { randeazaSetari(); },
  vorbeste() { return 'Aici alegi cum arată doamna educatoare, cum o cheamă, avatarul tău și sunetele.'; },
  instr() { return { edu: 'Alege cum arată doamna educatoare și cum o cheamă.', avatar: 'Alege avatarul tău și culoarea ta.', sunete: 'Alege sunetul butoanelor. Fiecare sună când îl atingi.' }[rt.setTab]; }
};
function randeazaSetari() {
  const p = P(), loc = $('#setPanou');
  if (rt.scrie) {
    loc.innerHTML = '';
    $('#ecran-setari').insertAdjacentHTML('beforeend', `<div class="set-scrie" id="setScrie">
      <button class="buton-fix colt-st" data-tap="scrieRenunta" aria-label="Înapoi">${ic('inapoi')}</button>
      <div class="search-bar pn-camp scrie-camp">${ic('creion', 'ico--lg')}<span class="q has-value" id="scrieVal">${esc(rt.scrie.val) || '&nbsp;'}</span></div>
      <button class="buton-mare colt-dr ${rt.scrie.val.trim() ? '' : 'is-disabled'}" id="scrieGata" data-tap="scrieGata">${ic('bifa')}Gata</button>
      ${tastatura('scrieTasta')}</div>`);
    return;
  }
  const sc = $('#setScrie'); if (sc) sc.remove();
  if (rt.setTab === 'edu') {
    const nume = NUME_EDU.includes(p.edu.nume) ? NUME_EDU : [p.edu.nume, ...NUME_EDU];
    loc.innerHTML = `<div class="t-title-l">Cum arată</div>
      <div class="set-edu">${[1, 2, 3, 4].map(n => `<button class="buton-mare buton-mare--suprafata card-edu ${p.edu.look === n ? 'ales' : ''}" data-tap="setEduLook" data-v="${n}" aria-label="Înfățișarea ${n}">${portret(n, 'portret--patrat')}</button>`).join('')}</div>
      <div class="t-title-l">Cum o cheamă</div>
      <div class="set-nume">
        <button class="buton-mare buton-mare--tonal nume-edu" data-tap="scrieDeschide" data-say="Scrie alt nume">${ic('creion')}Scrie alt nume</button>
        ${nume.map(n => `<button class="buton-mare buton-mare--suprafata nume-edu ${p.edu.nume === n ? 'ales' : ''}" data-tap="setEduNume" data-v="${esc(n)}">${esc(n)}</button>`).join('')}
      </div>`;
  } else if (rt.setTab === 'avatar') {
    loc.innerHTML = `<div class="t-title-l">Avatarul meu</div>
      <div class="set-av">${Object.keys(AV).map(k => `<button class="pn-avatar ${p.avatar === k ? 'ales' : ''}" data-tap="setAvatar" data-v="${k}" aria-label="${AV[k].n}" style="--fav:var(${CUL[p.culoare].v})">${portret(k)}</button>`).join('')}</div>
      <div class="t-title-l">Culoarea mea</div>
      <div class="set-cul">${Object.keys(CUL).map(k => `<button class="bulina ${p.culoare === k ? 'is-selected' : ''}" data-tap="setCuloare" data-v="${k}" aria-label="${CUL[k].n}" style="--sw:var(${CUL[k].v})"><span class="pata"></span><span class="bifa">${ic('bifa')}</span></button>`).join('')}</div>`;
  } else {
    loc.innerHTML = `<div class="t-title-l">Sunetele butoanelor</div>
      <div class="set-sunete">${SETURI.map(([k, l]) => `<button class="buton-mare buton-mare--160 ${p.sunete === k ? '' : 'buton-mare--suprafata'} ${p.sunete === k ? 'ales' : ''}" data-tap="setSunet" data-v="${k}">${ic(k === 'fara' ? 'inchide' : 'repeta')}${l}</button>`).join('')}</div>`;
  }
}

/* 7 · Zona părintelui (după poartă) — componente M3 de 48 dp */
ECR.parinte = {
  render(o) {
    if (o.sec) rt.parSec = o.sec;
    return `<div class="par">
      <div class="topbar"><button class="btn btn--tonal" data-tap="parIesi">${ic('inapoi')}Înapoi la joc</button>
        <div class="tb-t">Zona părintelui</div><span class="chip chip--assist">${ic('lacat')}după poartă</span></div>
      <div class="par-corp"><nav class="drawer" id="parNav"></nav><div class="par-cont" id="parCont"></div></div>
      <div id="parDialog"></div></div>`;
  },
  dupa() { randeazaParinte(); },
  vorbeste() { return null; },
  instr() { return 'Zona părintelui.'; }
};
const PAR_SEC = [['interactiune', 'Interacțiune', 'joc'], ['voce', 'Vocea', 'repeta'], ['sunete', 'Sunete', 'stea'],
  ['profiluri', 'Profiluri', 'profil'], ['timp', 'Timp de joc', 'ceas'], ['despre', 'Despre', 'mai-mult']];
const seg = (k, opt, val, dis) => `<div class="segmented ${dis ? 'is-off' : ''}">${opt.map(([v, l]) =>
  `<button class="seg ${String(v) === String(val) ? 'is-selected' : ''}" data-tap="parSet" data-k="${k}" data-v="${v}">${String(v) === String(val) ? ic('bifa') : ''}${l}</button>`).join('')}</div>`;
const slider = (k, min, max, step, val, fmt) => `<div class="slider-rand"><div class="slider" style="--b:${((val - min) / (max - min) * 100).toFixed(1)}%">
  <div class="rail"></div><div class="fill"></div><div class="thumb"></div>
  <input class="slider-in" type="range" min="${min}" max="${max}" step="${step}" value="${val}" data-k="${k}" data-min="${min}" data-max="${max}" data-fmt="${fmt}" aria-label="${k}"></div>
  <span class="t-label-l slider-val">${FMT[fmt](val)}</span></div>`;
const FMT = { pct: v => Math.round(v * 100) + '%', x: v => (+v).toFixed(2).replace('.', ',') + '×' };
const rand2 = (eti, ajut, ctl) => `<div class="par-rand"><div><div class="par-eticheta">${eti}</div>${ajut ? `<div class="par-ajutor">${ajut}</div>` : ''}</div>${ctl}</div>`;
function randeazaParinte() {
  const s = S.setari;
  $('#parNav').innerHTML = `<h4>Setări</h4>` + PAR_SEC.map(([k, l, i]) =>
    `<div class="drawer-item ${rt.parSec === k ? 'is-selected' : ''}" data-tap="parSec" data-v="${k}" role="button">${ic(i)}${l}</div>`).join('');
  let h = '';
  switch (rt.parSec) {
    case 'interactiune': {
      const desc = { doua: 'Prima atingere rostește numele butonului și pornește inelul; a doua atingere pe același buton, în fereastră, îl deschide. Atingerile prea rapide (sub 450 ms) sau date cât vorbește educatoarea sunt ignorate.',
        o: 'O singură atingere deschide imediat, fără rostire.', 'o+rostire': 'O singură atingere deschide imediat; numele butonului se rostește în timp ce se schimbă ecranul.' }[s.mod];
      h = `<h2 class="t-headline-s">Interacțiune</h2>
        <div class="card card--outlined">
          ${rand2('Cum se apasă butoanele', desc, '')}
          ${seg('mod', [['doua', 'Două atingeri'], ['o', 'O atingere'], ['o+rostire', 'O atingere + rostire']], s.mod)}
          <hr class="divider">
          ${rand2('Fereastra pentru a doua atingere', s.mod === 'doua' ? 'Cât timp rămâne butonul „armat” (inelul se golește).' : 'Se folosește doar la „Două atingeri”.', seg('fereastra', [[3, '3 s'], [4, '4 s'], [5, '5 s']], s.fereastra, s.mod !== 'doua'))}
        </div>
        <div class="card card--filled par-demo">
          ${rand2('Încearcă aici', 'Butonul de mărimea celor pentru copil, cu setarea de mai sus.', `<button class="buton-mare armabil" data-fn="demoPar" data-say="Încearcă">${ic('stea')}Încearcă</button>`)}
        </div>`;
      break; }
    case 'voce': {
      const v = Voce.voce;
      h = `<h2 class="t-headline-s">Vocea</h2>
        <div class="card card--outlined">
          <div class="list-item list-item--2" style="padding:0;cursor:default"><span class="lead">${ic('repeta', 'ico--inline')}</span>
            <div class="txt"><div class="h">Vocea română: instalată</div><div class="s">Motor: Google Speech Services · ro-RO · voce feminină (machetă)</div></div>
            <span class="chip chip--filter is-selected">${ic('bifa')}instalată</span></div>
          <div class="par-ajutor">În prototip se folosește vocea browserului: ${v ? `<b>${esc(v.name)}</b> (${esc(v.lang)})` : '<b>nu există voce română</b> — textul apare ca subtitrare'}.</div>
          <hr class="divider">
          ${rand2('Viteză', 'Puțin mai lent decât normal e mai ușor de urmărit.', slider('viteza', .6, 1.2, .05, s.viteza, 'x'))}
          ${rand2('Ton', '', slider('ton', .8, 1.4, .05, s.ton, 'x'))}
          <div class="row"><button class="btn btn--filled" data-tap="parExemplu">${ic('repeta')}Ascultă un exemplu</button>
            <button class="btn btn--outlined is-disabled">Instalează vocea română</button></div>
        </div>`;
      break; }
    case 'sunete':
      h = `<h2 class="t-headline-s">Sunete</h2>
        <div class="card card--outlined">
          ${rand2('Vocea educatoarei', '', slider('volVoce', 0, 1, .05, s.volVoce, 'pct'))}
          ${rand2('Sunetele butoanelor', `Setul îl alege copilul în „Setările mele” (acum: ${SETURI.find(x => x[0] === P().sunete)[1]}).`, slider('volButoane', 0, 1, .05, s.volButoane, 'pct'))}
          ${rand2('Muzica de fundal', 'Scade singură cât vorbește educatoarea. (Machetă: fără muzică în prototip.)', slider('volMuzica', 0, 1, .05, s.volMuzica, 'pct'))}
          <label class="ctl" data-tap="parComuta" data-k="muzica"><span class="hit"><span class="switch ${s.muzica ? 'is-on' : ''}"></span></span>Muzică de fundal pornită</label>
        </div>`;
      break;
    case 'profiluri':
      h = `<h2 class="t-headline-s">Profiluri</h2>
        <div class="list">${S.profiluri.map(p => `<div class="list-item list-item--2" style="cursor:default">
          <span class="lead lead-av" style="--fav:var(${CUL[p.culoare].v})">${portret(p.avatar)}</span>
          <div class="txt"><div class="h">${esc(p.nume)}</div><div class="s">${p.varsta} ani · ${p.gen === 'f' ? 'fetiță' : 'băiețel'} · educatoarea ${esc(p.edu.nume)}</div></div>
          <button class="icon-btn" data-tap="parEditeaza" data-v="${p.id}" aria-label="Editează" title="Editează">${ic('creion')}</button>
          <button class="icon-btn" data-tap="parSterge" data-v="${p.id}" aria-label="Șterge" title="Șterge">${ic('inchide')}</button></div>`).join('<hr class="divider divider--inset">')}</div>
        <div class="row">${S.profiluri.length < 6 ? `<button class="btn btn--filled" data-tap="parAdauga">${ic('plus')}Adaugă profil</button>` : ''}
          <span class="par-ajutor">${S.profiluri.length} din 6 profiluri. Ștergerea cere confirmare dublă.</span></div>`;
      break;
    case 'timp':
      h = `<h2 class="t-headline-s">Timp de joc</h2>
        <div class="card card--outlined">
          ${S.profiluri.map(p => rand2(esc(p.nume), `${p.varsta} ani · limită zilnică`, seg('limita:' + p.id, [[15, '15 min'], [20, '20 min'], [25, '25 min'], [30, '30 min']], p.limita))).join('<hr class="divider">')}
          <hr class="divider">
          <label class="ctl" data-tap="parComuta" data-k="memento"><span class="hit"><span class="switch ${s.memento ? 'is-on' : ''}"></span></span>Memento de pauză</label>
          <div class="par-ajutor">La final: „Încă un joc și apoi facem pauză”, apoi ecranul de pauză. Se continuă doar trecând de poartă. Limita se resetează a doua zi.</div>
          <div class="row"><button class="btn btn--outlined" data-tap="parDemoPauza">${ic('ceas')}Arată „Încă un joc”</button></div>
        </div>`;
      break;
    case 'despre':
      h = `<h2 class="t-headline-s">Despre</h2>
        <div class="card card--outlined">
          <div class="par-eticheta">Jocul Carlei · prototip de design 0.1</div>
          <div class="par-ajutor">Fără reclame, fără urmărire, fără conturi. Datele copilului rămân pe tabletă.</div>
          <hr class="divider">
          <div class="par-ajutor">Personaje: Recraft (plan plătit, drepturi comerciale). Iconițe: set propriu. Fonturi: Andika și Baloo 2 (SIL OFL). Sunete: sintetizate.</div>
          <div class="row"><button class="btn btn--text">Politica de confidențialitate</button><button class="btn btn--text">Licențe</button></div>
        </div>`;
      break;
  }
  $('#parCont').innerHTML = h;
  randeazaDialog();
}
function randeazaDialog() {
  const loc = $('#parDialog'); if (!loc) return;
  const d = rt.dialog;
  if (!d) { loc.innerHTML = ''; return; }
  const p = S.profiluri.find(x => x.id === d.id);
  const [titlu, corp, nu, da] = d.pas === 1
    ? [`Ștergi profilul lui ${esc(p.nume)}?`, 'Se pierd nivelul, desenele și stickerele din acest profil.', 'Renunță', 'Șterge']
    : ['Sigur?', `Profilul lui ${esc(p.nume)} nu se mai poate recupera după ștergere.`, 'Nu', 'Da, șterge definitiv'];
  loc.innerHTML = `<div class="scrim"></div><div class="dialog-loc"><div class="dialog">
    <div class="d-ico">${ic('inchide', 'ico--lg')}</div><div class="d-h">${titlu}</div><div class="d-b">${corp}</div>
    <div class="d-a"><button class="btn btn--text" data-tap="dlgNu">${nu}</button><button class="btn btn--filled" data-tap="dlgDa">${da}</button></div></div></div>`;
}

/* 8a · Traseul zilei */
const XS = [130, 280, 430, 580, 730, 880, 1030], YS = [600, 440, 600, 440, 600, 440, 600];
ECR.traseu = {
  render(o) {
    if (o.statie != null) rt.statie = +o.statie;
    const cur = rt.statie, gata = cur >= STATII.length;
    let cale = `M ${XS[0]} ${YS[0]}`;
    for (let i = 1; i < XS.length; i++) { const mx = (XS[i - 1] + XS[i]) / 2; cale += ` C ${mx} ${YS[i - 1]}, ${mx} ${YS[i]}, ${XS[i]} ${YS[i]}`; }
    cale += ` C 1110 ${YS[6]}, 1150 520, 1150 400`;
    const st = STATII.map((s, i) => {
      const cls = i < cur ? 'statie--facuta' : i === cur ? 'statie--curenta dom-' + s.dom : 'statie--urmeaza';
      return `<div class="statie-loc" style="left:${XS[i]}px;top:${YS[i]}px"><div class="statie ${cls}">${ic(i < cur ? 'bifa' : s.ic)}</div></div>`;
    }).join('');
    let but = '';
    if (!gata) {
      const sus = YS[cur] > 500, top = sus ? YS[cur] - 76 - 160 : YS[cur] + 76;
      const left = Math.min(Math.max(XS[cur] - 100, 192), 1040);
      but = `<button class="buton-mare buton-mare--160 armabil traseu-but" style="left:${left}px;top:${top}px" data-nav="fisa" data-say="Hai la fișă!">${ic(STATII[cur].ic)}Hai la fișă!</button>`;
    }
    return `<div class="s1 fundal"></div>
      <div class="deal" style="left:-220px;bottom:-330px;width:980px;height:440px"></div><div class="deal" style="right:-260px;bottom:-360px;width:1100px;height:440px"></div>
      <div class="fulg" style="left:300px;top:250px"></div><div class="fulg m" style="left:760px;top:300px"></div><div class="fulg l" style="left:980px;top:200px"></div><div class="fulg m" style="left:520px;top:200px"></div>
      <svg class="traseu-cale" viewBox="0 0 1280 800" aria-hidden="true"><path d="${cale}"/><path class="mijloc" d="${cale}"/></svg>
      <div class="traseu-mare">${st}</div>
      <div class="sticker ${gata ? 'sticker--colectat sticker--nou' : 'sticker--gol'} traseu-sticker">${gata ? `<img class="figura sticker-img" src="${BAZA}vulpita.svg" alt="">` : ic('stea')}</div>
      ${but}${butAcasa()}${butRepeta()}
      ${vorbireMica(this.text(), 'left:192px;top:40px')}`;
  },
  text() {
    const cur = rt.statie;
    if (cur >= STATII.length) return `Ai terminat toate fișele de azi! Ai primit un sticker.`;
    return cur === 0 ? 'Azi avem șapte fișe. Hai la prima!' : `Azi avem șapte fișe. Hai la fișa ${ORDINAL[cur]}!`;
  },
  vorbeste() { return this.text(); },
  instr() { return this.text() + ' Atinge butonul mare de două ori.'; }
};

/* 8b · Fișa „Numără clopoțeii” */
const CLOPOTEL = '<svg class="clopotel" viewBox="0 0 124 140" aria-hidden="true"><path class="corp" d="M62 12c-24 0-38 20-38 46v26l-14 22h104l-14-22V58c0-26-14-46-38-46z"/><circle class="limba" cx="62" cy="120" r="12"/><circle class="limba" cx="62" cy="9" r="7"/></svg>';
ECR.fisa = {
  render(o) {
    const n = o.n ? +o.n : rand(3, 6);
    const opt = n <= 2 ? [1, 2, 3] : n >= 6 ? [5, 6, 7] : [n - 1, n, n + 1];
    rt.fisa = { n, gresite: 0, numarate: 0, gata: false };
    const cur = Math.min(rt.statie, STATII.length - 1);
    const traseu = STATII.slice(0, 6).map((s, i) => `${i ? `<div class="leg ${i <= cur ? 'is-done' : ''}"></div>` : ''}<div class="statie ${i < cur ? 'statie--facuta' : i === cur ? 'statie--curenta dom-' + s.dom : 'statie--urmeaza'}">${ic(i < cur ? 'bifa' : i === cur ? s.ic : 'lacat')}</div>`).join('') +
      `<div class="leg"></div><div class="statie statie--urmeaza">${ic('stea')}</div>`;
    return `<div class="sus">${butAcasa('')}<div class="traseu">${traseu}</div>${butRepeta('')}</div>
      ${vorbireMica('<span id="fisaText">Câți clopoței vezi? Atinge cifra potrivită.</span>', 'left:var(--layout-gutter);top:184px')}
      <div class="zona-joc">${Array.from({ length: n }, (_, i) => `<button class="clopotel-btn" data-tap="numaraClopotel" aria-label="Clopoțel"><span class="nr-clopotel"></span>${CLOPOTEL}</button>`).join('')}</div>
      <div class="raspunsuri">${opt.map(v => `<button class="buton-mare buton-mare--160 buton-mare--domeniu dom-numere" data-tap="raspunsFisa" data-v="${v}" aria-label="${v}"><span class="cifra">${v}</span></button>`).join('')}</div>
      <button class="buton-mare buton-mare--160 armabil fisa-urm" data-fn="fisaGata" data-say="Mai departe" hidden>${ic('dreapta')}Mai departe</button>`;
  },
  vorbeste() { return 'Câți clopoței vezi? Atinge cifra potrivită.'; },
  instr() { return 'Câți clopoței vezi? Poți atinge fiecare clopoțel ca să numărăm împreună. Apoi atinge cifra potrivită.'; }
};

/* 8c · Colorează */
const REGIUNI = [
  ['cer', 'Cerul', '<rect x="0" y="0" width="688" height="592"/>'],
  ['soare', 'Soarele', '<circle cx="590" cy="92" r="50"/>'],
  ['zapada', 'Zăpada', '<path d="M0 440 Q 170 392 344 428 T 688 418 V592 H0Z"/>'],
  ['brad', 'Bradul', '<path d="M190 92 L 250 176 L 222 176 L 282 268 L 248 268 L 312 372 L 68 372 L 132 268 L 98 268 L 158 176 L 130 176 Z"/>'],
  ['stea', 'Steaua', '<path d="M190 40 l9 19 21 3 -15 14 4 21 -19 -10 -19 10 4 -21 -15 -14 21 -3z"/>'],
  ['trunchi', 'Trunchiul', '<rect x="172" y="372" width="36" height="58" rx="4"/>'],
  ['jos', 'Burtica omului de zăpadă', '<circle cx="480" cy="470" r="88"/>'],
  ['mijloc', 'Pieptul omului de zăpadă', '<circle cx="480" cy="340" r="64"/>'],
  ['cap', 'Capul', '<circle cx="480" cy="236" r="48"/>'],
  ['palarie', 'Pălăria', '<path d="M426 190 h108 v14 h-108z M448 122 h64 v68 h-64z"/>'],
  ['nas', 'Nasul', '<path d="M482 236 L 530 246 L 482 254 Z"/>'],
  ['fular', 'Fularul', '<path d="M430 276 q50 18 100 0 v20 q-50 18 -100 0z M498 292 h24 v56 h-24z"/>']
];
const VOPSELE = [['rosu', 'roșu'], ['portocaliu', 'portocaliu'], ['galben', 'galben'], ['verde', 'verde'], ['albastru', 'albastru'], ['mov', 'mov'], ['maro', 'maro'], ['negru', 'negru']];
ECR.colorat = {
  render() {
    rt.colorat = { unealta: 'umplere', culoare: 'rosu', istoric: [], trasaturi: null };
    const unelte = [['umplere', 'Umplere', 'pensula'], ['pensula', 'Pensulă', 'creion'], ['radiera', 'Radieră', 'radiera']];
    return `${butAcasa()}${butRepeta()}
      ${vorbireMica('Alege o culoare, apoi atinge desenul.', 'left:192px;top:40px')}
      <div class="col-unelte">${unelte.map(([k, l, i]) => `<button class="buton-mare ${k === 'umplere' ? '' : 'buton-mare--suprafata'}" data-tap="colUnealta" data-v="${k}">${ic(i)}${l}</button>`).join('')}
        <button class="buton-mare buton-mare--suprafata" data-tap="colAnuleaza">${ic('anuleaza')}Anulează</button></div>
      <div class="col-hartie"><svg id="desen" viewBox="0 0 688 592" aria-label="Desen de colorat">
        <g class="reg-umplere">${REGIUNI.map(([id, n, f]) => f.replace(/^<(\w+)/, `<$1 data-reg="${id}" data-n="${n}" class="reg"`)).join('')}</g>
        <g id="trasaturi"></g>
        <g class="reg-contur">${REGIUNI.map(r => r[2]).join('')}
</g>
        <g class="reg-detalii"><circle cx="465" cy="226" r="5"/><circle cx="496" cy="226" r="5"/><circle cx="480" cy="330" r="6"/><circle cx="480" cy="360" r="6"/><circle cx="480" cy="452" r="7"/><circle cx="480" cy="490" r="7"/></g>
      </svg></div>
      <div class="col-paleta">${VOPSELE.map(([k, n], i) => `<button class="bulina ${i ? '' : 'is-selected'}" data-tap="colCuloare" data-v="${k}" aria-label="${n}" style="--sw:var(--paint-${k})"><span class="pata"></span><span class="bifa">${ic('bifa')}</span></button>`).join('')}</div>`;
  },
  dupa(el) { initDesen(el); },
  vorbeste() { return 'Alege o culoare, apoi atinge desenul.'; },
  instr() { return 'Alege o culoare din dreapta, apoi atinge o bucată din desen. Cu pensula poți desena liber.'; }
};
function initDesen(el) {
  const svg = $('#desen', el), tr = $('#trasaturi', svg);
  const pt = e => { const r = svg.getBoundingClientRect(); return [((e.clientX - r.left) / r.width * 688).toFixed(1), ((e.clientY - r.top) / r.height * 592).toFixed(1)]; };
  let path = null, d = '';
  svg.addEventListener('pointerdown', e => {
    const c = rt.colorat;
    if (c.unealta === 'pensula') {
      e.preventDefault(); svg.setPointerCapture(e.pointerId);
      const [x, y] = pt(e); d = `M${x} ${y} L${x} ${y}`;
      path = document.createElementNS('http://www.w3.org/2000/svg', 'path');
      path.setAttribute('class', 'trasatura'); path.style.stroke = `var(--paint-${c.culoare})`; path.setAttribute('d', d);
      tr.appendChild(path); c.istoric.push({ tip: 'tras', el: path });
    } else if (c.unealta === 'radiera') {
      stergeSub(e);
    } else {
      const r = e.target.closest('.reg'); if (!r) return;
      c.istoric.push({ tip: 'fill', el: r, prev: r.style.fill });
      r.style.fill = `var(--paint-${c.culoare})`;
      Sunet.canta(P().sunete, 'arm');
    }
  });
  svg.addEventListener('pointermove', e => {
    if (path) { const [x, y] = pt(e); d += ` L${x} ${y}`; path.setAttribute('d', d); }
    else if (rt.colorat.unealta === 'radiera' && e.buttons) stergeSub(e);
  });
  const stop = () => { path = null; };
  svg.addEventListener('pointerup', stop); svg.addEventListener('pointercancel', stop);
  function stergeSub(e) {
    const t = document.elementFromPoint(e.clientX, e.clientY);
    if (t && t.classList.contains('trasatura')) { rt.colorat.istoric.push({ tip: 'sters', el: t, next: t.nextSibling }); t.remove(); return; }
    if (e.type === 'pointerdown' && t && t.classList.contains('reg') && t.style.fill) { rt.colorat.istoric.push({ tip: 'fill', el: t, prev: t.style.fill }); t.style.fill = ''; }
  }
}

/* 8d · Telefonul + 8e · Apel */
ECR.telefon = {
  render() {
    rt.telNr = '';
    const taste = ['1', '2', '3', '4', '5', '6', '7', '8', '9', '*', '0', '#'];
    return `<div class="s1 fundal"></div>${butAcasa()}${butRepeta()}
      <div class="tel">
        <div class="agenda">${Object.keys(PRIETENI).map(k => `<button class="buton-mare buton-mare--suprafata contact" data-tap="telContact" data-v="${k}">
          ${portret(k)}<span><span class="t-title-l">${PRIETENI[k].n}</span><span class="nr">${PRIETENI[k].nr}</span></span></button>`).join('')}</div>
        <div class="telefon-stanga"><div class="telefon-ecran" id="telEcran">&nbsp;</div>
          <div class="tastatura">${taste.map(t => `<button class="tasta" data-tap="telTasta" data-v="${t}">${t}</button>`).join('')}</div></div>
        <div class="telefon-actiuni">
          <button class="tasta tasta--apel" data-tap="telSuna" aria-label="Sună">${ic('telefon')}</button>
          <button class="tasta tasta--inchide" data-tap="telSterge" aria-label="Șterge">${ic('inchide')}</button></div>
      </div>`;
  },
  vorbeste() { return 'Formează un număr, sau atinge un prieten din agendă. Apoi apasă butonul verde.'; },
  instr() { return 'Formează un număr, sau atinge un prieten din agendă. Apoi apasă butonul verde ca să suni.'; }
};
ECR.apel = {
  render(o) {
    if (o.apel) rt.apel = o.apel === '112' ? { tip: '112' } : PRIETENI[o.apel] ? { tip: 'animal', k: o.apel } : { tip: 'necunoscut' };
    const a = rt.apel, c = P().nume;
    let fig, nume, linii, pitch = 1, rate = S.setari.viteza, fin = null;
    if (a.tip === 'animal') { const pr = PRIETENI[a.k]; fig = `<img class="figura apel-fig" src="${BAZA + AV[a.k].src}" alt="">`; nume = pr.n; linii = pr.s(c); fin = pr.fin(c); pitch = pr.pitch; rate = pr.rate; }
    else if (a.tip === '112') { fig = `<img class="figura apel-fig" src="${eduSrc()}" alt="">`; nume = '112';
      linii = ['112 este numărul pentru urgențe.', 'Se sună doar când e o urgență adevărată, și doar împreună cu un adult. Acum ne jucăm, așa că telefonul nostru nu sună nicăieri.']; }
    else { fig = `<img class="figura apel-fig oglinda" src="${BAZA}pisicuta.svg" alt="">`; nume = 'Pisoiul Greșit'; pitch = 1.6; rate = 1.1;
      linii = ['Alo, aici e Pisoiul Greșit! Miau!', 'Numărul ăsta e al meu, nu al prietenului tău. Mai încearcă, sau caută-l în agendă!']; }
    rt.apelVorbire = { linii, fin, pitch, rate };
    return `<div class="s1 fundal"></div>${fig}${butAcasa()}${butRepeta()}
      <div class="apel-info"><div class="t-display-m">${nume}</div>
        <span class="chip chip--elevated apel-stare">${ic('telefon')}<span id="apelStare">${a.tip === '112' ? 'Lecție despre urgențe' : 'Vorbește…'}</span></span>
        <div class="bula" id="apelBula">${linii[0]}${unde}</div>
        <button class="tasta tasta--inchide apel-inchide" data-tap="apelInchide" aria-label="Închide">${ic('inchide-apel')}</button></div>`;
  },
  dupa() {
    const v = rt.apelVorbire, my = ++apelSeq;
    const pas = (i) => {
      if (my !== apelSeq || rt.ecran !== 'apel') return;
      if (i < v.linii.length) {
        $('#apelBula').firstChild.textContent = v.linii[i];
        Voce.spune(v.linii[i], { pitch: v.pitch, rate: v.rate, onend: () => setTimeout(() => pas(i + 1), 350) });
      } else if (v.fin) {
        $('#apelStare').textContent = 'E rândul tău să vorbești…';
        $('#apelBula').firstChild.textContent = '…';
        setTimeout(() => { if (my !== apelSeq || rt.ecran !== 'apel') return; $('#apelStare').textContent = 'Vorbește…'; $('#apelBula').firstChild.textContent = v.fin;
          Voce.spune(v.fin, { pitch: v.pitch, rate: v.rate }); }, 3500);
      }
    };
    setTimeout(() => pas(0), 150);
  },
  vorbeste() { return null; },
  instr() { return rt.apelVorbire ? rt.apelVorbire.linii.join(' ') : ''; }
};
let apelSeq = 0;

/* 8f · Joacă-te (machetă) */
ECR.joaca = {
  render() {
    const j = [['labirint', 'Labirint', 'grafisme', 'labirint'], ['puzzle', 'Puzzle', 'logica', 'forme'], ['puncte', 'Unește punctele', 'numere', 'cifre'], ['harta', 'Harta', 'lumea', 'harta']];
    return `<div class="s1 fundal"></div>${decorIarna()}${butAcasa()}${butRepeta()}
      ${vorbireMica('Ce vrei să ne jucăm?', 'left:192px;top:40px')}
      <div class="joaca-rand">${j.map(([k, l, d, i]) => `<button class="fisa dom-${d} armabil" data-fn="joacaInCurand" data-say="${l}">
        <span class="fisa-banda">${ic(i)}</span><span class="fisa-corp"><span><span class="fisa-titlu">${l}</span></span><span class="fisa-stare">${ic('stea', 'ico--inline')}</span></span></button>`).join('')}</div>`;
  },
  vorbeste() { return 'Ce vrei să ne jucăm?'; },
  instr() { return 'Ce vrei să ne jucăm? Atinge o dată ca să auzi, încă o dată ca să intri.'; }
};

/* 8g · Albumul meu */
const ALBUM = [
  { n: 'Prietenii mei', s: [['vulpita', 'Vulpița'], ['iepuras', 'Iepurilă'], ['ursulet', 'Ursulețul', 1], ['pisicuta', 'Pisicuța'], null, null] },
  { n: 'Iarna', s: [['clopotel', 'Clopoțelul'], ['stea', 'Steaua'], null, null, null, null] }
];
ECR.album = {
  render(o) {
    if (o.pag != null) rt.albumPag = +o.pag;
    const pg = ALBUM[rt.albumPag];
    const sl = pg.s.map(s => {
      if (!s) return `<div class="sticker sticker--gol">${ic('stea')}</div>`;
      const [k, n, nou] = s;
      const fig = AV[k] ? `<img class="figura sticker-img" src="${BAZA + AV[k].src}" alt="">`
        : k === 'clopotel' ? `<span class="sticker-desen">${CLOPOTEL}</span>` : `<span class="sticker-desen sticker-stea">${ic('stea')}</span>`;
      return `<button class="sticker sticker--colectat ${nou ? 'sticker--nou' : ''}" data-tap="spuneSticker" data-v="${n}" aria-label="${n}">${fig}</button>`;
    }).join('');
    return `<div class="s1 fundal"></div>${butAcasa()}${butRepeta()}
      ${vorbireMica(`Albumul meu · ${pg.n}`, 'left:192px;top:40px')}
      <div class="album-pag">${sl}</div>
      <button class="buton-fix album-st ${rt.albumPag ? '' : 'is-disabled'}" data-tap="albumPagina" data-v="-1" aria-label="Pagina de dinainte">${ic('stanga')}</button>
      <button class="buton-fix album-dr ${rt.albumPag < ALBUM.length - 1 ? '' : 'is-disabled'}" data-tap="albumPagina" data-v="1" aria-label="Pagina următoare">${ic('dreapta')}</button>
      <div class="album-puncte">${ALBUM.map((_, i) => `<i class="${i === rt.albumPag ? 'is-on' : ''}"></i>`).join('')}</div>`;
  },
  vorbeste() { return `Albumul tău. Pagina: ${ALBUM[rt.albumPag].n}. Atinge un sticker ca să auzi ce e.`; },
  instr() { return 'Atinge un sticker ca să auzi ce e. Locurile goale se umplu când termini fișele zilei.'; }
};

/* 8h · Pauză */
ECR.pauza = {
  render() {
    return `<div class="fundal pauza-fundal"></div>
      <div class="luna"></div>
      <span class="steluta" style="left:560px;top:90px">${ic('stea')}</span><span class="steluta m" style="left:700px;top:180px">${ic('stea')}</span>
      <span class="steluta" style="left:1010px;top:330px">${ic('stea')}</span><span class="steluta m" style="left:420px;top:240px">${ic('stea')}</span>
      <div class="deal" style="left:-220px;bottom:-300px;width:980px;height:440px"></div>
      <div class="deal" style="right:-260px;bottom:-330px;width:1100px;height:440px"></div>
      <img class="figura edu-pauza" src="${eduSrc()}" alt=""><div class="zzz">z<span>z</span><span>z</span></div>
      ${butRepeta()}
      <div class="abs pauza-bula"><div class="bula">Acum facem pauză.<span class="bula-sub">Ai lucrat frumos azi, ${esc(P().nume)}. Ne jucăm iar mai târziu!</span>${unde}</div></div>
      <button class="buton-fix armabil colt-dj" data-nav="poarta" data-inapoi="pauza" data-inainte="acasa" data-say="Pentru părinți" aria-label="Pentru părinți">${ic('lacat')}</button>`;
  },
  vorbeste() { return `Acum facem pauză. Ai lucrat frumos azi, ${P().nume}. Ne jucăm iar mai târziu!`; },
  instr() { return 'Acum facem pauză. Doamna educatoare se odihnește. Ne jucăm iar mai târziu!'; }
};

/* ================================================================ acțiuni */
const FN = {
  repeta,
  alegeProfil(el, o) { S.curent = el.dataset.id; rt.fisaGata = false; salveaza(); go(S.introVazut ? 'acasa' : 'intro', o); },
  inchidePoarta() {
    Voce.taci(); $('#ecran-poarta').classList.remove('activ'); rt.overlay = null;
    seteazaHash(rt.ecran);
  },
  introGata() { S.introVazut = true; salveaza(); Voce.spune(`Bravo! Ai învățat!`); go('acasa', { coada: true }); },
  pnInapoi() { if (rt.pn.pas > 1) { rt.pn.pas--; randeazaPN(); Voce.spune(PN_INSTR[rt.pn.pas]); } else go(rt.pn.editId ? 'parinte' : 'profiluri'); },
  pnUrm() { rt.pn.pas++; randeazaPN(); Voce.spune(PN_INSTR[rt.pn.pas]); },
  pnSalveaza() {
    const d = rt.pn, lim = { 3: 15, 4: 20, 5: 25, 6: 30 }[d.varsta] || 20;
    const nume = d.nume.trim();
    if (d.editId) { Object.assign(S.profiluri.find(p => p.id === d.editId), { nume, varsta: d.varsta, gen: d.gen, avatar: d.avatar, culoare: d.culoare }); salveaza(); rt.pn = null; go('parinte', { sec: 'profiluri' }); return; }
    const p = { id: 'p' + Date.now().toString(36), nume, varsta: d.varsta, gen: d.gen, avatar: d.avatar, culoare: d.culoare, edu: { look: 1, nume: 'Ana' }, sunete: 'bule', limita: lim };
    S.profiluri.push(p); S.curent = p.id; rt.fisaGata = false; rt.pn = null; salveaza();
    Voce.spune(`Gata! Bun venit, ${nume}!`); go('acasa', { coada: true });
  },
  fisaGata() { rt.statie = Math.min(rt.statie + 1, STATII.length); rt.fisaGata = true; go('traseu'); },
  joacaInCurand(el) { Voce.spune(`${el.dataset.say} vine în curând.`); },
  demoPar() { Voce.spune('Merge! Butonul s-a deschis.'); confetti(); }
};

const TAP = {
  raspunsPoarta(el) {
    if (rt.poartaBlocat) return;
    rt.poartaBlocat = true;
    const ok = el.dataset.ok === '1';
    el.classList.add(ok ? 'is-correct' : 'is-wrong');
    setTimeout(() => {
      rt.poartaBlocat = false;
      if (ok) { const c = rt.poarta; go(c.inainte, c.inainte === 'profil-nou' ? { nou: true } : {}); }
      else FN.inchidePoarta();
    }, ok ? 450 : 750);
  },
  pnTasta(el) { rt.pn.nume = scrieTasta(rt.pn.nume, el.dataset.k); if (el.dataset.k !== '⌫') Voce.spune(LITERE[el.dataset.k] || el.dataset.k); randeazaSugestii(); },
  pnAlegeNume(el) { rt.pn.nume = el.dataset.v; Voce.spune(el.dataset.v); randeazaSugestii(); },
  pnVarsta(el) { rt.pn.varsta = +el.dataset.v; Voce.spune(`${el.dataset.v} ani`); randeazaPN(); },
  pnGen(el) { rt.pn.gen = el.dataset.v; rt.pn.avatar = null; Voce.spune(el.dataset.v === 'f' ? 'fetiță' : 'băiețel'); randeazaPN(); },
  pnAvatar(el) { rt.pn.avatar = el.dataset.v; Voce.spune(AV[el.dataset.v].n); randeazaPN(); },
  pnCuloare(el) { rt.pn.culoare = el.dataset.v; Voce.spune(CUL[el.dataset.v].n); randeazaPN(); },
  setTab(el) { rt.setTab = el.dataset.v; Voce.spune(el.dataset.say); afiseaza('setari', { tacut: true }); },
  setEduLook(el) { P().edu.look = +el.dataset.v; salveaza(); Voce.spune(`Așa arată doamna educatoare ${P().edu.nume}.`); randeazaSetari(); },
  setEduNume(el) { P().edu.nume = el.dataset.v; salveaza(); Voce.spune(el.dataset.v); randeazaSetari(); },
  scrieDeschide() { rt.scrie = { val: '' }; Voce.spune('Scrie alt nume.'); randeazaSetari(); },
  scrieTasta(el) {
    rt.scrie.val = scrieTasta(rt.scrie.val, el.dataset.k);
    if (el.dataset.k !== '⌫') Voce.spune(LITERE[el.dataset.k] || el.dataset.k);
    $('#scrieVal').innerHTML = esc(rt.scrie.val) || '&nbsp;'; $('#scrieGata').classList.toggle('is-disabled', !rt.scrie.val.trim());
  },
  scrieRenunta() { rt.scrie = null; randeazaSetari(); },
  scrieGata(el) {
    if (el.classList.contains('is-disabled')) return;
    P().edu.nume = rt.scrie.val.trim(); rt.scrie = null; salveaza();
    Voce.spune(`Doamna educatoare ${P().edu.nume}.`); randeazaSetari();
  },
  setAvatar(el) { P().avatar = el.dataset.v; salveaza(); Voce.spune(AV[el.dataset.v].n); randeazaSetari(); },
  setCuloare(el) { P().culoare = el.dataset.v; salveaza(); Voce.spune(CUL[el.dataset.v].n); randeazaSetari(); },
  setSunet(el) { P().sunete = el.dataset.v; salveaza(); Sunet.canta(el.dataset.v, 'go'); Voce.spune(SETURI.find(x => x[0] === el.dataset.v)[1]); randeazaSetari(); },
  parIesi() { go('profiluri'); },
  parSec(el) { rt.parSec = el.dataset.v; randeazaParinte(); },
  parSet(el) {
    const k = el.dataset.k, v = el.dataset.v;
    if (el.closest('.is-off')) return;
    if (k.startsWith('limita:')) S.profiluri.find(p => p.id === k.split(':')[1]).limita = +v;
    else S.setari[k] = k === 'fereastra' ? +v : v;
    salveaza(); dezarmeaza(); randeazaParinte();
  },
  parComuta(el) { const k = el.dataset.k; S.setari[k] = !S.setari[k]; salveaza(); randeazaParinte(); },
  parExemplu() { Voce.spune(`Bună, ${P().nume}! Ce frumos ai colorat! Ai lucrat cu răbdare.`); },
  parAdauga() { go('profil-nou', { nou: true }); },
  parEditeaza(el) { go('profil-nou', { edit: el.dataset.v, nou: true }); },
  parSterge(el) { rt.dialog = { id: el.dataset.v, pas: 1 }; randeazaDialog(); },
  dlgNu() { rt.dialog = null; randeazaDialog(); },
  dlgDa() {
    if (rt.dialog.pas === 1) { rt.dialog.pas = 2; randeazaDialog(); return; }
    const id = rt.dialog.id; rt.dialog = null;
    S.profiluri = S.profiluri.filter(p => p.id !== id);
    if (!S.profiluri.length) S.profiluri = implicit().profiluri.slice(0, 1);
    if (!S.profiluri.find(p => p.id === S.curent)) S.curent = S.profiluri[0].id;
    salveaza(); randeazaParinte();
  },
  parDemoPauza() { rt.unJocRamas = true; go('acasa'); },
  numaraClopotel(el) {
    if (el.classList.contains('numarat')) return;
    rt.fisa.numarate++; el.classList.add('numarat'); $('.nr-clopotel', el).textContent = rt.fisa.numarate;
    Voce.spune(CIFRE[rt.fisa.numarate] || String(rt.fisa.numarate));
  },
  raspunsFisa(el) {
    const f = rt.fisa; if (f.gata) return;
    const v = +el.dataset.v, txt = $('#fisaText');
    if (v === f.n) {
      f.gata = true;
      $$('.raspunsuri .buton-mare').forEach(b => b.classList.remove('is-hint', 'pulseaza'));
      el.classList.add('is-correct');
      Sunet.bravo(); confetti();
      const lauda = f.gresite ? `Ai lucrat cu răbdare, ${P().nume}!` : `Bravo, ${P().nume}! Ai numărat cu atenție.`;
      const tot = `${lauda} Sunt ${f.n} clopoței. Ești foarte ${g('harnică', 'harnic')}!`;
      txt.textContent = `${lauda} Ești foarte ${g('harnică', 'harnic')}!`;
      Voce.spune(tot);
      const urm = $('.fisa-urm'); urm.hidden = false;
      return;
    }
    f.gresite++;
    el.classList.remove('clatina'); void el.offsetWidth; el.classList.add('clatina');
    if (f.gresite >= 2) {
      const bun = $(`.raspunsuri [data-v="${f.n}"]`);
      bun.classList.add('is-hint'); bun.classList.remove('pulseaza'); void bun.offsetWidth; bun.classList.add('pulseaza');
      txt.textContent = 'Mai încearcă! Uite cifra care te așteaptă.';
      Voce.spune('Mai încearcă! Uite, cifra asta te așteaptă.');
    } else {
      txt.textContent = 'Mai încearcă! Numără clopoțeii cu degetul.';
      Voce.spune('Mai încearcă! Hai să numărăm clopoțeii cu degetul.');
    }
  },
  colUnealta(el) {
    rt.colorat.unealta = el.dataset.v;
    $$('.col-unelte [data-tap="colUnealta"]').forEach(b => b.classList.toggle('buton-mare--suprafata', b !== el));
    $('#desen').dataset.unealta = el.dataset.v;
    Voce.spune({ umplere: 'Umplere: atinge o bucată din desen.', pensula: 'Pensula: desenează cu degetul.', radiera: 'Radiera: atinge ce vrei să ștergi.' }[el.dataset.v]);
  },
  colAnuleaza() {
    const a = rt.colorat.istoric.pop(); if (!a) { Voce.spune('Nu mai e nimic de anulat.'); return; }
    if (a.tip === 'fill') a.el.style.fill = a.prev;
    else if (a.tip === 'tras') a.el.remove();
    else if (a.tip === 'sters') $('#trasaturi').insertBefore(a.el, a.next && a.next.parentNode ? a.next : null);
    Sunet.canta(P().sunete, 'arm');
  },
  colCuloare(el) {
    rt.colorat.culoare = el.dataset.v;
    $$('.col-paleta .bulina').forEach(b => b.classList.toggle('is-selected', b === el));
    Voce.spune(el.getAttribute('aria-label'));
  },
  telTasta(el) {
    const v = el.dataset.v; if (rt.telNr.length >= 8) return;
    rt.telNr += v; $('#telEcran').textContent = rt.telNr;
    Sunet.canta(P().sunete, 'arm');
    Voce.spune(v === '*' ? 'steluță' : v === '#' ? 'diez' : CIFRE[+v]);
  },
  telContact(el) {
    const k = el.dataset.v, nr = PRIETENI[k].nr; rt.telNr = ''; const my = ++telSeq;
    Voce.spune(PRIETENI[k].n);
    nr.split('').forEach((c, i) => setTimeout(() => {
      if (my !== telSeq || rt.ecran !== 'telefon') return;
      rt.telNr += c; $('#telEcran').textContent = rt.telNr; Voce.spune(CIFRE[+c], { coada: true });
    }, 700 + i * 650));
  },
  telSterge() { telSeq++; rt.telNr = ''; $('#telEcran').innerHTML = '&nbsp;'; },
  telSuna() {
    const nr = rt.telNr; telSeq++;
    if (!nr) { Voce.spune('Formează mai întâi un număr.'); return; }
    const k = Object.keys(PRIETENI).find(x => PRIETENI[x].nr === nr);
    go('apel', { apel: nr === '112' ? '112' : k || 'necunoscut' });
  },
  apelInchide() { apelSeq++; Voce.taci(); go('telefon'); },
  spuneSticker(el) { Voce.spune(el.dataset.v); },
  albumPagina(el) {
    if (el.classList.contains('is-disabled')) return;
    rt.albumPag += +el.dataset.v; afiseaza('album', { tacut: true }); Voce.spune(ALBUM[rt.albumPag].n);
  }
};
let telSeq = 0;

/* ================================================================ evenimente */
function init() {
  const cadru = $('.ecrane');
  cadru.addEventListener('click', e => {
    const t = e.target.closest('[data-tap]');
    if (t && cadru.contains(t)) {
      if (t.classList.contains('is-disabled')) return;
      dezarmeaza();
      TAP[t.dataset.tap](t, e);
      return;
    }
    const n = e.target.closest('[data-nav],[data-fn]');
    if (n && cadru.contains(n)) apasaNav(n);
  });
  cadru.addEventListener('input', e => {
    const s = e.target;
    if (!s.classList.contains('slider-in')) return;
    const v = +s.value, min = +s.dataset.min, max = +s.dataset.max;
    S.setari[s.dataset.k] = v; salveaza();
    s.parentNode.style.setProperty('--b', ((v - min) / (max - min) * 100).toFixed(1) + '%');
    s.closest('.slider-rand').querySelector('.slider-val').textContent = FMT[s.dataset.fmt](v);
  });
  cadru.addEventListener('change', e => {
    if (e.target.dataset && e.target.dataset.k === 'volButoane') Sunet.canta(P().sunete, 'arm');
  });
  /* meniul pentru recenzenți (în afara cadrului) */
  $('#meniu').addEventListener('click', e => {
    const a = e.target.closest('a'); if (!a) return;
    e.preventDefault(); citesteHash(a.getAttribute('href'));
  });
  $('#reset').addEventListener('click', () => { try { localStorage.removeItem(LS); } catch (er) { /* */ } S = implicit(); Object.assign(rt, { statie: 2, fisaGata: false, unJocRamas: false, pauzaUrm: false, pn: null, scrie: null, dialog: null }); go('profiluri'); });
  addEventListener('hashchange', () => citesteHash(location.hash));
  addEventListener('resize', potriveste);
  potriveste();
  Voce.init();
  citesteHash(location.hash || '#ecran=profiluri');
}
function citesteHash(h) {
  const q = new URLSearchParams((h || '').replace(/^#/, ''));
  const id = q.get('ecran') || 'profiluri';
  if (q.get('profil') && S.profiluri.find(p => p.id === q.get('profil'))) S.curent = q.get('profil');
  if (q.get('pauza') === '1') { rt.unJocRamas = true; rt.pauzaUrm = false; }
  if (q.get('lauda') === '1') rt.fisaGata = true;
  const o = { dinHash: true };
  ['apel', 'tab', 'pas', 'statie', 'pag', 'sec', 'n'].forEach(k => { if (q.get(k) != null) o[k] = q.get(k); });
  if (id === 'setari' && q.get('scrie') === '1') rt.scrie = { val: 'Ana-Maria' }; else if (id === 'setari') rt.scrie = null;
  go(id, o);
  /* pentru recenzie/capturi: #ecran=acasa&armat=traseu arată butonul cu inelul pornit */
  const ar = q.get('armat');
  if (ar) setTimeout(() => { const el = $(`.ecran.activ [data-nav="${ar}"], .ecran.activ [data-fn="${ar}"]`); if (el) armeaza(el); }, 60);
}
function potriveste() {
  const pw = $('.panou').offsetWidth;
  const s = Math.min((innerWidth - pw - 32) / 1280, (innerHeight - 24) / 800, 1.25);
  document.documentElement.style.setProperty('--s', Math.max(.3, s).toFixed(4));
}

document.addEventListener('DOMContentLoaded', init);
})();
