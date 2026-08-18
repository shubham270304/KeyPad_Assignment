import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Dialog {
    id: alphabetPopup

    width: 180
    height: 80
    anchors.centerIn: parent
    modal: true

    Overlay.modal: Rectangle {
        color: "transparent"
    }

    background: Rectangle {
        color: "#1f1f1f"
    }

    property string letters: ""

    signal letterSelected(string letter)

    contentItem: RowLayout {
        spacing: 8

        Repeater {
            model: alphabetPopup.letters.length

            delegate: KeyButton {
                text: alphabetPopup.letters.charAt(index)

                Layout.fillWidth: true
                Layout.fillHeight: true

                onClicked: {
                    alphabetPopup.letterSelected(text)
                    alphabetPopup.close()
                }
            }
        }
    }
}