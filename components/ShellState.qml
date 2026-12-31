pragma ComponentBehavior: Bound
pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io
import "../services" as Services
import "../settings"

Singleton {
    id: _

    property bool lock: (false)
    property bool launcherShow: (false)
    property bool popupShow: (false)
    property var popupContent: (null)
    readonly property bool keyboardFocus: (this.launcherShow || this.popupShow || Services.Polkit.isActive)
    readonly property bool inputLock: (Services.Pam.lock)

    Connections {
        target: Services.Pam

        function onSucceeded(): void
        {
            _.unLock();
        }
    }

    IpcHandler {

        target: "launcher"

        function toggle(): void
        {
            _.launcherShow = !_.launcherShow;
        }
    }

    IpcHandler {

        target: "lockscreen"

        function lock(): void
        {
            _.close();
            _.lock = true;
        }
    }

    function callPopup(content: var): void
    {
        if (this.lock) return;
        this.popupContent = content;
        this.popupShow = true;
    }
    function close(): void
    {
        this.launcherShow = false;
        this.popupShow = false;
    }
    function unLock(): void
    {
        this.lock = false;
    }
}