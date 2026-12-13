# Science & Fun

Wissenschaft zum Ausprobieren unter `science.elmarhepp.de`: interaktive Anwendungen zu Astronomie, Chemie, Physik und Informatik, die direkt im Browser laufen. Jede Anwendung wird in einem eigenen Repo entwickelt, hier liegt nur der fertige Build. Das Repo selbst hat keinen Build-Schritt, und externe Dienste gibt es nicht.

Die Schwesterseite mit kleinen Browser-Spielen ist die Spielesammlung unter `games.elmarhepp.de` (Repo `games`).

## Starten

Über einen lokalen Webserver, weil die Vite-Builds Module und Daten nachladen:

```bash
python3 -m http.server 8000   # dann http://localhost:8000/
```

Die Übersichtsseite zeigt alle Anwendungen als Kacheln oder als Liste. Oben lassen sie sich durchsuchen (Taste / springt ins Suchfeld), über die Kategorie-Chips filtern (mehrere Chips = alle müssen passen) und sortieren: Neueste zuerst (Vorgabe), Name, Zuletzt geöffnet oder Älteste zuerst. Ansicht und Sortierung merkt sich der Browser.

## Struktur

```
.
├── index.html                    Übersichtsseite
├── datenschutz.html              Datenschutz von Science & Fun (verweist auf die zentrale Erklärung)
├── favicon.svg
├── apps/
│   ├── sonnensystem/             Sonnensystem (fertiger Vite-Build aus dem Repo sonnensystem, nicht hier bearbeiten)
│   ├── periodensystem/           Periodensystem (fertiger Vite-Build aus dem Repo periodensystem, nicht hier bearbeiten)
│   ├── lichtjahre/               Lichtjahre (fertiger Vite-Build aus dem Repo lichtjahre, nicht hier bearbeiten)
│   ├── space-and-time/           Raum & Zeit (fertiger Vite-Build aus dem Repo space-and-time, nicht hier bearbeiten)
│   └── bau-einen-computer/       Logic Factory (fertiger Vite-Build aus dem Repo bau-einen-computer, nicht hier bearbeiten)
├── Dockerfile                    nginx-Container, kopiert nur die auszuliefernden Dateien
├── docker-compose.yml            Service science-web, Port 127.0.0.1:3161
├── deploy.sh                     Deploy auf den Server (git pull + docker compose)
└── deploy/
    ├── nginx-container.conf      nginx im Container
    └── nginx-host-science.conf   Vorlage für den Host-nginx
```

Die Anwendungen liegen bewusst zwei Ebenen tief: Ihre Links „Zurück zur Übersicht“ und „Datenschutz“ zeigen relativ auf `../../index.html` und `../../datenschutz.html`.

## Anwendungen

| Anwendung | Datei | Steuerung |
|---|---|---|
| Sonnensystem | `apps/sonnensystem/index.html` | Ziehen dreht die Ansicht, Mausrad oder zwei Finger zoomen. Planet, Mond, Zwergplanet, Komet oder Raumsonde anklicken, in der Liste wählen oder suchen („/“) fliegt hin und öffnet den Steckbrief, unter „Weiter draußen“ auch zu Heliosphäre und Oortscher Wolke; die Monde stehen in der Liste unter ihrem Planeten. Esc führt zurück zur Übersicht. Unten Datum (wählbar, „Jetzt“ springt zu heute), Play/Pause, rückwärts, Tempo von Echtzeit bis zehn Jahre pro Sekunde und „Echte Drehung“ für die ungebremste Eigendrehung. Links der Maßstab: Schön, Echte Abstände, Echte Größen. Im Steckbrief „Losschicken“ für einen Lichtstrahl in echter Lichtgeschwindigkeit; „Ereignisse“ listet kommende Finsternisse und Planetenbegegnungen, ein Klick springt hin. „Tour“ fliegt in zehn Stationen von der Sonne bis Pluto; der Lautsprecherknopf schaltet Hintergrundklang und echte Aufnahmen von Raumsonden ein. Unter dem Maßstab springen Knöpfe zu Planeten, Oortscher Wolke, Nachbarsternen, Milchstraße und Lokaler Gruppe; ein Klick auf einen Stern- oder Galaxiennamen fliegt hin, „Sonne · Sie sind hier“ zurück zu den Nachbarsternen, „Milchstraße · Sie sind hier“ zurück zur Milchstraße. Im Steckbrief zeigt „Du auf …“ nach Geburtstag und Gewicht das eigene Alter und Gewicht dort; „Größe vergleichen“ stellt zwei Körper maßstabsgetreu nebeneinander. Maus, Touch und Tastatur |
| Periodensystem | `apps/periodensystem/index.html` | Ziehen dreht die Ansicht, Mausrad oder zwei Finger zoomen. Element anklicken, suchen („/“) oder mit den Pfeiltasten wandern öffnet den Steckbrief mit Foto; Esc schließt. Unten das Layout (Klassisch, Lange Form, Spirale), unter „Zeige“ eine Eigenschaft als Säulen und eine sortierbare Tabelle. `#Au` in der Adresse öffnet Gold. Maus, Touch und Tastatur |
| Lichtjahre | `apps/lichtjahre/index.html` | Ziehen dreht den Blick, Antippen eines Sterns zeigt Entfernung und Alter seines Lichts. Der Regler „Himmel“ stellt von Großstadt bis dunklem Ort ein, „Sternbildlinien“ blendet die Figuren ein und aus, „Mein Standort“ nimmt den Himmel am eigenen Ort. Der Tab „Geschichte“ lässt Orion auseinanderfallen. Maus und Touch |
| Raum & Zeit | `apps/space-and-time/index.html` | Auf der Startseite wählt man „Maßstab des Universums“ oder „150 Dekaden“. Mausrad zoomt zur Zeigerposition, Ziehen schiebt, zwei Finger zoomen, ← → springen um eine Dekade, die Leertaste startet die Tour. „Alle Größen als Liste“ springt zu einem Eintrag, in der Zeit-App schaltet „linear“ die Achse um. `?s=7.11` (Raum) und `?t=10.14` (Zeit) in der Adresse springen zu einer Position. „Quellen“ führt zur Seite mit Belegstufen und Quellen. Maus, Touch und Tastatur |

### Sonnensystem

Interaktive 3D-Simulation der acht Planeten, Plutos, von 22 Monden, von Ceres, Vesta, Eris, Haumea, Makemake und rund 33.000 Körpern im Asteroiden- und Kuipergürtel, Komet Halley mit Schweif, der Heliosphäre mit Voyager 1 und 2, der Oortschen Wolke und dem hypothetischen Planeten Neun, dazu eine Erde mit Tag- und Nachtseite, Stadtlichtern und Wolken, eine brodelnde Sonne mit Korona und Schatten am Saturnring, ein Lichtstrahl in echter Lichtgeschwindigkeit und eine Liste kommender Finsternisse, Transits, Konjunktionen und Planetenparaden, eine geführte Tour, echte Klänge von Raumsonden, die 981 Nachbarsterne bis 50 Lichtjahre und ein Modell der Milchstraße nach Messungen (Spiralarme nach Reid u. a. 2019, ausdrücklich kein Foto) und die Lokale Gruppe mit 95 Galaxien nach dem Katalog von McConnachie 2012, dazu das eigene Alter und Gewicht auf anderen Welten und ein Größenvergleich zweier Körper, mit Daten aus dem NASA Planetary Fact Sheet und der JPL Small-Body Database und echten Positionen aus astronomy-engine, entwickelt im Repo `sonnensystem` (React, Three.js über React Three Fiber, TypeScript, Vite, Tests). In `apps/sonnensystem/` liegt nur das gebaute Ergebnis, mit relativen Pfaden und ohne Zugriff auf fremde Server. Die Texturen (Solar System Scope, CC BY 4.0; Pluto, Charon: NASA/JHUAPL/SwRI; Monde: NASA/USGS, gemeinfrei; Ceres, Vesta: NASA/Dawn), die Klänge (NASA/University of Iowa, CC BY), die Sterne (HYG-Datenbank, CC BY-SA 4.0) und der Galaxienkatalog (McConnachie 2012) liegen mit im Build, die Namensnennung steht in der Anwendung. Aktualisieren:

```bash
cd ../sonnensystem && npm run to-science   # prüft, baut und ersetzt apps/sonnensystem/ komplett
```

Danach hier committen (in der Nachricht den Commit von sonnensystem nennen) und deployen.

### Periodensystem

Interaktives Periodensystem in 3D mit allen 118 Elementen, drei Layouts (klassisch, lange Form, Spirale), neun Eigenschaften als Säulenlandschaft und der Chemie-Werkbank unter `apps/periodensystem/werkbank/`, mit Daten aus dem PubChem Periodic Table (NIH) und Fotos von Wikimedia Commons, entwickelt im Repo `periodensystem` (React, Three.js über React Three Fiber, TypeScript, Vite, Tests). In `apps/periodensystem/` liegt nur das gebaute Ergebnis, mit relativen Pfaden und ohne Zugriff auf fremde Server. Die Fotos liegen mit im Build; Urheber und Lizenz stehen je Foto in der Anwendung. Aktualisieren:

```bash
cd ../periodensystem && npm run to-science   # prüft, baut und ersetzt apps/periodensystem/ komplett
```

Danach hier committen (in der Nachricht den Commit von periodensystem nennen) und deployen.

### Lichtjahre

Der echte Himmel von heute Abend an einem wählbaren oder dem eigenen Standort, mit Sternen nach scheinbarer Helligkeit, Sternbildlinien, den hellen Planeten und der Geschichte „Orion zerfällt“, die zeigt, wie weit die Sterne eines Sternbilds in Wirklichkeit auseinanderliegen. Zu jedem Stern stehen Entfernung und das Alter seines Lichts im Steckbrief. Entwickelt im Repo `lichtjahre` (TypeScript, Vite, Canvas, astronomy-engine). In `apps/lichtjahre/` liegt nur das gebaute Ergebnis, mit relativen Pfaden und ohne Zugriff auf fremde Server. Die Sterne (HYG-Datenbank v4.1, CC BY-SA 4.0) und die Sternbildlinien (Stellarium Skycultures, GPL-2.0) liegen als `data/stars.json` mit im Build, die Namensnennung steht in der Anwendung. Aktualisieren:

```bash
cd ../lichtjahre && npm run to-science   # baut und ersetzt apps/lichtjahre/ komplett
```

Danach hier committen (in der Nachricht den Commit von lichtjahre nennen) und deployen.

### Raum & Zeit

Zwei Anwendungen mit demselben Kern: „Maßstab des Universums“ zeigt 35 Dinge von der Planck-Länge bis zum beobachtbaren Universum auf einer logarithmischen Achse über 62 Zehnerpotenzen, „150 Dekaden“ 27 Ereignisse vom Urknall bis zum Verdampfen der letzten Schwarzen Löcher über 150 Zehnerpotenzen, mit der Temperatur des Universums als Hintergrundfarbe. Gespeichert wird nur der Logarithmus, deshalb braucht die Darstellung weder Tiefenpuffer noch Floating Origin. Jede Zahl trägt eine Belegstufe (gemessen, abgeleitet, modellhaft, extrapoliert, theoretisch, spekulativ), und die Seite „Quellen“ in der Anwendung nennt die Herkunft der Werte. Sie weist darauf hin, dass die Werte nicht fachlich begutachtet sind. Entwickelt im Repo `space-and-time` (TypeScript, Vite, SVG, Canvas, Tests). In `apps/space-and-time/` liegt nur das gebaute Ergebnis, mit relativen Pfaden und ohne Zugriff auf fremde Server. Aktualisieren:

```bash
cd ../space-and-time && npm run to-science   # prüft, baut und ersetzt apps/space-and-time/ komplett
```

Danach hier committen (in der Nachricht den Commit von space-and-time nennen) und deployen.

### Logic Factory

Ein Lernspiel im Browser, in dem man Schritt für Schritt einen Computer baut: vom NAND-Gatter über Busse, Taktflanken und Flip-Flops bis zum 4-Bit-Addierer und zur ALU. Die Aufgaben sind Daten, jede gelöste Aufgabe wird zu einem Baustein in der Bibliothek. Der Fortschritt wird in IndexedDB auf dem Gerät gespeichert, nichts geht an einen Server. Angelehnt an *The Elements of Computing Systems* (Nand2Tetris). Entwickelt im Repo `bau-einen-computer` (React, TypeScript, Vite, Tests). In `apps/bau-einen-computer/` liegt nur das gebaute Ergebnis, mit relativen Pfaden und ohne Zugriff auf fremde Server. Aktualisieren:

```bash
cd ../bau-einen-computer && npm run to-science   # testet, baut und ersetzt apps/bau-einen-computer/ komplett
```

Danach hier committen (in der Nachricht den Commit von bau-einen-computer nennen) und deployen.

## Neue Anwendung hinzufügen

1. Den Build nach `apps/<name>/` legen, mit relativen Pfaden (bei Vite `base: './'`).
2. In `index.html` einen Eintrag in die Liste `APPS` schreiben:

   ```js
   {
     title: 'Meine Anwendung',
     file: 'apps/meine-anwendung/index.html',
     icon: '🔬',
     color: 'linear-gradient(135deg, #2a6b4b, #1b4a6b)',
     description: 'Kurze Beschreibung.',
     tags: ['Physik', '3D'],
   },
   ```

   Ein Eintrag ohne `file` erscheint als ausgegraute Kachel.
3. In der Anwendung den Rückweg und die Rechtslinks einbauen, relativ zu `apps/<name>/`:

   ```html
   <a href="../../index.html">← Zur Übersicht</a>
   <a href="https://elmarhepp.de/impressum">Impressum</a> · <a href="../../datenschutz.html">Datenschutz</a>
   ```

4. **Nichts von fremden Servern laden**, also kein Google Fonts und kein CDN. Schriften, Bibliotheken, Texturen und Daten gehören in den Build. Sonst geht bei jedem Aufruf die IP-Adresse an Dritte, und das müsste in der Datenschutzerklärung stehen.
5. Speichert die Anwendung etwas im `localStorage`, den Schlüssel in `datenschutz.html` ergänzen.
6. Die Anwendung in die Tabelle oben in dieser README eintragen.

## Impressum und Datenschutz

Es gelten die Regeln aus `platform/NEUE-APP.md`, Abschnitt 3:

- Das Impressum steht nur zentral unter `https://elmarhepp.de/impressum` und wird **absolut** verlinkt. In diesem Repo steht keine Anschrift.
- `datenschutz.html` beschreibt nur, was Science & Fun selbst tut: kein Konto, keine Reichweitenmessung, nur `localStorage` für Einstellungen und Fortschritte. Für alles andere verweist die Seite auf `https://elmarhepp.de/datenschutz`.
- Beide Links sind von jeder Seite aus erreichbar: in der Fußzeile der Übersicht und in der Kopfzeile jeder Anwendung.

## Deployment

Standardweg für statische Apps auf **nuernberg-16gb** (wie `games`, siehe `platform/DEPLOYMENT.md`):

| | |
|---|---|
| Slug | `science` |
| Domain | `science.elmarhepp.de` (Wildcard-DNS, kein Eintrag nötig) |
| Portblock | 3161 / 3162 (nur 3161 belegt; 3151 nutzt games) |
| Server-Verzeichnis | `/var/www/science`, Git-Checkout dieses Repos |
| Container | `science-web`, `nginx:alpine`, `mem_limit: 64m`, Healthcheck |

### Redeploy

```bash
./deploy.sh main elmarhepp
```

Das Skript prüft, dass `/var/www/science` ein Git-Checkout mit dem richtigen `origin` ist, dann `git pull` und `docker compose up -d --build`.

### Erstaufsetzung (einmalig)

Reihenfolge nach `platform/NEUE-APP.md`, Abschnitt 4:

```bash
# 1. Repo auf dem Server auschecken
ssh elmarhepp 'git clone https://github.com/elmohuppi-stack/science-and-fun.git /var/www/science'

# 2. Container starten
ssh elmarhepp 'cd /var/www/science && docker compose up -d --build && docker ps --filter name=science-web'

# 3. Vhost anlegen (Inhalt aus deploy/nginx-host-science.conf), aktivieren, testen
ssh elmarhepp 'ln -s /etc/nginx/sites-available/science.conf /etc/nginx/sites-enabled/ && nginx -t && systemctl reload nginx'

# 4. Zertifikat
ssh elmarhepp 'certbot --nginx -d science.elmarhepp.de'
```

### Prüfung nach einem Deploy

```bash
curl -sI https://science.elmarhepp.de/ | head -1                      # 200
curl -sI https://science.elmarhepp.de/apps/sonnensystem/ | head -1    # 200
curl -sI https://science.elmarhepp.de/apps/periodensystem/ | head -1  # 200
curl -sI https://science.elmarhepp.de/README.md | head -1             # 404
curl -sI https://science.elmarhepp.de/Dockerfile | head -1            # 404
```

### Nach dem Livegang

- Portblock 3161/3162 in `platform/ARCHITEKTUR.md` (Abschnitt 5) eintragen und die App in `platform/DEPLOYMENT.md` aufnehmen (Übersichtstabelle und Deploy-Abschnitt).
- Eintrag in `home/projects.json`, Kategorie „Lernen & Spiel“.
