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
            source: "scirocco-logo.png"
            width: 96
            height: 96
            fillMode: Image.PreserveAspectFit
            anchors.centerIn: parent
        }
    }
}
