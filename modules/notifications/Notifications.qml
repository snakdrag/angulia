pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import "../../components"

Panel {
    id: _

    customX: parent.width / 2
    customY: 0
    implicitWidth: this.space * 2 + _trackednotifications.implicitWidth
    implicitHeight: this.space * 2 + _trackednotifications.implicitHeight

    exclusiveZoneIgnore: false

    visible: _trackednotifications.count > 0

    Clip {

        anchors.fill: parent
        anchors.margins: parent.space

        TrackedNotifications { id: _trackednotifications; anchors.fill: parent; }
    }
}