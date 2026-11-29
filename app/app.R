# jellyqda web demo – runs completely in the browser (Shinylive / webR) --------
# DEMO: all interviews in data/ are FICTIONAL; persons, companies and events
# are invented.
#
# This is the normal jellyqda app (UI and server of qda_app()) with a sample
# project. Shinylive runs R as WebAssembly in the visitor's browser, so there is
# no server: every visitor has their own R and their own project file, and
# nothing they do leaves their browser. Reloading the page starts afresh.
#
# The GitHub Action (.github/workflows/pages.yml) exports this folder twice,
# with a file LANG containing "en" or "de".

# ---- jellyqda for webR ---------------------------------------------------------
# jellyqda is not on CRAN; r-universe builds it automatically from GitHub, also
# for webR (WebAssembly). The other packages come from the webR repository.
# (The package name is in a variable on purpose, also below: Shinylive scans
# the code for library() and pkg:: calls and would otherwise try to fetch
# jellyqda from the webR repository, where it does not exist.)
REPO <- "https://thedivingshellyfish.r-universe.dev"
PKG  <- "jellyqda"
if (identical(R.version$os, "emscripten") && !requireNamespace(PKG, quietly = TRUE)) {
  webr::install(PKG, repos = c(REPO, "https://repo.r-wasm.org/"))
}
library(PKG, character.only = TRUE)
library(shiny)
library(bslib)        # used by the jellyqda app
library(fontawesome)  # icons of the jellyqda app

LANG <- if (file.exists("LANG")) trimws(readLines("LANG", warn = FALSE)[1]) else "en"
qda_language(LANG)

DATA <- function(f) normalizePath(file.path("data", f), mustWork = TRUE)

# ---- the demo project (fictional study "Working in small software companies") ----
build_demo <- function(path) {
  dir.create(dirname(path), recursive = TRUE, showWarnings = FALSE)
  qda_open(path, auto_snapshot = Inf)          # no automatic backups in the demo

  qda_import(c(DATA("interview_mara.txt"), DATA("interview_jonas.txt"),
               DATA("interview_selin.txt"), DATA("demo_interview_30min.txt")),
             names = c("Mara", "Jonas", "Selin", "Alex (30 min)"),
             segments = "speaker", copy_originals = FALSE)

  vars <- list(Mara  = c(role = "project lead", age = "34", company = "small"),
               Jonas = c(role = "developer",    age = "27", company = "medium"),
               Selin = c(role = "UX designer",  age = "41", company = "small"),
               `Alex (30 min)` = c(role = "junior developer", age = "25", company = "small"))
  for (s in names(vars)) for (k in names(vars[[s]])) qda_source_set_var(s, k, vars[[s]][[k]])

  qda_code_add("Career path", color = "#0072B2", description = "How the person came to the current job")
  qda_code_add("Large company", parent = "Career path")
  qda_code_add("Small company", parent = "Career path")
  qda_code_add("Motivation", color = "#E69F00", description = "What keeps the person going")
  qda_code_add("Meaning", parent = "Motivation")
  qda_code_add("Challenge", parent = "Motivation")
  qda_code_add("Team", color = "#009E73", description = "Collaboration and climate in the team")
  qda_code_add("Strain", color = "#D55E00", description = "Workload, stress, overtime")
  qda_code_add("Coping", parent = "Strain")
  qda_code_add("Users & customers", color = "#CC79A7", description = "Contact with the people who use the software")

  qda_code_guide("Strain",
                 definition = "The person describes work as burdensome: time pressure, overtime, worries outside work.",
                 anchor = "Before releases I often work late into the evening. That wears me down.",
                 rule = "Code only what the person experiences themselves, not general statements about the industry.")
  qda_code_guide("Team",
                 definition = "Statements about collaboration, climate and conflicts in the team.",
                 anchor = "We are a well-rehearsed team, in the retrospectives people speak openly.",
                 rule = "Conflicts count as Team as long as they concern the team itself.")

  # codings: whole speaker turns (segments) via a word that occurs in them
  ac <- function(pattern, code, source) qda_autocode(pattern, code, scope = "segment", source = source)
  ac("large corporation", "Large company", "Mara")
  ac("small software company", "Small company", "Mara")
  ac("used every day by nurses", "Meaning", "Mara")
  ac("well-rehearsed team", "Team", "Mara")
  ac("late into the evening", "Strain", "Mara")
  ac("direct feedback", "Users & customers", "Mara")
  ac("medium-sized firm", "Career path", "Jonas")
  ac("taken forever", "Large company", "Jonas")
  ac("tricky problems", "Challenge", "Jonas")
  ac("argument about responsibilities", "Team", "Jonas")
  ac("switch off my work phone", "Coping", "Jonas")
  ac("lose sight", "Meaning", "Jonas")
  ac("insurance corporation", "Large company", "Selin")
  ac("Fewer rounds of approval", "Small company", "Selin")
  ac("User tests", "Users & customers", "Selin")
  ac("help each other", "Team", "Selin")
  ac("sleep badly", "Strain", "Selin")
  ac("keeps me grounded", "Users & customers", "Selin")
  ac("weighed on the mood", "Strain", "Jonas")   # an overlap with Team
  ac("responsibility", "Small company", "Alex (30 min)")
  ac("Mentoring", "Motivation", "Alex (30 min)")

  qda_memo_add("Working idea: small companies give meaning and freedom, but the strain moves into the evening hours.",
               title = "Working idea")
  qda_memo_add("Interview in a café, a lot of background noise at the start.", source = "Mara")
  qda_memo_add("Check: does Coping always come together with Strain?", code = "Coping")
  qda_summary_set("Strain", "Mara", "Overtime before releases; thinks about tickets at the weekend.")
  qda_cases_from_variable("company")
  invisible(path)
}

build_demo(file.path(tempdir(), "jellyqda-demo", "demo.jellyqda"))   # stays open for the app

# the app of qda_app(), its UI and server (internal functions of jellyqda)
jq_ui     <- getFromNamespace(".jellyqda_ui", PKG)
jq_server <- getFromNamespace(".jellyqda_server", PKG)

server <- function(input, output, session) {
  showNotification(
    if (LANG == "en") "Demo with fictional interviews. Everything runs in your browser; reloading the page starts afresh."
    else "Demo mit erfundenen Interviews. Alles läuft in deinem Browser; neu laden fängt von vorne an.",
    duration = 12, type = "message")
  jq_server(input, output, session)
}

ui <- function(req) {
  qda_language(LANG)
  jq_ui(req)
}

shinyApp(ui = ui, server = server)
