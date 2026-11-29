# jellyqda-Demo – im Browser, ohne Server

**https://thedivingshellyfish.github.io/jellyqda-demo/?lang=de** · [English](README.md)

Die [jellyqda](https://github.com/thedivingshellyfish/jellyqda)-App mit einem erfundenen
Beispielprojekt, die **komplett im Browser** läuft: [Shinylive](https://posit-dev.github.io/r-shinylive/)
führt R als WebAssembly aus ([webR](https://docs.r-wasm.org/webr/)), deshalb ist die Demo
eine statische Seite auf GitHub Pages. Kein Server, kein shinyapps.io; jede Besucherin
hat ihr eigenes R und ihr eigenes Projekt, und nichts verlässt ihren Browser.

Der erste Start dauert ein, zwei Minuten (der Browser lädt R und die Pakete, etwa 100 MB);
danach kommt das meiste aus dem Browser-Cache. Sie ersetzt die frühere Demo auf shinyapps.io.

> **Alles ist erfunden.** Die vier Interviews in `app/data/` (Mara, Jonas, Selin, Alex)
> und alle Personen, Firmen und Ereignisse sind ausgedacht. Die Interviews sind auf Englisch.

## Was hier drin ist

| Pfad | Was es ist |
|---|---|
| `app/app.R` | die Demo: die normale jellyqda-App (UI und Server von `qda_app()`) plus `build_demo()`, das das Beispielprojekt anlegt (vier Interviews, Codesystem mit Leitfaden, Codings, Memos, eine Zusammenfassung, Fälle) |
| `app/data/` | die vier erfundenen Interviews |
| `loader/index.html` | die Lade-Seite: eine tauchende Qualle, was gerade passiert und warum es einen Moment dauert; sie verschwindet, sobald die App bereit ist |
| `.github/workflows/pages.yml` | installiert jellyqda von r-universe, exportiert die App mit Shinylive (Englisch und Deutsch, mit allen Paketen) und veröffentlicht alles auf GitHub Pages |

Die veröffentlichte Seite: `index.html` (Lade-Seite) → `app/en/` bzw. `app/de/` (die App).
jellyqda kommt von [r-universe](https://thedivingshellyfish.r-universe.dev), das es
automatisch aus GitHub baut, auch als WebAssembly. Beim Export packt Shinylive jellyqda und
alle Pakete, die es braucht, als WebAssembly in die Seite; der Browser lädt also alles von der
Demo-Seite selbst.

## Wie eine Änderung online kommt

Etwas ändern, committen, auf `main` pushen. Die Action baut und veröffentlicht die Demo
(ein paar Minuten). Sie läuft außerdem einmal pro Woche und auf Knopfdruck (Actions →
„Demo on GitHub Pages“ → Run workflow), damit die Demo jellyqda `main` folgt.

## Einrichten (einmal)

1. **r-universe** (baut jellyqda für webR): das Repository
   `thedivingshellyfish/thedivingshellyfish.r-universe.dev` mit einer Datei
   `packages.json` anlegen:
   `[{"package": "jellyqda", "url": "https://github.com/thedivingshellyfish/jellyqda"}]`.
   Dann die [r-universe-GitHub-App](https://github.com/apps/r-universe/installations/new)
   für dein Konto installieren. Nach etwa einer Stunde zeigt
   https://thedivingshellyfish.r-universe.dev jellyqda mit allen Builds, auch WebAssembly.
2. Auf GitHub das **leere** Repository `thedivingshellyfish/jellyqda-demo` anlegen
   (ohne README, ohne Lizenz, die sind hier schon drin) und dieses Repository dorthin pushen.
3. Repository → **Settings** → **Pages** → **Source: GitHub Actions**.
4. Actions → „Demo on GitHub Pages“ → **Run workflow** (oder einfach noch einmal pushen).

Startet die Demo nicht, zeigt die Lade-Seite die Fehlermeldungen der App und einen Knopf
„Zeigen, was gerade passiert“.

## Gut zu wissen

- **RSQLite kommt von r-universe** (`cran.r-universe.dev`), nicht von CRAN: Shinylive nimmt
  die WebAssembly-Fassung aus dem Repository, aus dem ein Paket installiert wurde, und das
  webR-Repository hatte nur ein älteres RSQLite, das das aktuelle webR nicht laden konnte
  („could not load dynamic lib RSQLite.so“). Scheitert einmal ein anderes Paket genauso,
  warnt der Export-Schritt „Package version mismatch for …“; dann auch dieses von r-universe
  installieren.
- **Shinylive** wird in der neuesten Version genutzt; der Schritt „Which versions?“ im Log
  zeigt jellyqda, RSQLite und Shinylive mit ihrer Herkunft.
- **„preload error“**-Zeilen in der Browser-Konsole wie „Attaching package: bslib“ sind
  normale R-Startmeldungen; die Lade-Seite zählt sie nicht als Fehler.

## Die App lokal ausprobieren (normales R)

```r
shiny::runApp("app")
```

## Lizenz

MIT, wie jellyqda (siehe `LICENSE`).
