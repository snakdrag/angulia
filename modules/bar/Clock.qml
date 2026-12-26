pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import "../../components"

Panel {

    customX: parent.width / 2
    implicitWidth: 300
    implicitHeight: 60

    StyledText {

        anchors.centerIn: parent

        font.bold: true

        text: Qt.formatDateTime(_clock.date, "hh:mm")

        SystemClock { id: _clock; precision: SystemClock.Minutes }
    }
}
