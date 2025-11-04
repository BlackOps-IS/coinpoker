import QtQuick 2.12
import QtQuick.Layouts 1.3
import Poker 1.0

import "../Components"

Counter_button {
    Component.onCompleted: {
        state = "enabled"

        Poker.callbackLobby.setGameCount.connect(setCounter)
    }

    Component.onDestruction: {
        Poker.callbackLobby.setGameCount.disconnect(setCounter)
    }

    onCounterChanged: {
        Poker.callbackLobby.counter = counter
    }

    function setCounter(value) {
        counter = value
    }
}
