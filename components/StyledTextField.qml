pragma ComponentBehavior: Bound
import QtQuick
import "custom"
import "../settings"

CustomTextField {

    leftPadding: Settings.space
    rightPadding: Settings.space

    color: Settings.colors.on_surface

    font: Settings.font

    verticalAlignment: TextInput.AlignVCenter

    background: Rectangle { z: -1; anchors.fill: parent; color: Settings.colors.surface_container; radius: Settings.radius; }

    StyledText {

        anchors.fill: parent

        topPadding: parent.topPadding
        leftPadding: parent.leftPadding
        rightPadding: parent.rightPadding
        bottomPadding: parent.bottomPadding

        color: parent.color
        opacity: parent.text === "" ? 0.5: 0

        font: parent.font
        text: parent.placeholderText

        verticalAlignment: parent.verticalAlignment
        horizontalAlignment: parent.horizontalAlignment
    }
}