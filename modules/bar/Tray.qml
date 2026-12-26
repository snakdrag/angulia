pragma ComponentBehavior: Bound
import QtQuick
import "../../components"

Panel {
    id: _

    property int orientation: (ListView.Horizontal)

    customX: parent.width
    customY: 0
    implicitWidth: this.space * 2 + _systemtray.implicitWidth
    implicitHeight: this.space * 2 + _systemtray.implicitHeight

    visible: _systemtray.count > 0

    Clip {

        anchors.fill: parent
        anchors.margins: _.space

        SystemTray {
            id: _systemtray
            bar: _
        }
    }
}