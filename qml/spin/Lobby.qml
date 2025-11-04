import QtQuick 2.12
import Poker 1.0

import "PokerFactory"

Image {
    id: aspect
    source: ""
    sourceSize.height: Poker.lobby_height
    sourceSize.width: Poker.lobby_width
    width: Poker.lobby_width
    height: Poker.lobby_height
    fillMode: Image.PreserveAspectFit

    PokerFactory {
        id: pokerFactory

        onReady: {
            pokerFactory.createLobbyView(view)
        }
    }

    onWidthChanged: {
        rescale()
    }

    onHeightChanged: {
        rescale()
    }

    function rescale() {
        var w = width/sourceSize.width
        var h = height/sourceSize.height

        Poker.callbackLobby.setScale(w, h)
    }

    Connections {
        ignoreUnknownSignals: true

        onAddSpinItems: {
            Poker.callbackLobby.addItemsJson(json)
        }
        onSetState: {
            Poker.callbackLobby.setState(state)
        }
        onSetGameCount: {
            Poker.callbackLobby.setGameCount(count)
        }

        onSetConfigsWaiting: {
            try {
                Poker.callbackLobby.clearConfigWaiting()

                var result = JSON.parse(json)

                for(var i = 0; i < result.length; i++) {
                    Poker.callbackLobby.setConfigWaiting(result[i].configId, result[i].tableCount)
                }
            } catch(e) {
                console.log(e);
            }
        }

        Component.onCompleted: {
            if(typeof cpp != "undefined") {
                target = cpp
            }
        }
    }

    Item {
        id: view
        anchors.fill: parent
        Component.onCompleted: {
            Poker.callbackLobby.createBuyin.connect(pokerFactory.createBuyinItem)
        }

        Component.onDestruction: {
            Poker.callbackLobby.createBuyin.disconnect(pokerFactory.createBuyinItem)
        }
    }

    Component.onCompleted: {
        pokerFactory.createLobbyDebug(aspect)
    }
}




























































































































































































