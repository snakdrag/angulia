pragma ComponentBehavior: Bound
import "../../components"

Panel {

    readonly property var content: (ShellState.popupContent)

    z: 1
    customX: this.content?.customX ?? 0
    customY: this.content?.customY ?? 0
    implicitWidth: this.space * 2 + this.content?.implicitWidth
    implicitHeight: this.space * 2 + this.content?.implicitHeight

    exclusiveZoneIgnore: false

    visible: this.content?.implicitWidth > 0 && this.content?.implicitHeight > 0 && ShellState.popupShow

    Clip { children: [parent.content] }
}
