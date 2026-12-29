pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import "../../components"

Panel {

    customX: parent.width / 2
    customY: 0
    implicitWidth: 300
    implicitHeight: 60

    StyledText {

        customX: parent.width / 2
        customY: parent.height / 2

        font.bold: true

        text: Qt.formatDateTime(_clock.date, "hh:mm")

        SystemClock { id: _clock; precision: SystemClock.Minutes }
    }
}
