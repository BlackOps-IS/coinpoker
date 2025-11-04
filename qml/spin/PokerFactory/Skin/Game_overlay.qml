import QtQuick 2.12
import Poker 1.0

import "../Common"
import "../Shaders"

Item {
    anchors.fill: parent

    property var target_w: 1008
    property var target_h: 776

    Game_spinner_item {
        id: win_item
        pixelSize: 25
        width: 300
        height: 100
        winMain: false
        anchors.rightMargin: 8
        anchors.bottomMargin: 609
        anchors.topMargin: 41
        anchors.leftMargin: 873
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        opacity: 0.0

        function setWin(value) {
            winText = value
            stateVisible = true
        }

        Component.onCompleted: {
            Poker.callbackGame.setSpinRestore.connect(setWin)
        }

        Component.onDestruction: {
            Poker.callbackGame.setSpinRestore.disconnect(setWin)
        }

        layer.enabled: Poker.shaders
        layer.effect: Displace_shader {

        }

        property bool stateVisible: false

        states: [
            State {
                when: win_item.stateVisible
                PropertyChanges
                {   target: win_item
                    opacity: 1.0
                }
            },
            State {
                when: !win_item.stateVisible
                    PropertyChanges {
                        target: win_item
                        opacity: 0.0
                    }
            }
        ]
        transitions: [
            Transition {
                NumberAnimation {
                    property: "opacity"
                    duration: 500
                    easing.type: Easing.InOutBack
                }
            }
        ]
    }

    Common_lobby_unregister_button {
        id: unregister_button
        width: 180
        height: 50
        anchors.right: parent.right
        anchors.rightMargin: 10
        anchors.bottom: parent.bottom
        x: 800
        y: 695
        anchors.bottomMargin: 80
        anchors.leftMargin: 650

        opacity: 0

        Image {
            anchors.topMargin: 2
            anchors.bottomMargin: -2
            anchors.fill: parent
            source: Poker.provider + "buttons/register.png"
            parent: unregister_button.button_img_hover
        }

        layer.enabled: Poker.shaders
        layer.effect: Displace_shader {

        }

        Item {
            id: transition
            opacity: 0
            states: [
                State {
                    when: unregister_button.state === "enabled"
                    PropertyChanges {
                        target: transition
                        opacity: 0.75
                    }
                },
                State {
                    when: unregister_button.state !== "enabled"
                    PropertyChanges {
                        target: transition
                        opacity: 0.0
                    }
                }
            ]
            transitions: [
                Transition {
                    NumberAnimation {
                        property: "opacity"
                        duration: 500
                        easing.type: Easing.InOutBack
                    }
                }
            ]

            onOpacityChanged: {
                unregister_button.opacity = opacity
            }
        }
    }

    Component.onCompleted: {
        Poker.callbackGame.setState.connect(setState)
    }

    Component.onDestruction: {
        Poker.callbackGame.setState.disconnect(setState)
    }

    function setState(value) {
        if(!(value === "game")) {
            value = ""
        }

        state = value
    }

    states: [
        State {
            name: ""
            StateChangeScript {
                script: {
                    win_item.stateVisible = false
                }
            }
        },
        State {
            name: "game"
            StateChangeScript {
                script: {
                    win_item.stateVisible = true
                }
            }
        }
    ]
}
