import QtQuick

// The page shown during the installation.
Rectangle {
    color: "#faf4ed"

    Image {
        source: "scirocco-logo.png"
        width: 160
        height: 160
        fillMode: Image.PreserveAspectFit
        mipmap: true
        anchors.centerIn: parent
        // The same place as on the first and last pages.
        anchors.verticalCenterOffset: 66
    }
}
