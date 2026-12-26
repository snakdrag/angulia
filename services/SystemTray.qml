pragma ComponentBehavior: Bound
pragma Singleton
import Quickshell
import Quickshell.Services.SystemTray

Singleton {

    // List of all system tray icons.
    // ObjectModel<SystemTrayItem>
    readonly property ObjectModel items: (SystemTray.items)
}