pragma Singleton
import QtQuick
import Quickshell
import QtCore

QtObject {
    property alias appearance: stored.appearance
    property alias targetScreenName: stored.targetScreenName
    readonly property color text: appearance === "Light" ? "#172033" : "#f4f6ff"
    readonly property color muted: appearance === "Light" ? "#536078" : "#aeb8d3"
    readonly property color accent: appearance === "Violet" ? "#c084fc" : (appearance === "Light" ? "#4965d8" : "#8792ff")
    readonly property color surface: appearance === "Light" ? "#eaf0fb" : "#e1101932"
    readonly property color border: appearance === "Light" ? "#7184b7" : "#4d95adf6"
    readonly property color controlSurface: appearance === "Light" ? "#dce4f4" : "#33334568"
    readonly property color hoverSurface: appearance === "Light" ? "#c8d5ef" : "#704d5c8a"
    readonly property color selectionSurface: appearance === "Light" ? "#ccd7f1" : "#554b5c91"
    readonly property int radius: 14

    readonly property var targetScreen: {
        if (!targetScreenName || targetScreenName === "Automatic") return null
        return Quickshell.screens.find(screen => screen.name === targetScreenName) || null
    }

    Settings {
        id: stored
        category: "desktop"
        property string appearance: "Glass"
        property string targetScreenName: "Automatic"
    }
}
