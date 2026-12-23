import QtQuick
import QtQuick.Controls.Basic
import io.calamares.ui 1.0

// The last page, with the texts of the "finished" module and the logo.
// QML pages are not told about a language change: the texts depend on the label
// of the quit button, which changes on this page.
Rectangle {
    color: "#faf4ed"

    Text {
        id: message

        function successText() {
            return qsTranslate("FinishedPage",
                "<h1>All done.</h1><br/>"
                + "%1 has been installed on your computer.<br/>"
                + "You may now restart into your new system, or continue "
                + "using the %2 Live environment.", "@info")
                .arg(Branding.string(Branding.VersionedName))
                .arg(Branding.string(Branding.ProductName));
        }

        function failureText() {
            return qsTranslate("FinishedPage",
                "<h1>Installation Failed</h1><br/>"
                + "%1 has not been installed on your computer.<br/>"
                + "The error message was: %2.", "@info, %1 is product name with version")
                .arg(Branding.string(Branding.VersionedName))
                .arg(config.failureMessage || config.failureDetails);
        }

        anchors.top: parent.top
        anchors.topMargin: 40
        anchors.horizontalCenter: parent.horizontalCenter
        width: parent.width - 80
        // The Italian translation never closes its title.
        text: ViewManager.quitLabel
            && (config.failed ? failureText() : successText()).replace("</ h1>", "</h1>")
        textFormat: Text.RichText
        color: "#575279"
        wrapMode: Text.WordWrap
        horizontalAlignment: Text.AlignHCenter
    }

    Image {
        source: "scirocco-logo.png"
        width: 160
        height: 160
        fillMode: Image.PreserveAspectFit
        mipmap: true
        anchors.top: message.bottom
        anchors.bottom: restart.top
        anchors.bottomMargin: 48
        anchors.horizontalCenter: parent.horizontalCenter
    }

    CheckBox {
        id: restart

        visible: !config.failed
        // Without the marker of the shortcut key, as in "&Restart" or "(&R)".
        text: ViewManager.quitLabel
            && qsTranslate("FinishedPage", "&Restart now").replace(/\(&.\)|&/, "")
        checked: config.restartNowWanted
        onToggled: config.restartNowWanted = checked
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 24
        anchors.horizontalCenter: parent.horizontalCenter

        // The checkbox of stylesheet.qss.
        indicator: Rectangle {
            x: restart.leftPadding
            anchors.verticalCenter: parent.verticalCenter
            width: 16
            height: 16
            radius: 4
            color: restart.checked ? "#ea9d34" : "#fffaf3"
            border.color: restart.checked || restart.visualFocus ? "#ea9d34" : "#797593"

            Image {
                visible: restart.checked
                source: "check.svg"
                anchors.fill: parent
                anchors.margins: 1
            }
        }

        contentItem: Text {
            text: restart.text
            color: "#575279"
            leftPadding: restart.indicator.width + 8
            verticalAlignment: Text.AlignVCenter
        }
    }
}
