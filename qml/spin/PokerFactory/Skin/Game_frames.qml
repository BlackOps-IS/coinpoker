import QtQuick 2.12
import Poker 1.0

import "../Shaders"

Item {
    id: root
    anchors.fill: parent

    Image {
        id: top_frame
        source: Poker.provider + "background/frame-top.png"
        property real offset: 0
        y: -offset + (776 - Poker.game_height)/2
        width: parent.width
        height: 132
        opacity: 0
    }

    Image {
        id: bottom_frame
        source: Poker.provider + "background/frame-btm.png"
        property real offset: 0
        y: parent.height - 126 + offset - (776 - Poker.game_height)
        width: parent.width
        height: 126
        opacity: 0
    }

    Component.onCompleted: {
        Poker.callbackGame.setState.connect(setState)
    }

    Component.onDestruction: {
        Poker.callbackGame.setState.disconnect(setState)
    }

    function setState(value) {
        if(!(value === "intro" || value === "game")) {
            value = ""
        }

        state = value
    }

    ParallelAnimation {
        id: intro_animation

        NumberAnimation {
            targets: [top_frame, bottom_frame]
            property: "opacity"
            from: 0
            to: 1
            duration: 500
        }

        NumberAnimation {
            targets: [top_frame, bottom_frame]
            properties: "offset"
            from: 128
            to: 0
            duration: 500
            easing.type: Easing.InOutBack
        }
    }

    ParallelAnimation {
        id: outro_animation

        NumberAnimation {
            targets: [top_frame, bottom_frame]
            property: "opacity"
            from: 1
            to: 0
            duration: 500
        }

        NumberAnimation {
            targets: [top_frame, bottom_frame]
            properties: "offset"
            from: 0
            to: 128
            duration: 500
            easing.type: Easing.InOutExpo
        }

        onFinished: {
            root.destroy()
        }
    }

    states: [
        State {
            name: ""
            StateChangeScript {
                script: {
                    if(intro_animation.running) {
                        intro_animation.complete()
                    }
                }
            }
        },
        State {
            name: "intro"
            StateChangeScript {
                script: {
                    if(!intro_animation.running) {
                        intro_animation.start()
                    }
                }
            }
        },
        State {
            name: "game"
            StateChangeScript {
                script: {
                    if(!intro_animation.running) {
                        intro_animation.complete()
                    }

                    if(!outro_animation.running) {
                        outro_animation.start()
                    }
                }
            }
        }
    ]
}


