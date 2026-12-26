pragma ComponentBehavior: Bound
import QtQuick
import "custom"
import "../settings"

CustomMouseArea {

    readonly property CustomRectangle background: (_background)
    readonly property CustomRectangle highlight: (_highlight)

    StyledRectangle { id: _background; anchors.fill: parent; color: Settings.colors.surface_container; }
    StyledRectangle {
        id: _highlight

        z: 1
        anchors.fill: parent

        color: Settings.colors.on_surface

        opacity: parent.containsMouse && parent.pressed ? 0.2: parent.containsMouse || parent.pressed ? 0.1: 0
    }
}