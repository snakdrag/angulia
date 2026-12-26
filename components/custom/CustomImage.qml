pragma ComponentBehavior: Bound
import QtQuick
import Quickshell

Image {

    property real customX: (0)
    property real customY: (0)
    property real implicitSize: (0)
    property string iconSource: ("")

    x: CustomPosition.countX(this.customX, this.width, parent?.width ?? 0, this.anchors)
    y: CustomPosition.countY(this.customY, this.height, parent?.height ?? 0, this.anchors)
    width: implicitSize
    height: implicitSize
    sourceSize.width: this.width
    sourceSize.height: this.height

    asynchronous: true

    fillMode: Image.PreserveAspectFit

    source: Quickshell.iconPath(this.iconSource, true)

    visible: this.status === Image.Ready && this.source != ""
}