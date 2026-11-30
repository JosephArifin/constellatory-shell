import QtQuick
import qs.modules.bar
import qs.modules.common
import qs.modules.common.widgets

Item {
    id: root

    // Expose column bounds so BarContent can size topSection and center the strip.
    implicitWidth: workspacesColumn.implicitWidth
    implicitHeight: workspacesColumn.implicitHeight

    WorkspacesModel {
        id: wsModel
    }

    Column {
        id: workspacesColumn

        anchors.centerIn: parent
        spacing: 6

        Repeater {
            model: Config.options.bar.workspaces.shown

            Pill {
                required property int index
                // Convert 0-based slot index to 1-based workspace ID within the active page.
                readonly property int wsId: (wsModel.group * wsModel.shownCount) + index + 1
                readonly property var wsObj: wsModel.workspaceById(wsId)
                readonly property bool active: wsId === wsModel.activeWorkspace
                // Check toplevel count rather than wsObj existence because the active
                // workspace still exists in Hyprland even when it contains zero windows.
                readonly property bool occupied: (wsObj && wsObj.toplevels && wsObj.toplevels.values) ? wsObj.toplevels.values.length > 0 : false

                // Center narrower dots horizontally under the wider active pill.
                anchors.horizontalCenter: parent.horizontalCenter
                width: active ? 10 : 8
                height: active ? 22 : (occupied ? 10 : 8)
                color: {
                    if (active)
                        return Appearance.colors.colPrimary;

                    if (occupied)
                        return Appearance.colors.colSecondary;

                    return Appearance.colors.colOutlineVariant;
                }
            }
        }
    }
}
