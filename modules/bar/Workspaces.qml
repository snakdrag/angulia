pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import "../../services" as Services
import "../../components"
import "../../settings"

StyledListView {
    id: _

    property Bar bar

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
            let target;
            if (event.angleDelta.y > 0) target = parent.itemAtIndex(parent.currentIndex - 1);
            if (event.angleDelta.y < 0) target = parent.itemAtIndex(parent.currentIndex + 1);
            const name = target?.modelData?.name || target?.modelData?.idx || target?.modelData.id
            if (name) Services.DesktopEnvironment.fucusWorkspace(name);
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

        required property var modelData

        implicitWidth: _.card.width
        implicitHeight: _.card.height

        Button {

            anchors.fill: parent;

            background.color: "transparent";

            onClicked: Services.DesktopEnvironment.fucusWorkspace(
                parent.modelData?.name ||
                parent.modelData?.idx ||
                parent.modelData.id
            );
        }
    }
}