import QtQuick 2.12
import QtQuick.Layouts 1.3
import QtQuick.Timeline 1.0
import Poker 1.0

import "../Common"

Common_game_player_count {
    id: loader
    anchors.fill: parent
    visible: false

    Text {
        id: element
        color: "#ffffff"
        text: "%1/3".arg(counter)
        font.pixelSize: 400
        font.weight: Font.Bold
        font.family: Poker.poker_font.name
        styleColor: "#000000"
        fontSizeMode: Text.Fit
        verticalAlignment: Text.AlignVCenter
        horizontalAlignment: Text.AlignHCenter
        anchors.rightMargin: 25
        anchors.leftMargin: 25
        anchors.bottomMargin: 25
        anchors.topMargin: 25
        anchors.fill: parent
    }

    Component.onCompleted: {
        Poker.callbackGame.setState.connect(setState)
    }

    Component.onDestruction: {
        Poker.callbackGame.setState.disconnect(setState)
    }

    function setState(value) {
        if (!(value === "children")) {
            value = ""
        }

        state = value
    }

    states: [
        State {
            name: ""
            StateChangeScript {
                script: {
                    loader.visible = false
                }
            }
        },
        State {
            name: "children"
            StateChangeScript {
                script: {
                    loader.visible = true
                }
            }
        }
    ]
}
