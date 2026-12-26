import QtQuick
import Quickshell.Services.Pipewire

Item {
    id: root

    readonly property PwNode sink: Pipewire.defaultAudioSink
    readonly property PwNodeAudio audio: sink ? sink.audio : null
    readonly property bool muted: audio ? audio.muted : false
    readonly property real volume: audio ? audio.volume : 0

    required property color textColor

    PwObjectTracker {
        objects: [root.sink]
    }
    
    Text {
        id: textIcon
        text: { if (root.audio) {
                if (root.muted) {
                    ""
                } else {
                    switch (!root.muted){
                        case root.volume === 0:
                            ""
                            break
                        case root.volume < 0.5:
                            ""
                            break
                        case root.volume >= 0.5:
                            ""
                            break
                    }
                }
            }
            else {
                "--"
            }
        }
        color: textColor
    }
}