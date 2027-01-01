# NEXUS — Blood Web Experiment

A large interactive workspace dashboard built as an experiment with the Blood programming language and its `ui.web` browser host.

> Blood is pre-alpha. This project is an experiment, not a production-ready application.

## What is inside

- A multi-section creative workspace: Overview, Projects, Studio, Analytics, Activity and Settings.
- Interactive navigation, project actions, task completion and preference switches.
- A responsive browser shell around Blood's WebAssembly UI.
- A reproducible build script based on the official Blood `ui-preview` workflow.

## Build

The build currently targets Linux x86-64 in CI. It downloads the pinned Blood source/toolchain, compiles the `.blood` application to WebAssembly, and writes a static site to `dist/`.

```bash
sudo apt-get install clang lld rsync git
./scripts/build.sh
```

Open `dist/index.html` through a local HTTP server; WebAssembly should not be loaded from a `file://` URL.

## Important

Blood's browser UI uses its official `ui.web` host. The small JavaScript files in the output are the browser bridge and renderer; application state, navigation and UI layout are authored in Blood.
