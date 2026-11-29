import QtQuick
import Quickshell
import "../components"
import "../services" as Services
import "../states" as States

List {
    id: _

    property int space: (0)
    property int iconSize: (0)
    property int cardWidth: (0)
    property int cardHeight: (0)
    property real radius: (0)
    property color textColor: (Datas.colors.on_surface)
    property color cardColor: (Datas.colors.surface_container)
    required property real rootX
    required property real rootY

    interactive: false

    model: ScriptModel { values: Services.SystemTray.items.values }
    delegate: Item {
        id: _card

        required property var modelData

        implicitWidth: _.cardWidth
        implicitHeight: _.cardHeight

        Button {

            anchors.fill: parent

            color: "transparent"
            radius: _.radius

            onLeftClicked: parent.modelData.activate()
            onRightClicked: States.Popup.call(
                _.rootX + _.space + parent.x + this.width / 2,
                _.rootY + _.space + parent.y + this.height / 2,
                parent.modelData.menu
            )
            onMiddleClicked: parent.modelData.secondaryActivate()

            cover.color: _.textColor

            Image {
                id: _image

                anchors.centerIn: parent
                width: _.iconSize
                height: _.iconSize
                sourceSize.width: this.width
                sourceSize.height: this.height

                fillMode: Image.PreserveAspectFit
                source: _card.modelData.icon

                visible: this.status === Image.Ready && this.source != ""
            }
        }
    }
}