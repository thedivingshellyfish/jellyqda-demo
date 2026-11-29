# jellyqda demo – in your browser, no server

**https://thedivingshellyfish.github.io/jellyqda-demo/** · [Deutsch](README.de.md)

The [jellyqda](https://github.com/thedivingshellyfish/jellyqda) app with a fictional
sample project, running **completely in the browser**: [Shinylive](https://posit-dev.github.io/r-shinylive/)
runs R as WebAssembly ([webR](https://docs.r-wasm.org/webr/)), so the demo is a static
page on GitHub Pages. No server, no shinyapps.io; every visitor has their own R and
their own project, and nothing leaves their browser.

> **Status: experiment.** If it works well, it replaces the demo on shinyapps.io.

> **Everything is fictional.** The four interviews in `app/data/` (Mara, Jonas, Selin,
> Alex) and all persons, companies and events are invented.

## What is in here

| Path | What it is |
|---|---|
| `app/app.R` | the demo: the normal jellyqda app (UI and server of `qda_app()`) plus `build_demo()`, which creates the sample project (four interviews, code system with guideline, codings, memos, a summary, cases) |
| `app/data/` | the four fictional interviews |
| `loader/index.html` | the loading page: a diving jellyfish, what is happening right now and why it takes a moment; it disappears as soon as the app is ready |
| `.github/workflows/pages.yml` | checks that jellyqda and its packages exist for webR, exports the app with Shinylive (English and German) and publishes everything on GitHub Pages |

The published page: `index.html` (loading page) → `app/en/` or `app/de/` (the app).
jellyqda itself comes as a WebAssembly package from
[r-universe](https://thedivingshellyfish.r-universe.dev), which builds it automatically
from GitHub; all other packages come from the webR repository.

## How a change gets online

Change something, commit, push to `main`. The Action builds and publishes the demo
(a few minutes). It also runs once a week and by hand (Actions → “Demo on GitHub
Pages” → Run workflow), so the demo follows jellyqda `main`.

## Setting it up (once)

1. **r-universe** (builds jellyqda for webR): create the repository
   `thedivingshellyfish/thedivingshellyfish.r-universe.dev` with one file
   `packages.json`:
   `[{"package": "jellyqda", "url": "https://github.com/thedivingshellyfish/jellyqda"}]`.
   Then install the [r-universe GitHub app](https://github.com/apps/r-universe/installations/new)
   for your account. After about an hour, https://thedivingshellyfish.r-universe.dev
   shows jellyqda with its builds, WebAssembly included.
2. On GitHub create the **empty** repository `thedivingshellyfish/jellyqda-demo`
   (no README, no licence, they are in here) and push this repository there.
3. Repository → **Settings** → **Pages** → **Source: GitHub Actions**.
4. Actions → “Demo on GitHub Pages” → **Run workflow** (or just push again).

The step “Are jellyqda and all packages it needs available for webR?” in the log says
right away whether jellyqda and every dependency exist as WebAssembly. If one is missing
(e.g. pdftools), jellyqda cannot be installed in the browser yet; the way out is to
make that package optional (Suggests) in jellyqda.

## Try the app locally (normal R)

```r
shiny::runApp("app")
```

## Licence

MIT, like jellyqda (see `LICENSE`).
