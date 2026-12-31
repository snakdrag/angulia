pragma ComponentBehavior: Bound
import QtQuick
import "../../components"
import "../../services" as Services
import "../popup"

StyledListView {
    id: _

    property Bar bar
    readonly property var content: MenuData {

        customX: _.bar?.x + _.bar?.space + _.x + _.currentItem?.x + _.currentItem?.width / 2
        customY: _.bar?.y + _.bar?.space + _.y + _.currentItem?.y + _.currentItem?.height / 2

        menu: _.currentItem?.modelData?.menu ?? null
    }

    iconSize: 24

    card.width: 40
    card.height: 40

    interactive: false

    maxShowNum: 5

    orientation: this.bar?.orientation

    model: Services.SystemTray.items

    highlight: null

    delegate: Item {

        required property var modelData
        required property int index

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
                _.currentIndex = parent.index;
                if (mouse.button === Qt.LeftButton)
                    parent.modelData.activate();
                if (mouse.button === Qt.RightButton)
                {
                    Qt.callLater(() => { ShellState.callPopup(_.content); })
                }
                if (mouse.button === Qt.MiddleButton)
                    parent.modelData.secondaryActivate();
            }
        }
    }
}