# Termux-tools-management-

Futuristic Termux tool, package, dependency, and library manager with an interactive Holo-Shell by **CODEX BD** (`codex-bd`).

## Developer
- **Developer:** Khokon Talukdar
- **Brand:** CODEX BD (`codex-bd`)
- **GitHub:** [codexbd04](https://github.com/codexbd04)

## Features
- `[1]` **GitHub Repository Tools:** View and delete cloned Git tools by serial number.
- `[2]` **Custom Termux Scripts:** View and remove custom scripts by serial number.
- `[3]` **Termux Packages:** List and uninstall manual `pkg` packages by serial.
- `[4]` **System Dependencies:** View and remove auto-installed system dependencies.
- `[5]` **Installed Libraries:** View and uninstall `pip` and `npm` libraries.
- `[6]` **Installer Hub:** Install tools, packages, libraries, and dependencies in bulk or by serial.
- `[7]` **All Delete:** Bulk cleanup and wipe options.
- `[8]` **Holo-Shell:** Interactive live shell with status, sysinfo, and native command execution.

## Quick Install (Termux)
```bash
git clone [https://github.com/codexbd04/Termux-tools-management-.git](https://github.com/codexbd04/Termux-tools-management-.git)
cd Termux-tools-management-
chmod +x Termux-management.sh
cp Termux-management.sh "$PREFIX/bin/codexbd"
chmod +x "$PREFIX/bin/codexbd"
codexbd
