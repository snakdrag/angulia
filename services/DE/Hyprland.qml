pragma ComponentBehavior: Bound
pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Hyprland

Singleton {
    id: _

    // The currently focused hyprland monitor. May be null.
    readonly property HyprlandMonitor focusedMonitor: (Hyprland.focusedMonitor)

    // The currently focused hyprland workspace. May be null.
    readonly property HyprlandWorkspace focusedWorkspace: (Hyprland.focusedWorkspace)

    // True if Hyprland is running in lua mode. Dispatcher syntax changes when using lua.
    // This property will be false until the Hyprland module is initialized.
    readonly property bool usingLua: (Hyprland.usingLua)

    // All hyprland monitors.
    // ObjectModel<HyprlandMonitor>
    readonly property ObjectModel monitors: (Hyprland.monitors)

    // Currently active toplevel (might be null)
    readonly property HyprlandToplevel activeToplevel: (Hyprland.activeToplevel)

    // Path to the event socket (.socket2.sock)
    readonly property string eventSocketPath: (Hyprland.eventSocketPath)

    // Path to the request socket (.socket.sock)
    readonly property string requestSocketPath: (Hyprland.requestSocketPath)

    // All hyprland toplevels
    // ObjectModel<HyprlandToplevel>
    readonly property ObjectModel toplevels: (Hyprland.toplevels)

    // All hyprland workspaces, sorted by id.
    // NOTE
    // Named workspaces have a negative id, and will appear before unnamed workspaces.
    // ObjectModel<HyprlandWorkspace>
    readonly property ObjectModel workspaces: (Hyprland.workspaces)

    // Emitted for every event that comes in through the hyprland event socket (socket2).
    // See Hyprland Wiki: IPC for a list of events.
    signal rawEvent(event: HyprlandEvent)

    Connections {

        target: Hyprland

        function onRawEvent(event: Hyprland): void
        {
            _.rawEvent(event);
        }
    }

    // Execute a hyprland dispatcher.
    function dispatch(request: string): void
    {
        Hyprland.dispatch(request);
    }

    // Get the HyprlandMonitor object that corresponds to a quickshell screen.
    function monitorFor(screen: ShellScreen): HyprlandMonitor
    {
        Hyprland.monitorFor(screen);
    }

    // Refresh monitor information.
    // Many actions that will invalidate monitor state don’t send events, so this function is available if required.
    function refreshMonitors(): void
    {
        Hyprland.refreshMonitors();
    }

    // Refresh toplevel information.
    // Many actions that will invalidate workspace state don’t send events, so this function is available if required.
    function refreshToplevels(): void
    {
        Hyprland.refreshToplevels();
    }

    // Refresh workspace information.
    // Many actions that will invalidate workspace state don’t send events, so this function is available if required.
    function refreshWorkspaces(): void
    {
        Hyprland.refreshWorkspaces();
    }

    function logout(): void
    {
        Quickshell.execDetached(["sh", "-c", "hyprctl dispatch 'hl.dsp.exit()'"])
    }
}