import QtQuick

Rectangle {
    color: "#faf4ed"

    Image {
        source: "scirocco-logo.png"
        width: 160
        height: 160
        fillMode: Image.PreserveAspectFit
        mipmap: true
        anchors.centerIn: parent
        // As on the first and last pages.
        anchors.verticalCenterOffset: 66
    }
}
