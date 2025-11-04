import QtQuick 2.12
import QtQuick.Layouts 1.3
import Poker 1.0

import "../Components"
import "../Common"
import "../Shaders"

Common_lobby_footer {

    Common_lobby_register_button {
        id: register_button
        width: 180
        height: 50

        anchors.leftMargin: 525
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.bottomMargin: 5

        Image {
            anchors.topMargin: 2
            anchors.bottomMargin: -2
            anchors.fill: parent
            source: "buttons/register.png"
            parent: register_button.button_img_hover
        }

        layer.enabled: Poker.shaders
        layer.effect: Displace_shader {

        }

        Component.onCompleted: {
            state = "enabled"
        }

        onClickableChanged: {
            state = "enabled"
        }
    }

    Common_lobby_counter_button {
        id: counter_button
        width: 120
        height: 50

        anchors.leftMargin: 333
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.bottomMargin: 3

        Image {
            anchors.fill: parent
            source: "buttons/counter.png"
            parent: counter_button.button_img_hover
        }

        layer.enabled: Poker.shaders
        layer.effect: Displace_shader {

        }

        Component.onCompleted: {
            labelMinus.text = "<"
            labelPlus.text = ">"

            labelMinus.anchors.bottomMargin = labelPlus.anchors.bottomMargin = 2
            labelMinus.anchors.topMargin = labelPlus.anchors.topMargin = -2
        }
    }
}
