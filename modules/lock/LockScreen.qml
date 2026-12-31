pragma ComponentBehavior: Bound
import QtQuick
import Quickshell.Wayland
import "../../services" as Services
import "../../components"
import "../background"
import "../drawer"
import "../bar"

WlSessionLock {

    locked: ShellState.lock

    WlSessionLockSurface {

        color: "#000000"

        Background {}
        Drawer {

            ScreenEdge { customY: 0; anchors.topMargin: this.minusMargin; implicitWidth: parent.width; }
            ScreenEdge { customX: 0; anchors.leftMargin: this.minusMargin; implicitHeight: parent.height; }
            ScreenEdge { customX: parent.width; anchors.rightMargin: this.minusMargin; implicitHeight: parent.height; }
            ScreenEdge { customY: parent.height; anchors.bottomMargin: this.minusMargin; implicitWidth: parent.width; }
            Bar { customX: parent.width / 2; customY: 0; content: Clock {} }
            Bar { customX: parent.width; customY: 0; content: Battery {} }
            Bar {

                customX: parent.width / 2
                customY: parent.height

                content: StyledTextField {

                    implicitWidth: 300
                    implicitHeight: 30

                    echoMode: TextInput.Password
                    enabled: !ShellState.inputLock

                    Keys.onReturnPressed: { Services.Pam.submit(this.text); this.text = ""; }
                    Keys.onEscapePressed: this.text = ""
                }
            }
        }
    }
}
