import QtQuick 2.12
import QtQuick.Layouts 1.3
import Poker 1.0

Item {
    id: header
    anchors.fill: parent
    width: Poker.lobby_width
    height: 64

    Text {
        id: element
        width: 300
        color: "#ffffff"
        text: qsTr("CHOOSE BUY-IN: ")
        font.family: Poker.poker_font.name
        font.bold: true
        anchors.left: parent.left
        anchors.leftMargin: 16
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 16
        anchors.top: parent.top
        anchors.topMargin: 16
        verticalAlignment: Text.AlignVCenter
        font.pixelSize: 20
    }
}
