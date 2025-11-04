import QtQuick 2.12
import QtQuick.Layouts 1.3
import Poker 1.0

import "../Components"

Item {
    id: footer

    anchors.fill: parent
    height: 64

    property alias register_button: register_button
    property alias counter_button: counter_button

    Text {
        id: element1
        width: 300
        color: "#ffffff"
        text: qsTr("CHOOSE NUMBER OF GAMES: ")
        font.bold: true
        font.family: Poker.poker_font.name
        font.pixelSize: 20
        anchors.leftMargin: 16
        anchors.left: parent.left
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 16
        verticalAlignment: Text.AlignVCenter
    }

    Item {
        id: register_button
        x: 524
        y: 5
        height: 46
        width: 176
    }

    Item {
        id: counter_button
        width: 112
        height: 51
        anchors.leftMargin: 350
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.bottomMargin: 3
    }
}
