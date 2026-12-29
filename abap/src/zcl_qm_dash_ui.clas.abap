"! SAP QM Dashboards: die Seite der Dashboards und des Abfrage-Baukastens.
"! Erzeugt aus web/index.html mit web/werkzeuge/abap-seite-erzeugen.mjs. Nicht von Hand ändern.
CLASS zcl_qm_dash_ui DEFINITION PUBLIC FINAL CREATE PUBLIC.

  PUBLIC SECTION.
    CLASS-METHODS get
      RETURNING VALUE(rv_html) TYPE string.

  PRIVATE SECTION.
    CLASS-DATA gt_part TYPE STANDARD TABLE OF string WITH EMPTY KEY.
    CLASS-METHODS a IMPORTING s TYPE string.
    CLASS-METHODS n IMPORTING s TYPE string.
    CLASS-METHODS p1.
    CLASS-METHODS p2.
    CLASS-METHODS p3.
    CLASS-METHODS p4.
ENDCLASS.


CLASS zcl_qm_dash_ui IMPLEMENTATION.

  METHOD get.
    CLEAR gt_part.
    p1( ).
    p2( ).
    p3( ).
    p4( ).
    rv_html = concat_lines_of( table = gt_part ).
  ENDMETHOD.

  METHOD a.
    APPEND s TO gt_part.
  ENDMETHOD.

  METHOD n.
    APPEND s && cl_abap_char_utilities=>newline TO gt_part.
  ENDMETHOD.

  METHOD p1.
    n( `<!DOCTYPE html>` ).
    n( `<html lang="de">` ).
    n( `<head>` ).
    n( `<meta charset="utf-8">` ).
    n( `<meta name="viewport" content="width=device-width, initial-scale=1">` ).
    n( `<title>SAP QM Dashboards</title>` ).
    n( `<link rel="icon" href="data:,">` ).
    n( `<style>` ).
    n( `:root{` ).
    n( `  --bg:#f5f6f8; --surface:#fff; --fg:#191919; --muted:#5f6672; --border:#dfe3e8; --line:#eceff2;` ).
    n( `  --primary:#1b64be; --on-primary:#fff; --primary-soft:#e8f1fc; --ring:#257de0;` ).
    a( `  --series:#257de0; --good:#0aac23; --warning:#fbb315; --critical:#dc3c3d; --err-soft:#fdecec; --err-ink:#8f1f` ).
    n( `20;` ).
    n( `}` ).
    n( `*{box-sizing:border-box}` ).
    a( `html,body{margin:0;background:var(--bg);color:var(--fg);font:16px/1.5 system-ui,-apple-system,"Segoe UI",Robot` ).
    n( `o,Arial,sans-serif}` ).
    n( `button,input,select{font:inherit;color:inherit}` ).
    n( `:focus-visible{outline:2px solid var(--ring);outline-offset:2px}` ).
    a( `.top{position:sticky;top:0;z-index:5;background:var(--surface);border-bottom:1px solid var(--border);display:f` ).
    n( `lex;flex-wrap:wrap;align-items:center;gap:8px 20px;padding:8px 20px}` ).
    n( `.brand{font-weight:700;display:flex;align-items:center;gap:10px}` ).
    n( `.brand b{background:var(--primary);color:var(--on-primary);border-radius:6px;padding:2px 8px;font-size:14px}` ).
    n( `.nav{display:flex;flex-wrap:wrap;gap:4px}` ).
    a( `.nav button{border:0;background:none;padding:10px 12px;min-height:44px;border-radius:8px;cursor:pointer;color:` ).
    n( `var(--muted);font-weight:600}` ).
    n( `.nav button:hover{background:var(--line)}` ).
    n( `.nav button[aria-current=page]{background:var(--primary-soft);color:var(--primary)}` ).
    n( `.apps{display:flex;gap:2px;border:1px solid var(--border);border-radius:10px;padding:2px}` ).
    a( `.apps a{display:flex;align-items:center;min-height:40px;padding:6px 12px;border-radius:8px;color:var(--muted);` ).
    n( `font-weight:600;font-size:14px;text-decoration:none}` ).
    n( `.apps a:hover{background:var(--line)} .apps a[aria-current=page]{background:var(--fg);color:#fff}` ).
    n( `.sys{margin-left:auto;color:var(--muted);font-size:14px}` ).
    n( `main{padding:20px;max-width:1500px;margin:0 auto}` ).
    n( `h1{font-size:24px;margin:0 0 4px} h2{font-size:17px;margin:0} .sub{color:var(--muted);margin:0 0 16px}` ).
    n( `.bar{display:flex;flex-wrap:wrap;gap:12px;align-items:end;margin-bottom:16px}` ).
    n( `label.f{display:flex;flex-direction:column;gap:4px;font-size:14px;color:var(--muted)}` ).
    a( `input,select{background:var(--surface);border:1px solid #b9c0c9;border-radius:8px;padding:8px 10px;min-height:` ).
    n( `44px}` ).
    a( `.btn{border:1px solid #b9c0c9;background:var(--surface);border-radius:8px;padding:8px 14px;min-height:44px;cur` ).
    n( `sor:pointer;font-weight:600}` ).
    n( `.btn:hover{background:var(--line)} .btn[disabled]{opacity:.5;cursor:default}` ).
    a( `.btn.p{background:var(--primary);border-color:var(--primary);color:var(--on-primary)} .btn.p:hover{background:` ).
    n( `#17539d}` ).
    n( `.btn.s{min-height:36px;padding:4px 10px;font-size:14px}` ).
    a( `.link{border:0;background:none;color:var(--primary);cursor:pointer;padding:6px 4px;min-height:36px;font-size:1` ).
    n( `4px;text-decoration:underline}` ).
    n( `.grid{display:grid;gap:16px;grid-template-columns:repeat(12,minmax(0,1fr))}` ).
    a( `.card{background:var(--surface);border:1px solid var(--border);border-radius:12px;padding:16px;min-width:0;gri` ).
    n( `d-column:span 6}` ).
    n( `.card.tile{grid-column:span 3} .card.wide{grid-column:span 12}` ).
    a( `@media(max-width:1000px){.card,.card.tile{grid-column:span 12}} @media(min-width:600px) and (max-width:1000px)` ).
    n( `{.card.tile{grid-column:span 6}}` ).
    a( `.card-h{display:flex;flex-wrap:wrap;align-items:start;justify-content:space-between;gap:4px 8px;margin-bottom:` ).
    n( `12px}` ).
    n( `.card-h .tools{display:flex;flex-wrap:wrap;gap:2px}` ).
    n( `.tile .num{font-size:34px;font-weight:700;line-height:1.1} .tile .lbl{color:var(--muted);font-size:14px}` ).
    n( `.muted{color:var(--muted)} .small{font-size:14px}` ).
    a( `.msg{border-radius:8px;padding:10px 12px;font-size:14px;background:var(--line)} .msg.err{background:var(--err-` ).
    n( `soft);color:var(--err-ink)}` ).
    a( `.rows{display:grid;grid-template-columns:minmax(80px,34%) 1fr auto;gap:8px 10px;align-items:center;font-size:1` ).
    n( `4px}` ).
    a( `.rows .l{overflow:hidden;text-overflow:ellipsis;white-space:nowrap} .rows .v{text-align:right;font-variant-num` ).
    n( `eric:tabular-nums}` ).
    a( `.track{height:14px;position:relative} .track i{position:absolute;left:0;top:0;bottom:0;background:var(--series` ).
    n( `);border-radius:0 4px 4px 0;min-width:2px}` ).
    n( `.rowhit{display:contents;cursor:default} .rowhit:hover .track i{filter:brightness(.85)}` ).
    n( `.stat{display:inline-flex;align-items:center;gap:6px} .stat svg{flex-shrink:0}` ).
    n( `.cols{display:flex;align-items:flex-end;gap:2px;height:170px;border-bottom:1px solid #b9c0c9;padding-top:6px}` ).
    a( `.cols .c{flex:1;min-width:3px;height:100%;display:flex;align-items:flex-end} .cols .c i{display:block;width:10` ).
    n( `0%;background:var(--series);border-radius:4px 4px 0 0;min-height:1px}` ).
    n( `.cols .c:hover i{filter:brightness(.85)}` ).
    n( `.xax{display:flex;justify-content:space-between;color:var(--muted);font-size:12px;margin-top:4px}` ).
    n( `.scroll{overflow:auto;max-height:520px;border:1px solid var(--border);border-radius:8px}` ).
    a( `table{border-collapse:collapse;width:100%;font-size:14px} th,td{padding:7px 10px;text-align:left;border-bottom` ).
    n( `:1px solid var(--line);white-space:nowrap}` ).
    a( `th{position:sticky;top:0;background:#f0f2f5;font-weight:600;z-index:1} th button{border:0;background:none;font` ).
    n( `:inherit;font-weight:600;cursor:pointer;padding:0}` ).
    a( `td.n,th.n{text-align:right;font-variant-numeric:tabular-nums} th small{display:block;color:var(--muted);font-w` ).
    n( `eight:400}` ).
    a( `#tip{position:fixed;z-index:20;pointer-events:none;background:#191919;color:#fff;border-radius:6px;padding:6px` ).
    n( ` 9px;font-size:13px;max-width:320px;display:none}` ).
    a( `.qb{display:grid;gap:16px;grid-template-columns:minmax(260px,1fr) minmax(280px,1.2fr) minmax(300px,1.3fr)} @me` ).
    n( `dia(max-width:1100px){.qb{grid-template-columns:1fr}}` ).
    a( `.step{display:inline-grid;place-items:center;width:24px;height:24px;border-radius:50%;background:var(--fg);col` ).
    n( `or:#fff;font-size:13px;margin-right:8px}` ).
    n( `.list{max-height:330px;overflow:auto;border:1px solid var(--border);border-radius:8px}` ).
    a( `.list button,.list label{display:flex;gap:8px;align-items:baseline;width:100%;text-align:left;border:0;border-` ).
    n( `bottom:1px solid var(--line);background:none;padding:9px 10px;min-height:44px;cursor:pointer}` ).
    a( `.list button:hover,.list label:hover{background:var(--primary-soft)} .list code,.chip code{font:600 13px ui-mo` ).
    n( `nospace,Consolas,monospace}` ).
    n( `.list .d{color:var(--muted);font-size:14px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}` ).
    a( `.chip{border:1px solid var(--border);border-radius:10px;padding:10px;margin-bottom:8px} .chip .how{font-size:1` ).
    n( `4px;color:var(--muted);margin:4px 0}` ).
    a( `.line{display:flex;flex-wrap:wrap;gap:6px;align-items:center;margin-bottom:6px} .line select,.line input{min-h` ).
    n( `eight:40px;padding:6px 8px;min-width:0} .line input{flex:1 1 90px}` ).
    n( `.key{font-size:11px;border:1px solid #b9c0c9;border-radius:4px;padding:0 4px;color:var(--muted)}` ).
    a( `dialog{border:1px solid var(--border);border-radius:12px;padding:20px;width:min(720px,94vw);max-height:88vh} d` ).
    n( `ialog::backdrop{background:rgba(0,0,0,.35)}` ).
    a( `.spin{display:inline-block;width:16px;height:16px;border:2px solid #b9c0c9;border-top-color:var(--primary);bor` ).
    n( `der-radius:50%;animation:sp .8s linear infinite;vertical-align:-3px}` ).
    n( `@keyframes sp{to{transform:rotate(360deg)}} @media(prefers-reduced-motion:reduce){.spin{animation:none}}` ).
    n( `</style>` ).
    n( `</head>` ).
    n( `<body>` ).
    n( `<header class="top">` ).
    n( `  <div class="brand"><b>QM</b>Dashboards</div>` ).
    n( `  <nav class="apps" id="apps" aria-label="Anwendungen"></nav>` ).
    n( `  <nav class="nav" id="nav" aria-label="Ansichten"></nav>` ).
    n( `  <div class="sys" id="sys"></div>` ).
    n( `</header>` ).
    n( `<main id="view" tabindex="-1"></main>` ).
    n( `<div id="tip" role="tooltip"></div>` ).
    n( `<dialog id="dlg"></dialog>` ).
    n( `<script>` ).
    n( `'use strict';` ).
    n( `/* ---------- Grundlagen ---------- */` ).
    a( `const BASE = location.pathname.replace(/(index|check|ask)\.html$/, '').replace(/(check|ask)\/?$/, '').replace(` ).
    n( `/\/?$/, '/');` ).
    n( `const KEEP = new URLSearchParams([...new URLSearchParams(location.search)].filter(([k]) => /^sap-/.test(k)));` ).
    n( `const $ = (s, r = document) => r.querySelector(s);` ).
    n( `function h(tag, attrs, ...kids) {` ).
    n( `  const e = document.createElement(tag);` ).
    n( `  for (const [k, v] of Object.entries(attrs || {})) {` ).
    n( `    if (v == null || v === false) continue;` ).
    n( `    if (k.startsWith('on')) e.addEventListener(k.slice(2), v);` ).
    n( `    else if (k === 'class') e.className = v;` ).
    n( `    else if (k === 'html') e.innerHTML = v;` ).
    n( `    else if (k in e && typeof v !== 'string') e[k] = v;` ).
    n( `    else e.setAttribute(k, v === true ? '' : v);` ).
    n( `  }` ).
    a( `  for (const c of kids.flat(9)) if (c != null && c !== false) e.append(c.nodeType ? c : document.createTextNod` ).
    n( `e(c));` ).
    n( `  return e;` ).
    n( `}` ).
    n( `async function api(path, params, body) {` ).
    n( `  const url = new URL(BASE + 'api/' + path, location.origin);` ).
    n( `  for (const [k, v] of KEEP) url.searchParams.set(k, v);` ).
    n( `  for (const [k, v] of Object.entries(params || {})) url.searchParams.set(k, v);` ).
    n( `  let res;` ).
    n( `  try {` ).
    a( `    res = await fetch(url, body ? { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSO` ).
    n( `N.stringify(body), credentials: 'same-origin' } : { credentials: 'same-origin' });` ).
    n( `  } catch (e) { throw new Error('SAP ist nicht erreichbar.'); }` ).
    n( `  let data = null;` ).
    n( `  try { data = await res.json(); } catch (e) { /* keine JSON-Antwort */ }` ).
    a( `  if (!res.ok || !data || data.error) throw new Error((data && data.error) || ``SAP antwortet mit Status ${res.` ).
    n( `status}.``);` ).
    n( `  return data;` ).
    n( `}` ).
    n( `const NUM = new Set(['INT1', 'INT2', 'INT4', 'INT8', 'DEC', 'CURR', 'QUAN', 'FLTP', 'D16D', 'D34D']);` ).
    n( `const isNum = (c) => NUM.has(c.dt);` ).
    a( `const nf = (dec) => new Intl.NumberFormat('de-DE', { minimumFractionDigits: dec, maximumFractionDigits: dec })` ).
    n( `;` ).
    n( `function fmt(c, v) {` ).
    n( `  if (v == null || v === '') return '';` ).
    a( `  if (c.dt === 'DATS') { const d = String(v).replace(/-/g, ''); return /^0*$/.test(d) ? '' : ``${d.slice(6, 8)}` ).
    n( `.${d.slice(4, 6)}.${d.slice(0, 4)}``; }` ).
    a( `  if (c.dt === 'TIMS') { const t = String(v).replace(/:/g, ''); return /^0*$/.test(t) ? '' : ``${t.slice(0, 2)}` ).
    n( `:${t.slice(2, 4)}``; }` ).
    a( `  if (isNum(c)) { const n = Number(v); return Number.isFinite(n) ? nf(c.dt === 'FLTP' ? 2 : Math.min(c.dec || ` ).
    n( `0, 3)).format(n) : String(v); }` ).
    n( `  const s = String(v);` ).
    a( `  return c.cv && /^0+\d/.test(s) && /^\d+$/.test(s) ? s.replace(/^0+/, '') : s;   // führende Nullen von Schlü` ).
    n( `sseln ausblenden` ).
    n( `}` ).
    n( `async function runQuery(q) {` ).
    n( `  const r = await api('query', null, q);` ).
    n( `  r.rows = (r.rows || []).map((o) => r.columns.map((c) => o[c.id] ?? o[c.id.toLowerCase()]));` ).
    n( `  return r;` ).
    n( `}` ).
    n( `const tip = $('#tip');` ).
    n( `function hover(el, text) {` ).
    a( `  el.addEventListener('mousemove', (e) => { tip.textContent = text; tip.style.display = 'block'; tip.style.lef` ).
    n( `t = Math.min(e.clientX + 12, innerWidth - 330) + 'px'; tip.style.top = e.clientY + 14 + 'px'; });` ).
    n( `  el.addEventListener('mouseleave', () => { tip.style.display = 'none'; });` ).
    n( `  el.setAttribute('title', text);` ).
    n( `  return el;` ).
    n( `}` ).
    n( `const APPS = [['', 'Dashboards'], ['check/', 'Health Check'], ['ask/', 'Fragen']];` ).
    n( `function appLinks(cur) {` ).
    n( `  const qs = KEEP.toString();` ).
    a( `  $('#apps').replaceChildren(...APPS.map(([p, t]) => h('a', { href: BASE + p + (qs ? '?' + qs : ''), 'aria-cur` ).
    n( `rent': p === cur ? 'page' : null }, t)));` ).
    n( `}` ).
    a( `const today = () => { const d = new Date(); return ``${d.getFullYear()}${String(d.getMonth() + 1).padStart(2, '` ).
    n( `0')}${String(d.getDate()).padStart(2, '0')}``; };` ).
    n( `` ).
    n( `/* ---------- Dashboards: reine Beschreibung, gelesen wird über dieselbe Abfrage-Schnittstelle ---------- */` ).
    n( `const C = (f, agg, a) => ({ a: a || 'T1', f, agg: agg || '' });` ).
    n( `const N = () => ({ a: 'T1', f: '', agg: 'COUNT' });` ).
    n( `const F = (f, op, v, a) => ({ a: a || 'T1', f, op, v: v == null ? '' : v });` ).
    n( `const BEW = { A: 'Annahme', R: 'Rückweisung', F: 'Fehlgeschlagen', '': 'ohne Bewertung' };` ).
    a( `// Nur Qualitätsmeldungen: QMEL enthält auch Instandhaltungs- und Servicemeldungen, die Meldungsart (TQ80) sag` ).
    n( `t, welcher Typ es ist` ).
    n( `const ZU_ART = (la, alias) => ({ tab: 'TQ80', alias, kind: 'I', cond: [{ la, lf: 'QMART', rf: 'QMART' }] });` ).
    n( `const ZU_MELDUNG = { tab: 'QMEL', alias: 'T2', kind: 'I', cond: [{ la: 'T1', lf: 'QMNUM', rf: 'QMNUM' }] };` ).
    n( `const qm = (base, cols, filt, extra) => (base === 'QMEL'` ).
    a( `  ? { base, joins: [ZU_ART('T1', 'T2')], cols, filt: [...(filt || []), F('QMTYP', 'EQ', '02', 'T2')], ...extra` ).
    n( ` }` ).
  ENDMETHOD.

  METHOD p2.
    a( `  : { base, joins: [ZU_MELDUNG, ZU_ART('T2', 'T3')], cols, filt: [...(filt || []), F('QMTYP', 'EQ', '02', 'T3'` ).
    n( `)], ...extra });` ).
    n( `const OFFEN = [F('ERLDAT', 'EMPTY'), F('KZLOESCH', 'EMPTY')];` ).
    n( `// Verwendungsentscheid zum ganzen Prüflos; QAVE enthält daneben Entscheide zu Teillosen (KZART = T)` ).
    n( `const VE_LOS = F('KZART', 'EQ', 'L');` ).
    n( `const DASH = [` ).
    a( `  { id: 'lose', title: 'Prüflose und Ergebnisse', sub: 'Prüflose, Verwendungsentscheide zum Prüflos (ohne Teil` ).
    n( `lose) und Merkmalsergebnisse.', werk: 'WERK', datum: 'ENSTEHDAT', datumLabel: 'Prüflos erstellt ab', w: [` ).
    n( `    { t: 'tile', title: 'Prüflose', q: { base: 'QALS', cols: [N()] }, g: 1 },` ).
    a( `    { t: 'tile', title: 'Verwendungsentscheide', q: { base: 'QAVE', cols: [C('PRUEFLOS', 'COUNTD')], filt: [VE` ).
    n( `_LOS] } },` ).
    a( `    { t: 'tile', title: 'davon Rückweisung', q: { base: 'QAVE', cols: [C('PRUEFLOS', 'COUNTD')], filt: [VE_LOS` ).
    n( `, F('VBEWERTUNG', 'EQ', 'R')] } },` ).
    n( `    { t: 'tile', title: 'Merkmalsergebnisse', q: { base: 'QAMR', cols: [N()] } },` ).
    a( `    { t: 'bar', title: 'Prüflose je Prüfart', q: { base: 'QALS', cols: [C('ART'), N()], sort: [{ col: 2, desc:` ).
    n( ` true }] }, g: 1 },` ).
    a( `    { t: 'time', title: 'Prüflose je Monat', q: { base: 'QALS', cols: [C('ENSTEHDAT'), N()], maxrows: 5000 }, ` ).
    n( `g: 1 },` ).
    a( `    { t: 'bar', title: 'Verwendungsentscheide nach Bewertung', status: 1, labels: BEW, q: { base: 'QAVE', cols` ).
    n( `: [C('VBEWERTUNG'), C('PRUEFLOS', 'COUNTD')], filt: [VE_LOS] } },` ).
    a( `    { t: 'bar', title: 'Merkmalsergebnisse nach Bewertung', status: 1, labels: BEW, q: { base: 'QAMR', cols: [` ).
    n( `C('MBEWERTG'), N()] } },` ).
    a( `    { t: 'bar', title: 'Merkmale mit den meisten Rückweisungen', q: { base: 'QAMR', joins: [{ tab: 'QAMV', ali` ).
    a( `as: 'T2', kind: 'I', cond: [{ la: 'T1', lf: 'PRUEFLOS', rf: 'PRUEFLOS' }, { la: 'T1', lf: 'VORGLFNR', rf: 'VOR` ).
    a( `GLFNR' }, { la: 'T1', lf: 'MERKNR', rf: 'MERKNR' }] }], cols: [C('KURZTEXT', '', 'T2'), N()], filt: [F('MBEWER` ).
    n( `TG', 'EQ', 'R')], sort: [{ col: 2, desc: true }], maxrows: 10 } },` ).
    a( `    { t: 'bar', title: 'Materialien mit den meisten Prüflosen', q: { base: 'QALS', cols: [C('MATNR'), N()], so` ).
    n( `rt: [{ col: 2, desc: true }], maxrows: 10 }, g: 1 },` ).
    a( `    { t: 'table', title: 'Neueste Prüflose', q: { base: 'QALS', cols: [C('PRUEFLOS'), C('ART'), C('MATNR'), C(` ).
    a( `'WERK'), C('ENSTEHDAT'), C('LOSMENGE'), C('MENGENEINH'), C('KTEXTLOS')], sort: [{ col: 5, desc: true }, { col:` ).
    n( ` 1, desc: true }], maxrows: 50 }, g: 1 },` ).
    n( `  ] },` ).
    a( `  { id: 'meldungen', title: 'QM-Meldungen', sub: 'Qualitätsmeldungen (ohne Instandhaltungs- und Servicemeldung` ).
    a( `en), ihr Stand und die häufigsten Fehler.', werk: 'MAWERK', datum: 'ERDAT', datumLabel: 'Meldung angelegt ab',` ).
    n( ` w: [` ).
    n( `    { t: 'tile', title: 'Meldungen', q: qm('QMEL', [N()]), g: 1 },` ).
    n( `    { t: 'tile', title: 'offen', q: qm('QMEL', [N()], [F('QMDAB', 'EMPTY')]), g: 1 },` ).
    n( `    { t: 'tile', title: 'abgeschlossen', q: qm('QMEL', [N()], [F('QMDAB', 'FILLED')]), g: 1 },` ).
    n( `    { t: 'tile', title: 'Fehlerpositionen', q: qm('QMFE', [N()]) },` ).
    a( `    { t: 'bar', title: 'Meldungen je Meldungsart', q: qm('QMEL', [C('QMART'), N()], [], { sort: [{ col: 2, des` ).
    n( `c: true }] }), g: 1 },` ).
    n( `    { t: 'time', title: 'Meldungen je Monat', q: qm('QMEL', [C('ERDAT'), N()], [], { maxrows: 5000 }), g: 1 },` ).
    a( `    { t: 'bar', title: 'Offene Meldungen je Priorität', q: qm('QMEL', [C('PRIOK'), N()], [F('QMDAB', 'EMPTY')]` ).
    n( `, { sort: [{ col: 1 }] }), g: 1 },` ).
    a( `    { t: 'bar', title: 'Häufigste Fehlerarten', q: qm('QMFE', [C('FEGRP'), C('FECOD'), N()], [], { sort: [{ co` ).
    n( `l: 3, desc: true }], maxrows: 10 }) },` ).
    a( `    { t: 'table', title: 'Neueste Meldungen', q: qm('QMEL', [C('QMNUM'), C('QMART'), C('QMTXT'), C('MATNR'), C` ).
    a( `('MAWERK'), C('ERDAT'), C('PRIOK'), C('QMDAB')], [], { sort: [{ col: 6, desc: true }, { col: 1, desc: true }],` ).
    n( ` maxrows: 50 }), g: 1 },` ).
    n( `  ] },` ).
    a( `  { id: 'massnahmen', title: 'Offene Maßnahmen', sub: 'Maßnahmen aus Qualitätsmeldungen, die noch nicht erledi` ).
    n( `gt sind.', w: [` ).
    n( `    { t: 'tile', title: 'Maßnahmen', q: qm('QMSM', [N()]) },` ).
    n( `    { t: 'tile', title: 'offen', q: qm('QMSM', [N()], OFFEN) },` ).
    a( `    { t: 'tile', title: 'überfällig', q: qm('QMSM', [N()], [...OFFEN, F('PETER', 'FILLED'), F('PETER', 'LT', t` ).
    n( `oday())]) },` ).
    n( `    { t: 'tile', title: 'erledigt', q: qm('QMSM', [N()], [F('ERLDAT', 'FILLED')]) },` ).
    a( `    { t: 'bar', title: 'Offene Maßnahmen je Maßnahmengruppe', q: qm('QMSM', [C('MNGRP'), N()], OFFEN, { sort: ` ).
    n( `[{ col: 2, desc: true }], maxrows: 15 }) },` ).
    a( `    { t: 'bar', title: 'Offene Maßnahmen je Meldungsart', q: qm('QMSM', [C('QMART', '', 'T2'), N()], OFFEN, { ` ).
    n( `sort: [{ col: 2, desc: true }] }) },` ).
    a( `    { t: 'table', title: 'Offene Maßnahmen nach Termin', q: qm('QMSM', [C('QMNUM'), C('MANUM'), C('MATXT'), C(` ).
    a( `'MNGRP'), C('MNCOD'), C('PETER'), C('ERNAM'), C('QMTXT', '', 'T2'), C('QMART', '', 'T2')], OFFEN, { sort: [{ c` ).
    n( `ol: 6 }], maxrows: 100 }) },` ).
    n( `  ] },` ).
    a( `  { id: 'plaene', title: 'Prüfpläne', sub: 'Prüfpläne, ihre Merkmale und Materialzuordnungen.', werk: 'WERKS',` ).
    n( ` datum: 'ANDAT', datumLabel: 'Plan angelegt ab', w: [` ).
    n( `    { t: 'tile', title: 'Prüfpläne', q: { base: 'PLKO', cols: [N()], filt: [F('PLNTY', 'EQ', 'Q')] }, g: 1 },` ).
    n( `    { t: 'tile', title: 'Planmerkmale', q: { base: 'PLMK', cols: [N()], filt: [F('PLNTY', 'EQ', 'Q')] } },` ).
    a( `    { t: 'tile', title: 'Materialzuordnungen', q: { base: 'MAPL', cols: [N()], filt: [F('PLNTY', 'EQ', 'Q')] }` ).
    n( ` },` ).
    n( `    { t: 'tile', title: 'Stammprüfmerkmale', q: { base: 'QPMK', cols: [N()] } },` ).
    a( `    { t: 'bar', title: 'Prüfpläne je Werk', q: { base: 'PLKO', cols: [C('WERKS'), N()], filt: [F('PLNTY', 'EQ'` ).
    n( `, 'Q')], sort: [{ col: 2, desc: true }], maxrows: 15 }, g: 1 },` ).
    a( `    { t: 'bar', title: 'Prüfpläne je Status', q: { base: 'PLKO', cols: [C('STATU'), N()], filt: [F('PLNTY', 'E` ).
    n( `Q', 'Q')], sort: [{ col: 1 }] }, g: 1 },` ).
    a( `    { t: 'bar', title: 'Prüfpläne je Verwendung', q: { base: 'PLKO', cols: [C('VERWE'), N()], filt: [F('PLNTY'` ).
    n( `, 'EQ', 'Q')], sort: [{ col: 2, desc: true }] }, g: 1 },` ).
    a( `    { t: 'time', title: 'Angelegte Prüfpläne je Monat', q: { base: 'PLKO', cols: [C('ANDAT'), N()], filt: [F('` ).
    n( `PLNTY', 'EQ', 'Q')], maxrows: 5000 }, g: 1 },` ).
    a( `    { t: 'table', title: 'Neueste Prüfpläne', q: { base: 'PLKO', cols: [C('PLNNR'), C('PLNAL'), C('KTEXT'), C(` ).
    a( `'WERKS'), C('VERWE'), C('STATU'), C('DATUV'), C('ANDAT'), C('ANNAM')], filt: [F('PLNTY', 'EQ', 'Q')], sort: [{` ).
    n( ` col: 8, desc: true }, { col: 1, desc: true }], maxrows: 50 }, g: 1 },` ).
    n( `  ] },` ).
    n( `];` ).
    n( `` ).
    n( `/* ---------- Zustand ---------- */` ).
    a( `const S = { view: 'lose', gf: { werk: '', datum: '' }, tables: null, fields: {}, B: null, res: null, busy: fal` ).
    n( `se, err: '' };` ).
    n( `const newQuery = () => ({ base: '', joins: [], cols: [], filt: [], sort: [], maxrows: 500 });` ).
    n( `S.B = newQuery();` ).
    n( `const clone = (o) => JSON.parse(JSON.stringify(o));` ).
    a( `const aliases = (B) => [{ alias: 'T1', tab: B.base }, ...B.joins.map((j) => ({ alias: j.alias, tab: j.tab }))]` ).
    n( `.filter((a) => a.tab);` ).
    a( `async function fieldsOf(tab) { return S.fields[tab] || (S.fields[tab] = await api('fields', { table: tab })); ` ).
    n( `}` ).
    n( `async function tables() { return S.tables || (S.tables = await api('tables')); }` ).
    n( `const tabText = (n) => ((S.tables || []).find((t) => t.n === n) || {}).t || '';` ).
    n( `` ).
    n( `/* ---------- Rahmen ---------- */` ).
    n( `function nav() {` ).
    n( `  const items = [...DASH.map((d) => [d.id, d.title]), ['abfrage', 'Eigene Abfrage']];` ).
    a( `  $('#nav').replaceChildren(...items.map(([id, t]) => h('button', { 'aria-current': S.view === id ? 'page' : n` ).
    n( `ull, onclick: () => go(id) }, t)));` ).
    n( `}` ).
    n( `function go(id) { S.view = id; history.replaceState(null, '', '#' + id); render(); }` ).
    n( `function render() {` ).
    n( `  nav();` ).
    n( `  const d = DASH.find((x) => x.id === S.view);` ).
    n( `  $('#view').replaceChildren(d ? dashboard(d) : builder());` ).
    n( `}` ).
    n( `` ).
    n( `/* ---------- Dashboard ---------- */` ).
    n( `function withGlobal(d, w) {` ).
    n( `  const q = clone(w.q);` ).
    n( `  if (w.g) {` ).
    n( `    q.filt = q.filt || [];` ).
    n( `    if (d.werk && S.gf.werk.trim()) q.filt.push(F(d.werk, 'EQ', S.gf.werk.trim()));` ).
    n( `    if (d.datum && S.gf.datum) q.filt.push(F(d.datum, 'GE', S.gf.datum.replace(/-/g, '')));` ).
    n( `  }` ).
    n( `  return q;` ).
    n( `}` ).
    n( `function dashboard(d) {` ).
    n( `  const grid = h('div', { class: 'grid' });` ).
    n( `  const page = h('div', {}, h('h1', {}, d.title), h('p', { class: 'sub' }, d.sub),` ).
    a( `    (d.werk || d.datum) ? h('form', { class: 'bar', onsubmit: (e) => { e.preventDefault(); S.gf.werk = $('#gf-` ).
    n( `werk').value; S.gf.datum = $('#gf-datum').value; render(); } },` ).
    a( `      h('label', { class: 'f' }, 'Werk', h('input', { id: 'gf-werk', value: S.gf.werk, placeholder: 'alle', si` ).
    n( `ze: 8 })),` ).
    a( `      h('label', { class: 'f' }, d.datumLabel || 'ab Datum', h('input', { id: 'gf-datum', type: 'date', value:` ).
    n( ` S.gf.datum })),` ).
    n( `      h('button', { class: 'btn p' }, 'Anwenden'),` ).
    a( `      (S.gf.werk || S.gf.datum) ? h('button', { class: 'btn', type: 'button', onclick: () => { S.gf = { werk: ` ).
    n( `'', datum: '' }; render(); } }, 'Zurücksetzen') : null,` ).
    a( `      h('span', { class: 'muted small' }, 'Die Filter wirken auf die Auswertungen der Haupttabelle dieser Seit` ).
    n( `e.')) : null,` ).
    n( `    grid);` ).
    n( `  for (const w of d.w) grid.append(widget(d, w));` ).
    n( `  return page;` ).
    n( `}` ).
    n( `function widget(d, w) {` ).
    n( `  const q = withGlobal(d, w);` ).
    n( `  const body = h('div', {}, h('span', { class: 'spin', role: 'status', 'aria-label': 'lädt' }));` ).
    a( `  const open = h('button', { class: 'link', onclick: () => { S.B = { ...newQuery(), ...clone(q) }; S.res = nul` ).
    n( `l; go('abfrage'); runBuilder(); } }, 'Als Abfrage öffnen');` ).
    n( `  const tools = h('div', { class: 'tools' }, open);` ).
    n( `  const card = h('section', { class: 'card ' + (w.t === 'tile' ? 'tile' : w.t === 'table' ? 'wide' : '') },` ).
    a( `    w.t === 'tile' ? null : h('div', { class: 'card-h' }, h('h2', {}, w.title), tools), body, w.t === 'tile' ?` ).
    n( ` h('div', {}, open) : null);` ).
    n( `  runQuery(q).then((r) => {` ).
    a( `    if (w.t === 'tile') body.replaceChildren(h('div', { class: 'num' }, fmt(r.columns[0], r.rows[0] ? r.rows[0` ).
    n( `][0] : 0) || '0'), h('div', { class: 'lbl' }, w.title));` ).
    n( `    else if (w.t === 'table') body.replaceChildren(resultTable(r));` ).
    n( `    else {` ).
    n( `      const chart = w.t === 'time' ? timeChart(r) : barChart(r, w);` ).
    n( `      const tbl = h('div', { hidden: true }, resultTable(r));` ).
    a( `      tools.prepend(h('button', { class: 'link', 'aria-expanded': 'false', onclick: (e) => { tbl.hidden = !tbl` ).
    a( `.hidden; chart.hidden = !chart.hidden; e.target.textContent = tbl.hidden ? 'Als Tabelle' : 'Als Diagramm'; e.t` ).
    n( `arget.setAttribute('aria-expanded', String(!tbl.hidden)); } }, 'Als Tabelle'));` ).
    n( `      body.replaceChildren(chart, tbl);` ).
    n( `    }` ).
    a( `  }).catch((e) => body.replaceChildren(h('div', { class: 'msg err' }, w.t === 'tile' ? w.title + ': ' : '', e.` ).
    n( `message)));` ).
    n( `  return card;` ).
    n( `}` ).
    a( `const ICON = { good: '<svg width="14" height="14" viewBox="0 0 14 14" aria-hidden="true"><circle cx="7" cy="7"` ).
    a( ` r="7" fill="#0aac23"/><path d="M3.8 7.2l2.2 2.2 4.2-4.6" fill="none" stroke="#fff" stroke-width="1.8"/></svg>` ).
    a( `', critical: '<svg width="14" height="14" viewBox="0 0 14 14" aria-hidden="true"><circle cx="7" cy="7" r="7" f` ).
    n( `ill="#dc3c3d"/><path d="M4.4 4.4l5.2 5.2M9.6 4.4l-5.2 5.2" stroke="#fff" stroke-width="1.8"/></svg>' };` ).
    n( `function barChart(r, w) {` ).
    n( `  const vi = r.columns.length - 1, vc = r.columns[vi];` ).
    n( `  if (!r.rows.length) return h('div', { class: 'msg' }, 'Keine Daten.');` ).
    n( `  const max = Math.max(...r.rows.map((x) => Number(x[vi]) || 0), 1);` ).
    n( `  const box = h('div', { class: 'rows' });` ).
    n( `  for (const row of r.rows.slice(0, 25)) {` ).
    n( `    const raw = row[0] == null ? '' : String(row[0]);` ).
    n( `    let label = row.slice(0, vi).map((v, i) => fmt(r.columns[i], v)).filter(Boolean).join(' · ') || '(leer)';` ).
    n( `    if (w.labels && raw in w.labels) label = w.labels[raw];` ).
    n( `    const st = w.status ? (raw === 'A' ? 'good' : raw === 'R' ? 'critical' : '') : '';` ).
    n( `    const val = Number(row[vi]) || 0, vt = fmt(vc, val) || '0';` ).
    n( `    box.append(hover(h('div', { class: 'rowhit' },` ).
    a( `      h('div', { class: 'l' }, st ? h('span', { class: 'stat', html: ICON[st] }) : null, st ? ' ' : '', label)` ).
    n( `,` ).
    a( `      h('div', { class: 'track' }, h('i', { style: ``width:${(val / max * 100).toFixed(1)}%;${st ? ``background:` ).
    n( `var(--${st})`` : ''}`` })),` ).
    n( `      h('div', { class: 'v' }, vt)), ``${label}: ${vt}``));` ).
    n( `  }` ).
    a( `  return h('div', {}, box, r.rows.length > 25 ? h('p', { class: 'muted small' }, ``Die ersten 25 von ${r.rows.l` ).
    n( `ength} Werten.``) : null);` ).
    n( `}` ).
    n( `function timeChart(r) {` ).
    n( `  const m = new Map();` ).
    a( `  for (const row of r.rows) { const d = String(row[0] || '').replace(/-/g, ''); if (/^0*$/.test(d)) continue; ` ).
    n( `const k = d.slice(0, 6); m.set(k, (m.get(k) || 0) + (Number(row[1]) || 0)); }` ).
    n( `  if (!m.size) return h('div', { class: 'msg' }, 'Keine Daten.');` ).
    n( `  const keys = [...m.keys()].sort(), all = [];` ).
    n( `  let [y, mo] = [Number(keys[0].slice(0, 4)), Number(keys[0].slice(4))];` ).
    n( `  const last = keys[keys.length - 1];` ).
    a( `  for (let i = 0; i < 240; i++) { const k = ``${y}${String(mo).padStart(2, '0')}``; all.push(k); if (k >= last) ` ).
    n( `break; if (++mo > 12) { mo = 1; y++; } }` ).
  ENDMETHOD.

  METHOD p3.
    n( `  // Mehr als 36 Monate: nach Jahren zusammenfassen, damit alle Daten sichtbar bleiben` ).
    n( `  const byYear = all.length > 36, data = new Map();` ).
    a( `  for (const k of all) { const g = byYear ? k.slice(0, 4) : k; data.set(g, (data.get(g) || 0) + (m.get(k) || 0` ).
    n( `)); }` ).
    a( `  const shown = [...data.keys()], max = Math.max(...data.values(), 1), lbl = (k) => (byYear ? k : ``${k.slice(4` ).
    n( `)}/${k.slice(0, 4)}``);` ).
    a( `  return h('div', {}, h('div', { class: 'muted small' }, ``${byYear ? 'höchstes Jahr' : 'höchster Monat'}: ${nf` ).
    n( `(0).format(max)}``),` ).
    a( `    h('div', { class: 'cols' }, shown.map((k) => hover(h('div', { class: 'c' }, h('i', { style: ``height:${(dat` ).
    n( `a.get(k) / max * 100).toFixed(1)}%`` })), ``${lbl(k)}: ${nf(0).format(data.get(k))}``))),` ).
    a( `    h('div', { class: 'xax' }, h('span', {}, lbl(shown[0])), shown.length > 2 ? h('span', {}, lbl(shown[Math.f` ).
    n( `loor(shown.length / 2)])) : null, shown.length > 1 ? h('span', {}, lbl(shown[shown.length - 1])) : null),` ).
    a( `    byYear ? h('p', { class: 'muted small' }, 'Nach Jahren zusammengefasst, weil der Zeitraum länger als 36 Mo` ).
    n( `nate ist.') : null);` ).
    n( `}` ).
    a( `function colTitle(c) { const agg = { COUNT: 'Anzahl', COUNTD: 'Anzahl', SUM: 'Summe', MIN: 'Kleinster', MAX: '` ).
    n( `Größter', AVG: 'Mittelwert' }[c.agg]; return c.f ? (agg ? ``${agg} ${c.t || c.f}`` : c.t || c.f) : 'Anzahl'; }` ).
    n( `function resultTable(r, onSort) {` ).
    n( `  if (!r.rows.length) return h('div', { class: 'msg' }, 'Keine Daten.');` ).
    n( `  return h('div', {}, h('div', { class: 'scroll', tabindex: '0' }, h('table', {},` ).
    n( `    h('thead', {}, h('tr', {}, r.columns.map((c, i) => h('th', { class: isNum(c) ? 'n' : '' },` ).
    a( `      onSort ? h('button', { title: 'Nach dieser Spalte sortieren', onclick: () => onSort(i + 1) }, colTitle(c` ).
    n( `)) : colTitle(c), c.f ? h('small', {}, ``${c.tab}-${c.f}``) : null)))),` ).
    a( `    h('tbody', {}, r.rows.map((row) => h('tr', {}, row.map((v, i) => h('td', { class: isNum(r.columns[i]) ? 'n` ).
    n( `' : '' }, fmt(r.columns[i], v)))))))),` ).
    a( `    r.more ? h('p', { class: 'muted small' }, ``Es gibt mehr Zeilen. Gezeigt sind die ersten ${nf(0).format(r.r` ).
    n( `ows.length)}.``) : null);` ).
    n( `}` ).
    n( `` ).
    n( `/* ---------- Eigene Abfrage ---------- */` ).
    a( `const OPS = [['EQ', 'gleich'], ['NE', 'ungleich'], ['CP', 'enthält (auch mit *)'], ['GE', 'ab'], ['LE', 'bis']` ).
    a( `, ['GT', 'größer als'], ['LT', 'kleiner als'], ['BT', 'zwischen'], ['IN', 'einer von (mit Komma)'], ['EMPTY', ` ).
    a( `'ist leer'], ['FILLED', 'ist gefüllt'], ['NULL', 'ohne Treffer in der verknüpften Tabelle'], ['NOTNULL', 'mit ` ).
    n( `Treffer in der verknüpften Tabelle']];` ).
    a( `const AGGS = [['', 'Wert zeigen'], ['COUNTD', 'Anzahl verschiedener'], ['SUM', 'Summe'], ['MIN', 'Kleinster'],` ).
    n( ` ['MAX', 'Größter'], ['AVG', 'Mittelwert']];` ).
    n( `function builder() {` ).
    n( `  const B = S.B, page = h('div', {}, h('h1', {}, 'Eigene Abfrage'),` ).
    a( `    h('p', { class: 'sub' }, 'Tabelle wählen, weitere Tabellen per Klick verknüpfen, Felder ankreuzen, ausführ` ).
    n( `en. Gelesen wird direkt aus SAP.'));` ).
    a( `  if (!S.tables) { page.append(h('span', { class: 'spin' })); tables().then(render).catch((e) => { page.append` ).
    n( `(h('div', { class: 'msg err' }, e.message)); }); return page;` ).
    n( `  }` ).
    n( `  page.append(h('div', { class: 'qb' }, panelTables(B), panelFields(B), panelRight(B)), resultArea());` ).
    n( `  return page;` ).
    n( `}` ).
    n( `function tablePicker(onPick, placeholder) {` ).
    n( `  const list = h('div', { class: 'list' });` ).
    n( `  const paint = (q) => {` ).
    a( `    const s = q.trim().toUpperCase(), hit = S.tables.filter((t) => !s || t.n.includes(s) || (t.t || '').toUppe` ).
    n( `rCase().includes(s));` ).
    a( `    const top = ['QALS', 'QAVE', 'QAMV', 'QAMR', 'QMEL', 'QMFE', 'QMSM', 'QMUR', 'PLKO', 'PLPO', 'PLMK', 'MAPL` ).
    n( `', 'QPMK'];` ).
    a( `    hit.sort((a, b) => (top.indexOf(a.n) < 0 ? 99 : top.indexOf(a.n)) - (top.indexOf(b.n) < 0 ? 99 : top.index` ).
    n( `Of(b.n)) || a.n.localeCompare(b.n));` ).
    a( `    list.replaceChildren(...hit.slice(0, 80).map((t) => h('button', { type: 'button', onclick: () => onPick(t.` ).
    a( `n) }, h('code', {}, t.n), h('span', { class: 'd' }, t.t))), hit.length ? '' : h('div', { class: 'msg' }, 'Kein` ).
    n( `e Tabelle gefunden.'));` ).
    n( `  };` ).
    n( `  paint('');` ).
    a( `  return h('div', {}, h('label', { class: 'f' }, placeholder, h('input', { type: 'search', placeholder: 'Name ` ).
    a( `oder Beschreibung, z. B. Prüflos', oninput: (e) => paint(e.target.value) })), h('p', { class: 'muted small' },` ).
    n( ` ``${S.tables.length} Tabellen im Katalog``), list);` ).
    n( `}` ).
    n( `function panelTables(B) {` ).
    a( `  const p = h('section', { class: 'card', style: 'grid-column:auto' }, h('div', { class: 'card-h' }, h('h2', {` ).
    n( `}, h('span', { class: 'step' }, '1'), 'Tabellen')));` ).
    a( `  if (!B.base) { p.append(tablePicker((n) => { S.B = { ...newQuery(), base: n }; S.res = null; render(); }, 'W` ).
    n( `omit soll die Abfrage beginnen?')); return p; }` ).
    a( `  p.append(h('div', { class: 'chip' }, h('code', {}, B.base), ' ', h('span', { class: 'small' }, tabText(B.bas` ).
    n( `e)), h('div', { class: 'how' }, 'Ausgangstabelle')));` ).
    a( `  B.joins.forEach((j, i) => p.append(h('div', { class: 'chip' }, h('code', {}, j.tab), ' ', h('span', { class:` ).
    n( ` 'small' }, tabText(j.tab)),` ).
    a( `    h('div', { class: 'how' }, 'verknüpft über ', j.cond.map((c) => (c.c ? ``${c.rf} = „${c.v || ''}“`` : ``${c.l` ).
    n( `f} = ${c.rf}``)).join(', ')),` ).
    a( `    h('div', { class: 'line' }, h('select', { 'aria-label': 'Art der Verknüpfung', onchange: (e) => { j.kind =` ).
    n( ` e.target.value; } },` ).
    a( `      h('option', { value: 'I', selected: j.kind !== 'L' }, 'nur Zeilen mit Treffer'), h('option', { value: 'L` ).
    n( `', selected: j.kind === 'L' }, 'auch Zeilen ohne Treffer')),` ).
    a( `      h('button', { class: 'btn s', onclick: () => { const gone = B.joins.slice(i).map((x) => x.alias); B.join` ).
    a( `s.splice(i); B.cols = B.cols.filter((c) => !gone.includes(c.a)); B.filt = B.filt.filter((f) => !gone.includes(` ).
    n( `f.a)); B.sort = []; render(); } }, 'Entfernen')))));` ).
    a( `  p.append(h('button', { class: 'btn', onclick: joinDialog }, 'Tabelle verknüpfen'), ' ', h('button', { class:` ).
    n( ` 'link', onclick: () => { S.B = newQuery(); S.res = null; render(); } }, 'Neu beginnen'));` ).
    n( `  return p;` ).
    n( `}` ).
    n( `function panelFields(B) {` ).
    a( `  const p = h('section', { class: 'card', style: 'grid-column:auto' }, h('div', { class: 'card-h' }, h('h2', {` ).
    n( `}, h('span', { class: 'step' }, '2'), 'Felder ankreuzen')));` ).
    n( `  if (!B.base) { p.append(h('p', { class: 'muted' }, 'Zuerst eine Tabelle wählen.')); return p; }` ).
    n( `  for (const a of aliases(B)) {` ).
    a( `    const list = h('div', { class: 'list', style: 'max-height:240px' }, h('div', { style: 'padding:10px' }, h(` ).
    n( `'span', { class: 'spin' })));` ).
    a( `    const search = h('input', { type: 'search', 'aria-label': ``Feld in ${a.tab} suchen``, placeholder: 'Feld su` ).
    n( `chen', oninput: () => paint() });` ).
    n( `    let fs = [];` ).
    n( `    const paint = () => {` ).
    n( `      const s = search.value.trim().toUpperCase();` ).
    a( `      list.replaceChildren(...fs.filter((f) => !s || f.f.includes(s) || (f.t || '').toUpperCase().includes(s))` ).
    n( `.map((f) => {` ).
    n( `        const on = B.cols.some((c) => c.a === a.alias && c.f === f.f && !c.agg);` ).
    a( `        return h('label', {}, h('input', { type: 'checkbox', checked: on, style: 'min-height:0', onchange: (e)` ).
    a( ` => { if (e.target.checked) B.cols.push({ a: a.alias, f: f.f, agg: '' }); else B.cols = B.cols.filter((c) => !` ).
    n( `(c.a === a.alias && c.f === f.f && !c.agg)); B.sort = []; paintRight(); } }),` ).
    a( `          h('code', {}, f.f), f.k ? h('span', { class: 'key' }, 'Schlüssel') : null, h('span', { class: 'd' },` ).
    n( ` f.t));` ).
    n( `      }));` ).
    n( `    };` ).
    a( `    fieldsOf(a.tab).then((x) => { fs = x; paint(); }).catch((e) => list.replaceChildren(h('div', { class: 'msg` ).
    n( ` err' }, e.message)));` ).
    a( `    p.append(h('div', { style: 'margin-bottom:14px' }, h('div', { class: 'line' }, h('code', {}, a.tab), h('sp` ).
    n( `an', { class: 'small muted' }, tabText(a.tab))), search, list));` ).
    n( `  }` ).
    n( `  return p;` ).
    n( `}` ).
    n( `let paintRight = () => {};` ).
    n( `function panelRight(B) {` ).
    n( `  const p = h('section', { class: 'card', style: 'grid-column:auto' });` ).
    n( `  paintRight = () => {` ).
    a( `    const al = aliases(B), opt = (sel) => al.map((a) => h('option', { value: a.alias, selected: a.alias === se` ).
    n( `l }, a.tab));` ).
    a( `    p.replaceChildren(h('div', { class: 'card-h' }, h('h2', {}, h('span', { class: 'step' }, '3'), 'Spalten, F` ).
    n( `ilter, Ausführen')));` ).
    n( `    if (!B.base) { p.append(h('p', { class: 'muted' }, 'Zuerst eine Tabelle wählen.')); return; }` ).
    n( `    p.append(h('h3', { class: 'small', style: 'margin:0 0 6px' }, 'Spalten'));` ).
    a( `    if (!B.cols.length) p.append(h('p', { class: 'muted small' }, 'Noch keine Spalte. Felder links ankreuzen o` ).
    n( `der „Anzahl Zeilen“ hinzufügen.'));` ).
    n( `    B.cols.forEach((c, i) => p.append(h('div', { class: 'line' },` ).
    n( `      h('code', {}, c.f ? ``${(al.find((a) => a.alias === c.a) || {}).tab}-${c.f}`` : 'Anzahl Zeilen'),` ).
    a( `      c.f ? h('select', { 'aria-label': 'Darstellung', onchange: (e) => { c.agg = e.target.value; B.sort = [];` ).
    n( ` } }, AGGS.map(([v, t]) => h('option', { value: v, selected: v === c.agg }, t))) : null,` ).
    a( `      h('button', { class: 'btn s', 'aria-label': 'Spalte entfernen', onclick: () => { B.cols.splice(i, 1); B.` ).
    n( `sort = []; render(); } }, 'Entfernen'))));` ).
    a( `    p.append(h('div', { class: 'line' }, h('button', { class: 'btn s', onclick: () => { B.cols.push({ a: 'T1',` ).
    n( ` f: '', agg: 'COUNT' }); B.sort = []; paintRight(); } }, 'Anzahl Zeilen hinzufügen'),` ).
    n( `      h('span', { class: 'muted small' }, 'Mit Anzahl oder Summe wird nach den übrigen Spalten gruppiert.')));` ).
    n( `    p.append(h('h3', { class: 'small', style: 'margin:14px 0 6px' }, 'Filter'));` ).
    n( `    B.filt.forEach((f, i) => {` ).
    n( `      const fsel = h('select', { 'aria-label': 'Feld', onchange: (e) => { f.f = e.target.value; } });` ).
    a( `      const fill = () => fieldsOf((al.find((a) => a.alias === f.a) || al[0]).tab).then((fs) => { fsel.replaceC` ).
    a( `hildren(...fs.map((x) => h('option', { value: x.f, selected: x.f === f.f }, ``${x.f}  ${x.t || ''}``))); if (!f.` ).
    n( `f && fs[0]) f.f = fs[0].f; });` ).
    n( `      fill();` ).
    n( `      const noVal = ['EMPTY', 'FILLED', 'NULL', 'NOTNULL'].includes(f.op);` ).
    n( `      p.append(h('div', { class: 'line' },` ).
    a( `        h('select', { 'aria-label': 'Tabelle', onchange: (e) => { f.a = e.target.value; f.f = ''; fill(); } },` ).
    n( ` opt(f.a)), fsel,` ).
    a( `        h('select', { 'aria-label': 'Vergleich', onchange: (e) => { f.op = e.target.value; paintRight(); } }, ` ).
    n( `OPS.map(([v, t]) => h('option', { value: v, selected: v === f.op }, t))),` ).
    a( `        noVal ? null : h('input', { 'aria-label': 'Wert', value: f.v || '', placeholder: 'Wert', oninput: (e) ` ).
    n( `=> { f.v = e.target.value; } }),` ).
    a( `        f.op === 'BT' ? h('input', { 'aria-label': 'bis Wert', value: f.v2 || '', placeholder: 'bis', oninput:` ).
    n( ` (e) => { f.v2 = e.target.value; } }) : null,` ).
    n( `        h('button', { class: 'btn s', onclick: () => { B.filt.splice(i, 1); paintRight(); } }, 'Entfernen')));` ).
    n( `    });` ).
    a( `    p.append(h('div', { class: 'line' }, h('button', { class: 'btn s', onclick: () => { B.filt.push({ a: 'T1',` ).
    n( ` f: '', op: 'EQ', v: '' }); paintRight(); } }, 'Filter hinzufügen')));` ).
    n( `    p.append(h('div', { class: 'line', style: 'margin-top:16px' },` ).
    n( `      h('button', { class: 'btn p', disabled: !B.cols.length || S.busy, onclick: runBuilder }, 'Ausführen'),` ).
    a( `      h('label', { class: 'small muted' }, 'höchstens ', h('select', { 'aria-label': 'Zeilenzahl', onchange: (` ).
    a( `e) => { B.maxrows = Number(e.target.value); } }, [100, 500, 1000, 5000].map((n) => h('option', { value: n, sel` ).
    n( `ected: n === B.maxrows }, n))), ' Zeilen')));` ).
    n( `    p.append(savedBox());` ).
    n( `  };` ).
    n( `  paintRight();` ).
    n( `  return p;` ).
    n( `}` ).
    n( `async function runBuilder() {` ).
    n( `  const B = S.B;` ).
    n( `  if (!B.base || !B.cols.length) return;` ).
    n( `  S.busy = true; S.err = ''; if (S.view === 'abfrage') render();` ).
    a( `  try { S.res = await runQuery({ ...B, filt: B.filt.filter((f) => f.f) }); } catch (e) { S.err = e.message; S.` ).
    n( `res = null; }` ).
    n( `  S.busy = false;` ).
    a( `  if (S.view === 'abfrage') { render(); const e = $('#ergebnis'); if (e) e.scrollIntoView({ block: 'start' });` ).
    n( ` }` ).
    n( `}` ).
    n( `function resultArea() {` ).
    a( `  const box = h('section', { class: 'card wide', id: 'ergebnis', style: 'margin-top:16px' }, h('div', { class:` ).
    n( ` 'card-h' }, h('h2', {}, 'Ergebnis'),` ).
    a( `    S.res && S.res.rows.length ? h('div', { class: 'tools' }, h('button', { class: 'btn s', onclick: () => csv` ).
    n( `(S.res) }, 'Als CSV speichern')) : null));` ).
    n( `  if (S.busy) box.append(h('span', { class: 'spin', role: 'status', 'aria-label': 'lädt' }), ' SAP liest …');` ).
    n( `  else if (S.err) box.append(h('div', { class: 'msg err' }, S.err));` ).
    n( `  else if (!S.res) box.append(h('p', { class: 'muted' }, 'Noch nicht ausgeführt.'));` ).
    n( `  else {` ).
    a( `    const r = S.res, groupable = r.columns.length >= 2 && r.columns.length <= 3 && isNum(r.columns[r.columns.l` ).
    n( `ength - 1]) && r.columns.slice(0, -1).every((c) => !isNum(c)) && r.rows.length <= 60;` ).
    a( `    box.append(h('p', { class: 'muted small' }, ``${nf(0).format(r.rows.length)} Zeilen. Ein Klick auf eine Übe` ).
    n( `rschrift sortiert.``));` ).
    a( `    if (groupable && r.rows.length) box.append(h('div', { style: 'max-width:760px;margin-bottom:16px' }, r.col` ).
    n( `umns.length === 2 && r.columns[0].dt === 'DATS' ? timeChart(r) : barChart(r, {})));` ).
    a( `    box.append(resultTable(r, (col) => { const cur = S.B.sort[0]; S.B.sort = [{ col, desc: cur && cur.col === ` ).
    n( `col ? !cur.desc : false }]; runBuilder(); }));` ).
    n( `  }` ).
    n( `  return box;` ).
    n( `}` ).
    n( `function csv(r) {` ).
    n( `  const esc = (v) => ``"${String(v == null ? '' : v).replace(/"/g, '""')}"``;` ).
    a( `  const text = '\ufeff' + [r.columns.map((c) => esc(colTitle(c))).join(';'), ...r.rows.map((row) => row.map((v` ).
  ENDMETHOD.

  METHOD p4.
    n( `, i) => esc(fmt(r.columns[i], v))).join(';'))].join('\r\n');` ).
    a( `  const a = h('a', { href: URL.createObjectURL(new Blob([text], { type: 'text/csv' })), download: ``qm_abfrage_` ).
    n( `${today()}.csv`` });` ).
    n( `  document.body.append(a); a.click(); a.remove();` ).
    n( `}` ).
    n( `/* Gespeicherte Abfragen: nur in diesem Browser */` ).
    a( `const store = { get() { try { return JSON.parse(localStorage.getItem('qmdash.abfragen') || '[]'); } catch (e) ` ).
    a( `{ return []; } }, set(v) { try { localStorage.setItem('qmdash.abfragen', JSON.stringify(v)); } catch (e) { /* ` ).
    n( `kein Speicher */ } } };` ).
    n( `function savedBox() {` ).
    a( `  const all = store.get(), name = h('input', { 'aria-label': 'Name der Abfrage', placeholder: 'Name', style: '` ).
    n( `flex:1 1 120px' });` ).
    a( `  return h('div', { style: 'margin-top:18px;border-top:1px solid var(--line);padding-top:12px' }, h('h3', { cl` ).
    n( `ass: 'small', style: 'margin:0 0 6px' }, 'Meine Abfragen'),` ).
    a( `    h('div', { class: 'line' }, name, h('button', { class: 'btn s', disabled: !S.B.cols.length, onclick: () =>` ).
    a( ` { const n = name.value.trim(); if (!n) { name.focus(); return; } store.set([...store.get().filter((x) => x.na` ).
    n( `me !== n), { name: n, q: clone(S.B) }]); paintRight(); } }, 'Speichern')),` ).
    a( `    all.length ? all.map((x) => h('div', { class: 'line' }, h('button', { class: 'link', onclick: () => { S.B ` ).
    n( `= { ...newQuery(), ...clone(x.q) }; S.res = null; render(); runBuilder(); } }, x.name),` ).
    a( `      h('button', { class: 'btn s', 'aria-label': ``Abfrage ${x.name} löschen``, onclick: () => { store.set(stor` ).
    n( `e.get().filter((y) => y.name !== x.name)); paintRight(); } }, 'Löschen')))` ).
    n( `      : h('p', { class: 'muted small' }, 'Gespeicherte Abfragen bleiben in diesem Browser.'));` ).
    n( `}` ).
    n( `/* Verknüpfen: Vorschläge aus SAP, sonst frei */` ).
    n( `function joinDialog() {` ).
    n( `  const B = S.B, dlg = $('#dlg'), al = aliases(B);` ).
    n( `  let from = al[al.length - 1].alias;` ).
    n( `  const body = h('div', {});` ).
    a( `  const nextAlias = () => { for (let i = 2; i < 30; i++) if (!al.some((a) => a.alias === 'T' + i)) return 'T' ` ).
    n( `+ i; };` ).
    a( `  const add = (tab, cond) => { B.joins.push({ tab, alias: nextAlias(), kind: 'I', cond: cond.map((c) => ({ la:` ).
    n( ` from, lf: c.l, rf: c.r })) }); dlg.close(); render(); };` ).
    n( `  const free = (tab) => {` ).
    n( `    const fromTab = al.find((a) => a.alias === from).tab, rowsBox = h('div', {}), pairs = [];` ).
    n( `    body.replaceChildren(h('span', { class: 'spin' }));` ).
    n( `    Promise.all([fieldsOf(fromTab), fieldsOf(tab)]).then(([lf, rf]) => {` ).
    n( `      const same = rf.filter((x) => x.k && lf.some((y) => y.f === x.f));` ).
    a( `      (same.length ? same : rf.filter((x) => lf.some((y) => y.f === x.f)).slice(0, 1)).forEach((x) => pairs.pu` ).
    n( `sh({ l: x.f, r: x.f }));` ).
    n( `      if (!pairs.length) pairs.push({ l: lf[0].f, r: rf[0].f });` ).
    n( `      const paint = () => rowsBox.replaceChildren(...pairs.map((p, i) => h('div', { class: 'line' },` ).
    a( `        h('select', { 'aria-label': ``Feld in ${fromTab}``, onchange: (e) => { p.l = e.target.value; } }, lf.map` ).
    n( `((x) => h('option', { value: x.f, selected: x.f === p.l }, ``${x.f}  ${x.t || ''}``))), ' = ',` ).
    a( `        h('select', { 'aria-label': ``Feld in ${tab}``, onchange: (e) => { p.r = e.target.value; } }, rf.map((x)` ).
    n( ` => h('option', { value: x.f, selected: x.f === p.r }, ``${x.f}  ${x.t || ''}``))),` ).
    a( `        pairs.length > 1 ? h('button', { class: 'btn s', onclick: () => { pairs.splice(i, 1); paint(); } }, 'E` ).
    n( `ntfernen') : null)));` ).
    n( `      paint();` ).
    a( `      body.replaceChildren(h('p', {}, h('code', {}, fromTab), ' mit ', h('code', {}, tab), ' verknüpfen über:'` ).
    n( `), rowsBox,` ).
    a( `        h('div', { class: 'line' }, h('button', { class: 'btn s', onclick: () => { pairs.push({ l: lf[0].f, r:` ).
    a( ` rf[0].f }); paint(); } }, 'Weiteres Feldpaar'), h('button', { class: 'btn p', onclick: () => add(tab, pairs) ` ).
    n( `}, 'Verknüpfen')));` ).
    n( `    }).catch((e) => body.replaceChildren(h('div', { class: 'msg err' }, e.message)));` ).
    n( `  };` ).
    n( `  const load = () => {` ).
    n( `    const fromTab = al.find((a) => a.alias === from).tab;` ).
    n( `    body.replaceChildren(h('span', { class: 'spin' }), ' SAP sucht passende Tabellen …');` ).
    n( `    api('related', { table: fromTab }).then((rel) => {` ).
    n( `      const used = al.map((a) => a.tab), list = h('div', { class: 'list' });` ).
    n( `      const paint = (q) => {` ).
    a( `        const s = q.trim().toUpperCase(), hit = rel.filter((x) => !used.includes(x.n) && (!s || x.n.includes(s` ).
    n( `) || (x.t || '').toUpperCase().includes(s)));` ).
    a( `        list.replaceChildren(...hit.slice(0, 120).map((x) => h('button', { type: 'button', onclick: () => add(` ).
    n( `x.n, x.cond) }, h('code', {}, x.n),` ).
    a( `          h('span', { class: 'd' }, ``${x.t || ''} · ${x.kind === 'child' ? 'Einzelsätze dazu' : 'Stammdaten da` ).
    a( `zu'} · über ${x.cond.map((c) => c.l).join(', ')}``))), hit.length ? '' : h('div', { class: 'msg' }, 'Kein Vorsc` ).
    n( `hlag. Unten frei verknüpfen.'));` ).
    n( `      };` ).
    n( `      paint('');` ).
    a( `      body.replaceChildren(h('label', { class: 'f' }, ``Vorschläge zu ${fromTab} (ein Klick verknüpft)``, h('inp` ).
    n( `ut', { type: 'search', placeholder: 'Vorschläge durchsuchen', oninput: (e) => paint(e.target.value) })), list,` ).
    a( `        h('details', { style: 'margin-top:12px' }, h('summary', { style: 'cursor:pointer;min-height:44px;displ` ).
    n( `ay:flex;align-items:center' }, 'Andere Tabelle frei verknüpfen'), tablePicker((n) => free(n), 'Tabelle')));` ).
    n( `    }).catch((e) => body.replaceChildren(h('div', { class: 'msg err' }, e.message)));` ).
    n( `  };` ).
    a( `  dlg.replaceChildren(h('div', { class: 'card-h' }, h('h2', {}, 'Tabelle verknüpfen'), h('button', { class: 'b` ).
    n( `tn s', onclick: () => dlg.close() }, 'Schließen')),` ).
    a( `    al.length > 1 ? h('label', { class: 'f', style: 'margin-bottom:10px' }, 'Verknüpfen mit', h('select', { on` ).
    a( `change: (e) => { from = e.target.value; load(); } }, al.map((a) => h('option', { value: a.alias, selected: a.a` ).
    n( `lias === from }, a.tab)))) : '', body);` ).
    n( `  dlg.showModal(); load();` ).
    n( `}` ).
    n( `` ).
    n( `/* ---------- Start ---------- */` ).
    n( `// Übergabe aus Health Check und Fragen: die Abfrage steht hinter #abfrage=` ).
    n( `let handover = null;` ).
    n( `if (location.hash.startsWith('#abfrage=')) {` ).
    n( `  try { handover = JSON.parse(decodeURIComponent(location.hash.slice(9))); } catch (e) { handover = null; }` ).
    n( `  history.replaceState(null, '', '#abfrage');` ).
    n( `}` ).
    a( `if (location.hash && [...DASH.map((d) => d.id), 'abfrage'].includes(location.hash.slice(1))) S.view = location` ).
    n( `.hash.slice(1);` ).
    n( `appLinks('');` ).
    n( `if (handover && handover.base) { S.B = { ...newQuery(), ...handover }; S.view = 'abfrage'; }` ).
    n( `render();` ).
    n( `if (handover && handover.base) tables().then(() => { render(); runBuilder(); }).catch(() => {});` ).
    a( `api('info').then((i) => { $('#sys').textContent = ``SAP ${i.system} · Mandant ${i.client} · ${i.user}``; }).catc` ).
    n( `h((e) => { $('#sys').textContent = e.message; });` ).
    n( `tables().catch(() => {});` ).
    n( `</script>` ).
    n( `</body>` ).
    n( `</html>` ).
    n( `` ).
  ENDMETHOD.

ENDCLASS.
