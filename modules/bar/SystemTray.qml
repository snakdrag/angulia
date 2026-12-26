pragma ComponentBehavior: Bound
import QtQuick
import "../../components"
import "../../services" as Services

StyledListView {
    id: _

    required property Panel bar

    iconSize: 24

    card.width: 40
    card.height: 40

    interactive: false

    maxShowNum: 5

    orientation: this.bar.orientation

    values: Services.SystemTray.items.values

    highlight: null

    delegate: Item {

        required property var modelData

        implicitWidth: _.card.width
        implicitHeight: _.card.height

        StyledImage {

            customX: parent.width / 2
            customY: parent.height / 2
            anchors.margins: 0
            implicitSize: _.iconSize

            source: parent.modelData.icon
        }
        Button {

            anchors.fill: parent

            background.color: "transparent"

            onClicked: mouse => { this.clickAction(mouse); }

            function clickAction(mouse: MouseEvent): void
            {
                if (mouse.button === Qt.LeftButton)
                    parent.modelData.activate();
                if (mouse.button === Qt.RightButton)
                {
                    ShellState.popupCall(
                        _.bar.x + parent.x + parent.width / 2 + _.space,
                        _.bar.y + parent.y + parent.height / 2 + _.space,
                        parent.modelData.menu
                    );
                }
                if (mouse.button === Qt.MiddleButton)
                    parent.modelData.secondaryActivate();
            }
        }
    }
}