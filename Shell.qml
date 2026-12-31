pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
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
        mask: _drawer.region
        blurRegion: _drawer.blurRegion
        Drawer {
            id: _drawer

            ScreenEdge { customY: 0; anchors.topMargin: this.minusMargin; implicitWidth: parent.width; }
            ScreenEdge { customX: 0; anchors.leftMargin: this.minusMargin; implicitHeight: parent.height; }
            ScreenEdge { customX: parent.width; anchors.rightMargin: this.minusMargin; implicitHeight: parent.height; }
            ScreenEdge { customY: parent.height; anchors.bottomMargin: this.minusMargin; implicitWidth: parent.width; }
            Bar { customX: parent.width / 2; customY: 0; content: Clock {} }
            Bar { customX: 0; customY: 0; content: Workspaces {} }
            Bar {

                customX: parent.width;
                customY: 0;
                content: RowLayout {

                    property Bar bar

                    spacing: 5

                    SystemTray { bar: parent.bar; }
                    Battery { bar: parent.bar; }
                }

            }
            Popup {}
            Polkit {}
            Launcher {}
            Notifications {}
        }
    }
}