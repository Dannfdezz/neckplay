# NeckPlay

Minimal Windows x64 video player built on mpv. The release workflow embeds the
NeckPlay mark in the executable, installer and shortcut, registers common video
formats, and publishes a SHA-256 verified installer update.

## Build

Push to `main` or run the `Build NeckPlay` workflow manually. It produces
`NeckPlay-Setup.exe` for Windows x64. The portable configuration lives beside
the executable, so existing playback settings and input bindings are preserved.
