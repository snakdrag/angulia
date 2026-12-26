pragma ComponentBehavior: Bound
import "custom"

CustomItem {

    property real spacing: (0)
    readonly property StyledText topText: (_toptext)
    readonly property StyledText bottomText: (_bottomtext)

    implicitWidth: parent.width - this.anchors.leftMargin - this.anchors.rightMargin
    implicitHeight: (
        (this.topText.text === "" || this.bottomText.text === "" ? 0: this.spacing) +
        (this.topText.text === "" ? 0: this.topText.height) +
        (this.bottomText.text === "" ? 0: this.bottomText.height)
    )

    StyledText {
        id: _toptext

        customX: parent.width / 2
        customY: 0
        width: parent.width

        font.bold: true

        maximumLineCount: 1
    }
    StyledText {
        id: _bottomtext

        customX: parent.width / 2
        customY: parent.height
        width: parent.width

        maximumLineCount: 1
    }
}