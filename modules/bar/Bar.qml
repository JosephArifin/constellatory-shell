import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.modules.bar
import qs.modules.common

// Spawns one floating left-edge bar per monitor via Variants
Variants {
    id: bar

    model: Quickshell.screens

    PanelWindow {
        id: panelWindow

        required property var modelData

        screen: modelData
        // Transparent window surface lets BarContent draw the rounded floating shell
        // without rectangular compositor corners showing behind it.
        color: "transparent"
        implicitWidth: Appearance.sizes.barWidth
        implicitHeight: Appearance.sizes.barHeight

        // Anchor only to the left edge so Wayland centers the fixed-height bar
        // vertically instead of stretching it edge-to-edge.
        anchors {
            left: true
        }

        // Match Hyprland's outer window gap so the bar feels aligned with tiled windows.
        margins {
            left: Appearance.sizes.hyprlandGapsOut
        }

        BarContent {
            anchors.fill: parent
        }
    }
}
