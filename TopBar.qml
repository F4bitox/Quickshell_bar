import Quickshell
import QtQuick
import QtQuick.Shapes
import Quickshell.Services.UPower

import qs.widgets
import qs.components.containers
import qs.services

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
                                anchors.verticalCenter: parent.verticalCenter
                                x: connected ? 13 : 12
                                icon { pixelSize: connected ? 14 : 18 }
                                iconColor: "#ffd5b2"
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
                                x: {
                                    switch (PowerProfiles.profile) {
                                        case PowerProfile.Balanced:
                                            12
                                            break
                                        case PowerProfile.Performance:
                                            15
                                            break
                                        case PowerProfile.PowerSaver:
                                            14
                                            break
                                    }
                                }
                                y: (parent.height / 4)
                                iconProfile { pixelSize: 15 }
                                iconColor: "#ffd5b2"
                            }
                            
                            MouseArea {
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
        }
    }
}