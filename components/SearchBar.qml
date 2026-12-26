pragma ComponentBehavior: Bound

StyledTextField {
    id: _

    leftPadding: _searchicon.width
    rightPadding: _closeicon.width

    StyledRectangle {
        id: _searchicon

        customX: 0
        customY: parent.height / 2
        implicitWidth: parent.height
        implicitHeight: parent.height

        color: "transparent"

        radius: parent.radius

        StyledText { anchors.centerIn: parent; color: _.color; text: "\uea6d" }
    }

    Button {
        id: _closeicon

        customX: parent.width
        customY: parent.height / 2
        implicitWidth: parent.text === "" ? 0: parent.height
        implicitHeight: parent.text === "" ? 0: parent.height

        highlight.color: parent.color

        opacity: parent.text === "" ? 0: 1

        background.color: "transparent"
        background.radius: parent.radius

        onClicked: parent.text = ""

        StyledText { anchors.centerIn: parent; color: _.color; text: "\uea76" }
    }
}