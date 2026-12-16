import QtQuick
import QtQuick.Shapes

// The plugin's own mark, in one colour, for the bar: a record with three
// level bars cut out of it.
Shape {
  id: root
  property color color: "white"
  implicitWidth: 100
  implicitHeight: 100
  fillMode: Shape.PreserveAspectFit
  preferredRendererType: Shape.CurveRenderer

  ShapePath {
    fillColor: root.color
    strokeWidth: -1
    fillRule: ShapePath.OddEvenFill
    PathSvg { path: "M 50,0 A 50,50 0 1 1 50,100 A 50,50 0 1 1 50,0 Z M 23,40 A 6,6 0 0 1 35,40 V 60 A 6,6 0 0 1 23,60 Z M 44,28 A 6,6 0 0 1 56,28 V 72 A 6,6 0 0 1 44,72 Z M 65,35 A 6,6 0 0 1 77,35 V 65 A 6,6 0 0 1 65,65 Z" }
  }
}
