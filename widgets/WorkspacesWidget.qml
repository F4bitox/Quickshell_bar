import Quickshell
import Quickshell.Hyprland
import QtQuick

import qs.components.containers

RhomboidCenter {
    required property int index
    readonly property int wsId: index + 1
    readonly property bool isCurrent: Hyprland.focusedWorkspace && Hyprland.focusedWorkspace.id === wsId

    property alias textFont: numberText.font
    property alias textColor: numberText.color

    Text {
        id: numberText
        anchors.centerIn: parent
        text: wsId.toString()
    }

    MouseArea {
        anchors.fill: parent
        onClicked: Hyprland.dispatch(
            Hyprland.usingLua
                ? `hl.dsp.focus({ workspace = ${wsId} })`
                : `workspace ${wsId}`
        )
    }
}