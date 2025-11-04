import QtQuick 2.12
import QtQuick.Layouts 1.3
import Poker 1.0
import Qt5Compat.GraphicalEffects

Item {
    anchors.fill: parent

    property alias background: background
    property alias content: content
    property alias invertion: invertion

    function rescale(w, h) {
        invertion.scale = background.scale = Math.max(w, h)

        content.scale = Math.min(w, h) / invertion.scale
    }

    Item {
        id: background
        anchors.fill: parent
    }

    Item {
        id: invertion
        anchors.fill: parent
        Item {
            id: content
            anchors.fill: parent
        }
    }

    Component.onCompleted: {
        Poker.callbackLobby.setScale.connect(rescale)
    }

    Component.onDestruction: {
        Poker.callbackLobby.setScale.disconnect(rescale)
    }
}
