# EptaPrint

A stripped-down fork of [OctoPrint](https://github.com/OctoPrint/OctoPrint), aimed at running a
basic remote print server on a Raspberry Pi Zero.

## Status

Work in progress. The Python package is still named `octoprint` (for now) to stay close to upstream;
the distribution is `EptaPrint` and both `eptaprint` and `octoprint` CLI commands exist.

## Removed vs. upstream

- Plugins: achievements, announcements, backup, discovery (zeroconf), errortracking (sentry),
  gcodeviewer, health_check, pluginmanager, softwareupdate, tracking, virtual_printer
- Bundled third-party plugins: FileCheck, FirmwareCheck, PiSupport
- Dependencies: sentry-sdk, zeroconf, feedparser, html-sanitizer, websocket-client
- Sphinx documentation

## Kept

Printer connection (serial), file upload/management, print control, temperature, terminal,
timelapse, webcam, users/API keys.

## License

AGPLv3, same as OctoPrint. See LICENSE.txt. Original copyright belongs to the OctoPrint authors (AUTHORS.md).
