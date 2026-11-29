import "../components"
import "../widgets" as Widgets
import "../states" as States

Panel {
    id: _

    z: 1
    implicitWidth: this.sets.width
    implicitHeight: _notificationhistory.contentHeight + this.space * 2

    sets: Datas.settings.notifications
    show: States.NotificationHistory.open

    ClippingRectangle {

        anchors.fill: parent
        anchors.margins: _.space

        radius: _.radius
        color: _.backgroundColor

        Widgets.NotificationHistory {
            id: _notificationhistory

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