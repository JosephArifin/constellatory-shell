import QtQuick
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.modules.common as C

// Separates Workspaces logic and state tracking from actual rendering
Item {
    id: root

    readonly property Toplevel activeWindow: ToplevelManager.activeToplevel
    // Track focusedMonitor instead of a per-screen monitor so every bar instance
    // reflects whichever workspace the user is actively focused on globally.
    readonly property int activeWorkspace: Hyprland.focusedMonitor?.activeWorkspace?.id ?? 1
    // Hyprland reports a workspace as active even when empty; sentinel -9999 lets
    // consumers distinguish an empty active workspace from one with an activated window.
    readonly property bool currentWorkspaceNotFake: activeWindow?.activated ?? false
    readonly property int fakeWorkspace: currentWorkspaceNotFake ? -9999 : activeWorkspace
    readonly property int shownCount: C.Config.options.bar.workspaces.shown
    // Paginate 1-indexed workspace IDs into fixed-size pages (e.g., 1-5, 6-10) so
    // switching to higher workspaces slides the indicator window rather than overflowing the bar.
    readonly property int group: Math.floor((activeWorkspace - 1) / shownCount)
    // Null-guard without optional chaining here so qmllint/qmlformat can still check this binding.
    readonly property var workspaces: (Hyprland.workspaces && Hyprland.workspaces.values) ? Hyprland.workspaces.values : []

    // Hyprland omits empty inactive workspaces from Hyprland.workspaces, so callers
    // must handle a null return as "empty/uncreated workspace".
    function workspaceById(id) {
        for (let i = 0; i < workspaces.length; i++) {
            if (workspaces[i].id === id)
                return workspaces[i];
        }
        return null;
    }
}
