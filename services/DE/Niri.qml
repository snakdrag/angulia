pragma ComponentBehavior: Bound
pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io
import "../"

Singleton {
    id: _

    property var focusedWorkspace: ({})
    property var workspaces: []

    readonly property int activeWorkspaceIndex: this.workspaces.findIndex(ws => ws.is_focused)

    Process {

        command: ["niri", "msg", "--json", "event-stream"]

        running: DesktopEnvironment.isNiri

        stdout: SplitParser { onRead: data => { _.dealEvent(JSON.parse(data)); } }
    }

    function dealEvent(event: var): void
    {
        function attachActivate(ws)
        {
            const target = (ws.name && ws.name.length > 0) ? ws.name : ws.idx
            return Object.assign({}, ws, {
            activate: function() { _.dispatch(["focus-workspace", String(target)]) }})
        }
        function applyWorkspaces(list): void
        {
            _.workspaces = list.slice().sort((a, b) => a.idx - b.idx).map(ws => attachActivate(ws));
            refreshFocused();
        }
        function refreshFocused(): void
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

    function dispatch(requests: list<string>): void
    {
        Quickshell.execDetached(["niri", "msg", "action", ...requests]);
    }

    function logout(): void
    {
        this.dispatch(["quit"]);
    }
}