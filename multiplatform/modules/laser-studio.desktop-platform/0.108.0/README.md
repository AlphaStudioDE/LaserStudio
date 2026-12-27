# Laser Studio desktop services

The native desktop companion for the Laser Studio editor in FreedomSlicer.

This package supplies the local service adapter, serial-port driver, image workers, VTracer WASM runtime, camera helpers and support media. A separate installation of standalone Laser Studio, Node.js or npm is not required. Electron is provided by FreedomSlicer.

## Installation order

Install this native package from the official Store and restart FreedomSlicer. Then install and enable the Laser Studio workspace. The editor discovers the named desktop service provider; it cannot obtain native permissions from its browser archive alone.

Native packages require official Administrator review and are unavailable in browser Lite. Targets include Windows x64, Linux x64 and macOS on Apple Silicon and Intel. Linux and macOS are experimental and require a host with platform selection.

Installing or opening the module does not connect a laser, home it, move it or enable emission. USB operation requires the user's explicit action. Physical compatibility must be tested on the selected machine. Artisan remains experimental.

Cloudflare uses the user's own account and credentials. Optional external Ollama/ComfyUI and Python/ONNX providers keep their explicit user configuration requirements; they are not silently installed by this package.

## New in 0.108.0

Pair these services with Laser Studio workspace 0.108.0. This release adds LS1 support for compact raster transfers, the BeamSmooth Adaptive profile, progress traces, machine counters and recovery review. Available operations depend on the controller firmware. The camera window now uses the same graphite and red controls as the editor.

## Changes in 0.107.0

The companion reads back the prepared program on OEM 1.0.6 for H35 before dispatch. It waits for the controller to finish even after the whole file has been read. It also supports the CustomX Preview 5 input report with fallback for older versions.

## Earlier versions

Version 0.105.1 improved English, German and Polish dialogs and status messages.

## New in 0.105.0

Split engraving start: USB streaming with native automatic-sleep protection, or experimental Wi-Fi transfer of the whole prepared table to a TF card with separate start confirmation. TF mode requires a recognized THMG controller and physical validation on your device.

Includes Hanboost T1 FAQ/tutorial links, all ten manufacturer presets (four require an additional material confirmation), and custom presets without a fixed profile-count limit. Manufacturer speed units must be selected explicitly.
