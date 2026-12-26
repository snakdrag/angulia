pragma ComponentBehavior: Bound
import QtQuick
import "../../components"

Panel {
    id: _

    property int orientation: (ListView.Horizontal)

    customX: 0
    customY: 0
    implicitWidth: this.space * 2 + _workspaces.implicitWidth
    implicitHeight: this.space * 2 + _workspaces.implicitHeight

    visible: _workspaces.count > 0

    Clip {

        anchors.fill: parent
        anchors.margins: _.space

        Workspaces {
            id: _workspaces
            bar: _
        }
    }
}