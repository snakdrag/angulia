pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import Quickshell.Services.Notifications
import "../../services" as Services
import "../../components"

StyledListView {
    id: _

    implicitHeight: this.contentHeight

    card.width: 400
    card.height: 80

    iconSize: 40

    model: Services.Notifications.trackedNotifications

    highlight: null

    delegate: Item {
        id: _card

        required property var modelData
        readonly property bool haveAction: (this.modelData.actions.length > 0)

        implicitWidth: _main.width
        implicitHeight: _main.height

        Timer {

            running: _main.x === 0
            interval: parent.modelData.expireTimeout > 0 ? parent.modelData.expireTimeout: 5000
            onTriggered: parent.modelData.expire()
        }
        Button {

            customX: 0
            customY: parent.height / 2
            implicitWidth: Math.min(parent.width, Math.max(_main.x - _.spacing, parent.width / 4))
            implicitHeight: parent.height

            highlight.opacity: (
                (this.containsMouse && _main.x - _.spacing >= parent.width / 4) ||
                _main.x - _.spacing > parent.width / 2 ? 0.1: 0
            )

            visible: _main.x > 0

            onClicked: parent.act()

            StyledText {

                customX: parent.width / 2
                customY: parent.height / 2

                opacity: (_main.x - _.spacing - _card.width / 8) / _card.width * 8

                text: _card.haveAction ? "Open": "Clear"
            }
        }
        Button {

            customX: parent.width
            customY: parent.height / 2
            implicitWidth: Math.min(parent.width, Math.max(-_main.x - _.spacing, parent.width / 4))
            implicitHeight: parent.height

            highlight.opacity: (
                (this.containsMouse && -_main.x - _.spacing >= parent.width / 4) ||
                -_main.x - _.spacing > parent.width / 2 ? 0.1: 0
            )

            visible: _main.x < 0

            onClicked: parent.modelData.dismiss()

            StyledText {

                customX: parent.width / 2
                customY: parent.height / 2

                opacity: (-_main.x - _.spacing - _card.width / 8) / _card.width * 8

                text: "Clear"
            }
        }
        Card {
            id: _main

            implicitWidth: _.card.width
            implicitHeight: Math.max(_.card.height, Math.max(this.image.height, this.dualLineText.height) + _.space * 2)

            cursorShape: Qt.ArrowCursor

            highlight.opacity: 0

            image.implicitSize: _.iconSize
            image.source: parent.modelData.image || Quickshell.iconPath(parent.modelData.appIcon, true)

            dualLineText.anchors.margins: _.space
            dualLineText.spacing: _.spacing
            dualLineText.topText.text: parent.modelData.summary
            dualLineText.bottomText.text: parent.modelData.body
            dualLineText.bottomText.maximumLineCount: parent.modelData.urgency === NotificationUrgency.Critical ? 0: 3

            onClicked: mouse => { this.clickAction(mouse); }

            function clickAction(mouse: MouseEvent): void
            {
                if (mouse.button === Qt.LeftButton)
                    this.x = this.width / 4 + _.spacing;
                if (mouse.button === Qt.RightButton)
                    this.x = -this.width / 4 - _.spacing;
                if (mouse.button === Qt.MiddleButton)
                    this.x = 0;
            }

            DragHandler {

                xAxis.enabled: true
                yAxis.enabled: false
                onActiveChanged: {
                    if (parent.x < -parent.width / 2 - _.spacing)
                        _card.modelData.dismiss();
                    if (parent.x < -parent.width / 4 - _.spacing)
                        parent.x = -parent.width / 4 - _.spacing;
                    if (parent.x > parent.width / 2 + _.spacing)
                        _card.act();
                    if (parent.x > parent.width / 4 + _.spacing)
                        parent.x = parent.width / 4 + _.spacing;
                    if (parent.x > -parent.width / 4 && parent.x < parent.width / 4)
                        parent.x = 0;
                }
            }
        }

        function act()
        {
            try { if (this.haveAction) this.modelData.actions[0].invoke() }
            finally { this.modelData.dismiss() }
        }
    }
}

