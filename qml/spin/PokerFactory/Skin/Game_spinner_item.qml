import QtQuick 2.4
import Poker 1.0

import "../Common"

Common_game_spinner_item {
    id: root
    property alias pixelSize: element.font.pixelSize

    Image {
        sourceSize.height: 100
        sourceSize.width: 300
        fillMode: Image.PreserveAspectFit
        anchors.fill: parent
        source: Poker.provider + "buttons/spin.png"

        Text {
            id: element
            color: "#ffffffff"
            text: ""
            font.bold: true
            anchors.bottomMargin: 16
            anchors.topMargin: 16
            anchors.leftMargin: 55
            anchors.rightMargin: 55
            anchors.fill: parent
            renderType: Text.QtRendering
            font.family: Poker.poker_font.name
            fontSizeMode: Text.Fit
            verticalAlignment: Text.AlignVCenter
            horizontalAlignment: Text.AlignHCenter
            font.pixelSize: 400
        }
    }

    onWinTextChanged: {
        element.text = winText
    }
}
