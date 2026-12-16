import QtQuick

Rectangle {
    id: root
    height: 35
    width: 65
    radius: height / 2
    
    gradient: Gradient {
        orientation: Gradient.Vertical
        GradientStop { position: 1.5; color: "red" }
        GradientStop { position: -1; color: "orange" }
    }

    default property alias content: contentItem.data
    Item {
        id: contentItem
        anchors.fill: parent
    }
}
            