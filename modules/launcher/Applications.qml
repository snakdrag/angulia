pragma ComponentBehavior: Bound
import QtQuick
import "../../services" as Services
import "../../components"

StyledListView {
    id: _

    required property SearchBar searchbar

    card.width: 600
    card.height: 60

    iconSize: 40

    maxShowNum: 6

    values: Services.DesktopEntries.search(this.searchbar.text)

    onCountChanged: this.currentIndex = 0;

    delegate: Item {

        required property var modelData

        implicitWidth: _.card.width
        implicitHeight: _.card.height

        Card {

            anchors.fill: parent

            background.color: "transparent"

            image.implicitSize: _.iconSize
            image.iconSource: parent.modelData.icon

            dualLineText.anchors.margins: _.space
            dualLineText.spacing: _.spacing
            dualLineText.topText.text: parent.modelData.name
            dualLineText.bottomText.text: parent.modelData.comment

            onClicked: parent.act()
        }

        function act()
        {
            this.modelData.execute();
            ShellState.close();
        }
    }
}