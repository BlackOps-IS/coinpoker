import QtQuick 2.10
import Poker 1.0

import "../Components"

Bounce_button {
    text: qsTr("Unregister")

    onClick: {
        if(typeof cpp != "undefined") {
            cpp.onUnregister()
        }
    }

    Component.onCompleted: {
        Poker.callbackGame.setUnregisterVisible.connect(setUnregisterVisible)
    }

    Component.onDestruction: {
        Poker.callbackGame.setUnregisterVisible.disconnect(setUnregisterVisible)
    }

    function setUnregisterVisible(value) {
        state = value ? "enabled" : ""
        clickable = value
        visible = value
    }
}
