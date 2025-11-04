import QtQuick 2.12
import Poker 1.0

Item {
    id: button
    enabled: true

    property alias text: button_text.text
    property alias button_img_normal: button_img_normal
    property alias button_img_hover: button_img_hover
    property alias clickable: mouseArea.enabled

    signal click()

    Item {
        id: effect
        anchors.fill: parent
        Item {
            id: button_img_normal
            anchors.fill: parent
        }

        Item {
            id: button_img_hover
            visible: false
            anchors.fill: parent
            opacity: 0.5
        }

        function getOpacity() {
            return button_img_hover.opacity < 0.75 ? 0.75 : button_img_hover.opacity
        }

        Text {
            id: button_text
            color: "#ffffff"
            text: qsTr("")
            elide: Text.ElideMiddle
            opacity: effect.getOpacity()
            font.bold: true
            font.pixelSize: 20
            font.family: Poker.poker_font.name
            verticalAlignment: Text.AlignVCenter
            horizontalAlignment: Text.AlignHCenter
            anchors.rightMargin: 10
            anchors.leftMargin: 10
            anchors.bottomMargin: 10
            anchors.topMargin: 10
            anchors.fill: parent
        }
    }

    SequentialAnimation {
        id: bounce
        running: false
        ScaleAnimator {
            target: effect
            duration: 50
            to: 1.1
            from: 1
        }
        ScaleAnimator {
            target: effect
            duration: 50
            to: 1.0
            from: 1.1
        }
    }

    MouseArea {
        id: mouseArea
        hoverEnabled: false
        enabled: false
        anchors.fill: parent
        onHoveredChanged:
        {
            button_img_hover.opacity = containsMouse ? 1.0 : 0.5
        }
        onReleased: {
            bounce.start()
            button.click()
        }
    }

    states: [
        State {
            name: ""

            PropertyChanges {
                target: button_img_hover
                visible: false
            }

            PropertyChanges {
                target: mouseArea
                hoverEnabled: false
                enabled: false
            }
        },
        State {
            name: "enabled"

            PropertyChanges {
                target: button_img_hover
                visible: true
            }

            PropertyChanges {
                target: mouseArea
                hoverEnabled: true
                enabled: true
            }
        }
    ]
}
