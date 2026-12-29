pragma ComponentBehavior: Bound
import QtQuick
import "custom"
import "../settings"

CustomImage {

    anchors.margins: Settings.space

    opacity: this.visible ? 1: 0

    Behavior on opacity { CustomNumberAnimation {} }
}