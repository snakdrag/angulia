pragma ComponentBehavior: Bound
import "custom"

CustomItem {

    property real spacing: (0)
    readonly property StyledText topText: (_toptext)
    readonly property StyledText bottomText: (_bottomtext)

    implicitWidth: CustomPosition.countWidth(parent.width, parent.width, this.anchors)
    implicitHeight: (
        (this.topText.text === "" || this.bottomText.text === "" ? 0: this.spacing) +
        (this.topText.text === "" ? 0: this.topText.height) +
        (this.bottomText.text === "" ? 0: this.bottomText.height)
    )

    component Text: StyledText { customX: parent.width / 2; width: parent.width; maximumLineCount: 1; }
    Text { id: _toptext; customY: 0; font.bold: true; }
    Text { id: _bottomtext; customY: parent.height; }
}