import QtQuick
import qs.modules.bar
import qs.modules.common
import qs.modules.common.widgets

Item {
    id: root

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
                readonly property int wsId: (wsModel.group * wsModel.shownCount) + index + 1
                readonly property var wsObj: wsModel.workspaceById(wsId)
                readonly property bool active: wsId === wsModel.activeWorkspace
                readonly property bool occupied: (wsObj && wsObj.toplevels && wsObj.toplevels.values) ? wsObj.toplevels.values.length > 0 : false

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
