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
        PathArc { x: 100; y: 0; radiusX: 50; radiusY: 50; }
        PathArc { x: 0; y: 0; radiusX: 50; radiusY: 50 }
    }

    // arrow
    ShapePath {
        fillColor: root.shapeColor
        strokeWidth: 0

        startX: 75; startY: 0
        PathArc { x: 50; y: 25; radiusX: 25; radiusY: 25; direction: PathArc.Counterclockwise; useLargeArc: true }
        PathLine { x: 50; y: 30 }
        PathLine { x: 60; y: 22.5 }
        PathLine { x: 50; y: 15 }
        PathLine { x: 50; y: 20 }
        PathArc { x: 50; y: -20; radiusX: 1; radiusY: 1; }
        PathArc { x: 70; y: 0; radiusX: 20; radiusY: 20; useLargeArc: false }
    }
}