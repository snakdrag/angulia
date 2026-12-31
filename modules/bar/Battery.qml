pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import Quickshell.Services.UPower
import "../../services" as Services
import "../../components"

Button {

    property Bar bar
    readonly property var batteryIcon: ({
        "0": "\udb80\udc8e",
        "1": "\udb80\udc7a",
        "2": "\udb80\udc7b",
        "3": "\udb80\udc7c",
        "4": "\udb80\udc7d",
        "5": "\udb80\udc7e",
        "6": "\udb80\udc7f",
        "7": "\udb80\udc80",
        "8": "\udb80\udc81",
        "9": "\udb80\udc82",
        "10": "\udb80\udc79",
        "c0": "\udb82\udc9f",
        "c1": "\udb82\udc9c",
        "c2": "\udb80\udc86",
        "c3": "\udb80\udc87",
        "c4": "\udb80\udc88",
        "c5": "\udb82\udc9d",
        "c6": "\udb80\udc89",
        "c7": "\udb82\udc9e",
        "c8": "\udb80\udc8a",
        "c9": "\udb80\udc8b",
        "c10": "\udb80\udc85",
    })
    readonly property bool isCharging: (
        Services.UPower.displayDevice.state === UPowerDeviceState.Charging ||
        Services.UPower.displayDevice.state === UPowerDeviceState.FullyCharged
    )

    implicitWidth: 40
    implicitHeight: 40

    background.color: "transparent"

    StyledText {

        customX: parent.width / 2
        customY: parent.height / 2

        font.pixelSize: 24
        text: parent.batteryIcon[
            (parent.isCharging ? "c": "") +
            String(Math.floor(Services.UPower.displayDevice.percentage * 10))
        ]
    }
}
