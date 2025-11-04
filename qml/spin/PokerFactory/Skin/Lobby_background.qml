import QtQuick 2.10
import Poker 1.0
import "../Components"
import Qt5Compat.GraphicalEffects

Image {
    enabled: false
    clip: true
    visible: true
    sourceSize.height: Poker.lobby_height
    sourceSize.width: Poker.lobby_width
    anchors.horizontalCenter: parent.horizontalCenter
    anchors.verticalCenter: parent.verticalCenter
    source: "background/lobbyBG.jpg"

    fillMode: Image.PreserveAspectFit

    Image {
        anchors.fill: parent
        source: "background/test-ship-frame.png"
    }

    Image {
        x: 820
        y: 450
        width: 220
        height: 110
        source: "background/projector.png"

        Image {
            id: light
            anchors.fill: parent
            source: "background/projector_light.png"
            opacity: 0.5

            Timer {
                running: true
                interval: 100
                repeat: false

                onTriggered: {
                    light.opacity = 0.2 + 0.2 * Math.random()
                    interval = 50 +  Math.random() * 100
                    start()
                }
            }
        }
    }

    Item {
        id: alien_html
        anchors.fill: parent

        Html_video {
            x: 790
            y: 85
            width: 246
            height: 386
            onLoadSuccess: {
                setVideoSource("background/alien.webm")
            }
            scale: 1
        }
    }
}
