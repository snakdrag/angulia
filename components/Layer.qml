import QtQuick
import QtQuick.Effects
import Quickshell
import Quickshell.Wayland

PanelWindow {
    id: _

    property bool keyboardFocus: (false)
    property int layer: (this.wlrLayer.Bottom)
    property Region blurRegion: Region { }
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

    mask: Region {}

    BackgroundEffect.blurRegion: this.blurRegion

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