import Quickshell
import Quickshell.Services.UPower
import Quickshell.Io
import QtQuick
import QtQuick.Shapes


import qs.widgets
import qs.components.containers
import qs.services
import qs.components.menus

PanelWindow {
    id: root
    required property var modelData
    screen: modelData
    
    color: "transparent"
    implicitHeight: 37
    anchors { top: true; left: true; right: true }

    Time { id: timeSource; format: "+%I:%M %p" }
    Time { id: daySource; format: "+%F" }

    property bool volumeSliderHovered: false

    Row {
        anchors.left: parent.left
        spacing: -8

        RhomboidSide {
            rhomWidth: 35
            rhomHeight: 38
            y1: 37

            fillGradient: LinearGradient {
                x1: 0; y1: 0
                x2: 0; y2: 30
                GradientStop { position: 0; color: "#ffd5b2" }
                GradientStop { position: 1; color: "#ff9c59" }
            }

            RhomboidSide {
                rhomWidth: 31
                x1: 2

                Text {
                    anchors.centerIn: parent
                    text: ""
                    font { bold: true; pixelSize: 15 }
                    color: "#ffd5b2"
                }
            }
        }

        RhomboidCenter {
            rhomWidth: 340
            rhomHeight: 38
            y1: 37

            fillGradient: LinearGradient {
                x1: 0; y1: 0
                x2: 0; y2: 30
                GradientStop { position: 0; color: "#ffd5b2" }
                GradientStop { position: 1; color: "#ff9c59" }
            }

            Row {
                x: 2
                spacing: -3

                Repeater {
                    model: 10
                    delegate: WorkspacesWidget {
                        rhomWidth: 31
                        textFont { bold: isCurrent ? true : false }
                        textColor: isCurrent ? "#ffd5b2" : "#ff9c59"
                    }
                }
            }
        }
    }

    Row {
        anchors.centerIn: parent
        spacing: -8

        RhomboidCenter {
            y1: 37
            rhomWidth: 31
            rhomHeight: 38

            fillGradient: LinearGradient {
                x1: 0; y1: 0
                x2: 0; y2: 30
                GradientStop { position: 0; color: "#ffd5b2" }
                GradientStop { position: 1; color: "#ff9c59" }
            }

            RhomboidCenter {
                x1: 2

                MouseArea {
                    id: volumeArea
                    hoverEnabled: true
                    anchors.fill: parent
                }

                LazyLoader{
                    id: volumeSliderLoader
                    active: volumeArea.containsMouse || volumeSliderHovered

                    VolumeSlider {
                        id: volumeSlider
                        anchors { top: true; left: true }
                        margins { top: -37; left: (862 - width / 2) }
                        volumeQuantity: {
                            if (volume.audio) {
                                volume.audio.volume
                            } else {
                                0
                            }
                        }

                        onMuted: {
                            if (volume.audio) {
                                volume.audio.muted = !volume.audio.muted
                            }
                            else "--"
                        }
                        onWheel: (wheel) => {
                            const delta = wheel.angleDelta.y > 0 ? 0.05 : -0.05
                            volume.audio.volume = Math.max(0, Math.min(1.0, volume.audio.volume + delta))
                        }
                        onSliderClicked: (slider) => {
                            volume.audio.volume = Math.max(0, Math.min(1.0, slider))
                        }

                        onContainsMouseChanged: root.volumeSliderHovered = containsMouse
                    }
                }

                VolumeWidget {
                    id: volume
                    textColor: "#ffd5b2"
                    x: (parent.width / 6)
                    y: (parent.height / 4)
                }
            }
        }

        RhomboidCenter {
            y1: 37
            rhomWidth: 35
            rhomHeight: 38

            fillGradient: LinearGradient {
                x1: 0; y1: 0
                x2: 0; y2: 30
                GradientStop { position: 0; color: "#ffd5b2" }
                GradientStop { position: 1; color: "#ff9c59" }
            }

            RhomboidCenter {
                x1: 2
                rhomWidth: 31

                WifiWidget {
                    id: wifi
                    x: connected ? 13 : 12
                    y: connected ? (parent.height / 4) : 5.5
                    icon { pixelSize: connected ? 14 : 18 }
                    iconColor: "#ffd5b2"
                }

                LazyLoader {
                    active: wifiArea.containsMouse

                    InfoPanel {
                        anchors { top:true; left: true }
                        margins { top: 10; left: (892 - this.implicitWidth / 2) }

                        text: wifi.connectedNetwork ? `${wifi.connectedNetwork.name} ` : "Sin conexión 󰤭"
                        textColor: "white"
                    }
                }

                MouseArea {
                    id: wifiArea
                    anchors.fill: parent
                    hoverEnabled: true
                }
            }
        }

        RhomboidCenter {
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

                LazyLoader {
                    active: clockArea.containsMouse

                    InfoPanel {
                        anchors { top:true; left: true }
                        margins { top: 10; left: (938 - this.implicitWidth / 2) }

                        text: daySource.time
                        textColor: "white"
                    }
                }

                MouseArea {
                    id: clockArea
                    anchors.fill: parent
                    hoverEnabled: true
                }
            }
        }

        RhomboidCenter {
            y1: 37
            rhomWidth: 64
            rhomHeight: 38
            
            fillGradient: LinearGradient {
                x1: 0; y1: 0
                x2: 0; y2: 30
                GradientStop { position: 0; color: (battery.percentage <= 15 && !battery.charging) ? "black" :"#ffd5b2" }
                GradientStop { position: 1; color: (battery.percentage <= 15 && !battery.charging) ? "black" :"#ff9c59" }
            }

            RhomboidCenter {
                anchors.horizontalCenter: parent.horizontalCenter

                fillGradient: LinearGradient {
                    x1: 0; y1: 0
                    x2: 0; y2: 30

                    GradientStop { position: 0; color: (battery.percentage <= 15 && !battery.charging) ? "#00cec8" :"orange" }
                    GradientStop { position: 1; color: (battery.percentage <= 15 && !battery.charging) ? "#00cec8" :"red" }
                }

                BatteryWidget { 
                    id: battery
                    anchors.centerIn: parent
                    fontBatteryColor: (battery.percentage <= 15 && !battery.charging) ? "black" :"#ffd5b2"
                    iconBatteryColor: (battery.percentage <= 15 && !battery.charging) ? "black" :"#ffd5b2"
                    iconChargingColor: "yellow"
                    fontBattery { bold: true; }
                    iconBattery { pixelSize: 15 }
                }

                LazyLoader {
                    active: batteryArea.containsMouse

                    InfoPanel {
                        anchors { top: true; left: true }
                        margins { top: 10; left: (1002 - this.implicitWidth / 2) }

                        text: { if (!battery.charging) {
                            return battery.timeToEmpty != 0 ? `Empty in ${Math.floor((battery.timeToEmpty / 3600) % 3600)}h ${Math.floor((battery.timeToEmpty / 60) % 60)}m` : "          Unplugged\nWaiting for update..."
                        } else if (battery.charging) {
                            return battery.timeToFull != 0 ? `Full in ${Math.floor(battery.timeToFull / 3600)}h ${Math.floor((battery.timeToFull / 60) % 60)}m` : "            Plugged\nWaiting for update..."
                        } else {
                            return "--"
                        } }
                        textColor: "white"
                    }
                }

                MouseArea {
                    id: batteryArea
                    hoverEnabled: true
                    anchors.fill: parent
                }
            }
        }
        
        RhomboidCenter {
            y1: 37
            rhomWidth: 35
            rhomHeight: 38

            fillGradient: LinearGradient {
                x1: 0; y1: 0
                x2: 0; y2: 30
                GradientStop { position: 0; color: "#ffd5b2" }
                GradientStop { position: 1; color: "#ff9c59" }
            }
            
            RhomboidCenter {
                x1: 2
                rhomWidth: 31

                PowerProfileWidget {
                    id: powerProfile
                    x: {
                        switch (PowerProfiles.profile) {
                            case PowerProfile.Balanced:
                                12
                                break
                            case PowerProfile.Performance:
                                15
                                break
                            case PowerProfile.PowerSaver:
                                13
                                break
                        }
                    }
                    y: (parent.height / 4)
                    iconProfile { pixelSize: 15 }
                    iconColor: "#ffd5b2"
                }

                LazyLoader {
                    active: powerProfileArea.containsMouse

                    InfoPanel {
                        anchors { top: true; left: true }
                        margins { top: 10; left: (1050 - this.implicitWidth / 2) }

                        text: {
                            switch (PowerProfiles.profile) {
                                case PowerProfile.Balanced:
                                    return "profile: Balanced"
                                case PowerProfile.Performance:
                                    return "profile: Performance"
                                case PowerProfile.PowerSaver:
                                    return "profile: PowerSaver"
                                default: "--"
                            }
                        }
                        textColor: "white"
                    }
                }
                
                MouseArea {
                    id: powerProfileArea
                    hoverEnabled: true
                    anchors.fill: parent
                    onClicked: {
                        if (!PowerProfiles.hasPerformanceProfile) {
                            PowerProfiles.profile = (PowerProfiles.profile === PowerProfile.Balanced)
                                ? PowerProfile.PowerSaver
                                : PowerProfile.Balanced
                            return
                        }
                        switch (PowerProfiles.profile) {
                            case PowerProfile.Balanced:
                                PowerProfiles.profile = PowerProfile.Performance
                                break
                            case PowerProfile.Performance:
                                PowerProfiles.profile = PowerProfile.PowerSaver
                                break
                            case PowerProfile.PowerSaver:
                                PowerProfiles.profile = PowerProfile.Balanced
                                break
                        }
                    }
                }
            }
        }
    }
    
    Row {
        anchors.right: parent.right
        spacing: -8

        RhomboidCenter {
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
                x1: 2

                MemoryWidget {
                    id: memory
                    textColor: "#ffd5b2"
                    textFont { bold: true; }
                    iconFont { pixelSize: 15 }
                    iconY: -1
                    x: (parent.width / 4)
                    y: (parent.height / 4)
                }
            }

            LazyLoader {
                active: memoryArea.containsMouse

                InfoPanel {
                    anchors { top: true; left: true }
                    margins { top: 10; left: (1790 - this.implicitWidth / 2) }

                    text: `Mem: ${memory.memUsed}Gi/${memory.memTotal}Gi used`
                    textColor: "white"
                }
            }

            MouseArea {
                id: memoryArea
                hoverEnabled: true
                anchors.fill: parent
            }
        }

        RhomboidCenter {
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
                x1: 2

                TemperatureWidget {
                    x: (parent.width / 4)
                    y: (parent.height / 3.4)
                    textColor: "#ffd5b2"
                    textFont { bold: true }
                    iconFont { pixelSize: 16 }
                    iconY: -3
                }
            }
        }

        RhomboidSide {
            reversed: true
            rhomWidth: 35
            rhomHeight: 38
            y1: 37

            fillGradient: LinearGradient {
                x1: 0; y1: 0
                x2: 0; y2: 30
                GradientStop { position: 0; color: "#ffd5b2" }
                GradientStop { position: 1; color: "#ff9c59" }
            }

            RhomboidSide {
                reversed: true
                rhomWidth: 31
                x1: 2

                Text {
                    text: "⏻"
                    font { bold: true; pixelSize: 17 }
                    color: "#ffd5b2"
                    x: 14.5
                    y: 7
                }

                LazyLoader {
                    active: PowerMenuActive.active

                    PowerMenu {}
                }
            }

            PowerActions { id: action }

            MouseArea {
                id: powerMenuArea
                anchors.fill: parent
                onClicked: PowerMenuActive.active = !PowerMenuActive.active
            }
        }
    }
}