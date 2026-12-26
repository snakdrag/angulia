pragma ComponentBehavior: Bound
pragma Singleton
import Quickshell
import Quickshell.Bluetooth

Singleton {

    // The default bluetooth adapter. Usually there is only one.
    readonly property BluetoothAdapter defaultAdapter: (Bluetooth.defaultAdapter)

    // A list of all connected bluetooth devices across all adapters.
    // See BluetoothAdapter.devices for the devices connected to a single adapter.
    // ObjectModel<BluetoothDevice>
    readonly property ObjectModel devices: (Bluetooth.devices)

    // A list of all bluetooth adapters. See defaultAdapter for the default.
    // ObjectModel<BluetoothAdapter>
    readonly property ObjectModel adapters: (Bluetooth.adapters)
}