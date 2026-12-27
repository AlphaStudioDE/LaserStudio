<p align="center"><a href="#download"><img src="branding/laser-studio-0.108.0.png" width="100%" alt="Laser Studio 0.108.0 with the CustomX graphite interface and a rosette toolpath preview"></a></p>

**Laser Studio** is a desktop editor and a [FreedomSlicer workspace](#standalone-and-freedomslicer) for laser engraving. Start with one work area, then add a table for each new design. Give each piece its own text or artwork and rehearse the order before you start.

[Download](#download) · [What's new](#laser-studio-01080) · [Screenshots](#see-laser-studio-in-action) · [FreedomSlicer](#standalone-and-freedomslicer)

## Download

| Platform | Laser Studio 0.108.0 |
|---|---|
| Windows x64 | [Setup.exe](https://github.com/AlphaStudioDE/LaserStudio/releases/download/v0.108.0/Laser-Studio-0.108.0-x64-Setup.exe) |
| Linux x86-64 | [AppImage](https://github.com/AlphaStudioDE/LaserStudio/releases/download/v0.108.0/Laser-Studio-0.108.0-x86_64.AppImage) |
| Debian / Ubuntu x64 | [DEB](https://github.com/AlphaStudioDE/LaserStudio/releases/download/v0.108.0/Laser-Studio-0.108.0-amd64.deb) |
| macOS Apple Silicon · experimental | [DMG for arm64](https://github.com/AlphaStudioDE/LaserStudio/releases/download/mac-preview-v0.108.0/Laser-Studio-0.108.0-mac-arm64.dmg) |
| macOS Intel · experimental | [DMG for x64](https://github.com/AlphaStudioDE/LaserStudio/releases/download/mac-preview-v0.108.0/Laser-Studio-0.108.0-mac-x64.dmg) |

**SHA-256 checksums** · [Windows and Linux](https://github.com/AlphaStudioDE/LaserStudio/releases/download/v0.108.0/SHA256SUMS.txt) · [macOS](https://github.com/AlphaStudioDE/LaserStudio/releases/download/mac-preview-v0.108.0/SHA256SUMS.txt) · [All releases](https://github.com/AlphaStudioDE/LaserStudio/releases)

The [experimental Mac apps](https://github.com/AlphaStudioDE/LaserStudio/releases/tag/mac-preview-v0.108.0) use ad-hoc signatures and have no Apple notarization. macOS may block them. The mounted apps passed offline editor checks on Apple Silicon and Intel.

## Laser Studio 0.108.0

The desktop app and FreedomSlicer workspace now share the graphite background, red controls and white labels of the CustomX launcher. Colours saved in your projects stay intact. The new H35 tools help you compare exposure, plan a job and review interruptions.

### Compare exposure with BeamMap

Select **Hanboost T1 Pro**, switch to **Advanced** and generate the toolpaths. Open **BeamMap**, pick a power profile and point at a corner to see the simulated laser on-time at that point. Compare M4, SmoothStep, BeamSmooth and BeamSmooth Adaptive on the same scale. The difference view uses M4 as the reference.

![BeamMap comparing simulated PWM on-time at one point of a rosette in four power modes](screenshots/beammap.png)

BeamMap simulates PWM on-time. Material color and burn depth depend on the machine, focus and workpiece.

### Plan a job on the T1 Pro H35

| Tool | What changes |
|---|---|
| **SmartScan** | Compares scan directions and the space available for acceleration and braking around each object. |
| **SmartHeat** | Spaces out eligible scan lines and independent objects. This can add travel. |
| **Precision Engine** | Combines redundant collinear moves within an LS1 stroke while keeping turns and power changes. |
| **Raster Engine** | Groups horizontal or vertical grayscale rows for transfer to CustomX with Raster V1 support. |
| **BeamSmooth Adaptive** | Adjusts the power correction during deceleration on compatible CustomX firmware. |

### Monitor a CustomX job

Select the matching Hanboost model and **Advanced**. Disconnect any existing GRBL session, then send the current table to CustomX from the device panel. Laser Studio checks the controller capabilities and verifies the stored LS1 job by ID and CRC. With the machine positioned and a valid home origin, select **Start** and confirm.

Use **Pause**, wait for the paused state and select **Resume** to continue. **Stop** cancels the job. **Disconnect monitor** releases the USB session and can leave the job running.

| Live Engraving | Job Recovery | Machine Health |
|---|---|---|
| [![Live Engraving showing progress on the letter F](screenshots/live-engraving.png)](screenshots/live-engraving.png) | [![Job Recovery with a proposed restart point](screenshots/job-recovery.png)](screenshots/job-recovery.png) | [![Machine Health with example counters and reading history](screenshots/machine-health.png)](screenshots/machine-health.png) |
| Follow reported progress and review the current block. | Inspect the workpiece and choose where a new job should begin. | Review counters and compare readings saved on this computer. |

These screenshots use simulated controller data. **Job Recovery** cannot determine the exact physical stopping point. Review any section that could repeat or be skipped. Preparing a replacement job, homing and starting are separate actions.

The available LS1 controls depend on your firmware. The [CustomX project](https://github.com/AlphaStudioDE/T1-CustomX-FW) is distributed separately. Older releases may lack adaptive power, raster transfers, position traces or machine counters. Installing Laser Studio leaves your controller firmware unchanged.

### Using the factory H35 firmware

On recognized Hanboost OEM 1.0.6, a Wi-Fi upload leaves the job on the TF card. Once you confirm start, Laser Studio checks the file size and program lines. If verification fails, the app cancels dispatch. Leave the card in place and avoid changing the file. Larger files take longer to verify.

Reading the entire file can finish before the machine does. Laser Studio waits for completion and checks the final state. **Resume** becomes available after deceleration. The device panel also lets you compare 34 reference settings and inspect limit switches, homing status and controller messages.

## See Laser Studio in action

These screenshots show version 0.108.0 with sample projects. You can change modes without losing the design or its settings.

### Simple · Start with one design

Import PNG, JPEG, SVG, PDF or DXF artwork, add text or draw a shape. Pick a material on the right. Open **More settings** for finer adjustments.

![Simple mode with a fox portrait on a single 55 mm table and the material picker](screenshots/grayscale-design.png)

### Normal · Make a whole set

Six tags share a frame and each has its own lettering. Copy a layout to another table, change the text and keep everything in one project. Smart guides help align edges, centers and diagonals.

![Normal mode showing six individually lettered tags arranged in two rows](screenshots/multi-table-design.png)

### Advanced · Inspect the paths

Organize operations in layers. Set power, speed and passes, then generate the paths to inspect the geometry and travel moves before sending a job.

![Advanced mode with the layer panel, operation settings and generated red paths](screenshots/path-preview.png)

## How a small table handles a larger project

Add tables in any direction. Each table holds a separate motif. Leave space between designs so a small positioning difference won't interrupt a continuous line. Confirm each repositioning before continuing or cancel the remaining work.

| Arrange the tables | Rehearse the sequence |
|---|---|
| [![Table layout](screenshots/table-arrangement.png)](screenshots/table-arrangement.png) | [![Offline table simulation](screenshots/table-simulation.png)](screenshots/table-simulation.png) |

## Prepare a photo or turn it into curves

Adjust the crop, brightness and contrast, then choose grayscale power modulation, a threshold or dithering. Compare the source with the processed image.

![Fox portrait shown side by side in the image editor](screenshots/grayscale-image-tools.png)

**VTracer** turns raster artwork into smooth vector curves locally. Review the result before applying it. You can also trace images generated with your own Cloudflare Workers AI account.

![VTracer preview with the detected curves highlighted in red](screenshots/smooth-curves.png)

## Review before starting

Choose streaming or experimental Wi-Fi transfer from the split button. The review shows the current table, estimated time, paths, maximum power, speed and passes. In TF mode the file is already on the card when you confirm whether to start.

![Final job review for sample lettering with a simulated controller](screenshots/job-review.png)

## Working on a smaller screen?

The toolbar switches to compact controls, side panels collapse and sheet tabs stay below the canvas. Double-click a sheet to rename it or open its menu to duplicate it.

![Compact workspace with the three mode icons and bottom sheet tabs](screenshots/compact.png)

## Standalone and FreedomSlicer

The Electron desktop app and FreedomSlicer workspace share the same engraving engine. The module replaces the modeling viewport while active and brings its own tool panels.

![Laser Studio 0.108.0 workspace module loaded in an offline test host with a rosette project](screenshots/freedomslicer-workspace.png)

### Laser Studio 0.108.0 for FreedomSlicer

Use both components at the same version. **GitHub publication is separate from Store approval.** Once approved, install them in this order.

1. Install [desktop services 0.108.0](https://github.com/AlphaStudioDE/LaserStudio/releases/tag/laser-native-v0.108.0) from the Store. Use a FreedomSlicer build with platform selection. The distribution includes Windows x64, Linux x64 and both macOS architectures with a shared runtime.
2. Restart FreedomSlicer.
3. Install and enable the [Laser Studio workspace 0.108.0](https://github.com/AlphaStudioDE/LaserStudio/releases/tag/laser-module-v0.108.0). The same workspace package works across these platforms.

We verified package selection for all four targets, installed the companion in an isolated Windows profile and ran the editor in a test host. Integration with the full Linux and macOS hosts still needs confirmation.

### Compatibility and testing

Profiles include Hanboost T1 and T1 Pro with a 55 × 55 mm work area. Snapmaker Artisan Premium 40W support for a 400 × 400 mm work area is experimental and requires manual start on the machine screen.

This release was tested offline. Physical engraving and positioning remain unverified. Check the machine profile, origin, focus, bounds and material settings before starting. Keep the monitoring connection open and supervise the machine.

## Support development

Laser Studio is free to download and use. The application includes an optional project-support window for voluntary contributions.

Built by Damian Borkowski. This repository hosts downloads and documentation. The development repository is private. Original code and branding are proprietary. Third-party components retain their licenses. See [license](LICENSE.txt).
