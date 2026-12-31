pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import "../../components"

StyledListView {
    id: _

    property QtObject menu

    implicitWidth: this.card.width
    implicitHeight: this.contentHeight

    x: 0
    y: 0

    card.width: 360
    card.height: 20

    iconSize: 20

    spacing: this.space / 3

    highlight: null

    model: _menu.children

    delegate: Item {

        required property var modelData

        implicitWidth: _main.width
        implicitHeight: this.modelData.isSeparator ? 1: _main.height

        Card {
            id: _main

            implicitWidth: _.card.width
            implicitHeight: Math.max(_.card.height, Math.max(this.image.height, this.dualLineText.height) + _.space)

            cursorShape: parent.modelData.isSeparator ? Qt.ArrowCursor: Qt.PointingHandCursor

            background.color: "transparent"

            highlight.visible: !parent.modelData.isSeparator

            image.anchors.topMargin: 0
            image.anchors.bottomMargin: 0
            image.implicitSize: _.iconSize
            image.source: parent.modelData.icon || ""

            dualLineText.anchors.margins: _.space
            dualLineText.anchors.topMargin: 0
            dualLineText.anchors.bottomMargin: 0
            dualLineText.topText.text: parent.modelData.text

            onClicked: { parent.modelData.triggered();}
        }
    }
    QsMenuOpener { id: _menu; menu: _.menu; }
}

