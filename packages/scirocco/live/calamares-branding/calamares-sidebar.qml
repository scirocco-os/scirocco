import QtQuick 2.0;
import io.calamares.ui 1.0;

Rectangle {
    height: 52
    color: "#faf4ed"

    Row {
        anchors.centerIn: parent
        anchors.verticalCenterOffset: 6
        spacing: 2

        Repeater {
            model: ViewManager

            Rectangle {
                readonly property bool current: index === ViewManager.currentStepIndex
                readonly property bool done: index < ViewManager.currentStepIndex

                width: label.implicitWidth + 24
                height: 28
                radius: height / 2
                color: current ? "#ea9d34" : "transparent"

                Text {
                    id: label
                    anchors.centerIn: parent
                    // nextLabel refreshes the text when the language changes.
                    text: ViewManager.nextLabel && ViewManager.data(ViewManager.index(index, 0))
                    color: parent.current ? "#191724" : (parent.done ? "#575279" : "#9893a5")
                }
            }
        }
    }
}
