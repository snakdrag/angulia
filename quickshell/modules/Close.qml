import QtQuick
import Quickshell
import "../components"
import "../states" as States

MouseArea {
    id: _

    property bool show: (false)
    readonly property Region region: (_region)

    z: -1
    implicitWidth: this.show ? parent.width: 0
    implicitHeight: this.show ? parent.height: 0

    acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
    cursorShape: Qt.ArrowCursor

    onClicked: {
        States.Popup.close()
        States.Launcher.close()
        States.NotificationHistory.close()
    }

    Region { id: _region; item: _ }
}
