import QtQuick
import Quickshell
import "../components"
import "../states" as States

List {
    id: _

    property string text: ("")
    property int space: (0)
    property int iconSize: (0)
    property int cardWidth: (0)
    property int cardHeight: (0)
    property real radius: (0)
    property color textColor: (Datas.colors.on_surface)
    property color cardColor: (Datas.colors.surface_container)
    property font font: ({family: "Inter", pixelSize: 12, bold: false, })

    spacing: this.space

    model: ScriptModel {
        values: States.Launcher.search(text).sort((a, b) => a.name.localeCompare(b.name))
    }

    delegate: Item {

        required property var modelData
        required property int index

        implicitWidth: _main.width
        implicitHeight: _main.height

        Card {
            id: _main

            implicitWidth: _.cardWidth
            implicitHeight: this.myMode ? _.cardHeight: Math.max(_.cardHeight, this.textHeight) + this.space * 2

            color: _.cardColor
            radius: _.radius

            active: this.hovered || parent.index === _.currentIndex
            myMode: _.myMode
            space: _.space

            cover.color: _.textColor

            image.width: _.iconSize
            image.height: _.iconSize
            image.source: Quickshell.iconPath(parent.modelData.icon, true)

            topText.font.family: _.font.family
            topText.font.pixelSize: _.font.pixelSize
            topText.font.bold: true
            topText.text: parent.modelData.name
            topText.color: _.textColor
            topText.maximumLineCount: 1

            bottomText.font.family: _.font.family
            bottomText.font.pixelSize: _.font.pixelSize
            bottomText.font.bold: false
            bottomText.text: parent.modelData.comment || ""
            bottomText.color: _.textColor
            bottomText.maximumLineCount: 1

            onClicked: {parent.modelData.execute(); States.Launcher.close() }
        }
    }
}