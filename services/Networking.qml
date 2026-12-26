pragma ComponentBehavior: Bound
pragma Singleton
import Quickshell
import Quickshell.Networking

Singleton {

    // True if the backend supports connectivity checks.
    readonly property bool canCheckConnectivity: (Networking.canCheckConnectivity)

    // A list of all network devices. Networks are exposed through their respective devices.
    // ObjectModel<NetworkDevice>
    readonly property ObjectModel devices: (Networking.devices)

    // State of the rfkill hardware block of all wireless devices.
    readonly property bool wifiHardwareEnabled: (Networking.wifiHardwareEnabled)

    // The result of the last connectivity check.
    // Connectivity checks may require additional configuration depending on your distro.
    // NOTE
    // This property can be used to determine if network access is restricted or gated behind a captive portal.
    // If checking for captive portals,
    // checkConnectivity() should be called after the portal is dismissed to update this property.
    readonly property NetworkConnectivity connectivity: (Networking.connectivity)

    // Switch for the rfkill software block of all wireless devices.
    property bool wifiEnabled: (Networking.wifiEnabled)

    // True if connectivity checking is enabled.
    property bool connectivityCheckEnabled: (Networking.connectivityCheckEnabled)

    // The backend being used to power the Network service.
    readonly property NetworkBackendType backend: (Networking.backend)

    // Re-check the network connectivity state immediately.
    // NOTE
    // This should be invoked after a user dismisses a web browser that was opened to authenticate via a captive portal.
    function checkConnectivity(): void
    {
        Networking.checkConnectivity();
    }
}