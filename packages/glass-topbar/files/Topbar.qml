import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import GlassUI

PanelWindow {
    id: panel
    anchors { top: true; left: true; right: true }
    implicitHeight: 48
    property var currentTime: new Date()
    color: "transparent"
    exclusionMode: ExclusionMode.Auto

    Timer { interval: 1000; running: true; repeat: true; onTriggered: panel.currentTime = new Date() }

    Rectangle {
        anchors.fill: parent
        anchors.margins: 7
        radius: 14
        color: Theme.surface
        border.color: Theme.border
        border.width: 1

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 15
            anchors.rightMargin: 15
            spacing: 14
            Text { text: "◈  Wojticore"; color: Theme.text; font.pixelSize: 13; font.weight: Font.DemiBold }
            Text {
                Layout.fillWidth: true
                text: Hyprland.activeToplevel ? Hyprland.activeToplevel.title : "Pulpit"
                color: Theme.muted
                font.pixelSize: 12
                elide: Text.ElideRight
            }
            Button {
                text: "⠿"
                implicitWidth: 32; implicitHeight: 30
                onClicked: Quickshell.execDetached({ command: ["quickshell", "ipc", "call", "glass-launcher", "toggle"] })
                contentItem: Text { text: "⠿"; color: Theme.text; font.pixelSize: 17; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
                background: Rectangle { radius: 9; color: parent.hovered ? Theme.hoverSurface : "transparent" }
                ToolTip.visible: hovered
                ToolTip.text: "Aplikacje"
            }
            Button {
                text: "⚙"
                implicitWidth: 32; implicitHeight: 30
                onClicked: Quickshell.execDetached({ command: ["quickshell", "ipc", "call", "glass-settings", "toggle"] })
                contentItem: Text { text: "⚙"; color: Theme.text; font.pixelSize: 15; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
                background: Rectangle { radius: 9; color: parent.hovered ? Theme.hoverSurface : "transparent" }
                ToolTip.visible: hovered
                ToolTip.text: "Ustawienia"
            }
            Text {
                text: Qt.formatDateTime(panel.currentTime, "ddd, d MMM  ·  HH:mm")
                color: Theme.text
                font.pixelSize: 12
            }
        }
    }
}
