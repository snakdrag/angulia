pragma ComponentBehavior: Bound
pragma Singleton
import Quickshell
import Quickshell.Services.UPower

Singleton {

    // If the system is currently running on battery power, or discharging.
    readonly property bool onBattery: (UPower.onBattery)

    // UPower’s DisplayDevice for your system.
    // Cannot be null, but might not be initialized (check UPowerDevice.ready if you need to know).
    // This is an aggregate device and not a physical one, meaning you will not find it in devices.
    // It is typically the device that is used for displaying information in desktop environments.
    readonly property UPowerDevice displayDevice: (UPower.displayDevice)

    // All connected UPower devices.
    // ObjectModel<UPowerDevice>
    readonly property ObjectModel devices: (UPower.devices)


    readonly property bool isCharging: (
        this.displayDevice.state === UPowerDeviceState.Charging ||
        this.displayDevice.state === UPowerDeviceState.FullyCharged
    )
    readonly property string batteryIconName: (
        "battery-" +
        String(Math.floor(Math.min(this.displayDevice.percentage * 10 + 1, 10)) * 10).padStart(3, "0") +
        (this.isCharging ? "-charging" : "")
    )
}