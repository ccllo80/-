# NEXUS — Blood Web Experiment

A multi-section creative workspace dashboard built as an experiment with the Blood programming language and its `ui.web` browser host.

> Blood is pre-alpha. This project is an experiment, not a production-ready application.

## What is inside

- Six sections: Overview, Projects, Idea Studio, Analytics, Activity and Settings.
- Interactive navigation, project actions, task completion and preference switches.
- A responsive browser shell around Blood's WebAssembly UI.
- A reproducible build script based on the official Blood `ui-preview` workflow.

## Build

The build is designed for Linux x86-64 with Clang, LLD/WebAssembly linker support and rsync. It downloads the pinned Blood source and compiler, compiles the `.blood` application to WebAssembly, and writes a static site to `dist/`.

```bash
sudo apt-get install git clang lld rsync
bash scripts/build.sh
```

Serve `dist/` over localhost or HTTPS; WebAssembly should not be loaded from a `file://` URL.

The GitHub Actions workflow builds the site and uploads `dist/` as an artifact. It does not publish a public website automatically.

## Architecture

Application state, navigation, page layout and controls are authored in `src/dashboard.blood`. The browser host and renderer are taken from the pinned official Blood repository. The JavaScript files in the generated output are the browser bridge; they are not a replacement implementation of the app.

## Compatibility

The official Blood installer supports macOS Apple Silicon and Linux x86-64/arm64 with glibc. Android/Termux is not an officially supported compiler host, so build the WebAssembly site in GitHub Actions or on a supported Linux machine.

