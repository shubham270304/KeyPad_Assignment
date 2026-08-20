import QtQuick
import QtQuick.Controls

Button {
    implicitHeight: 45

    background: Rectangle {
        color: "#eeeeee"
        radius: 6
        border.color: "#aaaaaa"
    }

    contentItem: Text {
        text: parent.text
        color: "#222222"
        font.bold: true
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }
}