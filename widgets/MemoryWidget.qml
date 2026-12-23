import QtQuick
import Quickshell.Io

Item {
    id: root
    property int memUsage: 0
    property real memTotal
    property real memUsed
    
    required property color textColor
    property alias textFont: memoryText.font
    property alias iconFont: memoryIcon.font
    property alias iconY: memoryIcon.y

    Row {
        
        spacing: 5

        Text {
            id: memoryIcon
            text: " "
            color: root.textColor
        }

        Text {
            id: memoryText
            text: root.memUsage + "%"
            color: root.textColor
        }
    }

    Process {
        id: memoryProc
        command: [ "sh", "-c", "free -h | grep Mem" ]
        running: true

        stdout: SplitParser {
            onRead: data => {
                if (!data) return
                var parts = data.trim().split(/\s+/)
                var total = parseFloat(parts[1]) || 1
                var used = parseFloat(parts[2]) || 0
                root.memUsage = Math.round((used / total) * 100)
                root.memTotal = total
                root.memUsed = used
            }
        }
    }

    Timer {
        interval: 5000
        running: true
        repeat: true
        onTriggered: memoryProc.running = true
    }
}