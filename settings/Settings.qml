pragma ComponentBehavior: Bound
pragma Singleton
import Quickshell
import Quickshell.Io

Singleton {

    readonly property var data: (_adapter)
    readonly property var colors: (Colors)
    readonly property var font: (this.data.font)
    readonly property bool enableBackground: (this.data.enableBackground)
    readonly property real opacity: (this.data.opacity)
    readonly property real radius: (this.data.radius)
    readonly property real space: (this.data.space)
    readonly property real edge: (this.data.edge)
    readonly property string wallpaper: (this.data.wallpaper)
    readonly property string wallpaperFile: (this.data.wallpaperFile)
    readonly property string colorscheme: (this.data.colorscheme)

    function setWallpaper(path: string): void
    {
        if (path !== undefined) this.data.wallpaper = path;
        _fileview.writeAdapter();
    }

    FileView {
        id: _fileview
        path: Quickshell.env("HOME") + "/.config/quickshell/angulia/settings.json"
        blockLoading: true
        watchChanges: true
        onFileChanged: this.reload()

        adapter: JsonAdapter {
            id: _adapter

            property string wallpaperFile: ("~/Pictures/Wallpapers")
            property string wallpaper: ("")
            property string colorscheme: ("matugen")
            property var font: ({ "family": "Inter", "pixelSize": 12, })
            property real radius: (15)
            property real opacity: (1)
            property real space: (10)
            property real edge: (10)
            property bool enableBackground: (true)
        }
    }
}