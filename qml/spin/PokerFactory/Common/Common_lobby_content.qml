import QtQuick 2.12
import QtQuick.Layouts 1.3
import Poker 1.0

import "../Components"
import "../Common"

Item {
    id: root
    width: Poker.lobby_width
    height: Poker.lobby_height
    anchors.horizontalCenter: parent.horizontalCenter
    anchors.verticalCenter: parent.verticalCenter
    enabled: true
    scale: 1

    property alias header: header
    property alias footer: footer

    property alias lobby_arrow_up: lobby_arrow_up
    property alias lobby_arrow_down: lobby_arrow_down

    function clear() {
        Poker.callbackLobby.setState("")
        Poker.callbackLobby.selected = 0
    }

    Component.onCompleted: {
        Poker.callbackLobby.clear.connect(clear)
    }

    Component.onDestruction: {
        Poker.callbackLobby.clear.disconnect(clear)
    }

    Item {
        id: page
        enabled: true
        visible: true
        clip: false
        anchors.fill: parent

        Item {
            anchors.leftMargin: 30
            anchors.bottomMargin: 64
            anchors.topMargin: 50
            anchors.fill: parent
            Layout.fillWidth: true

            Common_lobby_content_grid {
                id: gridView

                delegate: Item {
                    id: item
                    width: 232
                    height: 139

                    GridView.onAdd: {
                        gridView.interactive = lobby_arrow_up.visible = lobby_arrow_down.visible = (gridView.count > 6)
                    }

                    GridView.onRemove: {
                        lobby_arrow_up.visible = lobby_arrow_down.visible = (gridView.count > 6)
                    }

                    Component.onCompleted: {
                        Poker.callbackLobby.createBuyin(item, spin_id, spin_main, spin_offset, spin_buyin, spin_win, spin_options)

                        if(gridView.gridModel.count === spin_offset) {
                            if(typeof cpp != "undefined") {
                                cpp.onPopulated()
                            }
                        }
                    }
                }
            }

            Item {
                id: lobby_arrow_up
                width: 376
                height: 60
                x: 175
                y: 0
                anchors.top: parent.top
                anchors.topMargin: -16
                rotation: 180
            }

            Item {
                id: lobby_arrow_down
                width: 376
                height: 60
                x: 175
                y: 0
                anchors.bottom: parent.bottom
                anchors.bottomMargin: -10
            }
        }

        Item {
            id: header
            height: 64
            width: Poker.lobby_width
            Layout.fillHeight: false
            Layout.fillWidth: true
            Layout.minimumHeight: 64
            Layout.alignment: Qt.AlignHCenter | Qt.AlignTop
            anchors.right: parent.right
            anchors.rightMargin: 0
            anchors.left: parent.left
            anchors.leftMargin: 0
        }

        Item {
            id: footer
            height: 60
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 0
            Layout.fillWidth: true
            anchors.leftMargin: 0
            anchors.left: parent.left
            Layout.alignment: Qt.AlignHCenter | Qt.AlignBottom
            anchors.rightMargin: 0
            Layout.minimumHeight: 64
            anchors.right: parent.right
        }
    }
}
