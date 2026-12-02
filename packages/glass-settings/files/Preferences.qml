import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import GlassUI

FloatingWindow {
    id: preferences
    title: "Wojticore Settings"
    screen: Theme.targetScreen || Quickshell.screens[0]
    visible: false
    implicitWidth: 520
    implicitHeight: 430
    color: "transparent"

    IpcHandler {
        target: "glass-settings"
        function toggle(): void { preferences.visible = !preferences.visible }
    }

    GlobalShortcut {
        name: "glass-settings-toggle"
        description: "Open desktop settings"
        onPressed: preferences.visible = !preferences.visible
    }

    Rectangle {
        anchors.fill: parent
        anchors.margins: 5
        radius: 20
        color: Theme.surface
        border.color: Theme.border
        border.width: 1

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 24
            spacing: 18

            RowLayout {
                Layout.fillWidth: true
                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 2
                    Text { text: "Personalizacja"; color: Theme.text; font.pixelSize: 23; font.weight: Font.DemiBold }
                    Text { text: "Dostosuj ekran i wygląd pulpitu"; color: Theme.muted; font.pixelSize: 12 }
                }
                Button {
                    text: "×"
                    onClicked: preferences.visible = false
                    background: Rectangle { radius: 10; color: parent.hovered ? Theme.hoverSurface : "transparent" }
                }
            }

            Rectangle { Layout.fillWidth: true; height: 1; color: Theme.border }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 8
                Text { text: "Główny ekran"; color: Theme.text; font.pixelSize: 14; font.weight: Font.DemiBold }
                Text { text: "Pasek i dock będą wyświetlane na wybranym monitorze."; color: Theme.muted; font.pixelSize: 11 }
                ComboBox {
                    id: monitorPicker
                    Layout.fillWidth: true
                    model: ["Automatic"].concat(Quickshell.screens.map(screen => screen.name))
                    currentIndex: Math.max(0, monitorPicker.model.indexOf(Theme.targetScreenName))
                    onActivated: Theme.targetScreenName = currentText
                    contentItem: Text { leftPadding: 12; text: monitorPicker.displayText; color: Theme.text; verticalAlignment: Text.AlignVCenter; elide: Text.ElideRight }
                    background: Rectangle { radius: 10; color: Theme.controlSurface; border.color: Theme.border }
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 8
                Text { text: "Motyw"; color: Theme.text; font.pixelSize: 14; font.weight: Font.DemiBold }
                RowLayout {
                    Layout.fillWidth: true
                    spacing: 8
                    Repeater {
                        model: ["Glass", "Violet", "Light"]
                        delegate: Button {
                            required property string modelData
                            Layout.fillWidth: true
                            text: modelData === "Glass" ? "Glass" : (modelData === "Violet" ? "Fioletowy" : "Jasny")
                            onClicked: Theme.appearance = modelData
                            contentItem: Text { text: parent.text; color: Theme.text; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
                            background: Rectangle {
                                radius: 10
                                color: Theme.appearance === modelData ? Theme.accent : Theme.controlSurface
                                border.color: Theme.border
                            }
                        }
                    }
                }
            }

            Item { Layout.fillHeight: true }
            Text { text: "Super + I otwiera ustawienia"; color: Theme.muted; font.pixelSize: 11 }
        }
    }
}
