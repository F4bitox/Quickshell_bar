import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import QtQuick
import QtQuick.Shapes

import qs.services
import qs.components.icons

PanelWindow {
    id: root
    implicitWidth: 500
    implicitHeight: 150
    color: "transparent"

    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

    Rectangle {
        anchors.fill: parent
        color: "#bb1a1a2e"
        radius: 20
    }

    Row {
        spacing: 20
        anchors.centerIn: parent

        Item {
            anchors.verticalCenter: parent.verticalCenter
            width: 100
            height: 100

            SuspendIcon {
                y: 50
                preferredRendererType: Shape.CurveRenderer

                innerColor: suspendArea.containsMouse ? "#666600": "#555500"
                strokeColor: "yellow"
            }

            MouseArea {
                id: suspendArea
                anchors.fill: parent
                hoverEnabled: true
                onClicked: action.suspend()
            }
        }

        Item {
            anchors.verticalCenter: parent.verticalCenter
            width: 100
            height: 100

            LogoutIcon {
                y: 50
                preferredRendererType: Shape.CurveRenderer

                innerColor: logOutArea.containsMouse ? "#000066":"#000055"
                strokeColor: "blue"
                shapeColor: "blue"
            }

            MouseArea {
                id: logOutArea
                anchors.fill: parent
                hoverEnabled: true
                onClicked: action.logout()
            }
        }

        Item {
            anchors.verticalCenter: parent.verticalCenter
            width: 100
            height: 100

            RebootIcon {
                y: 50
                preferredRendererType: Shape.CurveRenderer

                innerColor: rebootArea.containsMouse ? "#006600":"#005500"
                strokeColor: "green"
                shapeColor: "green"
            }

            MouseArea {
                id: rebootArea
                anchors.fill: parent
                hoverEnabled: true
                onClicked: action.reboot()
            }
        }

        Item {
            anchors.verticalCenter: parent.verticalCenter
            width: 100
            height: 100

            PoweroffIcon {
                y: 50
                preferredRendererType: Shape.CurveRenderer

                innerColor: poweroffArea.containsMouse ? "#660000":"#550000"
                strokeColor: "red"
                shapeColor: "red"
            }

            MouseArea {
                id: poweroffArea
                anchors.fill: parent
                hoverEnabled: true
                onClicked: action.poweroff()
            }
        }
    }

    Item {
        focus: PowerMenuActive.active
        anchors.fill: parent

        Keys.onPressed: (event) => {
            if (event.key === Qt.Key_Escape) {
                PowerMenuActive.active = false;
                event.accepted = true;
            } else if (event.key === Qt.Key_1) {
                action.suspend();
                PowerMenuActive.active = false;
                event.accepted = true;
            } else if (event.key === Qt.Key_2) {
                action.logout();
                event.accepted = true;
            } else if (event.key === Qt.Key_3) {
                action.reboot();
                event.accepted = true;
            } else if (event.key === Qt.Key_4) {
                action.poweroff();
                event.accepted = true;
            }
        }
    }

}