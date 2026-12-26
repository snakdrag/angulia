pragma ComponentBehavior: Bound
import QtQuick
import Quickshell

ListView {
    id: _

    property real customX: (0)
    property real customY: (0)
    property var values: []

    x: CustomPosition.countX(this.customX, this.width, parent?.width ?? 0, this.anchors)
    y: CustomPosition.countY(this.customY, this.height, parent?.height ?? 0, this.anchors)

    highlightFollowsCurrentItem: false
    highlightRangeMode: ListView.ApplyRange

    preferredHighlightBegin: 0
    preferredHighlightEnd: (
        this.orientation === ListView.Horizontal ? this.width:
        this.orientation === ListView.Vertical ? this.height:
        Math.max(this.width, this.height)
    )

    model: ScriptModel { values: _.values; }
}