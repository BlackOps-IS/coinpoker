import QtQuick 2.12
import Poker 1.0

Item {
    id: button
    width: 112
    height: 51
    opacity: 1

    property int counter: 1
    property int maximum: 9

    property alias button_img_normal: button_img_normal
    property alias button_img_hover: button_img_hover

    property alias labelPlus: labelPlus
    property alias labelMinus: labelMinus

    function getGameCount() {
        return counter
    }

    function setGameCount(value) {
        if(value <= 0) {
            value = maximum
        }

        if(value > maximum) {
            value = (value % maximum)
        }

        counter = Math.max(1, Math.min(maximum, value))
    }

    function getOpacity() {
        return button_img_hover.opacity < 0.75 ? 0.75 : button_img_hover.opacity
    }

    onCounterChanged: {
        label.text = "" + counter
        bounce.start()
    }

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

        Text {
            id: label
            color: "#ffffff"
            opacity: button.getOpacity()
            text: qsTr("") + counter
            font.family: Poker.poker_font.name
            topPadding: -5
            font.pixelSize: 20
            anchors.leftMargin: 10
            font.bold: true
            anchors.rightMargin: 10
            anchors.bottomMargin: 10
            horizontalAlignment: Text.AlignHCenter
            anchors.topMargin: 10
            anchors.fill: parent
            verticalAlignment: Text.AlignVCenter
        }

        MouseArea {
            id: mouseAreaMinus
            anchors.rightMargin: parent.width/2
            anchors.leftMargin: 0
            hoverEnabled: true
            anchors.fill: parent
            onClicked: {
                setGameCount(counter - 1)
            }
            onHoveredChanged: {
                button_img_hover.opacity = containsMouse ? 1.0 : 0.5
            }

            Text {
                id: labelMinus
                text: ""
                opacity: getOpacity()
                font.pointSize: 20
                anchors.fill: parent
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                color: "#ffffff"
                font.family: Poker.poker_font.name
            }
        }

        MouseArea {
            id: mouseAreaPlus
            anchors.leftMargin: parent.width/2
            hoverEnabled: true
            anchors.fill: parent
            onClicked: {
                setGameCount(counter + 1)
            }
            onHoveredChanged: {
                button_img_hover.opacity = containsMouse ? 1.0 : 0.5
            }

            Text {
                id: labelPlus
                text: ""
                opacity: getOpacity()
                font.pointSize: 20
                anchors.fill: parent
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                color: "#ffffff"
                font.family: Poker.poker_font.name
            }
        }
    }

    SequentialAnimation {
        id: bounce
        running: false
        ScaleAnimator {
            target: effect;
            duration: 50
            to: 1.1
            from: 1
        }
        ScaleAnimator {
            target: effect;
            duration: 50
            to: 1.0
            from: 1.1
        }
    }

    states: [
        State {
            name: "enabled"

            PropertyChanges {
                target: button_img_hover
                visible: true
            }
        }
    ]
}
