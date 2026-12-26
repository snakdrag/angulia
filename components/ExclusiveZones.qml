pragma ComponentBehavior: Bound
pragma Singleton
import Quickshell
import Quickshell.Wayland

Singleton {
    id: _

    property real top: (0)
    property real left: (0)
    property real right: (0)
    property real bottom: (0)
    property var modules: []

    component ExclusiveZone:
    PanelWindow {
        implicitWidth: 0
        implicitHeight: 0
        WlrLayershell.namespace: "exclusion"
    }

    ExclusiveZone { anchors.top: true; exclusiveZone: _.top; }
    ExclusiveZone { anchors.left: true; exclusiveZone: _.left; }
    ExclusiveZone { anchors.right: true; exclusiveZone: _.right; }
    ExclusiveZone { anchors.bottom: true; exclusiveZone: _.bottom; }

    function set()
    {
        Qt.callLater(
            () => {
            let _t = 0, _l = 0, _r = 0, _b = 0;
            for (const m of this.modules)
            {
                if (m && m.visible && m.exclusiveZoneIgnore)
                {
                    let mT = m.anchors.topMargin + m.height;
                    let mL = m.anchors.leftMargin + m.width;
                    let mR = m.anchors.rightMargin + m.width;
                    let mB = m.anchors.bottomMargin + m.height;
                    if (_t < mT && m.isTop) _t = mT;
                    if (_l < mL && m.isLeft) _l = mL;
                    if (_r < mR && m.isRight) _r = mR;
                    if (_b < mB && m.isBottom) _b = mB;
                }
            }
            this.top = _t;
            this.left = _l;
            this.right = _r;
            this.bottom = _b;
        })
    }
}