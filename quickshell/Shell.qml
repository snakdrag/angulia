import QtQuick // for Item
import "components"
import "modules" as Modules
import "states" as States

Root {
    id: root

    modules: [
        ..._edge.children,
        ..._top.contentItem.children,
    ]

    Modules.LockScreen {}
    Layer {
        id: _top

        layer: this.layers.Top
        focus: States.Launcher.open || States.Polkit.open
        contentItem.opacity: 0.8

        Modules.Close {
            show: (
                States.NotificationHistory.open ||
                States.Launcher.open ||
                States.Polkit.open ||
                States.Popup.open
            )
        }
        Modules.NotificationHistory {}
        Modules.Notifications {}
        Modules.Launcher {}
        Modules.Polkit {}
        Modules.Clock {}
        Modules.Edge { id: _edge }
        Modules.Popup {}
        Modules.SystemTray {}
    }
    Layer {
        layer: this.layers.Background
        Modules.Background {}
    }
}