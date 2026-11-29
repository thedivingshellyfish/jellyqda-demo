# jellyqda-Demo – im Browser, ohne Server

**https://thedivingshellyfish.github.io/jellyqda-demo/?lang=de** · [English](README.md)

Die [jellyqda](https://github.com/thedivingshellyfish/jellyqda)-App mit einem erfundenen
Beispielprojekt, die **komplett im Browser** läuft: [Shinylive](https://posit-dev.github.io/r-shinylive/)
führt R als WebAssembly aus ([webR](https://docs.r-wasm.org/webr/)), deshalb ist die Demo
eine statische Seite auf GitHub Pages. Kein Server, kein shinyapps.io; jede Besucherin
hat ihr eigenes R und ihr eigenes Projekt, und nichts verlässt ihren Browser.

> **Stand: Experiment.** Wenn es gut läuft, ersetzt es die Demo auf shinyapps.io.

> **Alles ist erfunden.** Die vier Interviews in `app/data/` (Mara, Jonas, Selin, Alex)
> und alle Personen, Firmen und Ereignisse sind ausgedacht. Die Interviews sind auf Englisch.

## Was hier drin ist

| Pfad | Was es ist |
|---|---|
| `app/app.R` | die Demo: die normale jellyqda-App (UI und Server von `qda_app()`) plus `build_demo()`, das das Beispielprojekt anlegt (vier Interviews, Codesystem mit Leitfaden, Codings, Memos, eine Zusammenfassung, Fälle) |
| `app/data/` | die vier erfundenen Interviews |
| `loader/index.html` | die Lade-Seite: eine tauchende Qualle, was gerade passiert und warum es einen Moment dauert; sie verschwindet, sobald die App bereit ist |
| `.github/workflows/pages.yml` | baut jellyqda für webR, exportiert die App mit Shinylive (Englisch und Deutsch) und veröffentlicht alles auf GitHub Pages |

Die veröffentlichte Seite: `index.html` (Lade-Seite) → `app/en/` bzw. `app/de/` (die App)
und `repo/` (jellyqda als WebAssembly-Paket).

## Wie eine Änderung online kommt

Etwas ändern, committen, auf `main` pushen. Die Action baut und veröffentlicht die Demo
(ein paar Minuten). Sie läuft außerdem einmal pro Woche und auf Knopfdruck (Actions →
„Demo on GitHub Pages“ → Run workflow), damit die Demo jellyqda `main` folgt.

## Einrichten (einmal)

1. Auf GitHub das **leere** Repository `thedivingshellyfish/jellyqda-demo` anlegen
   (ohne README, ohne Lizenz, die sind hier schon drin).
2. Dieses Repository dorthin pushen.
3. Repository → **Settings** → **Pages** → **Source: GitHub Actions**.
4. Actions → „Demo on GitHub Pages“ → **Run workflow** (oder einfach noch einmal pushen).

Der Schritt „Are all packages jellyqda needs available for webR?“ im Log sagt sofort, ob
es jede Abhängigkeit von jellyqda als WebAssembly gibt. Fehlt eine (z. B. pdftools), lässt
sich jellyqda noch nicht im Browser installieren; der Ausweg ist, dieses Paket in jellyqda
optional zu machen (Suggests).

## Die App lokal ausprobieren (normales R)

```r
shiny::runApp("app")
```

## Lizenz

MIT, wie jellyqda (siehe `LICENSE`).
