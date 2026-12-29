# SAP QM Dashboards

Live-Auswertungen auf SAP-QM-Daten im Browser: fertige Dashboards für Prüflose und Prüfergebnisse, QM-Meldungen, offene Maßnahmen und Prüfpläne, dazu ein Abfrage-Baukasten, in dem man QM-Tabellen mit ein paar Klicks verknüpft (wie SQ01, aber für Endanwender).

Die Anwendung läuft direkt auf dem SAP-System: Ein HTTP-Dienst in SAP liefert die Seite und die Daten. Es gibt keinen Zwischenserver und keine Datenkopie; gelesen wird immer der aktuelle Stand. Anmeldung und Berechtigungen kommen von SAP, der Dienst liest nur.

| Ordner | Inhalt |
|---|---|
| [`web/`](web) | Die Webanwendung (`index.html`, ohne Build-Schritt) und Werkzeuge |
| [`abap/`](abap) | Die ABAP-Klassen des HTTP-Dienstes im abapGit-Format (`abap/src`) |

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

**Stand:** Am 29.12.2026 in einem S/4HANA-2023-System eingerichtet und mit echten Daten getestet (Dashboards und eine verknüpfte Abfrage über das SAP GUI). Die Anmeldung im Browser mit Kennwort ist nicht getestet.

### Kachel im SAP Fiori Launchpad

Die Dashboards lassen sich als Kachel ins Launchpad hängen. Die Anwendung bleibt dieselbe; die Kachel öffnet den HTTP-Dienst.

| Schritt | Transaktion | Inhalt |
|---|---|---|
| 1. Technischer Katalog | `/UI2/FLPAM` | Katalog `ZQM_DASH_TC`, darin eine „URL App“: Semantisches Objekt `InspectionLot`, Aktion `showDashboards`, Ziel-URL `/sap/bc/zqm_dash/`, Kachel „QM Dashboards“ |
| 2. Fachkatalog | `/UI2/FLPCM_CONF` | Katalog `ZQM_DASH_BC`, Kachel und Zielzuordnung aus `ZQM_DASH_TC` als Referenz hinzufügen |
| 3. Rolle | `PFCG` | Rolle anlegen, im Menü den Launchpad-Katalog `ZQM_DASH_BC` aufnehmen, Benutzer zuordnen |
| 4. Seite (optional) | Apps „Bereiche verwalten“ und „Seiten verwalten“ | Kachel auf eine Seite legen; ohne das findet man sie im App Finder |

Im Testsystem sind die Schritte 1 und 2 erledigt (beide Kataloge als lokale Objekte). Schritt 3 steht aus: Dem Testbenutzer fehlt die Berechtigung für `PFCG`. Solange keine Rolle den Katalog enthält, zeigt das Launchpad die Kachel nicht an; das Öffnen über die Kachel ist deshalb noch nicht getestet.

Schnittstelle des Dienstes (alle Antworten JSON):

| Aufruf | Antwort |
|---|---|
| `GET api/info` | Benutzer, System, Mandant |
| `GET api/tables` | Tabellen mit Text und Schlüsselfeldern |
| `GET api/fields?table=QALS` | Felder einer Tabelle |
| `GET api/related?table=QALS` | Tabellen, die sich über Schlüsselfelder verknüpfen lassen |
| `POST api/query` | Ergebnis einer Abfrage mit Verknüpfungen, Filtern, Verdichtung, Sortierung |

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
