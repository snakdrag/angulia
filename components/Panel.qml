pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import "custom"
import "../settings"

CustomItem {
    id: _

    property real space: (Settings.space)
    property bool exclusiveZoneIgnore: (true)
    readonly property bool _top: (this.y <= this.anchors.topMargin)
    readonly property bool _left: (this.x <= this.anchors.leftMargin)
    readonly property bool _right: ((this.x + this.width) >= parent.width - this.anchors.rightMargin)
    readonly property bool _bottom: ((this.y + this.height) >= parent.height - this.anchors.bottomMargin)
    readonly property bool isTop: (!this._left && !this._right && this._top)
    readonly property bool isLeft: (!this._top && !this._bottom && this._left)
    readonly property bool isRight: (!this._top && !this._bottom && this._right)
    readonly property bool isBottom: (!this._left && !this._right && this._bottom)
    readonly property Region region: Region {
        x: _.x
        y: _.y
        width: _.width
        height: _.height
        radius: Settings.radius + _.space
    }

    anchors.topMargin: this.exclusiveZoneIgnore ? this.anchors.margins: ExclusiveZones.top
    anchors.leftMargin: this.exclusiveZoneIgnore ? this.anchors.margins: ExclusiveZones.left
    anchors.rightMargin: this.exclusiveZoneIgnore ? this.anchors.margins: ExclusiveZones.right
    anchors.bottomMargin: this.exclusiveZoneIgnore ? this.anchors.margins: ExclusiveZones.bottom
    width: this.visible ? CustomPosition.countWidth(this.implicitWidth, parent?.width ?? 0, this.anchors): 0
    height: this.visible ? CustomPosition.countHeight(this.implicitHeight, parent?.height ?? 0, this.anchors): 0

    onIsTopChanged: ExclusiveZones.set()
    onIsLeftChanged: ExclusiveZones.set()
    onIsRightChanged: ExclusiveZones.set()
    onIsBottomChanged: ExclusiveZones.set()

    Behavior on width { CustomNumberAnimation { onRunningChanged: ExclusiveZones.set(); } }
    Behavior on height { CustomNumberAnimation { onRunningChanged: ExclusiveZones.set(); } }
}