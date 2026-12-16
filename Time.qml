import Quickshell
import Quickshell.Io
import QtQuick

Scope {
    id: root
    property string time
    property string format

    Process {
        id: dateProc
        command: ["date", root.format]
        running: true

        stdout: StdioCollector {
            onStreamFinished: root.time = this.text; 
        }
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: dateProc.running = true
    }
}