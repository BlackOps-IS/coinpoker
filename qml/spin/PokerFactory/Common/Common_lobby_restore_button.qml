import QtQuick 2.10
import Poker 1.0

import "../Components"

Bounce_button {
    text: qsTr("Restore")

    anchors.left: parent.right
    anchors.bottom: parent.top
    anchors.right: parent.right
    anchors.rightMargin: 8
    anchors.bottomMargin: -60
    anchors.leftMargin: -180

    Component.onCompleted: {
        state = "enabled"
        clickable = true
    }

    onClick: {
        if(typeof cpp != "undefined") {
            cpp.onRestore()
        }
    }
}
