import QtQuick
import Quickshell
import "../components"
import "../services" as Services
import "../states" as States

List {
    id: _

    property string text: ("")
    property int space: (0)
    property int cardWidth: (0)
    property int cardHeight: (0)
    property real radius: (0)
    property color textColor: (Datas.colors.on_surface)
    property color cardColor: (Datas.colors.surface_container)
    property font font: ({family: "Inter", pixelSize: 12, bold: false, })

    spacing: this.space
    myMode: true

    model: ScriptModel {
        values: Services.Wallpapers.search(text).sort((a, b) => a.name.localeCompare(b.name))
    }

    delegate: Item {

        required property var modelData
        required property int index

        implicitWidth: _.cardWidth
        implicitHeight: _.cardHeight

        Card {

            anchors.fill: parent

            color: _.cardColor
            radius: _.radius

            active: this.hovered || parent.index === _.currentIndex
            myMode: _.myMode

            cover.color: _.textColor

            image.width: this.width
            image.height: this.height
            image.source: parent.modelData.path
            image.fillMode: Image.PreserveAspectCrop

            onClicked: { parent.modelData.execute(); States.Launcher.close() }
        }
    }
}