import QtQuick 2.12
import Poker 1.0
import Qt5Compat.GraphicalEffects
import QtQuick.Timeline 1.0

import "../Common"
import "../Components"
import "../Shaders"

Common_game_view {
    id: root

    property var target_w: 1008
    property var target_h: 776

    Item {
        id: overview
        anchors.verticalCenter: content.verticalCenter
        anchors.horizontalCenter: content.horizontalCenter

        width: root.target_w
        height: root.target_h

        scale: content.scale

        Image {
            source: "background/tableBG.jpg"
            anchors.fill: parent
        }

        Game_table_scan {
            anchors.fill: parent
        }

        Game_frames {
            anchors.fill: parent
        }

        Game_hud {
            anchors.fill: parent
        }

        Game_overlay {
            anchors.fill: parent
        }
    }
}
