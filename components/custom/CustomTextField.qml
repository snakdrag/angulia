pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Templates

TextField {

    property real customX: (0)
    property real customY: (0)

    x: CustomPosition.countX(this.customX, this.width, parent?.width ?? 0, this.anchors)
    y: CustomPosition.countY(this.customY, this.height, parent?.height ?? 0, this.anchors)

    focus: true

    HoverHandler { cursorShape: Qt.IBeamCursor; }
}