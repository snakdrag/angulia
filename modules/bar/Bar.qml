pragma ComponentBehavior: Bound
import QtQuick
import "../../components"

Panel {

    property int orientation: (ListView.Horizontal)
    required property var content

    implicitWidth: this.space * 2 + this.content.implicitWidth
    implicitHeight: this.space * 2 + this.content.implicitHeight

    onContentChanged: if (this.content.bar !== undefined) this.content.bar = this;

    visible: this.content.implicitWidth > 0 && this.content.implicitHeight > 0

    Clip { children: [parent.content]; }
}