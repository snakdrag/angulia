pragma ComponentBehavior: Bound
pragma Singleton
import Quickshell

Singleton {

    readonly property string sessionType: (Quickshell.env("XDG_SESSION_TYPE") ?? "")
    readonly property string xdgDesktop: (
        (
            Quickshell.env("XDG_CURRENT_DESKTOP") ||
            Quickshell.env("XDG_SESSION_DESKTOP") ||
            Quickshell.env("DESKTOP_SESSION") ||
            "unknown"
        ).split(":")[0].toLowerCase()
    )

    function poweroff(): void
    {
        Quickshell.execDetached(["systemctl", "poweroff"]);
    }
    function reboot(): void
    {
        Quickshell.execDetached(["systemctl", "reboot"])
    }
}