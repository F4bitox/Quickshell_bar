import QtQuick
import Quickshell.Io

Item {
    id: root
    required property color textColor
    property alias textFont: temperatureText.font
    property alias iconFont: temperatureIcon.font
    property alias iconY: temperatureIcon.y

    Row {
        spacing: 3

        Text {
            id: temperatureText 
            color: root.textColor
        }

        Text {
            id: temperatureIcon
            text: ""
            color: root.textColor
        }
    }

    Process {
        id: temperatureProc
        command: [ "sh", "-c", "sensors | grep 'Package id 0' | awk '{print $4}' | tr -d '+°C' | sed 's/\.0$//'" ]
        running: true

        stdout: StdioCollector {
            onStreamFinished: temperatureText.text = this.text.trim() + "°C";
        }
    }

    Timer {
        interval: 5000
        running: true
        repeat: true
        onTriggered: temperatureProc.running = true
    }
}
