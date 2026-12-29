# SAP QM Dashboards

Live-Auswertungen auf SAP-QM-Daten im Browser. Drei Anwendungen, jede mit eigener Transaktion:

| Anwendung | Transaktion | Was sie tut |
|---|---|---|
| **QM Dashboards** | `ZQM_DASH` | Fertige Dashboards für Prüflose und Prüfergebnisse, QM-Meldungen, offene Maßnahmen und Prüfpläne, dazu ein Abfrage-Baukasten, in dem man QM-Tabellen mit ein paar Klicks verknüpft (wie SQ01, aber für Endanwender) |
| **QM Health Check** | `ZQM_CHECK` | 15 Prüfungen auf Schwachstellen in Stammdaten, Prüflosen und Meldungen, mit Bedeutung, Empfehlung und Trefferliste |
| **QM Fragen** | `ZQM_ASK` | Fragen in normaler Sprache, zum Beispiel „Rückweisungen Werk 1010 im letzten Quartal nach Lieferant“ |

Die Anwendung läuft direkt auf dem SAP-System: Ein HTTP-Dienst in SAP liefert die Seite und die Daten. Es gibt keinen Zwischenserver und keine Datenkopie; gelesen wird immer der aktuelle Stand. Anmeldung und Berechtigungen kommen von SAP, der Dienst liest nur.

| Ordner | Inhalt |
|---|---|
| [`web/`](web) | Die drei Seiten (`index.html`, `check.html`, `ask.html`, ohne Build-Schritt) und Werkzeuge |
| [`abap/`](abap) | Die ABAP-Klassen des HTTP-Dienstes im abapGit-Format (`abap/src`) |
| [`fiori/`](fiori) | Einrichtung der Kachel im SAP Fiori Launchpad: alle Werte für Kataloge und Rolle, Stand im Testsystem |

## Funktionen

- **Dashboards:** Kennzahlen, Balken- und Monatsdiagramme und Listen. Jede Auswertung lässt sich mit „Als Abfrage öffnen“ im Baukasten weiterbearbeiten. Filter nach Werk und Datum.
- **Eigene Abfrage:** Tabelle wählen, weitere Tabellen per Klick verknüpfen (SAP schlägt passende Tabellen über gleiche Schlüsselfelder vor), Felder ankreuzen, filtern, Anzahl oder Summen bilden, sortieren, als CSV speichern. Abfragen lassen sich im Browser speichern.
- **Health Check:** Jede Prüfung ist eine Abfrage über dieselbe Schnittstelle. Geprüft wird zum Beispiel: Material mit aktiver Prüfart ohne Prüfplan, Prüfplan ohne Materialzuordnung oder nicht freigegeben, Vorgang ohne Merkmal, Prüflos nur eröffnet, altes Prüflos ohne Verwendungsentscheid, Qualitätsprüfbestand ohne offenes Prüflos, überfällige Maßnahmen. Filter nach Werk, Altersgrenze wählbar, Zusammenfassung als CSV, jede Prüfung lässt sich im Baukasten öffnen.
- **Fragen:** Ein festes Regelwerk für QM-Begriffe übersetzt die Frage in eine Abfrage: Thema, Bedingungen (Werk, Material, Lieferant, Prüfart …), Zeitraum, Gruppierung, Rangfolge, auch die Rückweisequote. Über der Antwort steht immer, wie die Frage verstanden wurde und welche Wörter unberücksichtigt blieben. Es ist kein KI-Dienst beteiligt; die Funktion `interpret` in `web/ask.html` ist die Stelle, an der sich später einer anschließen lässt.
- **Tabellenkatalog:** alle Datenbanktabellen aus Paketen der Anwendungskomponente QM, dazu die Meldungstabellen und einige Nachbartabellen (Plankopf, Vorgänge, Material, Lieferant, Arbeitsplatz, Status). Im Testsystem sind das 519 Tabellen.

## Aufbau in SAP

| Objekt | Zweck |
|---|---|
| `ZCL_QM_DASH_API` | HTTP-Dienst: Tabellenkatalog, Felder, Verknüpfungsvorschläge, Abfrage |
| `ZCL_QM_DASH_UI`, `ZCL_QM_CHECK_UI`, `ZCL_QM_ASK_UI` | Die drei Seiten, erzeugt aus `web/index.html`, `web/check.html` und `web/ask.html` |
| `ZQM_DASH` | Programm: öffnet die Seite im SAP GUI, angemeldet über das SAP-Anmeldeticket. Welche Seite, entscheidet die Transaktion |
| `ZQM_DASH`, `ZQM_CHECK`, `ZQM_ASK` | Transaktionen (alle drei starten das Programm `ZQM_DASH`) |

Einrichten:

1. Die vier Klassen und das Programm ins System holen (abapGit oder in Eclipse anlegen und Quelltext einfügen) und aktivieren. Die drei Transaktionen in SE93 als Reporttransaktionen zum Programm `ZQM_DASH` anlegen.
2. In SICF unter `/default/sap/bc` einen Dienst `zqm_dash` anlegen, als Handler `ZCL_QM_DASH_API` eintragen, Dienst aktivieren.
3. Öffnen, auf einem von zwei Wegen:
   - **Im SAP GUI:** Transaktion `ZQM_DASH`, `ZQM_CHECK` oder `ZQM_ASK` starten. Die Seite erscheint im SAP-GUI-Fenster, ohne weitere Anmeldung.
   - **Im Browser:** `http(s)://<SAP-Host>:<Port>/sap/bc/zqm_dash/?sap-client=<Mandant>` öffnen (Health Check: `…/zqm_dash/check/`, Fragen: `…/zqm_dash/ask/`) und mit SAP-Benutzer und Kennwort anmelden.

**Stand:** Am 29.12.2026 in einem S/4HANA-2023-System eingerichtet und mit echten Daten getestet, alle drei Transaktionen über das SAP GUI. Die Trefferzahlen aller 15 Prüfungen des Health Check und vier Antworten von QM Fragen stimmen mit unabhängigen SQL-Abfragen im selben System überein. Nicht getestet: die Anmeldung im Browser mit Kennwort, das Speichern als CSV im SAP-GUI-Fenster, Benutzer mit weniger Berechtigungen.

Zwei Festlegungen, die man kennen sollte:

- **Verwendungsentscheide** zählen nur zum ganzen Prüflos (`QAVE-KZART = L`). Entscheide zu Teillosen bleiben außen vor, sonst würde ein Los mehrfach gezählt.
- **Meldungen** sind nur Qualitätsmeldungen (Meldungstyp 02 aus `TQ80`), keine Instandhaltungs- und Servicemeldungen.

### Kachel im SAP Fiori Launchpad

Alle drei Anwendungen lassen sich als Kacheln ins Launchpad hängen: technischer Katalog `ZQM_DASH_TC` mit drei URL-Apps, Fachkatalog `ZQM_DASH_BC`, dazu eine Rolle. Alle Schritte und Werte stehen in [`fiori/README.md`](fiori/README.md).

Im Testsystem sind beide Kataloge angelegt. Die Rolle steht aus, weil dem Testbenutzer die Berechtigung für `PFCG` fehlt; die Kacheln sind deshalb im Launchpad noch nicht sichtbar und das Öffnen über die Kacheln ist nicht getestet.

Schnittstelle des Dienstes (alle Antworten JSON):

| Aufruf | Antwort |
|---|---|
| `GET api/info` | Benutzer, System, Mandant |
| `GET api/tables` | Tabellen mit Text und Schlüsselfeldern |
| `GET api/fields?table=QALS` | Felder einer Tabelle |
| `GET api/related?table=QALS` | Tabellen, die sich über Schlüsselfelder verknüpfen lassen |
| `POST api/query` | Ergebnis einer Abfrage mit Verknüpfungen, Filtern, Verdichtung, Sortierung |

Eine Verknüpfung kann neben Feldpaaren feste Werte enthalten (`{"rf":"LOEKZ","c":true,"v":""}`), und der Filter `NULL` findet Zeilen ohne Treffer in einer Tabelle, die mit „auch ohne Treffer“ verknüpft ist. Damit sind Prüfungen wie „Material ohne Prüfplan“ gewöhnliche Abfragen.

Sicherheit: Der Dienst liest nur. Er lässt nur Tabellen des Katalogs zu, prüft je Tabelle die Anzeigeberechtigung (wie SE16), prüft jeden Tabellen- und Feldnamen gegen das Dictionary und begrenzt das Ergebnis auf höchstens 5.000 Zeilen.

## Entwickeln ohne SAP

```
cd web
node werkzeuge/demo-server.mjs
```

Dann `http://localhost:8090/` öffnen (Health Check: `/check/`, Fragen: `/ask/`). Der Demo-Server liefert dieselbe Schnittstelle mit erfundenen Beispieldaten.

Die Sprachregeln von QM Fragen lassen sich ohne Browser prüfen: `node werkzeuge/sprachtest.mjs` läuft über 32 Beispielfragen, `node werkzeuge/sprachtest.mjs "Rückweisequote je Material"` zeigt, wie eine Frage verstanden wird.

Nach einer Änderung an einer der Seiten:

```
cd web
node werkzeuge/abap-seite-erzeugen.mjs
```

Das erzeugt die drei Klassen `ZCL_QM_DASH_UI`, `ZCL_QM_CHECK_UI` und `ZCL_QM_ASK_UI` neu; die geänderte Klasse danach in SAP aktivieren.
