pragma ComponentBehavior: Bound
pragma Singleton
import Quickshell
import Quickshell.Services.Notifications

Singleton {

    // An implementation of the Desktop Notifications Specification for receiving notifications from external applications.
    // The server does not advertise most capabilities by default. See the individual properties for details.
    readonly property NotificationServer server: (_server)

    // All notifications currently tracked by the server.
    readonly property ObjectModel trackedNotifications: (this.server.trackedNotifications)

    // All trackedNotifications saved by the server.
    readonly property var historyNotifications: (this.server.historyNotifications)

    NotificationServer {
        id: _server

        property int maxHistoryCount: (200)

        // All trackedNotifications saved by the server.
        property var historyNotifications: []

        // // If the notification server should advertise that it supports inline replies. Defaults to false.
        // inlineReplySupported: true

        // // If notification body text should be advertised as supporting images as described in the specification Defaults to false.
        // // Note that returned notifications may still contain images if this property is false, as it is only a hint.
        // bodyImagesSupported: true

        // // If notification body text should be advertised as supporting hyperlinks as described in the specification Defaults to false.
        // // Note that returned notifications may still contain hyperlinks if this property is false, as it is only a hint.
        // bodyHyperlinksSupported: true

        // // If notification actions should be advertised as supporting the display of icons. Defaults to false.
        // actionIconsSupported: true

        // // Extra hints to expose to notification clients.
        // extraHints

        // // If notification actions should be advertised as supported by the notification server. Defaults to false.
        // actionsSupported: true

        // If notifications should be re-emitted when quickshell reloads. Defaults to true.
        // The Notification.lastGeneration flag will be set on notifications from the prior generation for further filtering/handling.
        keepOnReload: true

        // // If notification body text should be advertised as supporting markup as described in [the specification] Defaults to false.
        // // Note that returned notifications may still contain markup if this property is false, as it is only a hint. By default Text objects will try to render markup.
        // // To avoid this if any is sent, change Text.textFormat to PlainText.
        // bodyMarkupSupported: true

        // If notification body text should be advertised as supported by the notification server. Defaults to true.
        // Note that returned notifications are likely to return body text even if this property is false, as it is only a hint.
        bodySupported: true

        // // If the notification server should advertise that it can persist notifications in the background after going offscreen.
        // // Defaults to false.
        // persistenceSupported: true

        // // If the notification server should advertise that it supports images. Defaults to false.
        // imageSupported: true

        // // All notifications currently tracked by the server.
        // // ObjectModel<Notification>
        // readonly property ObjectModel trackedNotifications

        // Sent when a notification is received by the server.
        // If this notification should not be discarded, set its tracked property to true.
        onNotification: notification => { notification.tracked = true; this.historyNotificationsAppend(notification); }

        onMaxHistoryCountChanged: this.historyNotifications = this.maxHistoryNotifications(this.historyNotifications)

        function maxHistoryNotifications(temp: var): var
        {
            if (this.maxHistoryCount === 0)
                return [];
            if (this.maxHistoryCount > 0 && temp.length > this.maxHistoryCount)
                temp = temp.slice(temp.length - this.maxHistoryCount);
            return temp;
        }

        function historyNotificationsAppend(notification: Notification): void
        {
            let newNotification = {

                // An image associated with the notification.
                // This image is often something like a profile picture in instant messaging applications.
                image: notification.image,

                // The placeholder text/button caption for the inline reply.
                inlineReplyPlaceholder: notification.inlineReplyPlaceholder,

                // The sending application’s icon.
                // If none was provided, then the icon from an associated desktop entry will be retrieved. If none was found then "".
                appIcon: notification.appIcon,

                // The sending application’s name.
                appName: notification.appName,

                // If true, the notification will not be destroyed after an action is invoked.
                resident: notification.resident,

                // Actions that can be taken for this notification.
                actions: notification.actions,

                // // Time in seconds the notification should be valid for
                // expireTimeout: notification.expireTimeout,

                // If true, the notification should skip any kind of persistence function like a notification area.
                transient: notification.transient,

                body: notification.body,

                urgency: notification.urgency,

                // If this notification was carried over from the last generation when quickshell reloaded.
                // Notifications from the last generation will only be emitted if NotificationServer.keepOnReload is true.
                lastGeneration: notification.lastGeneration,

                // // If the notification is tracked by the notification server.
                // // Setting this property to false is equivalent to calling dismiss().
                // tracked: notification.tracked,

                // If true, the notification has an inline reply action.
                // A quick reply text field should be displayed and the reply can be sent using sendInlineReply().
                hasInlineReply: notification.hasInlineReply,

                // All hints sent by the client application as a javascript object. Many common hints are exposed via other properties.
                hints: notification.hints,

                // Id of the notification as given to the client.
                id: notification.id,

                // If actions associated with this notification have icons available.
                // See NotificationAction.identifier for details.
                hasActionIcons: notification.hasActionIcons,

                // The image associated with this notification, or "" if none.
                summary: notification.summary,

                // The name of the sender’s desktop entry or "" if none was supplied.
                desktopEntry: notification.desktopEntry,

                // // Destroy the notification and hint to the remote application that it was explicitly closed by the user.
                // dismiss() { notification.dismiss(); },

                // // Destroy the notification and hint to the remote application that it has timed out an expired.
                // expire() { notification.expire(); },

                // Send an inline reply to the notification with an inline reply action.
                // WARNING
                // This method can only be called if
                // hasInlineReply is true and the server has
                // NotificationServer.inlineReplySupported set to true.
                sendInlineReply(replyText) { notification.sendInlineReply(replyText); },
            };
            this.historyNotifications = this.maxHistoryNotifications([...this.historyNotifications, newNotification]);
        }

        function historyNotificationsRemove(index: int): void
        {
            this.historyNotifications = this.historyNotifications.filter((_, i) => i !== index);
        }

        function historyNotificationsClear(): void
        {
            this.historyNotifications = [];
        }
    }

    function historyNotificationsRemove(index: int): void
    {
        this.server.historyNotificationsRemove(index);
    }

    function historyNotificationsClear(): void
    {
        this.server.historyNotificationsClear();
    }
}