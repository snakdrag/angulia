import "../components"
import "../widgets" as Widgets

Panel {
    id: _

    z: 1
    implicitWidth: this.sets.width
    implicitHeight: _notifications.contentHeight + this.space * 2

    sets: Datas.settings.notifications
    show: _notifications.contentHeight > 0

    ClippingRectangle {

        anchors.fill: parent
        anchors.margins: _.space

        radius: _.radius
        color: _.backgroundColor

        Widgets.Notifications {
            id: _notifications

            iconSize: _.iconSize

            textColor: _.textColor
            cardColor: _.cardColor

            radius: _.radius

            myMode: _.myMode
            space: _.space
            font: _.font
        }
    }
}