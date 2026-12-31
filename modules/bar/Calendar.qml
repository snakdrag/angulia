import QtQuick
import QtQuick.Controls
import Quickshell
import "../../components"
import "../../components/custom"
import "../../settings"

Button {
    id: _

    property real space: (Settings.space)

    implicitWidth: 400
    implicitHeight: _title.height + _week.height + _monthgrid.height + this.space * 2

    cursorShape: Qt.ArrowCursor

    background.color: "transparent"

    highlight.opacity: 0

    onWheel: event => {
    if (event.angleDelta.y > 0) _monthgrid.switchMonth(-1);
    else if (event.angleDelta.y < 0) _monthgrid.switchMonth(1);
    }

    SystemClock { id: _clock; precision: SystemClock.Hours; }

    Button {
        id: _title

        customX: parent.width / 2
        customY: 0
        implicitWidth: _text.width + parent.space * 2
        implicitHeight: _text.height + parent.space

        background.color: "transparent"

        onClicked: {
            _monthgrid.selected = _monthgrid.now;
            _monthgrid.monthChange = 0;
            _monthgrid.yearChange = 0;
        }

        StyledText {
            id: _text

            customX: parent.width / 2
            customY: parent.height / 2

            font.bold: true

            text: _monthgrid.title
        }
    }

    Button {

        customX: parent.width / 6
        customY: 0
        implicitWidth: parent.width / 6
        implicitHeight: _title.height

        background.color: "transparent"

        onClicked: _monthgrid.switchMonth(-1);

        StyledText { customX: parent.width / 2; customY: parent.height / 2; text: "<"; }
    }

    Button {

        customX: parent.width / 6 * 5
        customY: 0
        implicitWidth: parent.width / 6
        implicitHeight: _title.height

        background.color: "transparent"

        onClicked: _monthgrid.switchMonth(1);

        StyledText { customX: parent.width / 2; customY: parent.height / 2; text: ">"; }
    }

    DayOfWeekRow {
        id: _week

        y: CustomPosition.countY(
            _title.y + _title.height + this.height / 2 + parent.space,
            this.height, parent.height, this.anchors
        )
        implicitWidth: parent.width

        delegate: StyledText {

            required property string shortName

            text: this.shortName

            verticalAlignment: Text.AlignVCenter
            horizontalAlignment: Text.AlignHCenter
        }
    }

    MonthGrid {
        id: _monthgrid

        readonly property date now: (_clock.date)
        property date selected: (this.now)
        property int monthChange: (0)
        property int yearChange: (0)

        y: CustomPosition.countY(parent.height, this.height, parent.height, this.anchors)
        implicitWidth: parent.width
        implicitHeight: 250

        month: (this.selected.getMonth() + this.monthChange % 12 + 12) % 12
        year: this.selected.getFullYear() + this.yearChange

        spacing: parent.space / 1.5

        delegate: Item {

            required property var modelData
            readonly property bool isSelected: (
                this.modelData.date.getDate() === _monthgrid.selected.getDate() &&
                this.modelData.date.getMonth() === _monthgrid.selected.getMonth() &&
                this.modelData.date.getFullYear() === _monthgrid.selected.getFullYear()
            )
            readonly property bool isNow: (
                this.modelData.date.getDate() === _monthgrid.now.getDate() &&
                this.modelData.date.getMonth() === _monthgrid.now.getMonth() &&
                this.modelData.date.getFullYear() === _monthgrid.now.getFullYear()
            )

            opacity: this.modelData.month === _monthgrid.month ? 1: 0.5

            Button {

                implicitWidth: parent.width
                implicitHeight: parent.height

                cursorShape: Qt.ArrowCursor

                background.border.color: parent.isNow ? Settings.colors.primary: "transparent"
                background.border.width: 1
                background.color: parent.isSelected ? Settings.colors.primary: "transparent"

                highlight.opacity: 0

                onClicked: {
                    _monthgrid.selected = parent.modelData.date;
                    _monthgrid.monthChange = 0;
                    _monthgrid.yearChange = 0;
                }
            }
            StyledText {

                customX: parent.width / 2
                customY: parent.height / 2

                color: parent.isSelected ? Settings.colors.on_primary: Settings.colors.on_surface

                text: modelData.day
            }
        }

        function switchMonth(delta: int): void
        {
            if (this.month === 11 && delta > 0) this.yearChange = this.yearChange + 1;
            if (this.month === 0 && delta < 0) this.yearChange = this.yearChange - 1;
            this.monthChange = this.monthChange + delta;
        }
    }
}