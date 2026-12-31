pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import Quickshell.Services.UPower
import "../../services" as Services
import "../../components"
import "../../components/custom"

StyledListView {
    id: _

    property Bar bar
    function getPowerprofileIconName(prowerprofile: int): string
    {
        if (prowerprofile === PowerProfile.PowerSaver) return "power-profile-power-saver-symbolic";
        if (prowerprofile === PowerProfile.Balanced) return "power-profile-balanced-symbolic";
        if (prowerprofile === PowerProfile.Performance) return "power-profile-performance-symbolic";
    }

    iconSize: 24

    card.width: 80
    card.height: 60

    maxShowNum: 5

    interactive: false

    orientation: this.bar?.orientation ?? ListView.Vertical

    values: [
        PowerProfile.PowerSaver,
        PowerProfile.Balanced,
        PowerProfile.Performance,
    ]

    currentIndex: Services.PowerProfiles.profile

    delegate: Item {
        id: _card

        required property var modelData

        implicitWidth: _.card.width
        implicitHeight: _.card.height

        Button {

            anchors.fill: parent

            background.color: "transparent"

            highlight.opacity: 0

            onClicked: Services.PowerProfiles.changePowerProfile(parent.modelData)
        }

        CustomItem {

            customX: parent.width / 2
            customY: parent.height / 2

            implicitWidth: parent.width
            implicitHeight: _image.height + _text.height + _.spacing

            StyledImage {
                id: _image

                customX: parent.width / 2
                customY: 0
                anchors.margins: 0
                implicitSize: _.iconSize

                iconSource: _.getPowerprofileIconName(_card.modelData)
            }

            StyledText {
                id: _text

                customX: parent.width / 2
                customY: parent.height

                text: PowerProfile.toString(_card.modelData)
            }
        }
    }
}