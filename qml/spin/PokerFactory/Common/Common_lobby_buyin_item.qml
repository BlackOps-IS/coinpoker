import QtQuick 2.12
import QtQuick.Layouts 1.3
import QtQuick.Timeline 1.0
import Poker 1.0

import "../Components"

Item {
    id: root
    width: 232
    height: 139

    property alias content: content
    property alias interval: intro_delayed.interval

    property int spinId: 0
    property int configWaitingCount: 0

    function setState(value) {
        if(value === "") {
            content.state = ""
        }
        state = value
    }

    function onSelectedChanged() {
        if(Poker.callbackLobby.selected === spinId) {
            setState("selected")
        }
        else {
            setState("")
        }
    }

    function clearConfigWaiting() {
        configWaitingCount = 0
    }

    function onSetConfigWaiting(id, count) {
        if(id !== spinId) {
            return
        }

        configWaitingCount = count
    }

    onConfigWaitingCountChanged: {
        for(var index in content.children) {
            var child = content.children[index]
            if(typeof child.waitingCounter !== "undefined") {
                child.waitingCounter = configWaitingCount
            }
        }
    }

    Item {
        id: content
        anchors.fill: parent
        onStateChanged: {
            for(var index in children) {
                children[index].state = state
            }
        }
    }

    Component.onCompleted: {
        Poker.callbackLobby.setConfigWaiting.connect(onSetConfigWaiting)
        Poker.callbackLobby.clearConfigWaiting.connect(clearConfigWaiting)
        Poker.callbackLobby.onSelectedChanged.connect(onSelectedChanged)
        Poker.callbackLobby.setState.connect(setState)
    }

    Component.onDestruction: {
        Poker.callbackLobby.setConfigWaiting.disconnect(onSetConfigWaiting)
        Poker.callbackLobby.clearConfigWaiting.disconnect(clearConfigWaiting)
        Poker.callbackLobby.onSelectedChanged.disconnect(onSelectedChanged)
        Poker.callbackLobby.setState.disconnect(setState)
    }

    Timer {
        id: intro_delayed
        repeat: false
        running: false
        interval: 0
        onTriggered: {
            content.state = "intro"
        }
    }

    MouseArea {
        anchors.fill: parent
        onReleased: {
            Poker.callbackLobby.selected = spinId
        }
    }

    states: [
        State {
            name: "intro"

            PropertyChanges {
                target: intro_delayed
                running: true
            }
        },
        State {
            name: "selected"

            PropertyChanges {
                target: intro_delayed
                running: false
            }

            StateChangeScript {
                script: {
                    content.state = "selected"
                }
            }
        }
    ]
}
