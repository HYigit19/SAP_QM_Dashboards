# SAP QM Dashboards

Live-Auswertungen auf SAP-QM-Daten im Browser: fertige Dashboards für Prüflose und Prüfergebnisse, QM-Meldungen, offene Maßnahmen und Prüfpläne, dazu ein Abfrage-Baukasten, in dem man QM-Tabellen mit ein paar Klicks verknüpft (wie SQ01, aber für Endanwender).

Die Anwendung läuft direkt auf dem SAP-System: Ein HTTP-Dienst in SAP liefert die Seite und die Daten. Es gibt keinen Zwischenserver und keine Datenkopie; gelesen wird immer der aktuelle Stand. Anmeldung und Berechtigungen kommen von SAP, der Dienst liest nur.

| Ordner | Inhalt |
|---|---|
| [`web/`](web) | Die Webanwendung (`index.html`, ohne Build-Schritt) und Werkzeuge |
| [`abap/`](abap) | Die ABAP-Klassen des HTTP-Dienstes im abapGit-Format (`abap/src`) |
| [`fiori/`](fiori) | Einrichtung der Kachel im SAP Fiori Launchpad: alle Werte für Kataloge und Rolle, Stand im Testsystem |

## Funktionen

- **Dashboards:** Kennzahlen, Balken- und Monatsdiagramme und Listen. Jede Auswertung lässt sich mit „Als Abfrage öffnen“ im Baukasten weiterbearbeiten. Filter nach Werk und Datum.
- **Eigene Abfrage:** Tabelle wählen, weitere Tabellen per Klick verknüpfen (SAP schlägt passende Tabellen über gleiche Schlüsselfelder vor), Felder ankreuzen, filtern, Anzahl oder Summen bilden, sortieren, als CSV speichern. Abfragen lassen sich im Browser speichern.
- **Tabellenkatalog:** alle Datenbanktabellen aus Paketen der Anwendungskomponente QM, dazu die Meldungstabellen und einige Nachbartabellen (Plankopf, Vorgänge, Material, Lieferant, Arbeitsplatz, Status). Im Testsystem sind das 519 Tabellen.

## Aufbau in SAP

| Objekt | Zweck |
|---|---|
| `ZCL_QM_DASH_API` | HTTP-Dienst: Tabellenkatalog, Felder, Verknüpfungsvorschläge, Abfrage |
| `ZCL_QM_DASH_UI` | Die Seite, erzeugt aus `web/index.html` |
| `ZQM_DASH` | Programm und Transaktion: öffnet die Dashboards im SAP GUI, angemeldet über das SAP-Anmeldeticket |

Einrichten:

1. Beide Klassen ins System holen (abapGit oder in Eclipse anlegen und Quelltext einfügen) und aktivieren.
2. In SICF unter `/default/sap/bc` einen Dienst `zqm_dash` anlegen, als Handler `ZCL_QM_DASH_API` eintragen, Dienst aktivieren.
3. Öffnen, auf einem von zwei Wegen:
   - **Im SAP GUI:** Transaktion `ZQM_DASH` starten. Die Seite erscheint im SAP-GUI-Fenster, ohne weitere Anmeldung.
   - **Im Browser:** `http(s)://<SAP-Host>:<Port>/sap/bc/zqm_dash/?sap-client=<Mandant>` öffnen und mit SAP-Benutzer und Kennwort anmelden.

**Stand:** Am 29.12.2026 in einem S/4HANA-2023-System eingerichtet und mit echten Daten getestet (Dashboards und eine verknüpfte Abfrage über das SAP GUI). Am 30.12.2026 dort auf den Stand dieses Repositorys gebracht (ohne Health Check und Fragen) und erneut geprüft: Kennzahlen der Startseite und die Übernahme einer Abfrage aus QM Health Check und QM Fragen. Die Anmeldung im Browser mit Kennwort ist nicht getestet.

Zwei Festlegungen, die man kennen sollte:

- **Verwendungsentscheide** zählen nur zum ganzen Prüflos (`QAVE-KZART = L`). Entscheide zu Teillosen bleiben außen vor, sonst würde ein Los mehrfach gezählt.
- **Meldungen** sind nur Qualitätsmeldungen (Meldungstyp 02 aus `TQ80`), keine Instandhaltungs- und Servicemeldungen.

### Kachel im SAP Fiori Launchpad

Die Dashboards lassen sich als Kachel ins Launchpad hängen: technischer Katalog `ZQM_DASH_TC` mit einer URL-App auf `/sap/bc/zqm_dash/`, Fachkatalog `ZQM_DASH_BC`, dazu eine Rolle. Alle Schritte und Werte stehen in [`fiori/README.md`](fiori/README.md).

Im Testsystem sind beide Kataloge angelegt. Die Rolle steht aus, weil dem Testbenutzer die Berechtigung für `PFCG` fehlt; die Kachel ist deshalb im Launchpad noch nicht sichtbar und das Öffnen über die Kachel nicht getestet.

Schnittstelle des Dienstes (alle Antworten JSON):

| Aufruf | Antwort |
|---|---|
| `GET api/info` | Benutzer, System, Mandant |
| `GET api/tables` | Tabellen mit Text und Schlüsselfeldern |
| `GET api/fields?table=QALS` | Felder einer Tabelle |
| `GET api/related?table=QALS` | Tabellen, die sich über Schlüsselfelder verknüpfen lassen |
| `POST api/query` | Ergebnis einer Abfrage mit Verknüpfungen, Filtern, Verdichtung, Sortierung |

Eine Verknüpfung kann neben Feldpaaren feste Werte enthalten (`{"rf":"LOEKZ","c":true,"v":""}`), und der Filter `NULL` findet Zeilen ohne Treffer in einer Tabelle, die mit „auch ohne Treffer“ verknüpft ist. Damit lassen sich Fragen wie „Prüfplan ohne Materialzuordnung“ im Baukasten beantworten.

Eine fertige Abfrage lässt sich von außen übergeben: `…/zqm_dash/#abfrage=<JSON der Abfrage, URL-kodiert>` öffnet den Baukasten mit dieser Abfrage und führt sie aus. Die Anwendungen [SAP_QM_Health_Check](https://github.com/HYigit19/SAP_QM_Health_Check) und [SAP_QM_Fragen](https://github.com/HYigit19/SAP_QM_Fragen) nutzen das, wenn die Dashboards auf demselben System laufen; sie funktionieren aber auch ohne.

Sicherheit: Der Dienst liest nur. Er lässt nur Tabellen des Katalogs zu, prüft je Tabelle die Anzeigeberechtigung (wie SE16), prüft jeden Tabellen- und Feldnamen gegen das Dictionary und begrenzt das Ergebnis auf höchstens 5.000 Zeilen.

## Entwickeln ohne SAP

```
cd web
node werkzeuge/demo-server.mjs
```

Dann `http://localhost:8090/` öffnen. Der Demo-Server liefert dieselbe Schnittstelle mit erfundenen Beispieldaten.

Nach einer Änderung an `web/index.html`:

```
cd web
node werkzeuge/abap-seite-erzeugen.mjs
```

Das erzeugt `abap/src/zcl_qm_dash_ui.clas.abap` neu; die Klasse danach in SAP aktivieren.
