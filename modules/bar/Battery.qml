pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import Quickshell.Services.UPower
import "../../services" as Services
import "../../components"

Button {
    id: _

    property Bar bar
    readonly property var content: BatteryContent {

        customX: _.bar?.x + _.bar?.space + _.x + _.width / 2
        customY: _.bar?.y + _.bar?.space + _.y + _.height / 2

        bar: _.bar
    }

    implicitWidth: 40
    implicitHeight: 40

    background.color: "transparent"

    onClicked: ShellState.callPopup(this.content)

    StyledImage {

        customX: parent.width / 2
        customY: parent.height / 2
        anchors.margins: 0
        implicitSize: 24

        iconSource: {
            let profile = ""
            // if (Services.PowerProfiles.profile === PowerProfile.Balanced) profile = "-profile-balanced"
            if (Services.PowerProfiles.profile === PowerProfile.PowerSaver) profile = "-profile-powersave"
            if (Services.PowerProfiles.profile === PowerProfile.Performance) profile = "-profile-performance"
            return Services.UPower.batteryIconName + profile + "-symbolic"
        }
    }
}
