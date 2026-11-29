import QtQuick
import "../custom"

ListView {

    property bool myMode: (false)
    property bool show: (true)

    anchors.fill: parent

    highlightMoveDuration: 300
    orientation: this.myMode ? ListView.Horizontal: ListView.Vertical

    scale: this.show ? 1: 0
    opacity: this.show ? 1: 0

    displaced: Transition { CustomNumberAnimation { properties:"x, y" } }
    // add: Transition { CustomNumberAnimation { properties:"scale, opacity"; from: 0; to: 1 } }
    // remove: Transition { CustomNumberAnimation { properties:"scale, opacity"; from: 1; to: 0 } }

    MouseArea {

        z: -1
        anchors.fill: parent

        onWheel: event => {
        if (event.angleDelta.y > 0)
            parent.decrementCurrentIndex();
        else if (event.angleDelta.y < 0)
            parent.incrementCurrentIndex();
        }
    }

    Behavior on opacity { CustomNumberAnimation {} }
}