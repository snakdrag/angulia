pragma ComponentBehavior: Bound
import "../../components"

Panel {
    id: _

    readonly property var menu: (ShellState.popupMenu || ShellState.menuData)

    z: 1
    customX: ShellState.popupCustomX
    customY: ShellState.popupCustomY
    implicitWidth: this.space * 2 + _menuData.implicitWidth
    implicitHeight: this.space * 2 + _menuData.implicitHeight

    exclusiveZoneIgnore: false

    visible: _menuData.count > 0 && ShellState.popupShow

    Clip {

        anchors.fill: parent
        anchors.margins: parent.space

        MenuData { id: _menuData; model: _.menu; }
    }
}
