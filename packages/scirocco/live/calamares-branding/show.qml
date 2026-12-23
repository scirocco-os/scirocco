import QtQuick;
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
            width: 160
            height: 160
            fillMode: Image.PreserveAspectFit
            mipmap: true
            anchors.centerIn: parent
            // The same place as on the first and last pages.
            anchors.verticalCenterOffset: 26
        }
    }
}
