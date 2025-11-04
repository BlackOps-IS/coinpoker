import QtQuick 2.12
import Poker 1.0

import "../Shaders"

Item {
    id: root
    anchors.fill: parent
    width: 1006
    height: 768

    Image {
        id: hud_top
        width: parent.width
        height: 102
        anchors.verticalCenterOffset: -210
        anchors.horizontalCenterOffset: 0
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter
        source: Poker.provider + "background/hud_top.png"
    }

    Image {
        id: hud_bottom
        width: parent.width
        height: 121
        anchors.verticalCenterOffset: 65
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter
        source: Poker.provider + "background/hud_bottom.png"
    }

    Image {
        id: hud_middle
        width: 1006
        height: 176
        sourceSize.height: 176
        fillMode: Image.PreserveAspectCrop
        clip: true
        anchors.verticalCenterOffset: -55
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter
        source: Poker.provider + "background/hud_middle.png"

        Game_player_count {
            anchors.rightMargin: 300
            anchors.leftMargin: 300
            anchors.fill: parent
        }

        Game_spinner {
            anchors.bottomMargin: 19
            anchors.topMargin: 23
            anchors.rightMargin: 325
            anchors.leftMargin: 325
            anchors.fill: parent
        }
    }

    function setState(value) {
        state = value
    }

    onStateChanged: {
        if(state !== "intro" && intro_animation.running) {
            intro_animation.complete()
        }

        if(state !== "game" && outro_animation.running) {
            outro_animation.complete()
        }

        if(state === "") {
            root.opacity = 0
        }
        else {
            root.opacity = 1
        }
    }

    Component.onCompleted: {
        Poker.callbackGame.setState.connect(setState)

        root.opacity = 0
    }

    Component.onDestruction: {
        Poker.callbackGame.setState.disconnect(setState)
    }

    ParallelAnimation {
        id: intro_animation
        NumberAnimation {
            target: hud_middle
            property: "width"
            from: 0
            to: 1006
            duration: 1000
        }

        NumberAnimation {
            target: hud_middle
            properties: "opacity"
            from: 0
            to: 1
            duration: 750
        }

        SequentialAnimation {
            id: intro_blink_animation

            property real pause_interval: 50

            ScriptAction {
                script: {
                    hud_top.opacity = hud_bottom.opacity = 1.0
                }
            }
            PauseAnimation {
                duration: intro_blink_animation.pause_interval
            }
            ScriptAction {
                script: {
                     hud_top.opacity = hud_bottom.opacity = 0.0
                }
            }
            PauseAnimation {
                duration: intro_blink_animation.pause_interval
            }
            ScriptAction {
                script: {
                    hud_top.opacity = hud_bottom.opacity = 1.0
                }
            }
            PauseAnimation {
                duration: intro_blink_animation.pause_interval
            }
            ScriptAction {
                script: {
                     hud_top.opacity = hud_bottom.opacity = 0.0
                }
            }
            PauseAnimation {
                duration: intro_blink_animation.pause_interval
            }
            ScriptAction {
                script: {
                    hud_top.opacity = hud_bottom.opacity = 1.0
                }
            }
            PauseAnimation {
                duration: intro_blink_animation.pause_interval
            }
            ScriptAction {
                script: {
                     hud_top.opacity = hud_bottom.opacity = 0.0
                }
            }
            PauseAnimation {
                duration: intro_blink_animation.pause_interval
            }
            ScriptAction {
                script: {
                    hud_top.opacity = hud_bottom.opacity = 1.0
                }
            }
        }

        onFinished: {
            Poker.callbackGame.setState("children")
        }
    }

    ParallelAnimation {
        id: outro_animation
        NumberAnimation {
            target: hud_middle
            property: "width"
            from: 1006
            to: 0
            duration: 500
        }

        NumberAnimation {
            targets: [hud_top, hud_middle, hud_bottom]
            properties: "opacity"
            from: 1
            to: 0
            duration: 500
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

                }
            }
        },

        State {
            name: "intro"

            StateChangeScript {
                script: {
                    intro_animation.start()
                }
            }
        },

        State {
            name: "children"
        },

        State {
            name: "spin"
        },

        State {
            name: "game"

            StateChangeScript {
                script: {
                    outro_animation.start()
                }
            }
        }
    ]
}
