<p align="center"><a href="#download"><img src="branding/laser-studio-0.105.0.png" width="560" alt="Laser Studio 0.105.0 for Windows, Linux and experimental macOS. Promotional illustration of a lion engraved on wood."></a></p>
<p align="center"><strong>Design a single piece. Prepare a whole series.</strong></p>
<p align="center"><a href="#download">Download for Windows, Linux or macOS</a></p>

Laser Studio started with a practical idea: a small engraving area should still let you prepare a larger project. Begin with one table, add the next one in the direction you need, and give each table its own lettering, artwork or personalized item.

The application guides the sequence. Between tables, confirm where the machine or workpiece has been repositioned before continuing. You can cancel the remaining work at any step. Each area holds separate motifs; manually repositioned borders are not intended for seamless image stitching.

[Explore the three workspace modes and screenshot gallery](#see-laser-studio-in-action)

## Download

[macOS experimental release and installation notes](https://github.com/AlphaStudioDE/LaserStudio/releases/tag/mac-preview-v0.107.0) · Apple Silicon and Intel. These standalone builds are ad-hoc signed and have no Apple notarization. macOS may block them. Offline editor checks passed on both architectures. Physical device support remains unverified.

| Platform | Package |
|---|---|
| Windows x64 | [Setup.exe](https://github.com/AlphaStudioDE/LaserStudio/releases/download/v0.107.0/Laser-Studio-0.107.0-x64-Setup.exe) |
| Linux x86-64 | [AppImage](https://github.com/AlphaStudioDE/LaserStudio/releases/download/v0.107.0/Laser-Studio-0.107.0-x86_64.AppImage) |
| Debian / Ubuntu x64 | [DEB](https://github.com/AlphaStudioDE/LaserStudio/releases/download/v0.107.0/Laser-Studio-0.107.0-amd64.deb) |
| macOS Apple Silicon (experimental) | [DMG](https://github.com/AlphaStudioDE/LaserStudio/releases/download/mac-preview-v0.107.0/Laser-Studio-0.107.0-mac-arm64.dmg) |
| macOS Intel (experimental) | [DMG](https://github.com/AlphaStudioDE/LaserStudio/releases/download/mac-preview-v0.107.0/Laser-Studio-0.107.0-mac-x64.dmg) |

[All releases and checksums](https://github.com/AlphaStudioDE/LaserStudio/releases). This repository hosts downloads and product information. The development repository is private.

## Laser Studio 0.107.0

### What's new for the T1 Pro H35

- **Check the file before starting.** On Hanboost OEM 1.0.6, a Wi-Fi upload leaves the job on the card. Once you confirm start, Laser Studio checks the card, file size and program lines. If the file changed or the check fails, it cancels dispatch. Larger files take longer to verify.
- **See when the job really ends.** A reading of 100% means the controller has read the file. The job can still be running. Laser Studio now waits for the completion message and final idle and power checks. Resume becomes available once deceleration ends.
- **Check the machine state.** Review differences from 34 reference settings, X/Y limit switches, homing status and controller messages in English, German and Polish. The settings comparison is read-only.
- **Use [CustomX Preview 5](https://github.com/AlphaStudioDE/T1-CustomX-FW/releases/tag/preview-5).** The device panel can display the switches, TF card state, retained origin and recent raw acceleration readings together. This optional report requires Preview 5.

The card checks apply to the recognized H35 version. Keep the card in place and avoid changing the file between verification and start. If the connection drops, check the device before starting again.

### Using CustomX over USB

Select the matching Hanboost model and switch to **Advanced**. In the device panel, choose the action to send the current table to CustomX. Disconnect any existing GRBL session first so Laser Studio can open its own USB session. Laser Studio checks the module, work area and power modes, transfers the toolpath over LS1 and verifies the stored job by ID and CRC.

After verification, the job controls show the controller state and completed/total block counts. With the machine positioned and a valid home origin, select **Start** and confirm. Use **Pause**, wait for the paused state, then **Resume**, or select **Stop** to cancel. **Disconnect monitor** releases the USB session. Use **Stop** to end the job. The standard M4, SmoothStep and BeamSmooth profiles are available for compatible CustomX devices.

The LS1 workflow was tested offline with simulated responses, including the editor buttons. The H35 changes were checked with QEMU and recorded controller messages. Physical engraving with this release remains unverified.

### Other editor features

- Switch between Simple, Normal and Advanced. Reveal extra settings locally without changing the project.
- Import PNG, JPEG, SVG, PDF and DXF through one file picker.
- Use the compact toolbar, bottom sheet tabs and responsive side panels. Desktop layouts were checked from 800 to 1920 pixels wide.
- Review the selected table, toolpaths, estimated time, speed, power and passes before starting.
- Hanboost preparation now handles the fixed origin after successful homing. If homing is needed, the app asks before moving the axes.
- Select streaming or experimental Wi-Fi TF upload from the split button. Choosing upload writes the file to the card. Starting it requires separate confirmation.
- Improved contrast, clearer dialogs and consistent toolbar icons.

**Hardware validation:** This release was tested with software fixtures. Physical positioning and engraving remain unverified. Supervise the machine and keep the monitoring connection during testing.

## See Laser Studio in action

These screenshots show the 0.105.0 editor with sample projects. Click any image for a closer look. Switch modes at any time. Your artwork and settings stay in the project.

### ❤️ Simple · Start with one design

Import an image, add text or draw a shape. Pick a material on the right. Open **More settings** when you need a finer adjustment.

![Simple mode with a fox portrait on a single 55 mm table and the material picker](screenshots/grayscale-design.png)

### 🟡 Normal · Make a whole set

Here, six tags share a frame and each has its own lettering. Copy a layout to another table, change the text and keep everything in one project. Smart guides help align edges, centers and diagonals.

![Normal mode showing six individually lettered tags in a two-row layout](screenshots/multi-table-design.png)

### 🟧 Advanced · Inspect the paths

Use layers to organize operations. Set power, speed and passes, then generate the paths to inspect the geometry and travel moves before sending a job.

![Advanced mode with layers, operation settings and generated paths](screenshots/path-preview.png)

## How a small table handles a larger project

Add tables in any direction. Each table holds a separate motif. Leave space between designs so a small positioning difference won't interrupt a continuous line.

| Arrange the tables | Rehearse the sequence |
|---|---|
| [![Table layout](screenshots/table-arrangement.png)](screenshots/table-arrangement.png) | [![Offline table simulation](screenshots/table-simulation.png)](screenshots/table-simulation.png) |
| Copy a design or change the arrangement. | Walk through the order offline. During a real series, confirm each repositioning or cancel the remaining tables. |

## Prepare a photo or turn it into curves

Compare the source with the processed image. Adjust the crop, brightness and contrast, then choose grayscale power modulation, a threshold or dithering. The preview helps you judge the artwork. The finished engraving also depends on the material and machine.

![Fox portrait shown side by side in the image editor](screenshots/grayscale-image-tools.png)

Optional **VTracer** converts raster artwork into smooth vector curves locally. Review the result before applying it. You can also trace images generated with your own Cloudflare Workers AI account.

![VTracer preview with the detected curves highlighted in cyan](screenshots/smooth-curves.png)

## Review before starting

Choose streaming or experimental Wi-Fi transfer from the split button. The review shows the current table, estimated time, paths, maximum power, speed and passes. In TF mode the file is already on the card when you confirm whether to start.

![Final job review for a sample lettering project using a simulated controller](screenshots/job-review.png)

*Captured with a simulated controller. No physical engraving was performed.*

## Working on a smaller screen?

The toolbar switches to compact controls, side panels collapse and sheet tabs stay below the canvas. Double-click a sheet to rename it or open its menu to duplicate it.

![Compact workspace with the three mode icons and bottom sheet tabs](screenshots/compact.png)


## Standalone and FreedomSlicer

Laser Studio has a standalone Electron desktop application and a full FreedomSlicer workspace module sharing the same engine. The module replaces the modeling workspace while active and keeps the editor's own side panels and tools.

Device profiles include Hanboost T1 and T1 Pro 55 x 55 mm. Snapmaker Artisan Premium 40W has an experimental 400 x 400 mm/SACP implementation. Artisan hardware compatibility is not yet confirmed; it still needs qualification on an actual machine. Its 40W workflow uses manual start on the machine screen.

Verify the origin, focus, controller configuration and material settings on your own equipment. Startup does not automatically connect or begin a job.

### Laser Studio 0.107.0 for FreedomSlicer

Once approved in the Store, install [desktop services 0.107.0](https://github.com/AlphaStudioDE/LaserStudio/releases/tag/laser-native-v0.107.0) from the official Store, restart FreedomSlicer, then install the [workspace 0.107.0](https://github.com/AlphaStudioDE/LaserStudio/releases/tag/laser-module-v0.107.0). Native packages cover Windows x64, Linux x64 and experimental macOS builds for Apple Silicon and Intel. The Windows companion passed isolated installation tests. Linux and Mac integration still needs confirmation for this version. Use a FreedomSlicer build with platform selection. Publication on GitHub is not Store approval. Both releases include Store submission metadata.

## Support development

Laser Studio is free to download and use. The application includes an optional project-support window for voluntary contributions.

Built by Damian Borkowski. Original application code and branding are proprietary; third-party components retain their licenses. See [license](LICENSE.txt).
