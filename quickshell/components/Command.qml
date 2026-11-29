import QtQuick
import Quickshell

Item {
    property string icon: ("")
    property string name: ("")
    property string comment: ("")
    property list<string> command: []
    function execute()
    {
        Quickshell.execDetached(command)
    }
}