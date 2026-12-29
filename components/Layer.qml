import QtQuick
import QtQuick.Effects
import Quickshell
import Quickshell.Wayland

PanelWindow {
    id: _

    property bool keyboardFocus: (false)
    property int layer: (this.wlrLayer.Bottom)
    readonly property var wlrLayer: (
    {
        Overlay: WlrLayer.Overlay,
        Top: WlrLayer.Top,
        Bottom: WlrLayer.Bottom,
        Background: WlrLayer.Background
    })

    anchors.top: true
    anchors.left: true
    anchors.right: true
    anchors.bottom: true

    color: "transparent"

    exclusionMode: ExclusionMode.Ignore

    mask: Region { regions: _.contentItem.children.map(m => m?.region).filter(Boolean); }

    WlrLayershell.keyboardFocus: this.keyboardFocus ? WlrKeyboardFocus.Exclusive: WlrKeyboardFocus.None
    WlrLayershell.layer: this.layer
    WlrLayershell.namespace: (
        this.WlrLayershell.layer === WlrLayer.Overlay ? "overlay":
        this.WlrLayershell.layer === WlrLayer.Top ? "top":
        this.WlrLayershell.layer === WlrLayer.Bottom ? "bottom":
        this.WlrLayershell.layer === WlrLayer.Background ? "background":
        "unknown"
    )
}