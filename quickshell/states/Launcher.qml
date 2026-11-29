pragma Singleton
import Quickshell
import "../components"
import "../services" as Services
import "../../settings"

Singleton {
    id: _

    property bool open: (false)
    readonly property ObjectModel applications: (Services.DesktopEntries.applications)

    GlobalShortcut {
        name: "launcher"
        onCalled: _.toggle()
    }

    property list<Command> commands: [
    Command {
        icon: "system-reboot"
        name: "Reboot"
        comment: "Reboot system"
        command: ["systemctl", "reboot"]
    },
    Command {
        icon: "system-shutdown"
        name: "Shutdown"
        comment: "Shutdown system"
        command: ["systemctl", "poweroff"]
    },
    Command {
        icon: "system-log-out"
        name: "Logout"
        comment: "Logout system"
        command: ["sh", "-c", "hyprctl dispatch 'hl.dsp.exit()'"]
    },
    Command {
        icon: "preferences-desktop-wallpaper"
        name: "Wallpapers"
        comment: "Change the current wallpaper"
        command: [ "sh", "-c", "hyprctl dispatch 'hl.dsp.global(\"angulia:wallpapers\")'"]
        function execute()
        {
            Quickshell.execDetached(command)
        }
    }]

    function close()
    {
        this.open = false
    }
    function toggle()
    {
        if (this.open) this.close();
        else
        {
            this.open = true
        }
    }
    function search(text)
    {
        if (text === "") return [];
        if (text[0] === ">")
        {
            return [...this.commands].filter(
                entry => {
                let i = 0;
                return [...text.slice(1).toLowerCase()].every(
                    char => (i = entry.name.toLowerCase().indexOf(char, i)) !== -1 && i++ >= 0
                )}
            )
        }
        return Services.DesktopEntries.search(text);
    }
}