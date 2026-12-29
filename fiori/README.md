# Kacheln im SAP Fiori Launchpad

So hängt man QM Dashboards, QM Health Check und QM Fragen als Kacheln ins Launchpad. Die Anwendungen bleiben dieselben wie unter `/sap/bc/zqm_dash/`; die Kacheln öffnen den HTTP-Dienst aus dem Ordner [`abap/`](../abap).

Voraussetzung: Die Klassen sind aktiv und der Dienst `zqm_dash` ist in SICF angelegt (siehe [README im Hauptordner](../README.md)).

## Stand im Testsystem (S4H, Mandant 500, 29.12.2026)

| Schritt | Stand |
|---|---|
| 1. Technischer Katalog `ZQM_DASH_TC` | angelegt, lokales Objekt (`$TMP`), enthält drei URL-Apps |
| 2. Fachkatalog `ZQM_DASH_BC` | angelegt, lokales Objekt (`$TMP`), enthält die drei Kacheln und Zielzuordnungen |
| 3. Rolle mit dem Fachkatalog | offen: dem Testbenutzer fehlt die Berechtigung für `PFCG` |
| 4. Kachel auf einer Seite | offen |

Das Launchpad selbst läuft (`/UI2/FLP`). Ohne Rolle zeigt es die Kacheln nicht an, die Suche nach „QM Dashboards“ liefert keinen Treffer. Das Öffnen über die Kacheln ist deshalb nicht getestet.

Die beiden Kataloge liegen nur im SAP-System, nicht als Dateien in diesem Repository: Im Testsystem ist abapGit nicht installiert, ein Export war nicht möglich. Diese Seite enthält alle Werte, um sie in einem anderen System von Hand anzulegen.

## 1. Technischer Katalog

Transaktion `/UI2/FLPAM` (SAP Fiori Launchpad Application Manager), „New Standard Catalog“.

| Feld | Wert |
|---|---|
| Technical Catalog ID | `ZQM_DASH_TC` |
| Title | `QM Dashboards` |
| Paket | `$TMP` (Local Object) oder ein eigenes Paket mit Transport |

Im Katalog dreimal „Add App“ → „URL App“, Semantic Object jeweils `InspectionLot`:

| Action | Target URL | Target Application Title und Kacheltitel | Untertitel der Kachel |
|---|---|---|---|
| `showDashboards` | `/sap/bc/zqm_dash/` | `QM Dashboards` | `Live aus SAP QM` |
| `showHealthCheck` | `/sap/bc/zqm_dash/check/` | `QM Health Check` | `Schwachstellen in SAP QM finden` |
| `askQuestions` | `/sap/bc/zqm_dash/ask/` | `QM Fragen` | `Fragen in normaler Sprache` |

Übrige Felder: System Alias leer (die URL gilt für das System, auf dem das Launchpad läuft), Desktop und Tablet an, Phone aus. Die Kachel (Typ Static) legt der Application Manager im Register „Tiles“ automatisch an; dort Titel und Untertitel eintragen. Speichern.

## 2. Fachkatalog

Transaktion `/UI2/FLPCM_CONF` (Launchpad Content Manager, mandantenübergreifend), „Create“.

| Feld | Wert |
|---|---|
| Catalog ID | `ZQM_DASH_BC` |
| Title | `QM Dashboards` |
| Paket | `$TMP` (Local Object) oder ein eigenes Paket mit Transport |

Katalog markieren → „Add Tiles/Target Mappings“ → „Add Tiles/TMs to Selected Catalog“, nach der Action suchen (`showDashboards`, `showHealthCheck`, `askQuestions`), Zeile markieren, „Add Tile/TM Reference“. Für jede der drei Apps einmal.

Hinweis: Die mandantenabhängige Variante `/UI2/FLPCM_CUST` verlangt einen Customizing-Auftrag. Im Testsystem wurde deshalb die mandantenübergreifende Variante mit lokalem Objekt benutzt.

## 3. Rolle

Transaktion `PFCG`, braucht die entsprechende Berechtigung.

1. Rolle anlegen, zum Beispiel `ZQM_DASHBOARDS`.
2. Register „Menü“ → Einfügen → „SAP Fiori Launchpad“ → „Launchpad-Katalog“ → `ZQM_DASH_BC`.
3. Register „Benutzer“: Benutzer eintragen, Benutzerabgleich ausführen.

Danach stehen die Kacheln im App Finder des Launchpads.

Die Rolle regelt nur, wer die Kacheln sieht. Was ein Benutzer in den Dashboards lesen darf, prüft der Dienst je Tabelle über die Anzeigeberechtigung (wie SE16).

## 4. Kacheln auf eine Seite legen (optional)

Im Launchpad mit den Apps „Bereiche verwalten“ und „Seiten verwalten“ (Manage Launchpad Spaces / Pages) die Kacheln auf eine Seite legen, zum Beispiel in den Bereich „Quality Inspection“, und Bereich und Seite derselben Rolle zuordnen. Ohne diesen Schritt holt sich jeder Benutzer die Kacheln selbst über den App Finder auf „My Home“.

## Prüfen

1. `/UI2/FLP` starten.
2. Nach „QM“ suchen oder den App Finder öffnen.
3. Kachel anklicken: Die Anwendung muss ohne weitere Anmeldung erscheinen.
