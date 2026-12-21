import QtQuick
import QtQuick.Shapes

Shape {
    id: shape
    preferredRendererType: Shape.CurveRenderer
    property bool reversed: false

    property real rhomWidth: 60
    property real rhomHeight: 34
    property real angle: 80
    property real x1: 0
    property real y1: 35
    property real x2: x1 + (rhomHeight*Math.cos((angle * (-1)) * (Math.PI / 180)))
    property real y2: y1 + (rhomHeight*Math.sin((angle * (-1)) * (Math.PI / 180)))

    property alias fillGradient: path.fillGradient
    property alias strokeWidth: path.strokeWidth

    ShapePath {
        id: path
        strokeWidth: 0
        fillGradient: LinearGradient {
            x1:0; y1:0;
            x2:0; y2:30;
            GradientStop { position: 0; color: "orange" }
            GradientStop { position: 1; color: "red" }
        }
    
        startX: shape.x1
        startY: shape.y1
        PathLine { 
            x: reversed === true ? shape.x2 : shape.x1
            y: reversed === true ? shape.y2 : shape.y2 
        }

        PathLine { x: shape.x2 + rhomWidth; y: shape.y2 }

        PathLine {
            x: reversed === true ? shape.x2 + rhomWidth : shape.x1 + rhomWidth
            y: shape.y1
        }

        PathLine { x: shape.x1; y: shape.y1 }

        
    }
}