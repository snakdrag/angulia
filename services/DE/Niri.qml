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

    Process {

        command: ["niri", "msg", "--json", "event-stream"]

        running: DesktopEnvironment.isNiri

        stdout: SplitParser { onRead: data => { _.dealEvent(JSON.parse(data)); } }
    }

    function dealEvent(event: var): void
    {
        if (event.WorkspacesChanged && Array.isArray(event.WorkspacesChanged.workspaces))
        {
            const data = event.WorkspacesChanged;
            this.workspaces = data.workspaces.slice().sort((a, b) => a.idx - b.idx);
            this.focusedWorkspace = this.workspaces.find(w => w.is_focused) ?? null;
        }

        if (event.WorkspaceActivated)
        {
            const data = event.WorkspaceActivated;
            this.workspaces = this.workspaces.map(ws => Object.assign(
            {}, ws, {
                is_active: ws.id === data.id,
                is_focused: ws.id === data.id
            }));
            this.focusedWorkspace = this.workspaces.find(w => w.is_focused) ?? null;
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