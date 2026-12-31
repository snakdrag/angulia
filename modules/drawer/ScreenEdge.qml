pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Shapes
import Quickshell
import "../../components"
import "../../settings"

Panel {

    property real minusMargin: (-5)
    property real edge: (Settings.edge)

    customX: parent.width / 2
    customY: parent.height / 2
    anchors.margins: this.minusMargin * 2
    implicitWidth: this.edge - this.minusMargin
    implicitHeight: this.edge - this.minusMargin
}
