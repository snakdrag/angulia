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
        layer: this.wlrLayer.Top
        keyboardFocus: ShellState.keyboardFocus
        Drawer {
            id: _drawer

            ScreenEdge { customY: 0; anchors.topMargin: this.minusMargin; implicitWidth: parent.width; }
            ScreenEdge { customX: 0; anchors.leftMargin: this.minusMargin; implicitHeight: parent.height; }
            ScreenEdge { customX: parent.width; anchors.rightMargin: this.minusMargin; implicitHeight: parent.height; }
            ScreenEdge { customY: parent.height; anchors.bottomMargin: this.minusMargin; implicitWidth: parent.width; }
            Bar { customX: parent.width / 2; customY: 0; module: Clock {} }
            Bar { customX: 0; customY: 0; module: Workspaces {} }
            Bar { customX: parent.width; anchors.rightMargin: _battery.width - this.space * 1.5; customY: 0; module: SystemTray {} }
            Bar { id: _battery; customX: parent.width; customY: 0; module: Battery {} }
            Popup {}
            Polkit {}
            Launcher {}
            Notifications {}
        }
    }
}