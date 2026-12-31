pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import Quickshell.Services.UPower
import "../../services" as Services
import "../../components"

Button {
    id: _

    property Bar bar
    readonly property bool isCharging: (
        Services.UPower.displayDevice.state === UPowerDeviceState.Charging ||
        Services.UPower.displayDevice.state === UPowerDeviceState.FullyCharged
    )
    readonly property string batteryIconName: {
        let level = "empty"
        if (Services.UPower.displayDevice.percentage >= 0.1) level = "caution";
        if (Services.UPower.displayDevice.percentage >= 0.3) level = "low";
        if (Services.UPower.displayDevice.percentage >= 0.6) level = "good";
        if (Services.UPower.displayDevice.percentage >= 0.9) level = "full";
        return "battery-" + level + (this.isCharging ? "-charging" : "")
    }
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

        iconSource: parent.batteryIconName
    }
}
