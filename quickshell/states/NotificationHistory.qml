pragma Singleton
import Quickshell
import "../components"
import "../services" as Services

Singleton {
    id: _

    property bool open: (false)

    GlobalShortcut {
        name: "notificationhistory"
        onCalled: _.open = !_.open
    }

    function close()
    {
        this.open = false
    }
}