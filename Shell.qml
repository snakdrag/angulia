pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import "modules/lock"
import "modules/drawer"
import "modules/bar"
import "modules/popup"
import "modules/polkit"
import "modules/launcher"
import "modules/notifications"
import "modules/background"
import "components"

ShellRoot {
    id: root

    Component.onCompleted: ExclusiveZones.modules = _drawer.children

    LockScreen {}

    Layer { layer: this.wlrLayer.Background; Background {} }
    Layer {
        id: _top
        layer: this.wlrLayer.Top
        keyboardFocus: ShellState.keyboardFocus
        Drawer {
            id: _drawer

            WS {}
            Tray {}
            Clock {}
            Popup {}
            Polkit {}
            Launcher {}
            Notifications {}
        }
    }
}