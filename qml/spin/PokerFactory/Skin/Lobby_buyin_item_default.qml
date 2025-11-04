import QtQuick 2.10
import Poker 1.0
import QtWebChannel 1.0
import QtQuick.Controls 2.12
import "../Components"
import "../Shaders"

Item {
    id: root
    anchors.fill: parent

    scale: 0.9

    property alias upToAmountText: upToAmount.text
    property alias buyinAmountText: buyinAmount.text
    default property var options
    property int waitingCounter: 0

    onOptionsChanged: {
        if(typeof options != "undefined") {
            if(typeof options.spinGameType != "undefined") {
                rectangle.visible = true
                gameType.text = options.spinGameType
            }
        }
    }

    Item {
        id: effect
        anchors.fill: parent
        opacity: 0.5

        Image {
            source: "buttons/buyin_default.png"
        }

        Item {
            anchors.rightMargin: 1
            anchors.bottomMargin: -13
            anchors.leftMargin: 0
            anchors.topMargin: 16
            anchors.fill: parent

            Text {
                id: buyinAmount
                x: 23
                color: "#d9ffffff"
                text: qsTr("")
                font.weight: Font.ExtraBold
                font.bold: true
                font.family: Poker.poker_font.name
                anchors.rightMargin: 148
                verticalAlignment: Text.AlignVCenter
                horizontalAlignment: Text.AlignHCenter
                anchors.leftMargin: 20
                anchors.bottomMargin: 87
                anchors.topMargin: 9
                anchors.fill: parent
                font.pixelSize: 20
                fontSizeMode: Text.Fit
            }

            Text {
                id: element
                color: "#d9ffffff"
                text: qsTr("WIN UP TO")
                font.weight: Font.ExtraBold
                font.family: Poker.poker_font.name
                font.bold: true
                verticalAlignment: Text.AlignVCenter
                horizontalAlignment: Text.AlignHCenter
                anchors.rightMargin: 48
                anchors.bottomMargin: 52
                anchors.leftMargin: 54
                anchors.topMargin: 46
                anchors.fill: parent
                font.pixelSize: 18
            }

            Text {
                id: upToAmount
                color: "#d9ffffff"
                text: qsTr("")
                font.weight: Font.ExtraBold
                font.family: Poker.poker_font.name
                font.bold: true
                verticalAlignment: Text.AlignVCenter
                horizontalAlignment: Text.AlignHCenter
                anchors.rightMargin: 35
                anchors.bottomMargin: 10
                anchors.leftMargin: 37
                anchors.topMargin: 81
                anchors.fill: parent
                font.pixelSize: 25
                fontSizeMode: Text.Fit
            }

            Rectangle {
                x: 206
                y: 99
                width: 26
                height: 24
                color: "#80414da7"
                border.color: "black"
                border.width: 0
                radius: width*0.5
                visible: waitingCounter > 0

                Text {
                    id: element1
                    color: "#ffffff"
                    text: "" + waitingCounter
                    anchors.rightMargin: 2
                    anchors.bottomMargin: 2
                    anchors.topMargin: 2
                    anchors.leftMargin: 2
                    font.family: Poker.poker_font.name
                    font.bold: true
                    fontSizeMode: Text.HorizontalFit
                    verticalAlignment: Text.AlignVCenter
                    horizontalAlignment: Text.AlignHCenter
                    anchors.fill: parent
                    font.pixelSize: 12
                }

                MouseArea {
                     id: mouseArea
                     anchors.fill: parent
                     hoverEnabled: true
                     enabled: true
                     onEntered: {
                         toolTip.visible = true
                     }

                     onExited: {
                         toolTip.visible = false
                     }

                     ToolTip {
                         id: toolTip
                         delay: 500
                         timeout: -1
                         scale: 0.75
                         text: qsTr("Tables waiting: ") + waitingCounter
                     }
                 }
            }
        }


        layer.enabled: Poker.shaders
        layer.effect: Displace_shader {

        }

        Behavior on scale {
            PropertyAnimation {
                duration: 200
                easing.type: Easing.OutCirc
            }
        }

        Behavior on opacity {
            PropertyAnimation {
                duration: 250
                easing.type: Easing.OutCirc
            }
        }
        Item {
            id: rectangle
            anchors.topMargin: 10
            anchors.rightMargin: 16
            anchors.leftMargin: 17
            anchors.bottomMargin: 119
            anchors.fill: parent
            visible: false
            Text {
                id: gameType
                color: "#ffffff"
                text: ""
                style: Text.Normal
                font.weight: Font.ExtraBold
                font.pixelSize: 18
                anchors.rightMargin: 60
                anchors.leftMargin: 60
                anchors.bottomMargin: 3
                anchors.topMargin: 0
                verticalAlignment: Text.AlignVCenter
                horizontalAlignment: Text.AlignHCenter
                anchors.fill: parent
                fontSizeMode: Text.HorizontalFit
            }
        }
    }

    states: [
        State {
            name: "intro"

            StateChangeScript {
                script: {
                    effect.scale = 1.1
                    effect.opacity = 1.0
                }
            }
        },
        State {
            name: "selected"

            StateChangeScript {
                script: {
                    effect.scale = 1.1
                    effect.opacity = 1.0
                }
            }
        },
        State {
            name: ""

            StateChangeScript {
                script: {
                    effect.scale = 1.0
                    effect.opacity = 0.5
                }
            }
        }
    ]
}
