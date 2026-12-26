pragma ComponentBehavior: Bound
import QtQuick
import "custom"
import "../settings"

CustomRectangle {

    color: Settings.colors.surface

    radius: Settings.radius

    Behavior on x { CustomNumberAnimation {} }
    Behavior on y { CustomNumberAnimation {} }
    Behavior on opacity { CustomNumberAnimation {} }
}