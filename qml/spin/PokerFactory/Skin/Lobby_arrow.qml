import QtQuick 2.12
import QtQuick.Timeline 1.0

Rectangle {
    id: lobby_arrow
    width: 376
    height: 60
    color: "#00000000"
    rotation: 0
    border.width: 0
    border.color: "#00000000"

    signal clicked()

    Image {
        id: lobby_arrow_BG
        x: 0
        y: 0
        enabled: false
        fillMode: Image.PreserveAspectFit
        source: "buyin table/UI btns/lobby_arrow_BG.png"
        anchors.fill: parent
    }
    Image {
        id: lobby_arrow_1
        enabled: false
        anchors.fill: parent
        fillMode: Image.PreserveAspectFit
        source: "buyin table/UI btns//lobby_arrow_1.png"
    }
    Rectangle {
        id: rectangle
        color: "#00000000"
        border.color: "#00000000"
        border.width: 0
        anchors.fill: parent

        Image {
            id: lobby_arrow_2
            x: 0
            y: 0
            enabled: false
            fillMode: Image.PreserveAspectFit
            source: "buyin table/UI btns/lobby_arrow_2.png"
            anchors.fill: parent
        }

        Image {
            id: lobby_arrow_2_C
            x: 0
            y: 0
            opacity: 0.5
            enabled: false
            visible: false
            fillMode: Image.PreserveAspectFit
            source: "buyin table/UI btns/lobby_arrow_2_C.png"
            anchors.fill: parent
        }

        SequentialAnimation {
            id: bounce
            running: false
            ScaleAnimator {
                target: rectangle
                duration: 50
                to: 1.2
                from: 1
            }
            ScaleAnimator {
                target: rectangle
                duration: 50
                to: 1.0
                from: 1.2
            }
        }
    }

    Image {
        id: lobby_arrow_1_C
        x: 0
        y: 0
        opacity: 1
        enabled: false
        visible: false
        fillMode: Image.PreserveAspectFit
        source: "buyin table/UI btns/lobby_arrow_1_C.png"
        anchors.fill: parent
    }

    Timeline {
        id: timeline
        animations: [
            TimelineAnimation {
                id: timelineAnimation
                duration: 1000
                running: false
                to: 1000
                from: 0
                loops: 1
            }
        ]
        startFrame: 0
        enabled: false
        endFrame: 1000

        KeyframeGroup {
            target: lobby_arrow_1_C
            property: "visible"

            Keyframe {
                value: true
                frame: 650
            }
        }

        KeyframeGroup {
            target: lobby_arrow_2_C
            property: "visible"

            Keyframe {
                value: true
                frame: 750
            }

            Keyframe {
                value: false
                frame: 800
            }

            Keyframe {
                value: true
                frame: 850
            }
        }
    }

    MouseArea {
        id: mouseArea
        anchors.bottomMargin: 16
        anchors.rightMargin: 140
        anchors.leftMargin: 140
        anchors.fill: parent
        onHoveredChanged: {
            lobby_arrow_2_C.opacity = containsMouse ? 1.0 : 0.5
        }
        onClicked:  {
            bounce.start()
            lobby_arrow.clicked()
        }
    }
    states: [
        State {
            name: "intro"

            PropertyChanges {
                target: timeline
                enabled: true
            }

            PropertyChanges {
                target: timelineAnimation
                running: true
            }
        }
    ]
}
