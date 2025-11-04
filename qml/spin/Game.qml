import QtQuick 2.12
import Poker 1.0

import "PokerFactory"

Image {
    id: aspect
    width: Poker.game_width
    height: Poker.game_height
    source: ""
    sourceSize.width: Poker.game_width
    sourceSize.height: Poker.game_height
    fillMode: Image.PreserveAspectFit

    PokerFactory {
        id: pokerFactory

        onReady: {
            pokerFactory.createGameView(view)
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

        Poker.callbackGame.setScale(w, h)
    }

    Connections {
        ignoreUnknownSignals: true

        onSpinToId: {
            Poker.callbackGame.spinToId(id, duration)
        }

        onSetState: {
            Poker.callbackGame.setState(state)
        }

        onSetPlayerCount: {
            Poker.callbackGame.setPlayerCount(count)
        }

        onAddSpinItem: {
            Poker.callbackGame.addSpinItem(id, win, main)
        }

        onClearSpinItems: {
            Poker.callbackGame.clear()
        }

        onSetSpinId: {
            Poker.callbackGame.setSpinId(id)
        }

        onSetSpinRestore: {
            Poker.callbackGame.setSpinRestore(win)
        }

        onSetUnregisterVisible: {
            Poker.callbackGame.setUnregisterVisible(visible)
        }

        Component.onCompleted: {
            if(typeof cpp != "undefined") {
                target = cpp
                target.onCompleted()
            }
        }
    }

    Item {
        id: view
        anchors.fill: parent
        Component.onCompleted: {
            Poker.callbackGame.createSpinItem.connect(pokerFactory.createSpinItem)
        }

        Component.onDestruction: {
            Poker.callbackGame.createSpinItem.disconnect(pokerFactory.createSpinItem)
        }
    }

    Component.onCompleted: {
        pokerFactory.createGameDebug(aspect)
    }
}
