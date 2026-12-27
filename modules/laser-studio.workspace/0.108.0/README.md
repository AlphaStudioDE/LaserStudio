# Laser Studio for FreedomSlicer

A dedicated laser engraving workspace, from one piece to a whole series.

Design a single work area, add neighbouring tables, or duplicate a design for batch work. Table simulation explains the processing order and manual repositioning between jobs. Separate designs can use multiple tables without promising seamless joins across table boundaries.

- Text with local TTF/OTF fonts, live layout, alignment and smart guides.
- Image import, grayscale power modulation and optional local smooth-curve tracing.
- Generated toolpath previews and table-by-table simulation.
- USB integration through the required Laser Studio desktop companion.

The editor replaces FreedomSlicer's modelling viewport and presents its own workspace controls. It shares the engraving engine with standalone Laser Studio.

## Requirements and verification

Use the matching `laser-studio.desktop-platform` desktop companion at version 0.108.0. Install the approved desktop component first, restart FreedomSlicer, then install this workspace. The workspace alone cannot enable USB or local processing. FreedomSlicer Lite and phone browsers are unsupported.

Hanboost T1 and T1 Pro profiles are available. Snapmaker Artisan support is experimental and has not been confirmed on physical Artisan hardware. A successful software build is not physical compatibility certification.

Review the selected machine, work origin, bounds and toolpath before operation. Installation does not start engraving or move hardware.

## Screenshots

![Multi-table design](multi-table-design.png)
![Table arrangement](table-arrangement.png)
![Generated toolpaths](path-preview.png)
![Repositioning simulation](table-simulation.png)
![Grayscale image tools](grayscale-image-tools.png)

## New in 0.108.0

The workspace uses the CustomX graphite palette with red controls and white labels. Your artwork keeps its own colours.

With the H35 profile, generate paths and open **BeamMap** to compare simulated PWM on-time across four power modes. SmartScan compares raster directions and SmartHeat spaces out eligible rows. Precision Engine and Raster Engine prepare compatible LS1 jobs.

With compatible CustomX firmware you can follow a job in **Live Engraving**, inspect **Machine Health** and review a restart point in **Job Recovery**. Recovery prepares a new job and requires confirmation. Firmware support varies. The exposure preview does not predict the final mark on a material.

## Changes in 0.107.0

Laser Studio now checks the program on the T1 Pro H35 card before starting a Wi-Fi job with OEM 1.0.6. File reading and job completion have separate indicators. The workspace shows both phases of a pause, settings differences, limit switches and controller errors in English, German and Polish. CustomX Preview 5 adds a live input report through LS1.

## Earlier versions

Version 0.105.1 improved English, German and Polish dialogs and status messages.

## New in 0.105.0

Split engraving start: USB streaming with native automatic-sleep protection, or experimental Wi-Fi transfer of the whole prepared table to a TF card with separate start confirmation. TF mode requires a recognized THMG controller and physical validation on your device.

Includes Hanboost T1 FAQ/tutorial links, all ten manufacturer presets (four require an additional material confirmation), and custom presets without a fixed profile-count limit. Manufacturer speed units must be selected explicitly.
