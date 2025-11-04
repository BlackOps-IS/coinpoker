import QtQuick 2.12
import Poker 1.0

Item {
    width: 420
    height: 214

    anchors.horizontalCenter: parent.horizontalCenter
    anchors.verticalCenter: parent.verticalCenter

    property var counter: 0

    Component.onCompleted:  {
        Poker.callbackGame.setPlayerCount.connect(setCounter)
    }

    Component.onDestruction: {
        Poker.callbackGame.setPlayerCount.disconnect(setCounter)
    }

    function setCounter(value) {
        counter = value
    }
}
