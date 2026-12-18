import QtQuick
import Quickshell.Services.UPower

Item {
    id: root

    readonly property var currentProfile: PowerProfiles.profile
    property alias iconColor: icon.color
    property alias iconProfile: icon.font

    readonly property string profileText: {
        switch (currentProfile) {
            case PowerProfile.Performance: return ""
            case PowerProfile.PowerSaver: return ""
            case PowerProfile.Balanced: return ""
            default: return "--"
        }
    }
    
    Text {
        id: icon
        text: root.profileText
        color: root.iconColor
    }
}