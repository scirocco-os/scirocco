import QtQuick 2.0;
import calamares.slideshow 1.0;

Presentation {
    id: presentation

    // Slides sit inside a margin of the presentation.
    Rectangle {
        anchors.fill: parent
        color: "#faf4ed"
    }

    Slide {
        Image {
            id: logo
            source: "scirocco-logo.png"
            width: 96
            height: 96
            fillMode: Image.PreserveAspectFit
            anchors.centerIn: parent
            anchors.verticalCenterOffset: -48
        }

        Text {
            anchors.top: logo.bottom
            anchors.topMargin: 24
            anchors.horizontalCenter: parent.horizontalCenter
            width: 560
            text: qsTr("Installing Scirocco.<br/>"
                + "The rest of the installation is automated and should complete in a few minutes.")
            color: "#575279"
            wrapMode: Text.WordWrap
            horizontalAlignment: Text.AlignHCenter
        }
    }
}
