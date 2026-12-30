pragma ComponentBehavior: Bound
import QtQuick
import "../../components"

Panel {
    id: _

    property int orientation: (ListView.Horizontal)

    customX: parent.width / 2
    customY: 0
    implicitWidth: 600
    implicitHeight: 60

    Clip {

        Workspaces {

            customX: 0
            customY: parent.height / 2

            bar: _

            visible: !ShellState.lock
        }
        Clock {

            customX: parent.width / 2
            customY: parent.height / 2

            bar: _
        }
        SystemTray {

            customX: parent.width
            customY: parent.height / 2

            bar: _

            visible: !ShellState.lock
        }
    }
}