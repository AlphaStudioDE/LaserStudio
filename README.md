<p align="center"><img src="branding/laser-studio-icon.png" width="112" alt="Laser Studio icon"></p>
<h1 align="center">Laser Studio</h1>
<p align="center"><strong>Design a single piece. Prepare a whole series.</strong></p>
<p align="center">Laser engraving design, image preparation and guided multi-table work in one desktop workspace.</p>
<p align="center"><a href="https://github.com/AlphaStudioDE/LaserStudio/releases/latest"><strong>Windows and Linux downloads</strong></a></p>

![Laser Studio multi-table design workspace](screenshots/multi-table-design.png)

Laser Studio started with a practical idea: a small engraving area should still let you prepare a larger project. Begin with one table, add the next one in the direction you need, and give each table its own lettering, artwork or personalized item.

The application guides the sequence. Between tables, confirm where the machine or workpiece has been repositioned before continuing. You can cancel the remaining work at any step. Each area holds separate motifs; manually repositioned borders are not intended for seamless image stitching.

## Download

[macOS experimental release and installation notes](https://github.com/AlphaStudioDE/LaserStudio/releases/tag/mac-preview-v0.105.0) · Apple Silicon and Intel. These standalone builds are ad-hoc signed and have no Apple notarization. macOS may block them. Offline editor checks passed on both architectures. Physical device support remains unverified.

| Platform | Package |
|---|---|
| Windows x64 | [Setup.exe](https://github.com/AlphaStudioDE/LaserStudio/releases/download/v0.105.0/Laser-Studio-0.105.0-x64-Setup.exe) |
| Linux x86-64 | [AppImage](https://github.com/AlphaStudioDE/LaserStudio/releases/download/v0.105.0/Laser-Studio-0.105.0-x86_64.AppImage) |
| Debian / Ubuntu x64 | [DEB](https://github.com/AlphaStudioDE/LaserStudio/releases/download/v0.105.0/Laser-Studio-0.105.0-amd64.deb) |
| macOS Apple Silicon (experimental) | [DMG](https://github.com/AlphaStudioDE/LaserStudio/releases/download/mac-preview-v0.105.0/Laser-Studio-0.105.0-mac-arm64.dmg) |
| macOS Intel (experimental) | [DMG](https://github.com/AlphaStudioDE/LaserStudio/releases/download/mac-preview-v0.105.0/Laser-Studio-0.105.0-mac-x64.dmg) |

[All releases and checksums](https://github.com/AlphaStudioDE/LaserStudio/releases). This repository hosts downloads and product information. The development repository is private.

## Laser Studio 0.105.0

- Switch between Simple, Normal and Advanced. Reveal extra settings locally without changing the project.
- Import PNG, JPEG, SVG, PDF and DXF through one file picker.
- Use the compact toolbar, bottom sheet tabs and responsive side panels. Desktop layouts were checked from 800 to 1920 pixels wide.
- Review the selected table, toolpaths, estimated time, speed, power and passes before starting.
- Hanboost preparation now handles the fixed origin after successful homing. If homing is needed, the app asks before moving the axes.
- Select streaming or experimental Wi-Fi TF upload from the split button. Choosing upload writes the file to the card. Starting it requires separate confirmation.
- Improved contrast, clearer dialogs and consistent toolbar icons.

**Hardware validation:** This release was tested with software fixtures. Physical positioning and engraving remain unverified. Supervise the machine and keep the monitoring connection during testing.

## From one table to a production layout

- Start with one table and add more to the left, right, above or below.
- Copy a table for batch work or use different designs across the layout.
- Prepare personalized text and CSV-driven series.
- Review the order in the table simulation before working with the machine.
- Keep separate project sheets, save `.lsr` files and recover interrupted preparation.

![Table arrangement and work sequence](screenshots/table-arrangement.png)

## An editor built around the engraving

Live text previews, custom TTF/OTF fonts, multi-selection, grouping, rotation and alignment sit alongside smart guides for edges, centers and 45-degree directions. Add artwork, arrange whole motifs and preview the paths without leaving the workspace.

![Path preparation and simulation](screenshots/path-preview.png)

## Give images the preparation they need

Crop and tune raster artwork, work with grayscale power modulation or dithering, and review the result before applying changes. Local VTracer smooth-curve tracing is optional and has a preview before you commit. Vector imports, shape tools and text remain editable.

Optional Cloudflare Workers AI generation uses your own account. Local image editing and tracing do not require a cloud account.

![Local grayscale preparation](screenshots/grayscale-image-tools.png)

The artwork above is a software preview. It is not a photograph or a guarantee of the result on a material.

## Standalone and FreedomSlicer

Laser Studio has a standalone Electron desktop application and a full FreedomSlicer workspace module sharing the same engine. The module replaces the modeling workspace while active and keeps the editor's own side panels and tools.

Device profiles include Hanboost T1 and T1 Pro 55 x 55 mm. Snapmaker Artisan Premium 40W has an experimental 400 x 400 mm/SACP implementation. Artisan hardware compatibility is not yet confirmed; it still needs qualification on an actual machine. Its 40W workflow uses manual start on the machine screen.

Verify the origin, focus, controller configuration and material settings on your own equipment. Startup does not automatically connect or begin a job.

### FreedomSlicer 0.105.0 packages

Install [desktop services 0.105.0](https://github.com/AlphaStudioDE/LaserStudio/releases/tag/laser-native-v0.105.0) from the official Store, restart FreedomSlicer, then install the [workspace 0.105.0](https://github.com/AlphaStudioDE/LaserStudio/releases/tag/laser-module-v0.105.0). The native Store package currently targets Windows x64. Publication on GitHub is not Store approval. The workspace release also contains copy-ready Store submission fields.

## Support development

Laser Studio is free to download and use. The application includes an optional project-support window for voluntary contributions.

Built by Damian Borkowski. Original application code and branding are proprietary; third-party components retain their licenses. See [license](LICENSE.txt).
