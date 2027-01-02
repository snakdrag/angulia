pragma ComponentBehavior: Bound
pragma Singleton
import Quickshell
import "DE"

Singleton {

    readonly property string xdgDesktop: (System.xdgDesktop)

    readonly property bool isNiri: (this.xdgDesktop.split(":").includes("niri"))
    readonly property bool isHyprland: (this.xdgDesktop.split(":").includes("hyprland"))

    readonly property var focusedWorkspace: (
        this.isNiri ? Niri.focusedWorkspace:
        this.isHyprland ? Hyprland.focusedWorkspace: {}
    )
    readonly property var workspaces: (
        this.isNiri ? Niri.workspaces:
        this.isHyprland ? Hyprland.workspaces.values: []
    )
    readonly property int activeWorkspaceIndex: (
        this.isNiri ? this.focusedWorkspace.idx - 1:
        this.isHyprland ? this.workspaces.findIndex(ws => ws.active && ws.focused): 0
    )

    function fucusWorkspace(name: string): void
    {
        if (this.isNiri)
            Niri.dispatch(["focus-workspace", name]);
        if (this.isHyprland)
        {
            Hyprland.dispatch(`hl.dsp.focus({ workspace = "${name}" })`);
        }
    }

    function logout(): void
    {
        if (this.isNiri)
            Niri.logout();
        if (this.isHyprland)
            Hyprland.logout();
    }
}