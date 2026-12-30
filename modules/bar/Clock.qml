pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import "../../components"

Button {
    id: _

    required property Panel bar

    implicitWidth: 300
    implicitHeight: 40

    background.color: "transparent"

    StyledText {

        customX: parent.width / 2
        customY: parent.height / 2

        font.bold: true

        text: Qt.formatDateTime(_clock.date, "hh:mm")

        SystemClock { id: _clock; precision: SystemClock.Minutes }
    }
}
