pragma ComponentBehavior: Bound
import QtQuick
import Quickshell.Wayland
import "../../services" as Services
import "../../components"
import "../background"
import "../drawer"
import "../bar"

WlSessionLock {
    id: _

    locked: ShellState.lock

    WlSessionLockSurface {

        Background {}
        Drawer {

            Clock {}
            Panel {

                customX: parent.width / 2
                customY: parent.height
                implicitWidth: 300
                implicitHeight: 50

                Clip {

                    anchors.fill: parent
                    anchors.margins: parent.space

                    StyledTextField {

                        implicitWidth: parent.width
                        implicitHeight: parent.height

                        echoMode: TextInput.Password
                        enabled: !ShellState.inputLock

                        Keys.onReturnPressed: { Services.Pam.submit(this.text); this.text = ""; }
                        Keys.onEscapePressed: this.text = ""
                    }
                }
            }
        }
    }
}
