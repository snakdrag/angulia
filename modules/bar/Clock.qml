pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import "../../components"

Button {
    id: _

    property Bar bar
    readonly property var content: Calendar {

        customX: _.bar?.x + _.bar?.space + _.x + _.width / 2
        customY: _.bar?.y + _.bar?.space + _.y + _.height / 2
    }

    implicitWidth: 300
    implicitHeight: 40

    background.color: "transparent"

    onClicked: ShellState.callPopup(this.content)

    StyledText {

        customX: parent.width / 2
        customY: parent.height / 2

        font.bold: true

        text: Qt.formatDateTime(_clock.date, "hh:mm")

        SystemClock { id: _clock; precision: SystemClock.Minutes }
    }
}
