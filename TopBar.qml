import Quickshell
import QtQuick
import QtQuick.Shapes

Scope {
    Time { id: timeSource; format: "+%I:%M %p" }
    
    Variants {
        model: Quickshell.screens
        delegate: Component {
            PanelWindow {
                required property var modelData
                screen: modelData

                color: "transparent"
                implicitHeight: 37
                anchors { top: true; left: true; right: true }

                RhomboidCenter {
                    x: (1920/2 - 35) 
                    strokeWidth: 0
                    y1: 37
                    rhomWidth: 64
                    rhomHeight: 38

                    fillGradient: LinearGradient {
                        x1: 0; y1: 0
                        x2: 0; y2: 30
                        GradientStop { position: 0; color: "#ffd5b2" }
                        GradientStop { position: 1; color: "#ff9c59" }
                    }

                    RhomboidCenter {
                        anchors.horizontalCenter: parent.horizontalCenter

                        ClockWidget {
                            color: "#ffd5b2"
                            font { bold: true }
                            anchors.centerIn: parent
                            time: timeSource.time
                        }
                    }
                }
            }
        }
    }
}