pragma ComponentBehavior: Bound
pragma Singleton
import QtQuick
import Quickshell

Singleton {

    function countX(customX: real, width: real, parentWidth: real, anchors): real
    {
        return Math.max(anchors.leftMargin,
        Math.min(parentWidth - width - anchors.rightMargin,
        customX - (width - anchors.leftMargin + anchors.rightMargin) / 2));
    }
    function countY(customY: real, height: real, parentHeight: real, anchors): real
    {
        return Math.max(anchors.topMargin,
        Math.min(parentHeight - height - anchors.bottomMargin,
        customY - (height - anchors.topMargin + anchors.bottomMargin) / 2));
    }

    function countWidth(implicitWidth: real, parentWidth: real, anchors): real
    {
        return Math.min(implicitWidth, parentWidth - anchors.leftMargin - anchors.rightMargin);
    }
    function countHeight(implicitHeight: real, parentHeight: real, anchors): real
    {
        return Math.min(implicitHeight, parentHeight - anchors.topMargin - anchors.bottomMargin);
    }
}