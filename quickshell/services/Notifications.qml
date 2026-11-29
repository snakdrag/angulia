pragma Singleton
import QtQuick
import Quickshell // for Singleton
import Quickshell.Services.Notifications

Singleton {
    id: _

    property var history: []
    readonly property NotificationServer server: (_server)
    readonly property var urgency: (NotificationUrgency)
    readonly property var closeReason: (NotificationCloseReason)
    readonly property QtObject trackedNotifications: (this.server.trackedNotifications)

    NotificationServer {
        id: _server
        onNotification: notification => { notification.tracked = true; _.history = [..._.history, notification]; }
    }

    function remove(item)
    {
        this.history = this.history.filter(entry => entry !== item);
    }
}