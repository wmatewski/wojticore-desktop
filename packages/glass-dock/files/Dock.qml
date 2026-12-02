import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets
import Quickshell.Hyprland
import GlassUI

PanelWindow {
    anchors { left: true; bottom: true }
    margins { left: (screen.width - implicitWidth) / 2; bottom: 8 }
    implicitWidth: dockRow.implicitWidth + 24
    implicitHeight: 58
    color: "transparent"
    exclusiveZone: 0

    Rectangle {
        anchors.fill: parent
        radius: 17
        color: Theme.surface
        border.color: Theme.border
        border.width: 1

        RowLayout {
            id: dockRow
            anchors.centerIn: parent
            spacing: 7
            Repeater {
                model: ["Firefox", "kitty", "Files", "Text Editor"]
                delegate: Button {
                    required property string modelData
                    property var entry: DesktopEntries.heuristicLookup(modelData)
                    visible: entry !== null
                    Layout.preferredWidth: visible ? 36 : 0
                    Layout.preferredHeight: visible ? 36 : 0
                    implicitWidth: 36
                    implicitHeight: 36
                    Accessible.name: entry ? entry.name : "Application unavailable"
                    enabled: entry !== null
                    onClicked: if (entry) entry.execute()
                    contentItem: IconImage { source: entry ? entry.icon : "application-x-executable"; implicitWidth: 21; implicitHeight: 21 }
                    background: Rectangle { radius: 11; color: parent.hovered ? Theme.hoverSurface : Theme.controlSurface; border.color: Theme.border; border.width: 1 }
                    ToolTip.visible: hovered && entry
                    ToolTip.text: entry ? entry.name : "Application unavailable"
                }
            }
            Repeater {
                model: Hyprland.toplevels
                delegate: Button {
                    required property var modelData
                    property var windowEntry: modelData
                    visible: windowEntry.title.length > 0
                    Layout.preferredWidth: visible ? 36 : 0
                    Layout.preferredHeight: visible ? 36 : 0
                    onClicked: if (windowEntry.address) Hyprland.dispatch("focuswindow address:" + windowEntry.address)
                    contentItem: Text {
                        text: windowEntry.title.length > 2 ? windowEntry.title.slice(0, 2).toUpperCase() : windowEntry.title
                        color: Theme.text
                        font.pixelSize: 10
                        font.weight: Font.DemiBold
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        elide: Text.ElideRight
                    }
                    background: Rectangle { radius: 11; color: windowEntry.activated ? Theme.accent : (parent.hovered ? Theme.hoverSurface : Theme.controlSurface); border.color: windowEntry.activated ? Theme.accent : Theme.border; border.width: 1 }
                    ToolTip.visible: hovered
                    ToolTip.text: windowEntry.title
                }
            }
            Rectangle { Layout.preferredWidth: 1; Layout.preferredHeight: 25; color: "#4cdae1f4" }
            Button {
                text: "⠿"
                implicitWidth: 36; implicitHeight: 36
                onClicked: Quickshell.execDetached({ command: ["quickshell", "ipc", "call", "glass-launcher", "toggle"] })
                contentItem: Text { text: "⠿"; color: Theme.text; font.pixelSize: 18; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
                background: Rectangle { radius: 11; color: parent.hovered ? Theme.hoverSurface : Theme.controlSurface }
            }
        }
    }
}
