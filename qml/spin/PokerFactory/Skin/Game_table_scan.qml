import QtQuick 2.12
import Poker 1.0

import "../Components"

Item {
    id: root
    anchors.fill: parent

    property var player: null

    Component.onCompleted: {
        Poker.callbackGame.setState.connect(setState)
    }

    Component.onDestruction: {
        Poker.callbackGame.setState.disconnect(setState)
    }

    function setState(value) {
        if(value !== "children") {
            value = ""
        }

        state = value
    }

    function play() {
        stop()

        var component = Qt.createComponent("Game_table_video.qml")

        if (component.status === Component.Ready) {
            player = component.createObject(root)
        }
    }

    function stop() {
        if(player !== null) {
            player.visible = false
            player.destroy()
            player = null
        }
    }

    states: [
        State {
            name: ""
            StateChangeScript {
                script: {
                    stop()
                }
            }
        },
        State {
            name: "children"

            StateChangeScript {
                script: {
                    play()
                }
            }
        }
    ]
}
