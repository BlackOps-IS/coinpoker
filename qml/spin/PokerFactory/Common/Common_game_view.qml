import QtQuick 2.12
import QtQuick.Layouts 1.3
import Poker 1.0
import Qt5Compat.GraphicalEffects

Item {
    width: Poker.game_width
    height: Poker.game_height
    anchors.fill: parent

    property alias background: background
    property alias content: content

    function rescale(w, h) {
        content.scale = Math.min(w, h)
        background.scale = Math.min(w, h)
    }

    Item {
        id: background
        anchors.fill: parent
    }

    Item {
        id: content
        anchors.fill: parent
    }

    Component.onCompleted: {
        Poker.callbackGame.setScale.connect(rescale)
        Poker.callbackGame.setState.connect(setState)
    }

    Component.onDestruction: {
        Poker.callbackGame.setScale.disconnect(rescale)
        Poker.callbackGame.setState.disconnect(setState)
    }

    onStateChanged: {
        Poker.callbackGame.setState(state)

        if(typeof cpp != "undefined") {
            cpp.onState(state)
        }
    }

    function setState(value) {
        state = value
    }

    states: [
        State {
            name: ""
        },
        State {
            name: "intro"
        },
        State {
            name: "children"
        },
        State {
            name: "spin"
        },
        State {
            name: "game"
        }
    ]
}
