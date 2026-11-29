# jellyqda demo – in your browser, no server

**https://thedivingshellyfish.github.io/jellyqda-demo/** · [Deutsch](README.de.md)

The [jellyqda](https://github.com/thedivingshellyfish/jellyqda) app with a fictional
sample project, running **completely in the browser**: [Shinylive](https://posit-dev.github.io/r-shinylive/)
runs R as WebAssembly ([webR](https://docs.r-wasm.org/webr/)), so the demo is a static
page on GitHub Pages. No server, no shinyapps.io; every visitor has their own R and
their own project, and nothing leaves their browser.

The first start takes a minute or two (the browser downloads R and the packages, about
100 MB); after that most of it comes from the browser cache. It replaces the earlier demo on
shinyapps.io.

> **Everything is fictional.** The four interviews in `app/data/` (Mara, Jonas, Selin,
> Alex) and all persons, companies and events are invented.

## What is in here

| Path | What it is |
|---|---|
| `app/app.R` | the demo: the normal jellyqda app (UI and server of `qda_app()`) plus `build_demo()`, which creates the sample project (four interviews, code system with guideline, codings, memos, a summary, cases) |
| `app/data/` | the four fictional interviews |
| `loader/index.html` | the loading page: a diving jellyfish, what is happening right now and why it takes a moment; it disappears as soon as the app is ready |
| `.github/workflows/pages.yml` | installs jellyqda from r-universe, exports the app with Shinylive (English and German, packages included) and publishes everything on GitHub Pages |

The published page: `index.html` (loading page) → `app/en/` or `app/de/` (the app).
jellyqda comes from [r-universe](https://thedivingshellyfish.r-universe.dev), which builds
it automatically from GitHub, WebAssembly included. When exporting, Shinylive puts jellyqda
and every package it needs as WebAssembly into the site, so the browser loads everything from
the demo site itself.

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

If the demo does not start, the loading page shows the error messages of the app and a
button “Show what is happening”.

## Good to know

- **RSQLite comes from r-universe** (`cran.r-universe.dev`), not from CRAN: Shinylive takes
  the WebAssembly binary from the repository a package was installed from, and the webR
  repository only had an older RSQLite that the current webR could not load
  (“could not load dynamic lib RSQLite.so”). If other packages ever fail the same way, the
  export step warns “Package version mismatch for …”; install them from r-universe too.
- **Shinylive** is used in its newest release; the step “Which versions?” in the log shows
  jellyqda, RSQLite and Shinylive with their sources.
- **“preload error”** lines in the browser console such as “Attaching package: bslib” are
  ordinary R start-up messages; the loading page does not count them as errors.

## Try the app locally (normal R)

```r
shiny::runApp("app")
```

## Licence

MIT, like jellyqda (see `LICENSE`).
