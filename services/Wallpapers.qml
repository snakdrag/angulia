pragma ComponentBehavior: Bound
pragma Singleton
import QtQuick
import Quickshell
import Qt.labs.folderlistmodel
import "../settings"

Singleton {
    id: _

    property list<var> wallpapers: []
    property FolderListModel folderModel: FolderListModel {
        folder: Qt.resolvedUrl(_.wallpaperFile.replace("~", Quickshell.env("HOME")))
        nameFilters: ["*.png", "*.jpg", "*.jpeg", "*.webp", ]
        showDirs: false
        sortField: FolderListModel.Name
        onStatusChanged: if (FolderListModel.Ready === status) _.updateWallpapers()
    }
    readonly property string wallpaperFile: (Settings.wallpaperFile)
    readonly property string currentWallpaper: (Settings.wallpaper)
    readonly property bool enableBackground: (Settings.enableBackground)

    function changeWallpaper(wallpaper: string): void
    {
        Settings.setWallpaper(wallpaper);
        if (Settings.colorscheme === "matugen")
            Quickshell.execDetached(["sh", "-c", "~/.config/quickshell/angulia/scripts/matugen.sh \"$0\"", wallpaper]);
    }

    function updateWallpapers()
    {
        this.wallpapers = []
        for (let i = 0; i < this.folderModel.count; i++)
        {
            let filePath = this.folderModel.get(i, "filePath")
            let fileName = this.folderModel.get(i, "fileName")

            this.wallpapers.push({ name: fileName, path: filePath, execute: function() { _.changeWallpaper(filePath); } })
        }
    }
    function search(text)
    {
        return [...this.wallpapers].filter(
            entry => {
            let i = 0;
            return [...text.toLowerCase()].every(
                char => (i = entry.name.toLowerCase().indexOf(char, i)) !== -1 && i++ >= 0
            )}
        ).sort((a, b) => a.name.localeCompare(b.name))
    }
}