# constellatory-shell

A minimal, floating vertical status bar for Hyprland.

## The Problem

Many Wayland configs have too many features that can make the system feel slow and bloated.

## How It Works

`constellatory-shell` uses Quickshell to render a floating bar on each monitor:

- **Entry Point (`shell.qml`):** Instantiates the `Bar` component inside a `ShellRoot`.
- **Window Management (`modules/bar/Bar.qml`):** Uses `Variants` over `Quickshell.screens` to create one minimal status bar per monitor.
- **Bar Layout (`modules/bar/BarContent.qml`):** Draws and divides the bar into three regions:
  - `topSection` — contains the vertical `Workspaces` strip.
  - `middleSection` — centered at the midpoint so `ClockWidget` stays directly in the center.
  - `bottomSection` — will hold future widgets
- **Workspaces (`modules/bar/Workspaces.qml` & `modules/bar/WorkspacesModel.qml`):** Reads global focus and window state from `Hyprland.focusedMonitor` and `Hyprland.workspaces`, groups workspaces into groups of `Config.options.bar.workspaces.shown` (default `5`), and renders each workspace as a vertical `Pill`.
- **Clock & Time Service (`modules/bar/ClockWidget.qml` & `services/DateTime.qml`):** Wraps Quickshell's `SystemClock` and splits the formatted `h:mm AP` string that the bar can use.
- **Shared Functionality (`modules/common/`):** `Appearance.qml` holds Material 3 color tokens, typography, rounding, and bar dimensions; `Config.qml` holds config options; `Pill.qml` and `StyledText.qml` are reusable UI elements.

## Tech Stack

- **Languages:** QML, JavaScript
- **Libraries & Frameworks:** Qt 6 (`QtQuick`, `QtQuick.Layouts`, `QtQuick.Controls`), Quickshell (`Quickshell`, `Quickshell.Hyprland`, `Quickshell.Wayland`)
- **External Tools:** Hyprland, `quickshell-git`, `qmllint` / `qmlformat
- **Data Storage:** None. Everything lives in memeory.

## Setup

### Prerequisites

- Arch Linux (btw) running a **Hyprland** Wayland session
- `git` and an AUR helper such as `yay` or `paru`

### 1. Install Quickshell

Install `quickshell-git` from the AUR:

```bash
yay -S quickshell-git # or paru
```

### 2. Clone the Repository

```bash
git clone https://github.com/JosephArifin/constellatory-shell.git
cd constellatory-shell
```

### 3. Run the Bar

```bash
quickshell -p ./
```

### Example Running Output & Usage

**Example Input**

```bash
quickshell -p ./
```

![](input1.png)

Switch to another workspace via hyprland.

![](input2.png)
**Expected Output**

- A floating rounded vertical bar gets created on each monitor
- The stacked digital clock (`hh` / `mm` / `am`/`pm`) is directly in the center of the bar and correctly shows the time.
- When switching to another workspace, the pill for the current workspace decreases and the pill for the now currently active workspace increases.

## Roadmap

- [x] Material 3 color, typography, and sizing tokens (`Appearance.qml`)
- [x] Centralized configuration (`Config.qml`)
- [x] Shared widgets (`Pill.qml`, `StyledText.qml`)
- [x] Clock service (`DateTime.qml`)
- [x] Floating left-edge bar window and three-section layout (`Bar.qml`, `BarContent.qml`)
- [x] Stacked vertical clock widget (`ClockWidget.qml`)
- [x] Global Hyprland workspace ui with pill states and grouping (`Workspaces.qml`, `WorkspacesModel.qml`)
- [ ] Arch Linux (btw) logo widget above workspaces
- [ ] System tray widget
- [ ] Network status widget
- [ ] Bluetooth status widget
- [ ] Battery level widget

## Demo

https://youtu.be/ePdfJjjaR5g
