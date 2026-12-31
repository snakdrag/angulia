pragma ComponentBehavior: Bound
import QtQuick
import "../../components"
import "../../services" as Services

Panel {

    property string wallpaper: (Services.Wallpapers.currentWallpaper)

    anchors.fill: parent

    visible: Services.Wallpapers.enableBackground

    Button {

        anchors.fill: parent

        cursorShape: Qt.ArrowCursor

        background.radius: 0

        highlight.opacity: 0
    }

    StyledImage {

        anchors.fill: parent
        anchors.margins: 0
        sourceSize.width: 0
        sourceSize.height: 0

        cache: false

        fillMode: Image.PreserveAspectCrop

        source: parent.wallpaper
    }
}