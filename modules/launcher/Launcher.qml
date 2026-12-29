pragma ComponentBehavior: Bound
import QtQuick
import "../../components"
import "../../components/custom"

Panel {
    id: _

    property size input: ({ width: 400, height: 30, })
    readonly property var list: (
        _searchbar.text.startsWith(">wallpapers ") ? _wallpapers:
        _searchbar.text.startsWith(">") ? _commands:
        _applications
    )

    customX: parent.width / 2
    customY: parent.height
    implicitWidth: this.space * 2 + (this.list.item?.count > 0 ? this.list.item?.implicitWidth: this.input.width)
    implicitHeight: (
        this.space * 2 + this.input.height +
        (this.list.item?.count > 0 ? this.list.item?.implicitHeight + this.space: 0)
    )

    exclusiveZoneIgnore: false

    visible: ShellState.launcherShow

    onVisibleChanged: { _searchbar.text = ""; _searchbar.forceActiveFocus(); }

    Clip {

        anchors.fill: parent
        anchors.margins: parent.space

        SearchBar {
            id: _searchbar

            customX: parent.width / 2
            customY: parent.height
            implicitWidth: parent.width
            implicitHeight: _.input.height

            placeholderText: "Search..."

            Keys.onUpPressed: _.list?.item?.decrementCurrentIndex()
            Keys.onDownPressed: _.list?.item?.incrementCurrentIndex()
            Keys.onLeftPressed: _.list?.item?.decrementCurrentIndex()
            Keys.onRightPressed: _.list?.item?.incrementCurrentIndex()
            Keys.onReturnPressed: if (_.list?.item?.count > 0) _.list?.item?.currentItem?.act();
            Keys.onEscapePressed: ShellState.close();
        }

        Clip {

            y: CustomPosition.countY(0, this.height, parent.height, this.anchors)
            implicitWidth: parent.width
            implicitHeight: parent.height - _.input.height - _.space

            Loader {
                id: _applications

                anchors.fill: parent

                active: _.list === this

                sourceComponent: Applications { searchbar: _searchbar; }
            }
            Loader {
                id: _commands

                anchors.fill: parent

                active: _.list === this

                sourceComponent: Commands { searchbar: _searchbar; }
            }
            Loader {
                id: _wallpapers

                anchors.fill: parent

                active: _.list === this

                sourceComponent: Wallpapers { searchbar: _searchbar; }
            }
        }
    }
}