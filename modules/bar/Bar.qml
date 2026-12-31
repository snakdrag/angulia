pragma ComponentBehavior: Bound
import QtQuick
import "../../components"

Panel {
    id: _

    property int orientation: (ListView.Horizontal)
    required property var module

    implicitWidth: this.space * 2 + this.module.implicitWidth
    implicitHeight: this.space * 2 + this.module.implicitHeight

    onModuleChanged: this.module.bar = _

    visible: this.module.implicitWidth > 0 && this.module.implicitHeight > 0

    Clip { Component.onCompleted: this.children = [_.module]; }
}