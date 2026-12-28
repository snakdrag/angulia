pragma ComponentBehavior: Bound
import QtQuick
import "../../components"
import "../../settings"
import "../../services" as Services

Panel {

    property string wallpaper: (Services.Wallpapers.currentWallpaper)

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

    // StyledListView {

    //     anchors.fill: parent

    //     model: [
    //         Settings.colors.primary,
    //         Settings.colors.secondary,
    //         Settings.colors.tertiary,
    //         Settings.colors.error,
    //         Settings.colors.background,
    //         Settings.colors.surface,
    //         Settings.colors.outline,
    //     ]

    //     delegate: StyledRectangle {

    //         required property var modelData

    //         implicitWidth: 300
    //         implicitHeight: 80

    //         color: this.modelData
    //     }
    // }
}