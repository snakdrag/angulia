pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import "../../services" as Services
import "../../components"
import "../../settings"

StyledListView {
    id: _

    property Bar bar

    iconSize: 24

    card.width: 40
    card.height: 40

    maxShowNum: 5

    interactive: false

    orientation: this.bar?.orientation ?? ListView.Vertical

    values: Services.DesktopEnvironment.workspaces

    onCountChanged: this.currentIndex = Services.DesktopEnvironment.activeWorkspaceIndex;

    highlightColor: Settings.colors.primary
    highlightOpacity: 1

    MouseArea {

        z: -1
        anchors.fill: parent

        onWheel: event => { this.wheelAction(event); }

        function wheelAction(event: WheelEvent)
        {
            if (event.angleDelta.y > 0) Qt.callLater(
            () =>{parent.itemAtIndex(parent.currentIndex - 1)?.modelData.activate();});
            if (event.angleDelta.y < 0) Qt.callLater(
            () =>{parent.itemAtIndex(parent.currentIndex + 1)?.modelData.activate();});
        }
    }

    Connections {

        target: Services.DesktopEnvironment

        function onFocusedWorkspaceChanged()
        {
            _.currentIndex = Services.DesktopEnvironment.activeWorkspaceIndex;
        }
    }

    delegate: Item {
        id: _card

        required property var modelData

        implicitWidth: _.card.width
        implicitHeight: _.card.height

        Button { anchors.fill: parent; background.color: "transparent"; onClicked: parent.modelData.activate(); }
    }
}