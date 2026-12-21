import QtQuick
import QtQuick.Shapes

Shape {
    id: root
    required property color innerColor
    property color strokeColor
    property int strokeWidth: 4

    // moon
    ShapePath {
        fillColor: root.innerColor
        strokeColor: root.strokeColor
        strokeWidth: root.strokeWidth

        startX: 50; startY: -50
        PathArc { x: 0; y: 0; radiusX: 1; radiusY: 1}
        PathArc { x: 50; y: 50; radiusX: 50; radiusY: 50; direction: PathArc.Counterclockwise }
        PathArc { x: 100; y: 0; radiusX: 50; radiusY: 50; direction: PathArc.Counterclockwise }
        PathArc { x: 50; y: -50; radiusX: 50; radiusY: 50; direction: PathArc.Counterclockwise }
    }
}