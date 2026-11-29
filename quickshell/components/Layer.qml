import QtQuick // for Item
import Quickshell // for PanelWindow
import Quickshell.Wayland // for WlrLayershell and BackgroundEffect

PanelWindow {
    id: _

    property bool focus: (false)
    property int layer: (this.layers.Bottom)
    required property Item modules
    readonly property var layers: ({ Overlay: 0, Top: 1, Bottom: 2, Background: 3 })

    anchors.top: true
    anchors.left: true
    anchors.right: true
    anchors.bottom: true

    color: "transparent"

    exclusionMode: ExclusionMode.Ignore
    mask: Region { id: _region }
    // BackgroundEffect.blurRegion: Region { item: _.modules }
    WlrLayershell.keyboardFocus: this.focus ? WlrKeyboardFocus.Exclusive: WlrKeyboardFocus.None
    WlrLayershell.layer: (
        this.layer === this.layers.Overlay ? WlrLayer.Overlay:
        this.layer === this.layers.Top ? WlrLayer.Top:
        this.layer === this.layers.Bottom ? WlrLayer.Bottom:
        WlrLayer.Background
    )
    WlrLayershell.namespace: "angulia-" + (
        this.layer === this.layers.Overlay ? "overlay":
        this.layer === this.layers.Top ? "top":
        this.layer === this.layers.Bottom ? "bottom":
        this.layer === this.layers.Background ? "background":
        "unknown"
    )

    Component.onCompleted: setRegions()

    function setRegions()
    {
        _region.regions = [];
        for (let i = 0; i < this.modules.children.length; i++) {
            let module = this.modules.children[i];
            if (module && module.region) _region.regions.push(module.region);
        }
    }
}