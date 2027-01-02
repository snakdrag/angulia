pragma ComponentBehavior: Bound
import QtQuick
import "custom"
import "../settings"

CustomSlider {
    id: _

    property size handleSize: ({ width: Settings.space * 1.5, height: Settings.space, })
    property color handleColor: (Settings.colors.primary)
    property color highlightColor: (Settings.colors.primary)

    background: StyledRectangle {

        x: _.leftPadding
        y: _.topPadding + _.availableHeight / 2 - this.height / 2
        implicitWidth: _.availableWidth
        implicitHeight: Settings.space / 2

        color: Settings.colors.surface_container

        StyledRectangle { width: _.handle.x + _.handle.width / 2; height: parent.height; color: _.highlightColor; }
    }

    handle: StyledRectangle {

        x: _.leftPadding + _.visualPosition * _.availableWidth - this.width / 2
        y: _.topPadding + _.availableHeight / 2 - this.height / 2
        implicitWidth: handleSize.width
        implicitHeight: handleSize.height

        color: _.handleColor
    }
}