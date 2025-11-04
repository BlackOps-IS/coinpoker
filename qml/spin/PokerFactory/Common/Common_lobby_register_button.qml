import QtQuick 2.10
import Poker 1.0

import "../Components"

Bounce_button {
    text: qsTr("Register")

    onClick: {
        if(typeof cpp != "undefined") {
            cpp.onRegister(Poker.callbackLobby.selected, Poker.callbackLobby.counter)
        }
    }

    Component.onCompleted: {
        onSelectedChanged()

        Poker.callbackLobby.onSelectedChanged.connect(onSelectedChanged)
    }

    Component.onDestruction: {
        Poker.callbackLobby.onSelectedChanged.disconnect(onSelectedChanged)
    }

    function onSelectedChanged() {
       clickable = Poker.callbackLobby.selected !== 0
    }
}
