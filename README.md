# KINOX Desktop

Windows desktop adaptation of KINOX using Tauri 2, Rust and the existing HTML/CSS/JavaScript interface.

## Project goals
- Preserve the existing Films, Series and Anime sections.
- Keep catalog metadata separate from playback providers.
- Provide a modular source bridge for playback integrations.
- Use SQLite for local settings, favorites and viewing progress.
- Build a Windows x64 NSIS installer through GitHub Actions.

## Build
The Windows installer workflow is in `.github/workflows/windows-installer.yml`. It runs on pushes to `main` and can also be started manually.

> The workflow needs the complete application source tree (including the current KINOX HTML and Tauri files) before it can produce an installer.