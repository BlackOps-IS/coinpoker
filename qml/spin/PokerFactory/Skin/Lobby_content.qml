import QtQuick 2.12
import QtQuick.Layouts 1.3
import Poker 1.0

import "../Components"
import "../Common"

Common_lobby_content {

    Lobby_arrow {
        id: arrow_up
        anchors.fill: parent

        onClicked: {
            Poker.callbackLobby.moveUp()
        }

        Component.onCompleted: {
            parent = lobby_arrow_up

            Poker.callbackLobby.setState.connect(setState)
        }

        Component.onDestruction: {
            Poker.callbackLobby.setState.disconnect(setState)
        }

        function setState(value) {
            state = value
        }
    }

    Lobby_arrow {
        id: arrow_down
        anchors.fill: parent

        onClicked: {
            Poker.callbackLobby.moveDown()
        }

        Component.onCompleted: {
            parent = lobby_arrow_down

            Poker.callbackLobby.setState.connect(setState)
        }

        Component.onDestruction: {
            Poker.callbackLobby.setState.disconnect(setState)
        }

        function setState(value) {
            state = value
        }
    }
}
