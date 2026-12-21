import QtQuick
import QtQuick.Shapes

Shape {
    id: root
    required property color shapeColor
    required property color innerColor
    property color strokeColor
    property int strokeWidth: 4

    // container circle
    ShapePath {
        fillColor: root.innerColor
        strokeColor: root.strokeColor
        strokeWidth: root.strokeWidth

        startX: 0; startY: 0
        PathArc { x: 100; y: 0; radiusX: 50; radiusY: 50 }
        PathArc { x: 0; y: 0; radiusX: 50; radiusY: 50 }
    }

    // line
    ShapePath {
        fillColor: root.shapeColor
        strokeWidth: 0

        startX: 60; startY: 25
        PathLine { x: 40; y: 25 }
        PathArc { x: 35; y: 20; radiusX: 5; radiusY: 5 }
        PathLine { x: 35; y: -20 }
        PathArc { x: 40; y: -25; radiusX: 5; radiusY: 5 }
        PathLine { x: 60; y: -25 }
        PathArc { x: 60; y: -20; radiusX: 1; radiusY: 1 }
        PathLine { x: 45; y: -20 }
        PathArc { x: 40; y: -15; radiusX: 5; radiusY: 5; direction: PathArc.Counterclockwise }
        PathLine { x: 40; y: 15; }
        PathArc { x: 45; y: 20; radiusX: 5; radiusY: 5; direction: PathArc.Counterclockwise }
        PathLine { x: 60; y: 20 }
        PathArc { x: 60; y: 25; radiusX: 1; radiusY: 1 }
    }

    // arrow
    ShapePath {
        fillColor: root.shapeColor
        strokeWidth: 0

        startX: 45; startY: 3
        PathLine { x: 45; y: -3 }
        PathLine { x: 65; y: -3 }
        PathLine { x: 65; y: -10 }
        PathLine { x: 75; y: 0 }
        PathLine { x: 65; y: 10 }
        PathLine { x: 65; y: 3 }
        PathLine { x:45; y: 3 }
    }
}