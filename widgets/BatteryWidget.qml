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
    property alias color: textBattery.color
    property alias font: textBattery.font

    Row {
        id: row
        spacing: 1

        Text {
            text: root.charging ? "⚡" : ""
            visible: root.charging
            anchors.verticalCenter: parent.verticalCenter
        }

        Text {
            id: textBattery
            text: root.ready ? `${root.percentage}%` : "--"
            anchors.verticalCenter: parent.verticalCenter
        }
    }
}