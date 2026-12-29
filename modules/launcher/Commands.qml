pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import "../../components"
import "../../services" as Services

StyledListView {
    id: _

    required property SearchBar searchbar
    readonly property list<var> commands: (
        [
    {
        icon: "system-reboot", name: "Reboot", comment: "Reboot system",
        execute() { Services.System.reboot(); } },
    {
        icon: "system-shutdown", name: "Poweroff", comment: "Shutdown system",
        execute() { Services.System.poweroff(); } },
    {
        icon: "system-log-out", name: "Logout", comment: "Logout system",
        execute() { Services.DesktopEnvironment.logout() }, },
    {
        icon: "preferences-desktop-wallpaper", name: "Wallpapers", comment: "Change the current wallpaper",
        execute() { _.searchbar.text = ">wallpapers "; }
    },
    ])

    card.width: 600
    card.height: 60

    iconSize: 40

    maxShowNum: 6

    values: _.search(this.searchbar.text.slice(1))

    onCountChanged: this.currentIndex = 0;

    delegate: Item {

        required property var modelData

        implicitWidth: _.card.width
        implicitHeight: _.card.height

        Card {

            anchors.fill: parent

            background.color: "transparent"

            image.implicitSize: _.iconSize
            image.iconSource: parent.modelData.icon

            dualLineText.anchors.margins: _.space
            dualLineText.spacing: _.spacing
            dualLineText.topText.text: parent.modelData.name
            dualLineText.bottomText.text: parent.modelData.comment

            onClicked: parent.act()
        }

        function act()
        {
            this.modelData.execute();
        }
    }

    function search(text: string): list<var>
    {
        function isSubsequence(source, query)
        {
            let pos = 0;
            for (const char of query.trim().toLowerCase())
            {
                pos = (source ?? "").toLowerCase().indexOf(char, pos) + 1;
                if (pos === 0) return false;
            }
            return true;
        }
        return this.commands.filter(
            (entry) => {return isSubsequence(entry.name, text) || isSubsequence(entry.comment, text);}
        ).sort((a, b) => a.name.localeCompare(b.name));
    }
}