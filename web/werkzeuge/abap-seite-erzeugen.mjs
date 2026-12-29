// Erzeugt die ABAP-Klassen mit den Seiten der Webanwendungen:
//   web/index.html -> ZCL_QM_DASH_UI    web/check.html -> ZCL_QM_CHECK_UI    web/ask.html -> ZCL_QM_ASK_UI
// Der SAP-Dienst liefert die Seiten aus diesen Klassen aus, deshalb nach jeder
// Änderung an einer Seite ausführen und die Klasse in SAP neu aktivieren.
// Aufruf im Ordner web:  node werkzeuge/abap-seite-erzeugen.mjs
import fs from 'node:fs';

const SEITEN = [
  ['index.html', 'zcl_qm_dash_ui', 'SAP QM Dashboards: die Seite der Dashboards und des Abfrage-Baukastens.', 'QM Dashboards: Seite der Webanwendung (erzeugt)'],
  ['check.html', 'zcl_qm_check_ui', 'SAP QM Health Check: die Seite der Webanwendung.', 'QM Health Check: Seite der Webanwendung (erzeugt)'],
  ['ask.html', 'zcl_qm_ask_ui', 'SAP QM Fragen: die Seite der Webanwendung.', 'QM Fragen: Seite der Webanwendung (erzeugt)'],
];
for (const [datei, klasse, kommentar, text] of SEITEN) {
  const html = fs.readFileSync(new URL('../' + datei, import.meta.url), 'utf8').replaceAll('\r\n', '\n');
  const calls = [];
  for (const line of html.split('\n')) {
    const parts = line.match(/[\s\S]{1,110}/g) || [''];
    parts.forEach((p, i) => calls.push(`    ${i === parts.length - 1 ? 'n' : 'a'}( \`${p.replaceAll('`', '``')}\` ).`));
  }
  const blocks = [];
  for (let i = 0; i < calls.length; i += 200) blocks.push(calls.slice(i, i + 200));
  const out = `"! ${kommentar}
"! Erzeugt aus web/${datei} mit web/werkzeuge/abap-seite-erzeugen.mjs. Nicht von Hand ändern.
CLASS ${klasse} DEFINITION PUBLIC FINAL CREATE PUBLIC.

  PUBLIC SECTION.
    CLASS-METHODS get
      RETURNING VALUE(rv_html) TYPE string.

  PRIVATE SECTION.
    CLASS-DATA gt_part TYPE STANDARD TABLE OF string WITH EMPTY KEY.
    CLASS-METHODS a IMPORTING s TYPE string.
    CLASS-METHODS n IMPORTING s TYPE string.
${blocks.map((_, i) => `    CLASS-METHODS p${i + 1}.`).join('\n')}
ENDCLASS.


CLASS ${klasse} IMPLEMENTATION.

  METHOD get.
    CLEAR gt_part.
${blocks.map((_, i) => `    p${i + 1}( ).`).join('\n')}
    rv_html = concat_lines_of( table = gt_part ).
  ENDMETHOD.

  METHOD a.
    APPEND s TO gt_part.
  ENDMETHOD.

  METHOD n.
    APPEND s && cl_abap_char_utilities=>newline TO gt_part.
  ENDMETHOD.
${blocks.map((b, i) => `\n  METHOD p${i + 1}.\n${b.join('\n')}\n  ENDMETHOD.`).join('\n')}

ENDCLASS.
`;
  fs.writeFileSync(new URL(`../../abap/src/${klasse}.clas.abap`, import.meta.url), out, 'utf8');
  const xml = new URL(`../../abap/src/${klasse}.clas.xml`, import.meta.url);
  if (!fs.existsSync(xml)) fs.writeFileSync(xml, fs.readFileSync(new URL('../../abap/src/zcl_qm_dash_ui.clas.xml', import.meta.url), 'utf8').replace('ZCL_QM_DASH_UI', klasse.toUpperCase()).replace(/<DESCRIPT>.*<\/DESCRIPT>/, `<DESCRIPT>${text}</DESCRIPT>`), 'utf8');
  const longest = Math.max(...out.split('\n').map((l) => l.length));
  console.log(`${klasse.toUpperCase()}: ${out.split('\n').length} Zeilen, ${out.length} Zeichen, längste Zeile ${longest}`);
}
