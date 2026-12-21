import QtQuick
import Quickshell
import Quickshell.Wayland

PanelWindow {
    id: root
    exclusiveZone: 0
    implicitWidth: textPanel.width + 20
    implicitHeight: textPanel.height + 20
    WlrLayershell.layer: WlrLayer.Overlay
    color: "transparent"

    property alias text: textPanel.text
    property alias textColor: textPanel.color
    property alias backgroundColor: rect.color
    property alias borderColor: rect.border

    Rectangle {
        id: rect
        color: "#3a434a"
        radius: 5
        anchors.fill: parent
        opacity: 0.7
        border { color: "white" }

        Text {
            id: textPanel
            anchors.centerIn: parent
            font { pixelSize: 15; bold: true }
        }
    }
}