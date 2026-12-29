pragma ComponentBehavior: Bound
import QtQuick
import "../../services" as Services
import "../../components"

Panel {
    id: _

    property size input: ({ width: 400, height: 30, })
    property real iconSize: (40)

    customX: parent.width / 2
    customY: parent.height / 2
    implicitWidth: this.space * 2 + Screen.width / 4
    implicitHeight: this.space * 3 + this.input.height + _card.height

    exclusiveZoneIgnore: false

    visible: Services.Polkit.isActive

    onVisibleChanged: { _searchbar.text = ""; _searchbar.forceActiveFocus(); }

    Clip {

        anchors.fill: parent
        anchors.margins: _.space

        StyledTextField {
            id: _searchbar

            customX: parent.width / 2
            customY: parent.height
            implicitWidth: parent.width
            implicitHeight: _.input.height

            echoMode: TextInput.Password
            enabled: !Services.Polkit.lock

            placeholderText: Services.Polkit.inputPrompt

            Keys.onReturnPressed: {Services.Polkit.submit(this.text); this.text = "" }
            Keys.onEscapePressed: Services.Polkit.cancelAuthenticationRequest();
        }

        Button {
            id: _card

            customX: parent.width / 2
            customY: 0
            implicitWidth: parent.width
            implicitHeight: Math.max(_image.height, _text.height) + _.space * 2

            background.color: "transparent"

            StyledImage {
                id: _image

                customX: 0
                customY: parent.height / 2
                implicitSize: _.iconSize
                iconSource: Services.Polkit.iconName
            }
            StyledText {
                id: _text

                anchors.margins: _.space
                anchors.leftMargin: this.anchors.margins + (_image.visible ? _image.width + _image.anchors.leftMargin: 0)
                customX: parent.width / 2
                customY: parent.height / 2
                width: parent.width

                font.bold: true

                text: Services.Polkit.message

                wrapMode: Text.WordWrap
            }
            onClicked: Services.Polkit.cancelAuthenticationRequest();
        }
    }
}