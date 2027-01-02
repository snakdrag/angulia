pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import Quickshell.Services.UPower
import "../../services" as Services
import "../../components"

Button {
    id: _

    property Bar bar
    property real iconSize: (24)
    property real widgetHeight: (40)
    property real space: (10)

    implicitWidth: 300
    implicitHeight: this.widgetHeight * 5

    cursorShape: Qt.ArrowCursor

    background.color: "transparent"

    highlight.opacity: 0

    StyledImage {

        customX: 0
        customY: parent.widgetHeight / 2
        implicitSize: _.iconSize

        iconSource: "battery-profile-" + "powersave" + "-symbolic"
    }
    StyledText {

        customX: parent.width / 2
        customY: parent.widgetHeight / 2

        text: PowerProfile.toString(Services.PowerProfiles.profile)
    }

    StyledImage {

        customX: parent.width
        customY: parent.widgetHeight / 2
        implicitSize: _.iconSize

        iconSource: "battery-profile-" + "performance" + "-symbolic"
    }
    StyledSlider {

        customX: parent.width / 2
        customY: parent.widgetHeight * 1.5
        implicitWidth: parent.width - parent.space * 2 - parent.iconSize
        implicitHeight: parent.widgetHeight / 2

        from: 0
        to: Services.PowerProfiles.hasPerformanceProfile ? 2: 1

        value: Services.PowerProfiles.profile

        stepSize: 1

        onMoved: Services.PowerProfiles.changePowerProfile(this.value)
    }

    StyledImage {

        customX: 0
        customY: parent.widgetHeight * 2.5
        implicitSize: _.iconSize

        iconSource: Services.UPower.batteryIconName
    }
    StyledText {

        customX: parent.width
        customY: parent.widgetHeight * 2.5
        anchors.margins: parent.space

        text: Services.UPower.displayDevice.percentage * 100 + "%"
    }
    StyledSlider {

        customX: parent.width / 2
        customY: parent.widgetHeight * 3.5
        implicitWidth: parent.width - parent.space * 2 - parent.iconSize
        implicitHeight: parent.widgetHeight / 2

        handleColor: "transparent"

        enabled: false

        from: 0
        to: 100

        value: Services.UPower.displayDevice.percentage * 100

        stepSize: 1
    }

    StyledText {

        customX: 0
        customY: parent.widgetHeight * 4.5
        anchors.margins: parent.space

        text: Services.UPower.isCharging ? "Time To Full": "Time To Empty"
    }
    StyledText {

        customX: parent.width
        customY: parent.widgetHeight * 4.5
        anchors.margins: parent.space

        text: _.formatTime(
            Services.UPower.isCharging ?
            Services.UPower.displayDevice.timeToFull:
            Services.UPower.displayDevice.timeToEmpty
        )

    }

    function formatTime(seconds: int): string
    {
        const hours = Math.floor(seconds / 3600)
        const minutes = Math.floor((seconds % 3600) / 60)

        const pad = n => String(n).padStart(2, "0")
        return `${pad(hours)}:${pad(minutes)}:${pad(seconds % 60)}`
    }
}