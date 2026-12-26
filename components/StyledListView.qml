pragma ComponentBehavior: Bound
import QtQuick
import "custom"
import "../settings"

CustomListView {
    id: _

    property int maxShowNum: (0)
    property real iconSize: (0)
    property size card: ({ width: 0, height: 0, })
    property real space: (Settings.space)
    property color highlightColor: (Settings.colors.on_surface)
    property real highlightOpacity: (0.1)

    implicitWidth: (
        this.orientation === ListView.Horizontal ?
        (this.card.width + this.spacing) * Math.min(this.count, this.maxShowNum) - this.spacing: this.card.width
    )
    implicitHeight: (
        this.orientation === ListView.Vertical ?
        (this.card.height + this.spacing) * Math.min(this.count, this.maxShowNum) - this.spacing: this.card.height
    )

    spacing: this.space / 1.5

    onCountChanged: this.currentIndex = 0;

    highlight: StyledRectangle {

        x: _.currentItem?.x ?? 0
        y: _.currentItem?.y ?? 0
        z: (_.currentItem?.z ?? 0) + 1
        implicitWidth: _.currentItem?.width ?? 0
        implicitHeight: _.currentItem?.height ?? 0

        color: _.highlightColor

        opacity: _.highlightOpacity
    }

    displaced: Transition { CustomNumberAnimation { properties:"x, y" } }
}