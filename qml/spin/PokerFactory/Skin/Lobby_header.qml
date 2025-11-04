import QtQuick 2.12
import QtQuick.Layouts 1.3
import Poker 1.0

import "../Components"
import "../Common"
import "../Shaders"

Common_lobby_header {

    Common_lobby_restore_button {
        id: restore
        y: 8
        height: 46
        width: 176
        enabled: true

        Image {
            anchors.topMargin: 2
            anchors.bottomMargin: -2
            anchors.fill: parent
            source: "buttons/register.png"
            parent: restore.button_img_hover
        }

        layer.enabled: Poker.shaders
        layer.effect: Displace_shader {

        }
    }
}
