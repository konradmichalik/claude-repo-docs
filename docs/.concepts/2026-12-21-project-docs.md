# Zweiter Skill: project-docs

Status: draft

## Problem

`repo-docs` ist für Pakete gebaut: Leser sind Anwender, die installieren und integrieren, dokumentiert wird die API-Oberfläche, und fast alles lässt sich gegen den Code prüfen. Projekte (TYPO3-Websites, Symfony-Anwendungen bei move:elevator) haben andere Leser, einen anderen Gegenstand und einen anderen Lebenszyklus. Die sieben Kapitel passen dort nicht: `configuration`, `reference`, `extending` und `migration` beschreiben, wie man ein Paket benutzt. Ein Projekt wird betrieben und weiterentwickelt.

Bestandsaufnahme Dezember 2026:

- Doku-Repo von Team Nova: eigenes Repo über fünf Repos, Schnitt nach Fachbereichen, fester Kanon von 6 bis 11 Seiten je Bereich, nächtliche Drift-Erkennung, Sync nach Confluence. Gut, aber für eine Website zu schwer.
- Middleware-Projekt des A-Teams: acht kuratierte Seiten in `docs/wiki/`, nach Projektthemen geschnitten, CI-Check „Code geändert, Doku nicht“, Sync nach Confluence per Frontmatter. Daneben eine gewachsene `docs/`-Wurzel ohne Ordnung.
- Confluence-Space eines Website-Projekts mit eigener Middleware (A-Team, TYPO3 und Symfony): Steckbrief je Anwendung mit eigener Emoji-Vokabel, Featureseiten mit Klassennamen und Endpunkten, die in den Code gehören, eine Testseite, die `docs/development.md` aus dem Repo wiederholt, und Seiten mit Konfiguration aus dem Code, die seit über einem Jahr nicht mehr geändert wurden.
- Confluence allgemein: technische Doku je Space verschieden, teils Feature-Seiten, die in den Code gehören (Suche, Mailversand, Formulare).

Die Featureseiten im Website-Space zeigen den Kern des Problems: Sie tragen Hinweise wie „auf `main` noch nicht gemerged“, die im Repo nicht nötig wären, weil die Doku mit dem MR gemerged wird.

## Entscheidungen

| # | Frage | Entscheidung |
| --- | --- | --- |
| E-1 | Ein Skill oder zwei | Zwei Skills, `repo-docs` und `project-docs`, mit gemeinsamem Kern |
| E-2 | Sprache | Inhalt Deutsch, Datei- und Ordnernamen Englisch |
| E-3 | Umfang erste Version | Nur das Repository. Confluence folgt als eigener Schritt. Migrate darf Confluence lesend als Quelle nutzen |
| E-4 | Gemeinsamer Kern | Ein Repo, `skills/repo-docs/` und `skills/project-docs/`, dazu `shared/`. `install.sh` kopiert `shared/` in beide Installationen, keine Symlinks. `check-docs` bekommt `--profile package\|project` statt einer Kopie. Skill-Name `repo-docs` und Repo-Name bleiben. Randbedingungen siehe [Umbau](#umbau) |
| E-5 | Ordner für Fachbereiche | `areas/`. `features/` kollidiert mit den Feature-Seiten „in Arbeit“ aus dem A-Team-Ablauf |
| E-6 | Erkennung Projekt | Am Framework und an der Struktur, nicht an `type`, siehe [Erkennung](#erkennung). Bei einem Paket verweist `project-docs` auf `repo-docs` und umgekehrt |
| E-7 | README-Überschriften | Deutsch, etablierte Begriffe (Installation, Deployment) bleiben. Geschlossene Projekt-Vokabel, Glyphen siehe V-1 |
| E-8 | CI-Check „Code geändert, Doku nicht“ | Optionaler Job in `gitlab-ci-templates`, `allow_failure: true`. Auslöser sind nur die Pfade aus der Sync-Tabelle, nicht jede Codeänderung. Ausweg per Zeile `Docs: keine Änderung` in der MR-Beschreibung, weil eine Commit-Zeile beim Squash-Merge verloren geht. Einführung erst, wenn der Skill steht |

## Entscheidungen aus dem Review

Entschieden am 2026-12-21. Jede Entscheidung ist in den Abschnitten unten eingearbeitet und dort mit ihrer Nummer markiert.

| # | Frage | Entscheidung |
| --- | --- | --- |
| V-1 | Glyphen im README | Es gibt schon zwei Vokabeln: die README-Vorlage des A-Teams (⚙ Installation) und den Confluence-Steckbrief (⚙️ Betrieb). In `repo-docs` heißt ⚙️ Configuration. Deshalb: 🔥 Installation wie `repo-docs`, 🧰 Entwicklung, 📦 Extensions, 🔄 Synchronisation, 🚀 Deployment wie Confluence, 📚 Dokumentation wie `repo-docs`. ⚙️ bleibt im Projekt unbenutzt |
| V-2 | Bereiche ohne Übersichtsdatei | `docs/README.md` listet jeden Bereich direkt. Bereichsseiten tragen die Breadcrumb `[Docs](../README.md) › <Bereich>`. Ein Bereich über ~150 Zeilen teilt sich in mehrere Bereiche oder bekommt `<details>`, aber keine dritte Ebene |
| V-3 | Spezifikationen von Drittsystemen | Gültige Spezifikationen gehören zu `integrations` (Unterseite oder Datei des Anbieters unter `docs/integrations/`). Nur eingefrorene Fassungen kommen ins Arbeitsmaterial. Vor dem Commit klären, ob die Unterlage vertraulich ist |
| V-4 | Datierte Stände im Arbeitsmaterial | Eigener Status `Status: snapshot (YYYY-MM-DD)`. Review meldet Snapshots nicht als veraltete Entwürfe |
| V-5 | Prüfbare Stufensignale | Siehe [Stufen](#stufen) |
| V-6 | Fachthemen über mehrere Systeme | Die Bereichsseite liegt im Repo, das die Logik besitzt. Andere Repos beschreiben nur ihren Teil und verlinken. Was kein Repo besitzt (etwa das ETL des Kunden), bleibt in Confluence |
| V-7 | Links aus dem Repo nach Jira und Confluence | Erlaubt sind Jira-Tickets und die Seiten des Confluence-Gerüsts. Keine Links auf Besprechungsnotizen, Statuscalls oder Roadmaps. Ein Link ersetzt nie den Inhalt |
| V-8 | Quelle für Versionen | Framework aus `composer.lock`, PHP lokal aus `.ddev/config.yaml`, PHP auf Live aus der Hosting-Angabe in `operations`. `composer.json` liefert nur die Constraints |
| V-9 | Confluence-Steckbrief | Zwei Ebenen: Projekt (Wurzel) und Anwendung. Seite „Infrastruktur“ in „Systemlandschaft“ und „Hosting“ teilen, siehe [Ausblick Confluence](#ausblick-confluence) |

## Gemeinsamer Kern

Der Kern ist kleiner, als er auf den ersten Blick wirkt. Gemeinsam bleiben:

- Feste, geschlossene Namen: weglassen ja, erfinden nein
- Wachstumsregel: ab ~150 Zeilen Unterseiten in einem gleichnamigen Ordner, die Kapiteldatei bleibt Übersicht. Breadcrumb in Zeile 1. Index als Tabelle. Höchstens zwei Ebenen
- Stil: erster Satz trägt die Aussage, Beispiel vor Erklärung, höchstens drei Sätze je Absatz, Grenzen ehrlich benennen, keine Werbewörter
- Ablauf der Modi: Write, Review (ändert nichts), Migrate (erst Zuordnung, dann Freigabe), Sync (Diff → betroffene Seiten, erst Bericht), Concept (anlegen, abschließen)
- `docs/.concepts/` für Arbeitsmaterial, nie verlinkt
- `check-docs`: Links, Anker, Index, Breadcrumbs, Längen, Namen
- `AGENTS.md` mit der Zeile „Doku im selben MR nachziehen“

Unterschiedlich: Kapitelkatalog, Sprache (Stilregel und feste Texte wie Index-Überschrift „Inhalt“, Breadcrumb-Label, „Siehe auch“), README-Skelett und Vokabel, Seitenmuster, Regel „eine Art je Seite“, Beispielpflicht, Zuordnung im Sync-, Migrate- und Concept-Modus, Aktualitätstabelle, Erkennung, Profil im Checker.

Die Referenzen sind heute nicht so geschnitten. Vor dem Umbau aufteilen:

| Datei heute | Gemeinsam | Paketspezifisch |
| --- | --- | --- |
| `references/catalog.md` | Wachstum, Namen, Navigation | Kapitelliste, Tie-Breaker `reference`/`extending`, docs.typo3.org |
| `references/style.md` | Scannbarkeit, Stimme, Streichliste | „English for everything committed“ |
| `references/layers.md` | Verlinkungsregel als Prinzip | Ebenen mit `CONTRIBUTING.md` |
| `references/concepts.md` | Ort, Dateinamen, Review | Zuordnung beim Abschließen |
| `references/migrate.md` | Ablauf in vier Schritten | Beispieltabelle, Schritt „Development layer“ |
| `references/sync.md` | Ablauf, Bericht, Regeln | Zuordnungstabelle |

## Projekt-Modell

### Ebenen

| Ebene | Leser | Einstieg | Ort |
| --- | --- | --- | --- |
| Projektdoku | Team, neue Kolleginnen und Kollegen | `README.md` | `README.md`, `docs/` |
| Agenten | Coding-Agents | `AGENTS.md` | `AGENTS.md` |
| Arbeitsmaterial | Team | keiner | `docs/.concepts/` |

PM und Support sind Leser, erreichen das Repo aber oft nicht. Sie bedient der Confluence-Schritt. Version 1 schreibt für Team und Agenten.

Verlinkung: Projektdoku verlinkt Projektdoku. `AGENTS.md` verlinkt Projektdoku. Arbeitsmaterial verlinkt alles, nichts verlinkt Arbeitsmaterial. `AGENTS.md` bleibt die einzige Quelle für Agenten, `CLAUDE.md` enthält nur `@AGENTS.md`. Kein `.claude/rules/`, das andere Agenten nicht lesen.

Eine eigene `CONTRIBUTING.md` braucht ein internes Projekt nicht. Ins Arbeitsmaterial gehören neben Konzepten auch datierte Stände, die nicht mehr gepflegt werden: Audits, Analysen, Handover-Notizen, eingefrorene Spezifikationen (V-3). Dateiname beginnt mit dem Datum, Status `snapshot` (V-4).

Nicht ins Repo gehören: Soll-Zustand und Anforderungen in Abstimmung mit dem Kunden, Personen und Ansprechpartner, Verträge, Lizenzzusagen, SLA, Secrets. Dafür gibt es Confluence und den Passwort-Manager. Das Repo beschreibt den Ist-Zustand.

Grenzfall Rollenmodell: Die Abstimmung mit dem Kunden bleibt in Confluence. Sind Gruppen und Rechte im Code versioniert, beschreibt eine Bereichsseite die technische Umsetzung.

### Kapitel

In dieser Reihenfolge, wo immer Kapitel aufgelistet werden:

| Kapitel | Hält | Nicht hier |
| --- | --- | --- |
| `overview` | Was das System tut, für wen, Systemlandschaft als Diagramm, welches System welche Daten führt, Technik-Steckbrief | Einrichtung (→ README), Personen |
| `glossary` | Fachbegriffe: Begriff, Bedeutung, Name im Code | Erklärungen von Abläufen |
| `areas/<slug>` | Ein Fachbereich oder Feature je Datei: Suche, Formulare, Buchung, Import | Schnittstellen-Details (→ `integrations`) |
| `integrations` | Je Drittsystem: Zweck, Richtung, Anmeldung, Format, Fehlerverhalten | Zugangsdaten |
| `operations` | Umgebungen, Deployment, wiederkehrende Jobs, Monitoring, Backups, externe Dienste | Lokale Einrichtung (→ README) |
| `development` | Konventionen, Architekturregeln, Tests, Frontend-Build, sobald das README dafür zu lang wird | Befehle für den ersten Start (→ README) |

`areas/` ist der einzige Ordner mit frei benannten Dateien und der einzige ohne Übersichtsdatei (V-2). Die Namen kommen aus der Fachlichkeit, nie `misc.md` oder `allgemein.md`. `docs/README.md` ist der Index. `development` wächst wie jedes andere Kapitel, `docs/development/` ist im Projekt kein Überlauf einer `CONTRIBUTING.md`.

Die Regel „eine Art je Seite“ aus `repo-docs` gilt hier bewusst nicht. Ein Leser sucht im Projekt nach dem Fachthema, nicht nach Anleitung, Referenz oder Erklärung. Eine Bereichsseite darf alle drei enthalten.

### Stufen

| Stufe | Wann | Gestalt |
| --- | --- | --- |
| S | Keines der M-Signale | README, Umgebungen und Deployment unter 🚀 Deployment |
| M | Ein Signal reicht (V-5, unten) | README + `docs/overview.md` + `docs/operations.md`, weitere Kapitel nach Bedarf |
| L | Ein Kapitel über ~150 Zeilen | Unterseiten nach der Wachstumsregel, Bereiche nach V-2 |

M-Signale, alle aus Dateien ablesbar:

- Mehr als ein Host in der Deployer-Konfiguration oder mehr als eine Deploy-Umgebung in `.gitlab-ci.yml`
- Eine lokale Extension in `packages/*` mit eigenem `Classes/Domain/` oder `Classes/Command/`, oder in Symfony ein Ordner unter `src/` außerhalb von `Controller/`
- Ein HTTP-Client auf ein Drittsystem
- Ein projekteigener Scheduler-Task, Cronjob oder Messenger-Transport
- README über ~100 Zeilen

Mehrere Repos mit einer gemeinsamen Doku (Muster Team Nova) sind eine Variante von L in einem eigenen Doku-Repo, kein Standardfall. Zwei Repos, die sich Fachthemen teilen (Website und Middleware), sind dagegen häufig und folgen V-6.

### Seitenmuster

Feste Abschnitte, nicht feste Seiten. Ein Abschnitt entfällt, wenn er nichts zu sagen hat. Diagramme als Mermaid, weil GitLab es rendert.

**Bereich (`areas/<slug>.md`):** Worum es geht (ein Satz) · Auf einen Blick (Entscheidungstabelle, wo das Verhalten von Fällen abhängt) · Ablauf (Diagramm ab drei Schritten) · Datenmodell (Tabellen, Entities, Felder, keine Datensätze) · Pflege im Backend · Einstiegspunkte im Code (Pfade und Klassen ohne Zeilennummern) · Sonderfälle und Fehlersuche. Kein „Stand“, keine „Offenen Punkte“ (→ Jira oder Arbeitsmaterial), keine Quellenliste mit Besprechungen (V-7).

**Betrieb (`operations.md`):** Umgebungen (Tabelle: Umgebung, URL, Branch, Hosting) · Deployment (Ablauf, Feature-Branch-Instanzen, Rollback) · Wiederkehrende Jobs (Cron, Scheduler, Messenger) · Monitoring und Fehler (Sentry, Erreichbarkeit, Fehlerseiten) · Externe Dienste (Mail, CDN, Suche) · Zugänge (Name des Passwort-Manager-Eintrags, nie Werte) · Datenbank und Backups · Bekannte Grenzen

**Schnittstelle (`integrations.md`, je System ein H2):** Zweck · Richtung · Anmeldung (Verfahren und Variablenname, nie Werte) · Endpunkte und Format · Fehlerverhalten · Wo im Code

**Überblick (`overview.md`):** Was und für wen · Systemlandschaft · Welches System führt welche Daten · Technik-Steckbrief (Quellen nach V-8)

**Glossar (`glossary.md`):** eine Tabelle Begriff, Bedeutung, Name im Code, alphabetisch

**Entwicklung (`development.md`):** Konventionen · Architekturregeln · Tests (Suiten, Befehle, was abgedeckt ist) · Frontend-Build. Befehle für den ersten Start bleiben im README.

Beispiele: Console Commands und Konfiguration bekommen ein Beispiel wie in `repo-docs`. Bereichsseiten brauchen keins, wenn die Entscheidungstabelle das Verhalten zeigt. Beispieldaten sind immer erfunden.

### README

Feste Reihenfolge, Emoji nur an H2 wie in `repo-docs`, Glyphen nach V-1:

```text
H1
Kurzbeschreibung        unbeschriftet, zwei bis vier Sätze
🔥 Installation         DDEV oder docker-compose
🧰 Entwicklung          Qualitätssicherung, Tests
📦 Extensions           nur bei lokalen Extensions, je Extension ein Link auf ihr README
🔄 Synchronisation      Abgleich von Datenbank und Dateien nach lokal
🚀 Deployment           Befehl und Pipeline; bei Stufe S auch die Umgebungen
📚 Dokumentation        Kapitel-Tabelle, ab Stufe M
```

Abgrenzung Deployment: Im README steht, wie man deployt. In `operations` stehen Umgebungen, Ablauf und Rollback.

Synchronisation holt Produktivdaten mit Personenbezug auf den Rechner. Der Abschnitt nennt den Befehl und weist darauf hin, dass die Daten lokal bleiben und nicht in Tests, Fixtures oder Beispiele gehören.

Lokale Extensions in `packages/` bekommen ein README nach `repo-docs` Stufe S, auf Deutsch.

Archetypen für das README: TYPO3-Projekt (DDEV, Extensions) und Symfony-Projekt (DDEV oder Symfony Docker, ohne 📦 Extensions). Je ein Template unter `assets/templates/`.

### Sprache

Fachbegriffe der Domäne gehören hinein, Informatik-Jargon wird übersetzt („Hintergrundprozess“ statt „Worker“, wo es nicht um den Code geht). Bezeichner aus dem Code bleiben wörtlich und greppbar. `AGENTS.md` ist Deutsch wie die übrige Projektdoku. Übernommen aus dem Middleware-Projekt des A-Teams.

### Erkennung

| Signal | Archetyp |
| --- | --- |
| `typo3/cms-core` in `composer.json` und `config/sites/`, Typ nicht `typo3-cms-extension` | TYPO3-Projekt |
| `typo3conf/` ohne `composer.json` | TYPO3-Projekt (Legacy) |
| `symfony/framework-bundle` und `src/Kernel.php`, Typ nicht `library` oder `symfony-bundle` | Symfony-Projekt |
| Kein Framework erkannt, aber `deploy.php`, `.ddev/` oder Deploy-Jobs in `.gitlab-ci.yml` | Projekt ohne Archetyp (zum Beispiel WordPress): Modell ohne framework-spezifische Aktualitätsprüfungen |

`repo-docs` muss im selben Zug angepasst werden: Heute erkennt es jede Symfony-App am Verzeichnis `bin/` als CLI-Tool (`SKILL.md`, Step 1). Ein Projekt-Signal geht dort vor und verweist auf `project-docs`. Die `description` beider Skills braucht getrennte Trigger. Heute löst jede Erwähnung von README oder `docs/` immer `repo-docs` aus.

### Aktualität

| Behauptung | Quelle | Prüfung |
| --- | --- | --- |
| Versionen im Steckbrief | `composer.lock`, `.ddev/config.yaml` | Framework und lokale PHP-Version stimmen überein (V-8) |
| Umgebungen, Hosts, Branches | Deployer-Konfiguration, `.gitlab-ci.yml`, `config/sites/*/config.yaml` | Jede Umgebung dokumentiert, keine dokumentierte fehlt. Bei eingebundenen CI-Templates nur, was lokal sichtbar ist |
| Wiederkehrende Jobs | Crontab-Dateien, Messenger-Transports, Symfony Scheduler, Scheduler-Tasks aus Code | In beide Richtungen. TYPO3-Scheduler-Tasks und ihre Zeitpläne liegen in der Datenbank und gelten als nicht prüfbar |
| Env-Variablen | `.env.dist`, `.env.example`, `%env()%` | Nur Namen, in beide Richtungen |
| Console Commands | `#[AsCommand]`, `Services.yaml`, auch unter `packages/*/` | Projektspezifische dokumentiert |
| Lokale Extensions | `packages/*` | Jede hat ein README und steht im Projekt-README |

Kein Prüfpunkt, sondern ein Hinweis im Review: Content-Elemente, die die Redaktion pflegt, ohne Bereichsseite.

### Sync-Modus

| Änderung im Diff | Prüfen |
| --- | --- |
| Deployer-Konfiguration, `.gitlab-ci.yml`, `config/sites/` | `operations` Umgebungen und Deployment |
| Scheduler, Cron, Messenger | `operations` Jobs |
| `.env.dist`, neue `%env()%` | `operations` oder `integrations`, je nach Variable |
| Neuer oder geänderter Console Command | `operations` oder passender Bereich |
| Client oder Endpunkt eines Drittsystems | `integrations` |
| Neue oder geänderte Fachlogik in `packages/` oder `src/` | passender Bereich unter `areas/` |
| Neue lokale Extension | README 📦 Extensions, README der Extension |
| Content Blocks, TCA für redaktionelle Inhalte | passender Bereich (Pflege im Backend) |
| `composer.lock` Framework, `.ddev/config.yaml` PHP | `overview` Steckbrief |
| Neuer Begriff in Entities oder Oberfläche | `glossary` |
| Teststruktur, Linter, Architekturregeln | `development` |
| Dev-Tooling, DDEV | README |

### Concept- und Migrate-Modus

Beim Abschließen eines Konzepts: Fachliches nach `areas/`, Betriebliches nach `operations`, Schnittstellen nach `integrations`, Konventionen nach `development` oder `AGENTS.md`. Begründung und Alternativen bleiben im Konzept.

Migrate liest neben `docs/` und README auch Confluence-Seiten als Quelle, nur lesend (E-3). Typische Zuordnung, am Beispiel des Website-Spaces aus der Bestandsaufnahme:

| Confluence-Seite | Ziel |
| --- | --- |
| Featureseite mit Klassen und Endpunkten | `areas/` im Repo, das die Logik besitzt (V-6) |
| Mailversand, Asset-Pfade bei Feature-Branch-Instanzen | `operations` |
| Testseite, die das Repo wiederholt | Entfällt, Link auf `docs/development.md` |
| Umgebungsseite eines angebundenen Systems | `integrations` im Website-Repo, `operations` im Repo des Systems |
| Systemlandschaft, Lizenzen, Rollenmodell, Server-Runbook | Bleiben in Confluence |

Nach der Migration wird die Confluence-Seite durch einen Link auf die Repo-Doku ersetzt, nicht parallel gepflegt.

### Zugangsdaten und personenbezogene Daten

Regeln für den Skill selbst, passend zur KI-Richtlinie von move:elevator:

- Für Aktualität und Sync nur `.env.dist` und `.env.example` lesen, nie `.env.local`, `.env.*.local`, `auth.json` oder Deployer-Hosts mit Zugangsdaten. Aus der Deployer-Konfiguration nur Hostnamen und Branches übernehmen.
- Sentry-DSN, Tokens in URLs und Webhook-Adressen gelten als Werte: in der Doku nur der Variablenname.
- Keine Abfragen gegen Datenbanken für die Doku. Datenmodell aus Code und TCA, nie aus Datensätzen.
- Beispiele sind erfunden, auch in Bereichen, Fehlersuche und Glossar.
- Vor dem Commit einer Unterlage eines Drittanbieters (V-3) klären, ob sie vertraulich ist.

## Umbau

Randbedingungen aus dem Bestand:

- Der Docs-Workflow in `reusable-github-actions` checkt dieses Repo aus und ruft `scripts/check-docs` und `assets/.markdownlint-cli2.jsonc` über feste Pfade auf. Beide bleiben als echte Dateien an diesem Ort, oder der Workflow wird beim nächsten `tooling-ref`-Bump im selben Schritt angepasst.
- Vor dem Umbau klären, ob `claude plugin eval .` zwei Skills unter `skills/*/` findet. Heute liegt `SKILL.md` im Root, ein Plugin-Manifest gibt es nicht.
- `install.sh` kennt ein Ziel. Es braucht zwei Ziele und für beide dieselbe Logik mit `-f`.
- `SKILL.md` verweist auf `scripts/check-docs` „next to this file“. Nach dem Umbau nennt jede `SKILL.md` den Pfad unter `shared/` und ihr Profil.

Profil `project` in `check-docs`. Profile werden als Daten angelegt (Kapitel, Spezialordner, Schwellen, Pflichtdateien, feste Texte), nicht als Verzweigungen im Code:

| Prüfung | `package` heute | `project` |
| --- | --- | --- |
| Kapitel | sechs Kapitel aus `repo-docs` | `overview`, `glossary`, `areas`, `integrations`, `operations`, `development` |
| `areas/` | Fehler „not a catalog chapter“ | Erlaubt ohne Übersichtsdatei, Breadcrumb auf `docs/README.md`, keine dritte Ebene |
| `docs/development/` | Überlauf von `CONTRIBUTING.md` | Unterseiten des Kapitels `development` |
| `/docs export-ignore` | Fehler, wenn er fehlt | Keine Prüfung. Stattdessen Hinweis, `docs/` vom Deployment auszuschließen |
| `CONTRIBUTING.md` | Warnung, wenn sie fehlt | Keine Prüfung |
| README-Länge | 100 Zeilen | 100 Zeilen (M-Signal) |
| Coverage | Attribute, Commands, `ext_conf_template.txt` | Commands auch unter `packages/*/`, keine Attribute |
| Ausgabe | `text`, `github` | zusätzlich ein Format für GitLab |

Reihenfolge, jeweils mit Baseline vor der Änderung:

1. Eval-Lauf mit zwei Skills klären, Baseline der zehn bestehenden Evals aufnehmen.
1. Referenzen in Kern und Paketteil trennen, als reiner Umzug. `repo-docs` verhält sich unverändert, die Evals bleiben grün.
1. Profile im Checker, getestet gegen ein echtes Paket (keine Änderung) und ein echtes Projekt.
1. In `repo-docs` die Projekterkennung und die `description` anpassen, mit Eval.
1. `project-docs` mit Evals für Erkennung (TYPO3, Symfony, ohne Archetyp), Stufenwahl, Review ohne Änderung, Sync und Migrate aus Confluence.
1. Testfälle: das Website-Projekt mit Middleware aus der Bestandsaufnahme (beide Archetypen, Fachthemen über zwei Repos, Migrate aus Confluence) und eine kleine Website für Stufe S.

## Stand der Umsetzung

Stand 2026-12-21, Branch `refactor/skill-layout`.

| Schritt | Stand |
| --- | --- |
| 1. Eval-Lauf, Baseline | Erledigt. Zwei Skills unter `skills/*/` mit `.claude-plugin/plugin.json` laufen in `claude plugin eval`. Die Suite war vorher nicht lauffähig und ist repariert (Aufruf und Freigaben in `AGENTS.md`). Baseline 0.30 mit Skill, 0.08 ohne |
| 2. Kern und Paketteil trennen | Erledigt, als reiner Umzug. Nach `shared/references/` gingen nur wörtlich gemeinsame Teile: `growth.md` (aus `catalog.md`) und `style.md` (ohne Sprachregel). `layers`, `concepts`, `migrate`, `sync` bleiben im Paketteil, bis `project-docs` eine eigene Fassung braucht. Symlinks im Repo, `install.sh` löst sie mit `cp -RL` auf. Evals danach 0.23, Abweichung im Rauschen |
| 3. Profile im Checker | Erledigt. `--profile package\|project`, Profile als Daten in `PROFILES`. `package` gibt an fünf echten Repos dieselbe Ausgabe wie vorher. Die dritte Ebene aus `main` (fc96567) gilt in beiden Profilen, außer für `areas/` (V-2). Kein Hinweis zum Deployment-Ausschluss, keine GitLab-Ausgabe (offene Frage) |
| 4. Projekterkennung in `repo-docs` | Offen. Zusammen mit Schritt 5, sonst zeigt der Verweis ins Leere |
| 5. `project-docs` mit Evals | Offen |
| 6. Testfälle ver.di und kleine Website | Offen. ver.di unter `~/Sites/Projects/verdi-bb-website-typo3`, nur lesend über `git show main:`, der Checkout dort hat fremde Änderungen |

Offen außerhalb der Reihenfolge, Befunde der Baseline-Auswertung:

- Skill: Die Regel „Listener nach `extending`, lange Beispiele nach `examples/`“ steht nur in `references/catalog.md`, Agenten lesen sie nicht. Nach `SKILL.md` holen
- Skill: `assets/templates/README.macos-app.md:3` („Apps carry no Quick start“) widerspricht `references/readme.md:72`
- Grader sehen nur die letzte Antwort, nicht die geschriebenen Dateien. Script-Grader ergänzen (`<details>` zählen, Zeilen, `check-docs`), `max_turns` für `tier-m-split-overflowing-cli-readme` auf etwa 20
- Rubrics verlangen mehr als der Skill: `migrate-mapping-first` (`docs/development/` statt `CONTRIBUTING.md`), `vocabulary-normalisation` (einzelnes Usage wird Quick start), `tier-m-split` („Usage overview“), `new-macos-app-readme` (kein Why-Absatz). Je Fall Skill oder Rubric angleichen
- Fixtures: `pixie` ohne `package.json`, `WarmupCommand` ohne `execute()`, Controller in `concept-close` nur Stub
- `SKILL.md` nennt Version `0.5.0`, letzter Tag ist `0.5.1`

Anforderungen aus dem Review der ver.di-Repos mit `repo-docs` (2026-12-21, Website `main` 28afd18f, Middleware `origin/main` 5d55eb8), offen für Schritt 4 und 5:

- Erkennung: Projekt vor Paket prüfen. Heute hält `repo-docs` die Website für eine PHP-Bibliothek (kein `type` in `composer.json`) und die Middleware für ein CLI-Tool (`core/bin/`). Apps in Unterordnern (`core/`) finden, dort auch `composer.lock` für Versionen lesen
- Aktualität: eigener Status „nicht prüfbar“ für Angaben aus GitLab-Schedules, Host-Konfiguration, systemd und gesperrten `.env`-Dateien. Den Rest prüfen statt raten
- Aktualität: Standards von DDEV-Commands (`.ddev/commands/*`) prüfen. Bei ver.di zieht `ddev sync` ohne Argument Prod, die Doku sagt Stage
- Aktualität: Job-Namen und `rules` aus CI-Includes prüfen (manuell oder automatisch, Rollback-Jobs, Image-Tags)
- Aktualität: Env-Variablen aus `getenv()` und `%env()%` sammeln, auch ohne `.env.dist`, und gegen die Env-Tabelle in `operations` halten
- Aktualität: bei Befehlen lokal (`ddev …`) und Server (`docker exec …`) unterscheiden. Ein lokaler Befehl in einem Server-Runbook ist ein Befund
- Aktualität: Pfade und Klassennamen in READMEs lokaler Pakete (`packages/*/README.md`) mitprüfen
- Migrate: eine Sammelseite wie `architecture.md` in `overview`, `areas/*`, `integrations` und `development` aufteilen
- Begründungen: Platz für dauerhaft gültige Entscheidungen (zur Bereichsseite oder `development`) getrennt von datierten Ständen (`Status: snapshot`)
- Checker: Command-Abdeckung auch erfüllt, wenn eine Überschrift den Befehl im Text unter sich nennt, nicht nur im Titel (falsche Warnung bei der Website)
- Checker: Sprachendungen wie `.de.md` erlauben oder ausdrücklich ablehnen
- Vokabel: 🚀 ist im Paket Quick start, im Projekt Deployment. Vor den Vorlagen entscheiden

## Bewusst nicht übernommen

- Fester Seitenkanon je Fachbereich aus dem Doku-Repo von Team Nova: ersetzt durch feste Abschnitte und die Wachstumsregel
- Nächtliche Drift-Erkennung mit `.sources`/`stand.yaml` und KI-Update-MRs: Sync-Modus und ein CI-Check nach Vorbild des A-Teams reichen für Websites
- Getrennte Team- und Kundenfassung aus einer Quelle: zurückgestellt
- Regel „eine Art je Seite“ aus `repo-docs`: passt nicht zu Fachbereichen

## Ausblick Confluence

Leitlinie: Confluence hält, was nicht im Code steht oder für Nicht-Entwickler geschrieben ist. Technisches Verhalten kommt aus dem Repo, per Link oder Sync, nicht als zweite Fassung.

Gerüst der technischen Dokumentation je Projekt-Space (V-9):

```text
Technische Dokumentation          Projekt-Steckbrief, Startseite
├── Systemlandschaft              Komponenten, Zuständigkeit Kunde oder m:e, Schnittstellen
├── {Anwendung} ({Technik})       Anwendungs-Steckbrief, Link auf die Repo-Doku
│   ├── Hosting                   je Server oder Hoster, Verantwortung SysAdmin
│   └── {Fachthema}               nur für große Themen, siehe Fachthemen-Seiten
├── {Fachthema über Anwendungen}  wenn ein Thema mehrere Anwendungen umspannt
├── Drittsysteme                  Anbieter, Verträge, Ansprechpartner, Verweis auf den Passwort-Manager
├── Releasemanagement             Releasemanager, Wartungsfenster, Abnahme, Funktionstests
└── Betrieb und Störungen         SLA, Update-Rhythmus, Vorgehen bei Ausfall
```

Projekt-Steckbrief: Team und Rollen · Anwendungen in einer Zeile je Anwendung · Drittsysteme in einer Zeile je System · Links (Repo-Doku, Jira).

Anwendungs-Steckbrief, weiterentwickelt aus den Seiten „Technische Dokumentation (…)“ von 2025: Umgebungen (URL, Branch, Hosting, Zugang als Link in den Passwort-Manager) · Repository und Framework · Pipeline · Monitoring (Sentry, Erreichbarkeit) · Link auf `operations` für Jobs, Backups und Rollback. Die Glyphen folgen der bestehenden Confluence-Vokabel (🖥️ Infrastruktur, 🧩 Anwendung, 📈 Monitoring, 🚀 Deployment, 🐞 Tests, ⚙️ Betrieb), V-1 hält sie mit dem README zusammen.

Empfehlungen für den Confluence-Schritt, noch nicht entschieden:

| Frage | Empfehlung |
| --- | --- |
| Sync oder Link | Erst Link vom Anwendungs-Steckbrief auf die Repo-Doku. Sync nur, wo PM oder Kunde regelmäßig in Confluence lesen, dann als ein gemeinsames Werkzeug statt eines dritten neben Team Nova und A-Team. Ein KI-gestütztes Werkzeug dafür muss auf der Freigabeliste in move:work stehen |
| Kundensicht | Entschieden: Die technische Dokumentation ist eine technische Doku, auch wenn der Kunde sie lesen kann. Server, IPs und Links auf den Passwort-Manager dürfen darin stehen, Werte nie |
| Vorlagen | Als Confluence-Templates, weil PM und SysAdmin die Seiten ohne Claude pflegen. Der Skill befüllt und prüft sie |
| Pflichtseiten | Immer: Projekt-Steckbrief, ein Anwendungs-Steckbrief je Anwendung, Releasemanagement. Bei eigenem Server: Hosting. Wenn vorhanden: Drittsysteme, Systemlandschaft. Bei SLA oder Wartungsvertrag: Betrieb und Störungen |
| Feature-Seiten „in Arbeit“ | Nicht Teil des Standards, sie gehören zum Ticket-Ablauf eines Teams. Nur als passende Ergänzung erwähnen |
| Fachthemen-Seiten | Entschieden nach ver.di (VERDIKUNDE-163): Ein umgesetztes Fachthema bekommt eine eigene Unterseite, wenn es den Steckbrief sprengen würde, also mehr als ein paar Zeilen braucht oder eigene Abläufe, Konfiguration und Risiken hat. Beispiele: Seminarbuchung, Consent und Tracking, Zugriffsschutz und Sicherheit. Liegt unter der Anwendung, oder unter der Startseite, wenn es mehrere Anwendungen umspannt. Der Steckbrief behält eine Zeile mit Link. Fertig dokumentierte Features sind keine Feature-Seiten „in Arbeit“ |
| Zugangsdaten | Nie als Wert in Confluence, auch nicht in „Drittsysteme“. Nur der Link auf den Passwort-Manager |

Veröffentlichen über die Atlassian-Anbindung, Erfahrung aus ver.di:

- Scheitert ein Update mit „Failed to reconcile the content update with the collaborative editing service“, hängt ein alter Entwurf der gemeinsamen Bearbeitung an der Seite. Nicht blind wiederholen. Die Person verwirft den Entwurf oder speichert die Seite einmal im Editor, danach die Seite neu lesen und mit dem neuen `snapshotToken` veröffentlichen
- Eine im Editor gespeicherte Version ist über die API teils erst nach einer Weile sichtbar. Vor dem nächsten Versuch prüfen, ob die API die neue Versionsnummer meldet
- Anhänge lassen sich über die Anbindung nicht löschen. Wer einen Screenshot aus einer Seite entfernt, nennt der Person den Anhang und den Link auf die Anhangsübersicht

## Offene Fragen

- Wird `docs/` bei Projekten mit ausgeliefert? Wenn ja, gehört der Ausschluss in die Deployer-Konfiguration und in `operations`. Wird am Testprojekt geprüft
- Format der Checker-Ausgabe für GitLab (Code Quality Report oder Text)
