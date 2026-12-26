pragma ComponentBehavior: Bound
import QtQuick
import "custom"
import "../settings"

CustomText {

    color: Settings.colors.on_surface

    font: Settings.font

    elide: Text.ElideRight

    horizontalAlignment: Text.AlignLeft

    wrapMode: Text.WrapAnywhere
}