pragma ComponentBehavior: Bound
pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io
import "../components/custom"

Singleton {

    readonly property var data: (JSON.parse(_settings.text()))
    readonly property var colors: (Colors)
    readonly property var font: (this.data.font)
    property real opacity: (this.data.opacity)
    property real radius: (this.data.radius)
    property real space: (this.data.space)
    property real edge: (this.data.edge)
    // property string image: (this.data.wallpaper)
    property string image: (this.colors.data.image)

    Behavior on opacity { CustomNumberAnimation {} }
    Behavior on radius { CustomNumberAnimation {} }
    Behavior on space { CustomNumberAnimation {} }
    Behavior on edge { CustomNumberAnimation {} }

    FileView {
        id: _settings
        path: Quickshell.env("HOME") + "/.config/quickshell/angulia/settings.json"
        blockLoading: true
        watchChanges: true
        onFileChanged: this.reload()
    }
}