import QtQuick
import Quickshell.Services.UPower

Item {
    id: root
    implicitWidth: row.implicitWidth
    implicitHeight: row.implicitHeight

    readonly property UPowerDevice device: UPower.displayDevice
    readonly property bool ready: device.ready
    readonly property int percentage: ready ? Math.round(device.percentage * 100) : 0
    readonly property bool charging: ready && device.state === UPowerDeviceState.Charging
    property alias iconChargingColor: iconCharging.color
    property alias fontBatteryColor: textBattery.color
    property alias fontBattery: textBattery.font
    property alias iconBatteryColor: iconBattery.color
    property alias iconBattery: iconBattery.font

    Row {
        id: row
        spacing: 1

        Text {
            id: iconCharging
            text: root.charging ? "" : ""
            anchors.verticalCenter: parent.verticalCenter
            visible: root.charging
        }

        Text {
            id: textBattery
            text: `${root.ready ? root.percentage : '--'}%`
            anchors.verticalCenter: parent.verticalCenter
        }

        Text {
            id: iconBattery
            anchors.verticalCenter: parent.verticalCenter
            text: {
                if (root.ready){
                    if (root.percentage < 10){
                        ` 󰂎`
                    } else if (root.percentage < 20) {
                        ` 󰁺`
                    } else if (root.percentage < 30) {
                        ` 󰁻`
                    } else if (root.percentage < 40) {
                        ` 󰁼`
                    } else if (root.percentage < 50) {
                        ` 󰁽`
                    } else if (root.percentage < 60) {
                        ` 󰁾`
                    } else if (root.percentage < 70) {
                        ` 󰁿`
                    } else if (root.percentage < 80) {
                        ` 󰂀`
                    } else if (root.percentage < 90) {
                        ` 󰂁`
                    } else if (root.percentage < 100) {
                        ` 󰂂`
                    } else if (root.percentage = 100) {
                        ` 󰁹`
                    }
                } else {
                    "--"
                }
            }
        }
    }
}