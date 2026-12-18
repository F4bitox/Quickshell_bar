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
    readonly property real timeToEmpty: ready ? device.timeToEmpty : 0
    readonly property real timeToFull: ready ? device.timeToFull : 0
    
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
                switch (root.ready) {
                    case root.percentage < 10: 
                        ` 󰂎`
                        break
                    case root.percentage < 20:
                        ` 󰁺`
                        break
                    case root.percentage < 30:
                        ` 󰁻`
                        break
                    case root.percentage < 40:
                        ` 󰁼`
                        break
                    case root.percentage < 50:
                        ` 󰁽`
                        break
                    case root.percentage < 60:
                        ` 󰁾`
                        break
                    case root.percentage < 70:
                        ` 󰁿`
                        break
                    case root.percentage < 80:
                        ` 󰂀`
                        break
                    case root.percentage < 90:
                        ` 󰂁`
                        break
                    case root.percentage < 100:
                        ` 󰂂`
                        break
                    case root.percentage == 100:
                        ` 󰁹`
                        break
                    default: "--"
                }
            }
        }
    }
}