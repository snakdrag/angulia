pragma ComponentBehavior: Bound
import QtQuick
import "custom"

Button {
    id: _

    readonly property CustomImage image: (_image)
    readonly property DualLineText dualLineText: (_duallinetext)

    Behavior on x { CustomNumberAnimation {} }
    Behavior on y { CustomNumberAnimation {} }
    Behavior on width { CustomNumberAnimation {} }
    Behavior on height { CustomNumberAnimation {} }

    Clip {

        anchors.fill: parent

        StyledImage { id: _image; customY: parent.height / 2; }

        DualLineText {
            id: _duallinetext

            customX: parent.width / 2
            customY: parent.height / 2
            anchors.leftMargin: this.anchors.margins + (_.image.visible ? _.image.width + _.image.anchors.leftMargin: 0)
        }
    }
}