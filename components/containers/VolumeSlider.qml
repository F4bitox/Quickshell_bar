import QtQuick
import QtQuick.Shapes
import Quickshell
import Quickshell.Services.Pipewire

PanelWindow {
    id: root
    implicitWidth: rect.implicitWidth
    implicitHeight: rect.implicitHeight
    color: "transparent"

    required property real volumeQuantity
    property alias containsMouse: volumeHoverArea.hovered
    signal muted()
    signal sliderClicked (slider: real)
    signal wheel(wheel: var)
    

    Rectangle {
        id: rect
        implicitWidth: 45
        implicitHeight: 192
        anchors.bottom: parent.bottom
        height: 150
        radius: height / 2
        gradient: LinearGradient {
            x1: 0; y1: 0
            x2: 0; y2: 30
            GradientStop { position: 0; color: "#ffd5b2" }
            GradientStop { position: 0.6; color: "#ff9c59" }
        }

        MouseArea {
            anchors.fill: parent
            onWheel: (wheel) => { root.wheel(wheel) }
            onClicked: (slider) => { 
                const sliderPosition = 1.0 - (slider.y / (height * 0.75))
                root.sliderClicked(sliderPosition)
            }
        }

        Rectangle {
            implicitWidth: parent.width - 6
            implicitHeight: ((parent.height - 6) / 4) + ((parent.height - 6) * Math.min(1.0,root.volumeQuantity) * 0.75)
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 3
            radius: parent.height / 2
            gradient: LinearGradient {
                x1: 0; y1: 0
                x2: 0; y2: 30
                GradientStop { position: 0; color: "orange" }
                GradientStop { position: 0.6; color: "red" }
            }
        }
    }

    Item {
        anchors.horizontalCenter: parent.horizontalCenter
        implicitWidth: root.implicitWidth
        implicitHeight: volumeHoverArea.hovered ? root.implicitHeight : root.implicitHeight - rect.height - 5

        MouseArea {
            anchors.horizontalCenter: parent.horizontalCenter
            width: root.implicitWidth - 10
            height: root.implicitHeight - rect.height - 5
            onClicked: { root.muted() }
            onWheel: wheel => { root.wheel(wheel) }
        }

        HoverHandler {
            id: volumeHoverArea
        }
    }
}