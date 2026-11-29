import "../components"
import "../widgets" as Widgets

Panel {
    id: _

    implicitWidth: Math.max(_systemtray.contentWidth, this.cardWidth) + this.space * 2
    implicitHeight: Math.max(_systemtray.contentHeight, this.cardHeight) + this.space * 2

    exclusiveZoneIgnore: true
    sets: Datas.settings.systemtray
    show: _systemtray.contentWidth > 0 || _systemtray.contentHeight > 0

    ClippingRectangle {

        anchors.fill: parent
        anchors.margins: _.space

        radius: _.radius
        color: _.backgroundColor

        Widgets.SystemTray {
            id: _systemtray

            rootX: _.x
            rootY: _.y

            cardWidth: _.cardWidth
            cardHeight: _.cardHeight
            iconSize: _.iconSize

            textColor: _.textColor
            cardColor: _.cardColor

            radius: _.radius

            myMode: _.myMode
            space: _.space
        }
    }
}