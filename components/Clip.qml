pragma ComponentBehavior: Bound
import Quickshell.Widgets
import "custom"
import "../settings"

ClippingRectangle {

    x: CustomPosition.countX(0, this.width, parent.width, this.anchors)
    y: CustomPosition.countY(0, this.height, parent.height, this.anchors)
    anchors.margins: Settings.space
    implicitWidth: CustomPosition.countWidth(parent.width, parent.width, this.anchors)
    implicitHeight: CustomPosition.countHeight(parent.height, parent.height, this.anchors)

    color: "transparent"

    radius: Settings.radius
}