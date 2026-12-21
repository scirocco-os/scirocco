import QtQuick 2.0;
import io.calamares.ui 1.0;

// The installer steps, as a bar above the pages: done, current, still to come.
Rectangle {
    height: 52
    color: "@BASE@"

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
                color: current ? "@GOLD@" : "transparent"

                Text {
                    id: label
                    anchors.centerIn: parent
                    text: display
                    color: parent.current ? "@ON_GOLD@" : (parent.done ? "@TEXT@" : "@DISABLED@")
                }
            }
        }
    }
}
