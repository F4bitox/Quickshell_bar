import QtQuick
import Quickshell.Networking

Item {
    id: root
    implicitWidth: row.implicitWidth
    implicitHeight: row.implicitHeight
    property alias icon: wifiIcon.font
    property alias iconColor: wifiIcon.color

    // Busca el primer dispositivo de tipo wi-Fi
    readonly property var wifiDevice: {
        if (!Networking.devices) return null
        const devices = Networking.devices.values
        return devices.find(d => d.type === DeviceType.Wifi) ?? null
    }

    // Busca si hay conexion con alguna de las redes en el dispositivo wi-fi
    readonly property var connectedNetwork: {
        if (!wifiDevice || !wifiDevice.networks) return null
        const networks = wifiDevice.networks.values
        return networks.find(n => n.connected) ?? null
    }

    readonly property bool connected: connectedNetwork !== null

    Row {
        id: row
        spacing: 2

        Text {
            id: wifiIcon
            text: root.connected ? "" : "󰤭"
        }
    }
}