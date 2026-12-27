pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import "../../services" as Services
import "../../components"
import "../../settings"

PathView {
    id: _

    required property SearchBar searchbar

    property size card: ({ width: Screen.width / 6, height: Screen.height / 6, })

    property real radius: (Settings.radius)
    property real space: (Settings.space)
    property real spacing: (Settings.space * 1.5)
    property int maxShowNum: (5)
    property list<var> values: Services.Wallpapers.search(this.searchbar.text.split(" ").slice(1).join(" "))

    onCountChanged: this.setIndex()
    onHeightChanged: this.setIndex()

    implicitWidth: (
        (this.card.width + this.spacing) *
        Math.min(Math.max(this.count % 2 === 0 && this.count > 1 ? this.count - 1: this.count, 1), this.maxShowNum) -
        this.spacing + this.space * 2
    )
    implicitHeight: this.card.height + this.space * 2

    pathItemCount: Math.max(Math.min(this.count % 2 === 0 ? this.count - 1: this.count, this.maxShowNum), 1)
    cacheItemCount: 4

    model: ScriptModel { values: _.values }

    snapMode: PathView.SnapToItem
    preferredHighlightBegin: 0.5
    preferredHighlightEnd: 0.5
    highlightRangeMode: PathView.StrictlyEnforceRange

    onCurrentIndexChanged: Qt.callLater(()=>{this.currentItem?.modelData?.execute();})

    MouseArea {

        z: -1
        anchors.fill: parent

        onWheel: event => {
        if (event.angleDelta.y > 0) parent.decrementCurrentIndex();
        else if (event.angleDelta.y < 0) parent.incrementCurrentIndex();
        }
    }

    delegate: Item {

        required property var modelData
        required property int index

        implicitWidth: _main.width
        implicitHeight: _main.height

        Card {
            id: _main

            implicitWidth: _.card.width + (parent.index === _.currentIndex ? _.space * 2: 0)
            implicitHeight: _.card.height + (parent.index === _.currentIndex ? _.space * 2: 0)
            width: this.implicitWidth
            height: this.implicitHeight

            background.color: "transparent"

            image.anchors.margins: 0
            image.width: parent.width
            image.height: parent.height
            image.source: parent.modelData.path
            image.sourceSize.width: _.card.width + _.space * 2
            image.sourceSize.height: _.card.height + _.space * 2
            image.fillMode: Image.PreserveAspectCrop

            onClicked: parent.act()
        }

        function act()
        {
            this.modelData.execute();
            ShellState.close();
        }
    }

    path: Path {
        startY: _.height / 2

        PathAttribute {
            name: "z"
            value: 0
        }
        PathLine {
            x: _.width / 2
            relativeY: 0
        }
        PathAttribute {
            name: "z"
            value: 1
        }
        PathLine {
            x: _.width
            relativeY: 0
        }
    }

    function setIndex(): void
    {
        Qt.callLater(
            () => {
            const target = Math.max(this.values.findIndex(w => w.path === Settings.image) || 0, 0);
            this.currentIndex = target;
            this.positionViewAtIndex(target, PathView.Center);
        })
    }
}