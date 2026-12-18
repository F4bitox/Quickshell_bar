import Quickshell
import QtQuick
import QtQuick.Shapes
import Quickshell.Services.UPower

import qs.widgets
import qs.components.containers
import qs.services

PanelWindow {
    id: root
    required property var modelData
    screen: modelData
    
    color: "transparent"
    implicitHeight: 37
    anchors { top: true; left: true; right: true }

    Time { id: timeSource; format: "+%I:%M %p" }
    Time { id: daySource; format: "+%F" }

    Row {
        anchors.centerIn: parent
        spacing: -8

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
                    y: (parent.height / 4)
                    icon { pixelSize: connected ? 14 : 18 }
                    iconColor: "#ffd5b2"
                }

                InfoPanel {
                    anchors { top:true; left: true }
                    margins { top: 10; left: (880 - this.implicitWidth / 2) }
                    visible: wifiArea.containsMouse

                    text: wifi.connectedNetwork ? `${wifi.connectedNetwork.name} ` : "Sin conexión 󰤭"
                    textColor: "white"
                    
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

                InfoPanel {
                    anchors { top:true; left: true }
                    margins { top: 10; left: (928 - this.implicitWidth / 2) }
                    visible: clockArea.containsMouse

                    text: daySource.time
                    textColor: "white"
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

                InfoPanel {
                    anchors { top: true; left: true }
                    margins { top: 10; left: (990 - this.implicitWidth / 2) }
                    visible: batteryArea.containsMouse

                    text: { if (!battery.charging) {
                        return battery.timeToEmpty != 0 ? `Empty in ${Math.floor(battery.timeToEmpty / 3600)}h ${Math.floor((battery.timeToEmpty / 60) % 60)}m` : "Waiting for update..."
                    } else if (battery.charging) {
                        return battery.timeToFull != 0 ? `Full in ${Math.floor(battery.timeToFull / 3600)}h ${Math.floor((battery.timeToFull / 60) % 60)}m` : "Waiting for update..."
                    } else {
                        return "--"
                    }}
                    textColor: "white"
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

                InfoPanel {
                    anchors { top: true; left: true }
                    margins { top: 10; left: (1038 - this.implicitWidth / 2) }
                    visible: powerProfileArea.containsMouse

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
}