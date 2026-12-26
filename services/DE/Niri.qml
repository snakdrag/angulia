pragma ComponentBehavior: Bound
pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: _

    readonly property string niriSocket: (Quickshell.env("NIRI_SOCKET") ?? "")
    readonly property list<string> command: ["niri", "msg", "--json", "event-stream"]

    property var focusedWorkspace: ({})
    property var workspaces: []

    readonly property int activeWorkspaceIndex: this.workspaces.findIndex(ws => ws.is_focused)

    Process { command: _.command; running: true; stdout: SplitParser { onRead: data => { _.dealEvent(JSON.parse(data)); } } }

    function dealEvent(event: var): void
    {
        function attachActivate(ws)
        {
            const target = (ws.name && ws.name.length > 0) ? ws.name : ws.idx
            return Object.assign({}, ws, {
            activate: function() { Quickshell.execDetached(["niri", "msg", "action", "focus-workspace", String(target)]) }})
        }
        function applyWorkspaces(list)
        {
            _.workspaces = list.slice().sort((a, b) => a.idx - b.idx).map(ws => attachActivate(ws));
            refreshFocused();
        }
        function refreshFocused()
        {
            let found = null
            for (let i = 0; i < workspaces.length; i++) {
                if (workspaces[i].is_focused)
                {
                    found = workspaces[i];
                    break;
                }
            }
            _.focusedWorkspace = found;
        }
        if (event.WorkspacesChanged && Array.isArray(event.WorkspacesChanged.workspaces))
        {
            applyWorkspaces(event.WorkspacesChanged.workspaces)
        }

        if (event.WorkspaceActivated)
        {
            this.workspaces = this.workspaces.map(ws => Object.assign({}, ws, {
            is_focused: ws.id === event.WorkspaceActivated.id}))
            refreshFocused()
        }
    }


    function logout(): void
    {
        Quickshell.execDetached(["sh", "-c", "niri msg action quit"]);
    }
}