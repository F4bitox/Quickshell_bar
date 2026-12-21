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

        startX: 0; startY: 0;
        PathArc { x: 100; y: 0; radiusX: 50; radiusY: 50 }
        PathArc { x: 0; y: 0; radiusX: 50; radiusY: 50 }
    }

    // circle
    ShapePath {
        fillColor: root.shapeColor
        strokeWidth: 0

        startX: 40; startY: -20
        PathArc { x: 60; y: -20; radiusX: 25; radiusY: 25; direction: PathArc.Counterclockwise; useLargeArc: true }
        PathLine { x: 60; y: -18; }
        PathArc { x: 40; y: -18; radiusX: 20.5; radiusY: 20.5; useLargeArc: true}
    }

    // line
    ShapePath {
        fillColor: root.shapeColor
        strokeWidth: 0

        startX: 47; startY: -25
        PathArc { x: 53; y: -25; radiusX: 1; radiusY: 1 }
        PathLine { x: 50; y: 0 }
    }
}