import QtQuick 2.12
import Poker 1.0

import "../Common"

Common_game_spinner {
    visible: false
    item_h: 100
    interpolate_height: false

    Component.onCompleted: {
        Poker.callbackGame.setState.connect(setState)
        Poker.callbackGame.spinAnimationStart.connect(onSpinAnimationStart)
        Poker.callbackGame.spinAnimationFinish.connect(onSpinAnimationFinish)
    }

    Component.onDestruction: {
        Poker.callbackGame.setState.disconnect(setState)
        Poker.callbackGame.spinAnimationStart.disconnect(onSpinAnimationStart)
        Poker.callbackGame.spinAnimationFinish.disconnect(onSpinAnimationFinish)
    }

    function onSpinAnimationStart() {
        arrows.finishAnimation()
        arrow_animation_intro.start()
    }

    function onSpinAnimationFinish() {
         arrows.finishAnimation()
         arrow_animation_outro.start()
    }

    function setState(value) {
        if(!(value === "spin")) {
            value = ""
        }

        state = value
    }

    Item {
        id: arrows
        anchors.fill: parent

        property int offset: 145
        property int offset_animation: 0
        property int offset_amplitude: 15
        property int offset_duration: 350

        Image {
            width: 29
            height: 26
            source: Poker.provider + "background/arrow.png"
            rotation: 180
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter
            anchors.horizontalCenterOffset: -(arrows.offset + arrows.offset_animation)
        }

        Image {
            width: 29
            height: 26
            source: Poker.provider + "background/arrow.png"
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter
            anchors.horizontalCenterOffset: (arrows.offset + arrows.offset_animation)
        }

        NumberAnimation {
            id: arrow_animation_intro
            target: arrows
            property: "offset_animation"
            from: 0
            to: arrows.offset_amplitude
            duration: arrows.offset_duration
            easing.type: Easing.InOutBack
        }

        NumberAnimation {
            id: arrow_animation_outro
            target: arrows
            property: "offset_animation"
            from: arrows.offset_amplitude
            to: 0
            duration: arrows.offset_duration
            easing.type: Easing.InOutBack
        }

        function finishAnimation() {
            if(arrow_animation_intro.running) {
                arrow_animation_intro.complete()
            }

            if(arrow_animation_outro.running) {
                arrow_animation_outro.complete()
            }
        }
    }

    states: [
        State {
            name: ""
            StateChangeScript {
                script: {
                    arrows.finishAnimation()
                    visible = false
                }
            }
        },
        State {
            name: "spin"
            StateChangeScript {
                script: {
                    arrows.finishAnimation()
                    visible = true
                }
            }
        }
    ]
}
