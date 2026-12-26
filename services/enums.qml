pragma ComponentBehavior: Bound
pragma Singleton
import Quickshell
import Quickshell.Bluetooth
import Quickshell.Networking
import Quickshell.Services.Mpris
import Quickshell.Services.Notifications
import Quickshell.Services.Pam
import Quickshell.Services.Pipewire
import Quickshell.Services.SystemTray
import Quickshell.Services.UPower
import Quickshell.Wayland

Singleton {

    // Power state of a Bluetooth adapter.
    // Enabled: The adapter is powered on.
    // Blocked: The adapter is blocked by rfkill.
    // Disabling: The adapter is transitioning from on to off.
    // Enabling: The adapter is transitioning from off to on.
    // Disabled: The adapter is powered off.
    readonly property BluetoothAdapterState bluetoothAdapterState: (BluetoothAdapterState)

    // Connection state of a Bluetooth device.
    // Disconnected: The device is not connected.
    // Connected: The device is connected.
    // Connecting: The device is connecting.
    // Disconnecting: The device is disconnecting.
    readonly property BluetoothDeviceState bluetoothDeviceState: (BluetoothDeviceState)


    // The reason a connection failed.
    // NoSecrets: Secrets were required, but not provided.
    // WifiClientFailed: The Wi-Fi supplicant failed.
    // WifiAuthTimeout: The Wi-Fi connection took too long to authenticate.
    // WifiNetworkLost: The Wi-Fi network could not be found.
    // Unknown: The connection failed for an unknown reason.
    // WifiClientDisconnected: The Wi-Fi supplicant disconnected.
    readonly property ConnectionFailReason connectionFailReason: (ConnectionFailReason)

    // The connection state of a device or network.
    // Disconnected: No details provided
    // Connecting: No details provided
    // Connected: No details provided
    // Disconnecting: No details provided
    // Unknown: No details provided
    readonly property ConnectionState connectionState: (ConnectionState)

    // Type of a NetworkDevice.
    // Wired: No details provided
    // None: No details provided
    // Wifi: No details provided
    readonly property DeviceType deviceType: (DeviceType)

    // The backend supplying the Network service.
    // None: No details provided
    // NetworkManager: No details provided
    readonly property NetworkBackendType networkBackendType: (NetworkBackendType)

    // The degree to which the host can reach the internet.
    // Unknown: Network connectivity is unknown. This means the connectivity checks are disabled or have not run yet.
    // Portal: The internet connection is hijacked by a captive portal gateway. This indicates the shell should open a sandboxed web browser window for the purpose of authenticating to a gateway.
    // None: The host is not connected to any network.
    // Full: The host is connected to a network and appears to be able to reach the full internet.
    // Limited: The host is connected to a network but does not appear to be able to reach the full internet.
    readonly property NetworkConnectivity networkConnectivity: (NetworkConnectivity)

    // The 802.11 mode of a WifiDevice.
    // Mesh: The device is an 802.11s mesh point.
    // Station: The device is a station that can connect to networks.
    // AccessPoint: The device is a local hotspot/access point.
    // Unknown: The device mode is unknown.
    // AdHoc: The device is part of an Ad-Hoc network without a central access point.
    readonly property WifiDeviceMode wifiDeviceMode: (WifiDeviceMode)

    // The security type of a WifiNetwork.
    // Wpa3SuiteB192: No details provided
    // StaticWep: No details provided
    // Owe: No details provided
    // WpaEap: No details provided
    // WpaPsk: No details provided
    // Leap: No details provided
    // Wpa2Eap: No details provided
    // DynamicWep: No details provided
    // Sae: No details provided
    // Open: No details provided
    // Wpa2Psk: No details provided
    // Unknown: No details provided
    readonly property WifiSecurityType wifiSecurityType: (WifiSecurityType)


    // See MprisPlayer.loopState.
    // None: No details provided
    // Track: No details provided
    // Playlist: No details provided
    readonly property MprisLoopState mprisLoopState: (MprisLoopState)

    // See MprisPlayer.playbackState.
    // Paused: No details provided
    // Playing: No details provided
    // Stopped: No details provided
    readonly property MprisPlaybackState mprisPlaybackState: (MprisPlaybackState)


    // See Notification.closed().
    // Dismissed: The notification was explicitly dismissed by the user.
    // CloseRequested: The remote application requested the notification be removed.
    // Expired: The notification expired due to a timeout.
    readonly property NotificationCloseReason notificationCloseReason: (NotificationCloseReason)

    // See Notification.urgency.
    // Normal: No details provided
    // Low: No details provided
    // Critical: No details provided
    readonly property NotificationUrgency notificationUrgency: (NotificationUrgency)


    // See PamContext.error().
    // StartFailed: Failed to start the pam session.
    // InternalError: An error occurred inside quickshell’s pam interface.
    // TryAuthFailed: Failed to try to authenticate the user. This is not the same as the user failing to authenticate.
    readonly property PamError pamError: (PamError)

    // See PamContext.completed().
    // Error: An error occurred while trying to authenticate.
    // Failed: Authentication failed.
    // MaxTries: The authentication method ran out of tries and should not be used again.
    // Success: Authentication was successful.
    readonly property PamResult pamResult: (PamResult)


    // See PwNodeAudio.channels.
    // TopRearCenter: No details provided
    // TopFrontRight: No details provided
    // TopCenter: No details provided
    // FrontLeftCenter: No details provided
    // TopFrontRightCenter: No details provided
    // LowFrequencyEffects: No details provided
    // LowFrequencyEffectsLeft: No details provided
    // LowFrequencyEffectsRight: No details provided
    // TopFrontLeft: No details provided
    // BottomCenter: No details provided
    // FrontRight: No details provided
    // NA: No details provided
    // TopFrontCenter: No details provided
    // CustomRangeStart: The end of the custom channel range. Values starting at CustomRangeStart are valid.
    // LowFrequencyEffects2: No details provided
    // Mono: No details provided
    // SideRight: No details provided
    // FrontRightCenter: No details provided
    // RearCenter: No details provided
    // Unknown: No details provided
    // RearLeftCenter: No details provided
    // BottomLeftCenter: No details provided
    // TopRearLeft: No details provided
    // TopFrontLeftCenter: No details provided
    // TopRearRight: No details provided
    // TopSideLeft: No details provided
    // FrontCenter: No details provided
    // FrontLeft: No details provided
    // FrontRightWide: No details provided
    // FrontCenterHigh: No details provided
    // FrontLeftWide: No details provided
    // SideLeft: No details provided
    // TopSideRight: No details provided
    // RearRightCenter: No details provided
    // BottomRightCenter: No details provided
    // FrontRightHigh: No details provided
    // AuxRangeStart: The start of the aux channel range. Values between AuxRangeStart and AuxRangeEnd are valid.
    // AuxRangeEnd: The end of the aux channel range. Values between AuxRangeStart and AuxRangeEnd are valid.
    // FrontLeftHigh: No details provided
    // RearLeft: No details provided
    // RearRight: No details provided
    readonly property PwAudioChannel pwAudioChannel: (PwAudioChannel)

    // See PwLink.state.
    // Error: No details provided
    // Unlinked: No details provided
    // Negotiating: No details provided
    // Allocating: No details provided
    // Paused: No details provided
    // Active: No details provided
    // Init: No details provided
    readonly property PwLinkState pwLinkState: (PwLinkState)

    // Use bitwise comparisons to filter for audio, video, sink, source or stream nodes
    readonly property PwNodeType pwNodeType: (PwNodeType)


    // See SystemTrayItem.category.
    // Hardware: Hardware controls like battery indicators or volume control.
    // ApplicationStatus: The fallback category for general applications or anything that does not fit into a different category.
    // Communications: Communication related applications such as instant messengers or email clients.
    // SystemServices: System services such as IMEs or disk indexing.
    readonly property Category category: (Category)

    // See SystemTrayItem.status.
    // Passive: A passive item does not convey important information and can be considered idle. You may want to hide these.
    // Active: An active item may have information more important than a passive one and you probably do not want to hide it.
    // NeedsAttention: An item that needs attention conveys very important information such as low battery.
    readonly property Status status: (Status)


    // See PowerProfiles.degradationReason for more information.
    // HighTemperature: Performance has been reduced due to high system temperatures.
    // None: Performance has not been degraded in a way power-profiles-daemon can detect.
    // LapDetected: Performance has been reduced due to the computer’s lap detection function,
    // which attempts to keep the computer from getting too hot while on your lap.
    readonly property PerformanceDegradationReason performanceDegradationReason: (PerformanceDegradationReason)

    // See PowerProfiles.
    // PowerSaver: This profile will limit system performance in order to save power.
    // Balanced: This profile is the default, and will attempt to strike a balance between performance and power consumption.
    // Performance: This profile will maximize performance at the cost of power consumption.
    readonly property PowerProfile powerProfile: (PowerProfile)

    // See UPowerDevice.state.
    // Charging: No details provided
    // PendingCharge: The device is waiting to be charged after it was plugged in.
    // Discharging: No details provided
    // Empty: No details provided
    // Unknown: No details provided
    // FullyCharged: No details provided
    // PendingDischarge: The device is waiting to be discharged after being unplugged.
    readonly property UPowerDeviceState uPowerDeviceState: (UPowerDeviceState)

    // See UPowerDevice.type.
    // RemoteControl: No details provided
    // BluetoothGeneric: No details provided
    // Wearable: No details provided
    // Printer: No details provided
    // Touchpad: No details provided
    // Toy: No details provided
    // OtherAudio: No details provided
    // Battery: No details provided
    // Ups: No details provided
    // Modem: No details provided
    // Speakers: No details provided
    // Pen: No details provided
    // Scanner: No details provided
    // Headset: No details provided
    // Pda: No details provided
    // Monitor: No details provided
    // Keyboard: No details provided
    // LinePower: No details provided
    // Mouse: No details provided
    // Phone: No details provided
    // Headphones: No details provided
    // Unknown: No details provided
    // Camera: No details provided
    // MediaPlayer: No details provided
    // Computer: No details provided
    // Video: No details provided
    // Network: No details provided
    // Tablet: No details provided
    // GamingInput: No details provided
    readonly property UPowerDeviceType uPowerDeviceType: (UPowerDeviceType)


    // See WlrLayershell.keyboardFocus.
    // OnDemand: Access to the keyboard as determined by the operating system.
    // WARNING
    // On some systems, OnDemand may cause the shell window to retain focus over another window unexpectedly. You should try None if you experience issues.
    // Exclusive: Exclusive access to the keyboard, locking out all other windows.
    // WARNING
    // You CANNOT use this to make a secure lock screen. If you want to make a lock screen, use WlSessionLock.
    // None: No keyboard input will be accepted.
    readonly property WlrKeyboardFocus wlrKeyboardFocus: (WlrKeyboardFocus)

    // See WlrLayershell.layer.
    // Bottom: Above background, usually below windows
    // Background: Below bottom
    // Top: Commonly used for panels, app launchers, and docks. Usually renders over normal windows and below fullscreen windows.
    // Overlay: Usually renders over fullscreen windows
    readonly property WlrLayer wlrLayer: (WlrLayer)
}