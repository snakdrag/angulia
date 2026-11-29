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
        onNotification: notification => {
        notification.tracked = true;
        _.history = [..._.history, {
        image: notification.image,
        appIcon: notification.appIcon,
        summary: notification.summary,
        body: notification.body,
        urgency: notification.urgency,
        actions: notification.actions }]; }
    }

    function remove(index)
    {
        this.history = this.history.filter((_, i) => i !== index);
    }
}