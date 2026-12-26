pragma ComponentBehavior: Bound
import QtQuick

MouseArea {

    property real customX: (0)
    property real customY: (0)

    x: CustomPosition.countX(this.customX, this.width, parent?.width ?? 0, this.anchors)
    y: CustomPosition.countY(this.customY, this.height, parent?.height ?? 0, this.anchors)

    acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton

    cursorShape: Qt.PointingHandCursor

    hoverEnabled: true
}