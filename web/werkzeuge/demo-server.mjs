// Demo-Server ohne SAP: liefert die Seite und dieselbe Schnittstelle wie der SAP-Dienst,
// aber mit erfundenen Beispieldaten. Zum Entwickeln und Vorführen.
// Aufruf im Ordner web:  node werkzeuge/demo-server.mjs   ->  http://localhost:8090/
import http from 'node:http';
import fs from 'node:fs';

const PORT = Number(process.env.PORT || 8090);
let seed = 7; const rnd = () => (seed = (seed * 16807) % 2147483647) / 2147483647;
const pick = (a) => a[Math.floor(rnd() * a.length)], pad = (n, l) => String(n).padStart(l, '0');
const day = (back) => { const d = new Date(Date.UTC(2026, 11, 20) - Math.floor(back) * 864e5); return d.toISOString().slice(0, 10).replace(/-/g, ''); };
// Feld: [Name, Text, Schlüssel, Typ, Länge, Dezimalen, Konvertierung]
const T = {
  QALS: { t: 'Prüflos', f: [['PRUEFLOS', 'Prüflos', 1, 'NUMC', 12, 0, 'ALPHA'], ['WERK', 'Werk', 0, 'CHAR', 4], ['ART', 'Prüfart', 0, 'CHAR', 8], ['MATNR', 'Material', 0, 'CHAR', 40, 0, 'MATN1'], ['ENSTEHDAT', 'Erstellt am', 0, 'DATS', 8], ['LOSMENGE', 'Prüflosmenge', 0, 'QUAN', 13, 3], ['MENGENEINH', 'Mengeneinheit', 0, 'UNIT', 3], ['KTEXTLOS', 'Kurztext', 0, 'CHAR', 40]], r: [] },
  QAVE: { t: 'Verwendungsentscheid', f: [['PRUEFLOS', 'Prüflos', 1, 'NUMC', 12, 0, 'ALPHA'], ['VCODE', 'VE-Code', 0, 'CHAR', 4], ['VBEWERTUNG', 'Bewertung', 0, 'CHAR', 1], ['VDATUM', 'Datum VE', 0, 'DATS', 8]], r: [] },
  QAMV: { t: 'Merkmal zum Prüflos', f: [['PRUEFLOS', 'Prüflos', 1, 'NUMC', 12, 0, 'ALPHA'], ['VORGLFNR', 'Vorgang', 1, 'NUMC', 8], ['MERKNR', 'Merkmal', 1, 'NUMC', 4], ['VERWMERKM', 'Stammprüfmerkmal', 0, 'CHAR', 8], ['KURZTEXT', 'Kurztext', 0, 'CHAR', 40]], r: [] },
  QAMR: { t: 'Merkmalsergebnis', f: [['PRUEFLOS', 'Prüflos', 1, 'NUMC', 12, 0, 'ALPHA'], ['VORGLFNR', 'Vorgang', 1, 'NUMC', 8], ['MERKNR', 'Merkmal', 1, 'NUMC', 4], ['MBEWERTG', 'Bewertung', 0, 'CHAR', 1], ['MITTELWERT', 'Mittelwert', 0, 'FLTP', 16, 16]], r: [] },
  QMEL: { t: 'Qualitätsmeldung', f: [['QMNUM', 'Meldung', 1, 'CHAR', 12, 0, 'ALPHA'], ['QMART', 'Meldungsart', 0, 'CHAR', 2], ['QMTXT', 'Beschreibung', 0, 'CHAR', 40], ['MATNR', 'Material', 0, 'CHAR', 40, 0, 'MATN1'], ['MAWERK', 'Werk', 0, 'CHAR', 4], ['ERDAT', 'Angelegt am', 0, 'DATS', 8], ['PRIOK', 'Priorität', 0, 'CHAR', 1], ['QMDAB', 'Abschluss am', 0, 'DATS', 8], ['PRUEFLOS', 'Prüflos', 0, 'NUMC', 12, 0, 'ALPHA']], r: [] },
  QMFE: { t: 'Fehlerposition', f: [['QMNUM', 'Meldung', 1, 'CHAR', 12, 0, 'ALPHA'], ['FENUM', 'Position', 1, 'NUMC', 4], ['FEGRP', 'Fehlergruppe', 0, 'CHAR', 8], ['FECOD', 'Fehlerart', 0, 'CHAR', 4], ['ANZFEHLER', 'Anzahl Fehler', 0, 'QUAN', 7, 0]], r: [] },
  QMSM: { t: 'Maßnahme', f: [['QMNUM', 'Meldung', 1, 'CHAR', 12, 0, 'ALPHA'], ['MANUM', 'Maßnahme', 1, 'NUMC', 4], ['MNGRP', 'Maßnahmengruppe', 0, 'CHAR', 8], ['MNCOD', 'Maßnahmencode', 0, 'CHAR', 4], ['MATXT', 'Text', 0, 'CHAR', 40], ['PETER', 'Geplantes Ende', 0, 'DATS', 8], ['ERLDAT', 'Erledigt am', 0, 'DATS', 8], ['ERNAM', 'Angelegt von', 0, 'CHAR', 12], ['KZLOESCH', 'Löschkennzeichen', 0, 'CHAR', 1]], r: [] },
  PLKO: { t: 'Plankopf', f: [['PLNTY', 'Plantyp', 1, 'CHAR', 1], ['PLNNR', 'Plangruppe', 1, 'CHAR', 8], ['PLNAL', 'Zähler', 1, 'CHAR', 2], ['KTEXT', 'Kurztext', 0, 'CHAR', 40], ['WERKS', 'Werk', 0, 'CHAR', 4], ['VERWE', 'Verwendung', 0, 'CHAR', 3], ['STATU', 'Status', 0, 'CHAR', 3], ['DATUV', 'Gültig ab', 0, 'DATS', 8], ['ANDAT', 'Angelegt am', 0, 'DATS', 8], ['ANNAM', 'Angelegt von', 0, 'CHAR', 12]], r: [] },
  PLMK: { t: 'Planmerkmal', f: [['PLNTY', 'Plantyp', 1, 'CHAR', 1], ['PLNNR', 'Plangruppe', 1, 'CHAR', 8], ['PLNKN', 'Knoten', 1, 'NUMC', 8], ['MERKNR', 'Merkmal', 1, 'NUMC', 4], ['VERWMERKM', 'Stammprüfmerkmal', 0, 'CHAR', 8], ['KURZTEXT', 'Kurztext', 0, 'CHAR', 40]], r: [] },
  MAPL: { t: 'Materialzuordnung zum Plan', f: [['MATNR', 'Material', 1, 'CHAR', 40, 0, 'MATN1'], ['WERKS', 'Werk', 1, 'CHAR', 4], ['PLNTY', 'Plantyp', 1, 'CHAR', 1], ['PLNNR', 'Plangruppe', 1, 'CHAR', 8], ['PLNAL', 'Zähler', 1, 'CHAR', 2]], r: [] },
  QPMK: { t: 'Stammprüfmerkmal', f: [['ZAEHLER', 'Werk', 1, 'CHAR', 4], ['MKMNR', 'Merkmal', 1, 'CHAR', 8], ['VERSION', 'Version', 1, 'CHAR', 6], ['SORTFELD', 'Suchfeld', 0, 'CHAR', 40]], r: [] },
  TQ80: { t: 'Meldungsart', f: [['QMART', 'Meldungsart', 1, 'CHAR', 2], ['QMTYP', 'Meldungstyp', 0, 'CHAR', 2]], r: [{ QMART: 'Q1', QMTYP: '02' }, { QMART: 'Q2', QMTYP: '02' }, { QMART: 'Q3', QMTYP: '02' }, { QMART: 'F2', QMTYP: '02' }, { QMART: 'M1', QMTYP: '01' }] },
  MAKT: { t: 'Materialkurztext', f: [['MATNR', 'Material', 1, 'CHAR', 40, 0, 'MATN1'], ['SPRAS', 'Sprache', 1, 'LANG', 1], ['MAKTX', 'Materialkurztext', 0, 'CHAR', 40]], r: [] },
};
const mats = Array.from({ length: 14 }, (_, i) => pad(50 + i * 3, 18)), werke = ['1010', '1010', '1010', '1710', '2010'];
const merk = ['Länge', 'Durchmesser', 'Härte', 'Oberfläche', 'Gewicht', 'Beschriftung', 'Verpackung'];
mats.forEach((m, i) => T.MAKT.r.push({ MATNR: m, SPRAS: 'D', MAKTX: `Bauteil ${String.fromCharCode(65 + i)}-${100 + i}` }));
for (let i = 1; i <= 420; i++) {
  const los = pad(10000000000 + i, 12), back = rnd() * 700, werk = pick(werke), rej = rnd() < 0.12;
  T.QALS.r.push({ PRUEFLOS: los, WERK: werk, ART: pick(['01', '01', '01', '04', '04', '89', '05']), MATNR: pick(mats), ENSTEHDAT: day(back), LOSMENGE: Math.round(rnd() * 900 + 10), MENGENEINH: 'ST', KTEXTLOS: `Prüflos ${i}` });
  if (back > 12) T.QAVE.r.push({ PRUEFLOS: los, VCODE: rej ? 'R1' : 'A1', VBEWERTUNG: rej ? 'R' : 'A', VDATUM: day(back - 5) });
  merk.slice(0, 3 + (i % 4)).forEach((k, n) => {
    T.QAMV.r.push({ PRUEFLOS: los, VORGLFNR: '00000001', MERKNR: pad((n + 1) * 10, 4), VERWMERKM: 'MK' + pad(n + 1, 4), KURZTEXT: k });
    T.QAMR.r.push({ PRUEFLOS: los, VORGLFNR: '00000001', MERKNR: pad((n + 1) * 10, 4), MBEWERTG: rnd() < (rej ? 0.4 : 0.04) + n * 0.01 ? 'R' : 'A', MITTELWERT: Math.round(rnd() * 1000) / 10 });
  });
}
for (let i = 1; i <= 160; i++) {
  const nr = pad(200000000 + i, 12), back = rnd() * 600, done = rnd() < 0.6;
  T.QMEL.r.push({ QMNUM: nr, QMART: pick(['Q1', 'Q2', 'Q2', 'Q3', 'F2']), QMTXT: pick(['Maß außer Toleranz', 'Kratzer auf Oberfläche', 'Falsche Beschriftung', 'Transportschaden', 'Fehlende Dokumente']), MATNR: pick(mats), MAWERK: pick(werke), ERDAT: day(back), PRIOK: pick(['1', '2', '2', '3', '']), QMDAB: done ? day(Math.max(back - 20, 0)) : '00000000', PRUEFLOS: '000000000000' });
  for (let f = 1; f <= 1 + (i % 3); f++) T.QMFE.r.push({ QMNUM: nr, FENUM: pad(f, 4), FEGRP: pick(['QM-MASS', 'QM-OBFL', 'QM-DOKU']), FECOD: pick(['0010', '0020', '0030']), ANZFEHLER: 1 + Math.floor(rnd() * 5) });
  for (let m = 1; m <= (i % 3); m++) { const erl = done || rnd() < 0.3; T.QMSM.r.push({ QMNUM: nr, MANUM: pad(m, 4), MNGRP: pick(['QM-SOF', 'QM-KOR', 'QM-VOR']), MNCOD: pick(['0010', '0020']), MATXT: pick(['Sortierung veranlassen', 'Lieferant informieren', '8D-Bericht anfordern', 'Prüfplan anpassen']), PETER: day(back - 30 - rnd() * 40), ERLDAT: erl ? day(Math.max(back - 25, 0)) : '00000000', ERNAM: pick(['MEIER', 'SCHULZ', 'YILMAZ']), KZLOESCH: '' }); }
}
for (let i = 1; i <= 60; i++) {
  const g = 'P' + pad(i, 7), werk = pick(werke);
  T.PLKO.r.push({ PLNTY: 'Q', PLNNR: g, PLNAL: '01', KTEXT: `Prüfplan ${i}`, WERKS: werk, VERWE: pick(['5', '5', '51', '3']), STATU: pick(['4', '4', '4', '1', '2']), DATUV: '20260101', ANDAT: day(rnd() * 500), ANNAM: pick(['MEIER', 'SCHULZ', 'YILMAZ']) });
  merk.slice(0, 2 + (i % 5)).forEach((k, n) => T.PLMK.r.push({ PLNTY: 'Q', PLNNR: g, PLNKN: '00000001', MERKNR: pad((n + 1) * 10, 4), VERWMERKM: 'MK' + pad(n + 1, 4), KURZTEXT: k }));
  T.MAPL.r.push({ MATNR: pick(mats), WERKS: werk, PLNTY: 'Q', PLNNR: g, PLNAL: '01' });
}
merk.forEach((k, n) => T.QPMK.r.push({ ZAEHLER: '1010', MKMNR: 'MK' + pad(n + 1, 4), VERSION: '000001', SORTFELD: k.toUpperCase() }));

const finfo = (tab) => T[tab].f.map(([f, t, k, dt, len, dec, cv]) => ({ f, t, k: !!k, dt, len, dec: dec || 0, cv: cv || '', ct: '' }));
const fail = (m) => { throw new Error(m); };
const NUMT = ['QUAN', 'DEC', 'CURR', 'FLTP', 'INT4'];
function lit(fi, v) {
  v = String(v == null ? '' : v).trim();
  if (fi.dt === 'DATS') { const m = v.match(/^(\d\d)\.(\d\d)\.(\d{4})$/); v = m ? m[3] + m[2] + m[1] : v.replace(/-/g, ''); return v || '00000000'; }
  if (NUMT.includes(fi.dt)) return Number(v.replace(',', '.'));
  if (fi.cv && /^\d+$/.test(v)) return v.padStart(fi.cv === 'MATN1' ? 18 : fi.len, '0');
  return v;
}
function related(tab) {
  const own = T[tab].f.map((x) => x[0]), ownKey = T[tab].f.filter((x) => x[2]).map((x) => x[0]), out = [];
  for (const [n, o] of Object.entries(T)) {
    if (n === tab) continue;
    const of = o.f.map((x) => x[0]), ok = o.f.filter((x) => x[2]).map((x) => x[0]);
    if (ok.every((k) => own.includes(k))) out.push({ n, t: o.t, kind: 'lookup', cond: ok.map((k) => ({ l: k, r: k })) });
    else if (ownKey.every((k) => of.includes(k))) out.push({ n, t: o.t, kind: 'child', cond: ownKey.map((k) => ({ l: k, r: k })) });
  }
  return out;
}
function query(q) {
  const base = String(q.base || '').toUpperCase(); T[base] || fail(`Tabelle ${base} gehört nicht zum Katalog der QM-Tabellen.`);
  const al = { T1: base }; let rows = T[base].r.map((r) => ({ T1: r }));
  const fi = (a, f) => finfo(al[a] || fail(`Unbekannte Tabelle ${a}.`)).find((x) => x.f === String(f).toUpperCase()) || fail(`Feld ${f} gibt es in Tabelle ${al[a]} nicht.`);
  for (const j of q.joins || []) {
    const tab = String(j.tab).toUpperCase(); T[tab] || fail(`Tabelle ${tab} gehört nicht zum Katalog der QM-Tabellen.`);
    (j.cond || []).length || fail(`Die Verknüpfung mit ${tab} hat keine Bedingung.`);
    j.cond.forEach((c) => { fi(c.la, c.lf); }); al[j.alias] = tab; j.cond.forEach((c) => fi(j.alias, c.rf));
    const idx = new Map(); for (const r of T[tab].r) { const k = j.cond.map((c) => r[c.rf]).join('|'); (idx.get(k) || idx.set(k, []).get(k)).push(r); }
    const out = [];
    for (const r of rows) { const hit = idx.get(j.cond.map((c) => r[c.la][c.lf]).join('|')); if (hit) for (const x of hit) out.push({ ...r, [j.alias]: x }); else if (j.kind === 'L') out.push({ ...r, [j.alias]: {} }); }
    rows = out;
  }
  for (const f of q.filt || []) {
    const a = f.a || 'T1', info = fi(a, f.f), get = (r) => (r[a] || {})[info.f], v = lit(info, f.v), v2 = lit(info, f.v2);
    const empty = (x) => x == null || x === '' || /^0+$/.test(String(x)) && (info.dt === 'DATS' || info.dt === 'NUMC') || x === 0;
    const like = () => { let p = String(f.v || ''); if (!/[*+]/.test(p)) p = `*${p}*`; return new RegExp('^' + p.replace(/[.?^${}()|[\]\\]/g, '\\$&').replace(/\*/g, '.*').replace(/\+/g, '.') + '$', 'i'); };
    const test = { EQ: (x) => x === v, NE: (x) => x !== v, GT: (x) => x > v, GE: (x) => x >= v, LT: (x) => x < v, LE: (x) => x <= v, BT: (x) => x >= v && x <= v2, CP: (x) => like().test(x), NP: (x) => !like().test(x),
      IN: (x) => String(f.v).split(',').map((s) => lit(info, s)).includes(x), EMPTY: empty, FILLED: (x) => !empty(x) }[String(f.op).toUpperCase()] || fail(`Unbekannter Vergleich ${f.op}.`);
    rows = rows.filter((r) => test(get(r)));
  }
  const cols = (q.cols || []).map((c, i) => { const agg = String(c.agg || '').toUpperCase(); if (agg === 'COUNT' && !c.f) return { id: `C${i + 1}`, tab: '', f: '', t: '', dt: 'INT4', dec: 0, cv: '', agg }; const a = c.a || 'T1', x = fi(a, c.f); if ((agg === 'SUM' || agg === 'AVG') && !NUMT.includes(x.dt)) fail(`Summe geht nur bei Zahlenfeldern (${x.f} ist keins).`); return { id: `C${i + 1}`, tab: al[a], f: x.f, t: x.t, dt: agg.startsWith('COUNT') ? 'INT4' : agg === 'AVG' ? 'FLTP' : x.dt, dec: x.dec, cv: agg.startsWith('COUNT') ? '' : x.cv, agg, a }; });
  cols.length || fail('Die Abfrage hat keine Spalten.');
  const val = (r, c) => (r[c.a] || {})[c.f];
  let out;
  if (cols.some((c) => c.agg)) {
    const groups = new Map();
    for (const r of rows) { const k = cols.filter((c) => !c.agg).map((c) => val(r, c)).join('\u0001'); (groups.get(k) || groups.set(k, []).get(k)).push(r); }
    if (!groups.size && cols.every((c) => c.agg)) groups.set('', []);
    out = [...groups.values()].map((g) => cols.map((c) => { const xs = g.map((r) => val(r, c)); switch (c.agg) { case '': return xs[0]; case 'COUNT': return c.f ? new Set(xs).size : g.length; case 'COUNTD': return new Set(xs).size; case 'SUM': return xs.reduce((s, x) => s + Number(x || 0), 0); case 'AVG': return xs.length ? xs.reduce((s, x) => s + Number(x || 0), 0) / xs.length : 0; case 'MIN': return xs.reduce((m, x) => (x < m ? x : m), xs[0]); case 'MAX': return xs.reduce((m, x) => (x > m ? x : m), xs[0]); default: fail(`Unbekannte Verdichtung ${c.agg}.`); } }));
  } else out = rows.map((r) => cols.map((c) => val(r, c)));
  for (const s of [...(q.sort || [])].reverse()) { const i = s.col - 1; if (i < 0 || i >= cols.length) continue; out.sort((x, y) => (x[i] < y[i] ? -1 : x[i] > y[i] ? 1 : 0) * (s.desc ? -1 : 1)); }
  const max = Math.min(Math.max(Number(q.maxrows) || 500, 1), 5000), more = out.length > max;
  return { columns: cols.map(({ a, ...c }) => c), rows: out.slice(0, max).map((r) => Object.fromEntries(r.map((v, i) => [`C${i + 1}`, v]))), more };
}
http.createServer((req, res) => {
  const url = new URL(req.url, 'http://x'), send = (code, body, type = 'application/json; charset=utf-8') => { res.writeHead(code, { 'Content-Type': type, 'Cache-Control': 'no-store' }); res.end(typeof body === 'string' ? body : JSON.stringify(body)); };
  const p = url.pathname.replace(/^.*\/api\//, '/api/');
  try {
    if (p === '/' || p === '/index.html') return send(200, fs.readFileSync(new URL('../index.html', import.meta.url), 'utf8'), 'text/html; charset=utf-8');
    if (p === '/api/info') return send(200, { user: 'DEMO', system: 'DEMO', client: '000', langu: 'D' });
    if (p === '/api/tables') return send(200, Object.entries(T).map(([n, o]) => ({ n, t: o.t, k: o.f.filter((x) => x[2]).map((x) => x[0]) })));
    const tab = String(url.searchParams.get('table') || '').toUpperCase();
    if (p === '/api/fields') return T[tab] ? send(200, finfo(tab)) : send(400, { error: `Tabelle ${tab} gehört nicht zum Katalog der QM-Tabellen.` });
    if (p === '/api/related') return T[tab] ? send(200, related(tab)) : send(400, { error: `Tabelle ${tab} gehört nicht zum Katalog der QM-Tabellen.` });
    if (p === '/api/query') { let b = ''; req.on('data', (d) => { b += d; }); req.on('end', () => { try { send(200, query(JSON.parse(b))); } catch (e) { send(400, { error: e.message }); } }); return; }
    send(404, { error: `Unbekannter Pfad ${p}` });
  } catch (e) { send(400, { error: e.message }); }
}).listen(PORT, '127.0.0.1', () => console.log(`Demo ohne SAP: http://localhost:${PORT}/`));
