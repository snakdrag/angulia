pragma ComponentBehavior: Bound
pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io
import "../services" as Services
import "../settings"

Singleton {
    id: _

    property bool launcherShow: (false)
    property bool popupShow: (false)
    property var popupMenu: (null)
    property QtObject menu
    property real popupCustomX: (0)
    property real popupCustomY: (0)
    property bool lock: (false)
    property string wallpaper: (Settings.image)
    readonly property var menuData: (_menu.children)
    readonly property bool keyboardFocus: (this.launcherShow || this.popupShow || Services.Polkit.isActive)
    readonly property bool inputLock: (Services.Pam.lock)

    QsMenuOpener { id: _menu; menu: _.menu }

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

    function popupCall(x: real, y: real, data: QtObject): void
    {
        this.popupCustomX = x;
        this.popupCustomY = y;
        this.menu = data;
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