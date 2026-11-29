import QtQuick
import Quickshell
import "../components"
import "../states" as States
import "../widgets" as Widgets

Panel {
    id: _

    readonly property List list: (
        _field.text.toLowerCase().startsWith(">wallpapers ") ? _wallpapers:
        _apps
    )

    GlobalShortcut {
        name: "wallpapers"
        onCalled: {
            _field.text = ">wallpapers "
        }
    }

    z: 1
    implicitWidth: Math.max(this.list.contentWidth,
    Math.max(this.cardWidth, this.list.currentItem ? this.list.currentItem.width: 0)) + this.space * 2
    implicitHeight: this.inputHeight + this.space * 2 + (
        this.list.contentWidth === 0 || this.list.contentHeight === 0 ?
        0: Math.max(this.list.contentHeight,
        Math.max(this.cardHeight, this.list.currentItem ? this.list.currentItem.height: 0)) + this.space
    )

    sets: Datas.settings.launcher
    show: States.Launcher.open

    onShowChanged: { if (this.show) _field.forceActiveFocus(); _field.text = "" }

    Item {

        anchors.fill: parent

        visible: parent.show

        TextField {
            id: _field

            customY: _.inputAtTop ? 0: parent.height
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.margins: _.space
            height: _.inputHeight

            color: _.textColor
            space: _.space

            font: _.font
            placeholderText: "Search..."

            background.color: _.cardColor
            background.radius: _.radius

            onTextChanged: Qt.callLater(() => {_.list.currentIndex = 0})
            Keys.onUpPressed: _.list.decrementCurrentIndex()
            Keys.onDownPressed: _.list.incrementCurrentIndex()
            Keys.onLeftPressed: _.list.decrementCurrentIndex()
            Keys.onRightPressed: _.list.incrementCurrentIndex()
            Keys.onReturnPressed: {
                if (_.list.count > 0) _.list.currentItem.modelData.execute();
                if (_field.text[0] !== ">") States.Launcher.close();
            }
            Keys.onEscapePressed: States.Launcher.close()
        }
        ClippingRectangle {

            customY: _.inputAtTop ? parent.height: 0
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.margins: _.space
            implicitWidth: parent.width - _.space * 2
            implicitHeight: parent.height - _field.height - _.space * 3

            radius: _.radius
            color: _.backgroundColor

            Widgets.Apps {
                id: _apps

                cardWidth: _.cardWidth
                cardHeight: _.cardHeight
                iconSize: _.iconSize

                textColor: _.textColor
                cardColor: _.cardColor

                radius: _.radius

                myMode: _.myMode
                space: _.space
                font: _.font
                text: _field.text

                opacity: _.list === this ? 1: 0
            }

            Widgets.Wallpapers {
                id: _wallpapers

                cardWidth: Screen.width / 5
                cardHeight: Screen.height / 5

                textColor: _.textColor
                cardColor: _.cardColor

                radius: _.radius

                space: _.space
                font: _.font
                text: _field.text.slice(12)

                opacity: _.list === this ? 1: 0
            }
        }
    }
}