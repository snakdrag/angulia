pragma ComponentBehavior: Bound
import QtQuick
import "../../components"

Panel {

    property string wallpaper: (ShellState.wallpaper)

    anchors.fill: parent

    Button {

        anchors.fill: parent

        cursorShape: Qt.ArrowCursor

        background.radius: 0

        highlight.opacity: 0
    }

    StyledImage {

        anchors.fill: parent
        anchors.margins: 0

        cache: false

        fillMode: Image.PreserveAspectCrop

        source: parent.wallpaper
    }
}