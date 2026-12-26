pragma ComponentBehavior: Bound
import QtQuick
import "custom"
import "../settings"

CustomImage {

    property real space: (Settings.space)

    anchors.margins: this.space

    opacity: this.visible ? 1: 0

    Behavior on opacity { CustomNumberAnimation {} }
}