import QtQuick
import QtQuick.Effects
import Quickshell
import Quickshell.Wayland

PanelWindow {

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

    mask: Region { id: _region; }

    WlrLayershell.keyboardFocus: this.keyboardFocus ? WlrKeyboardFocus.Exclusive: WlrKeyboardFocus.None
    WlrLayershell.layer: this.layer
    WlrLayershell.namespace: (
        this.WlrLayershell.layer === WlrLayer.Overlay ? "overlay":
        this.WlrLayershell.layer === WlrLayer.Top ? "top":
        this.WlrLayershell.layer === WlrLayer.Bottom ? "bottom":
        this.WlrLayershell.layer === WlrLayer.Background ? "background":
        "unknown"
    )

    Component.onCompleted: {
        for (const m of this.contentItem.children)
        {
            if (m?.region ?? false) _region.regions.push(m.region);
        }
    }
}