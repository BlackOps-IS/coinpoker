import QtQuick 2.12
import Launchpad 1.0
import QtQuick.Layouts 1.11
import QtQuick.Controls 2.12

Rectangle {
    width:  Constants.width
    height: Constants.height
    color: "#1c1c22"
    focus: true

    QtObject {
        id: object_data

        property int activation_max: 0
        property int activation_remaining: 0
        property int activation_time: 0
        property int activation_deadline: 0
    }

    QtObject {
        id: mission_data

        property int mission_id: 0
        property int duration: 0

        property bool activation: false
        property bool selection: false
        property bool progression: false
        property bool restriction: selection && !activation && object_data.activation_max > 0 && object_data.activation_remaining > 0

        property bool finished: false
        property bool expired: false

        property string create_date_string: ""
        property string finish_date_string: ""
        property string expire_date_string: ""

        property string duration_string: ""
        property string title_string: ""

        function reset() {
            activation = false
            selection = false
            progression = false
            finished = false
            expired = false
        }
    }

    RowLayout {
        id: rowLayout
        anchors.fill: parent

        Item {
            Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
            Layout.fillHeight: true
            Layout.fillWidth: true

            Rectangle {
                id: notifications
                height: (activation_time_text.visible ? activation_time_text.height : 0) + (activation_deadline_text.visible ? activation_deadline_text.height : 0) + (column.visible ? column.anchors.bottomMargin + column.anchors.topMargin : 0)
                color: "#3b3b43"
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.top: parent.top
                anchors.topMargin: 0
                anchors.leftMargin: 0
                anchors.rightMargin: 0

                Column {
                    id: column
                    anchors.fill: parent
                    anchors.rightMargin: 5
                    anchors.leftMargin: 5
                    anchors.bottomMargin: 5
                    anchors.topMargin: 5
                    visible: object_data.activation_time > 0 || object_data.activation_deadline > 0

                    Text {
                        id: activation_time_text
                        visible: object_data.activation_time > 0
                        color: "#cdcdcd"
                        anchors.left: parent.left
                        anchors.right: parent.right
                        font.pixelSize: 18
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        anchors.leftMargin: 0
                        anchors.rightMargin: 0
                        fontSizeMode: Text.Fit
                    }

                    Text {
                        id: activation_deadline_text
                        visible: object_data.activation_deadline > 0
                        color: "#cdcdcd"
                        anchors.left: parent.left
                        anchors.right: parent.right
                        font.pixelSize: 18
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        anchors.leftMargin: 0
                        anchors.rightMargin: 0
                        fontSizeMode: Text.Fit
                    }

                    Component.onCompleted: {
                        Constants.signals.update.connect(update)

                        update()
                    }

                    Component.onDestruction: {
                        Constants.signals.update.disconnect(update)
                    }

                    function update() {
                        var utc = Math.floor(Date.now() / 1000);

                        if (object_data.activation_time > 0) {
                            activation_time_text.text = qsTr("Activation") + ": " + Constants.getDurationString(object_data.activation_time - utc)
                        }

                        if (object_data.activation_deadline > 0) {

                            activation_deadline_text.text = qsTr("Deadline") + ": "

                            if(utc < object_data.activation_deadline) {
                                activation_deadline_text.text += Constants.getDurationString(object_data.activation_deadline - utc)
                            } else {
                                activation_deadline_text.text += qsTr("expired")
                            }
                        }
                    }
                }
            }

            ListView {
                id: list_view_panel
                anchors.fill: parent
                anchors.bottomMargin: 0
                clip: true
                anchors.topMargin: notifications.height + spacing
                Layout.fillWidth: true
                Layout.fillHeight: true
                spacing: 2
                model: typeof missionModel != "undefined" ? missionModel : []

                property var selectedMission: null

                function clearMissions() {
                    model.clear()
                    selectedMission = null
                }

                function updateMission() {
                    if(selectedMission) {
                        var information = selectedMission.getInformation()
                        var statistic = selectedMission.getStatistic()

                        mission_data.mission_id = information.mission_id
                        mission_data.duration_string = information.duration_string
                        mission_data.duration = information.duration
                        mission_data.activation = information.activation
                        mission_data.progression = statistic.progression
                        mission_data.selection = true

                        mission_data.title_string = information.description

                        mission_data.create_date_string = statistic.create_date_string
                        mission_data.finish_date_string = statistic.finish_date_string
                        mission_data.expire_date_string = statistic.expire_date_string

                        mission_data.finished = statistic.finished
                        mission_data.expired = statistic.expired
                    } else {
                        mission_data.reset()
                    }
                }

                delegate: Mission {
                    id: mission

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            if(list_view_panel.selectedMission == mission) {
                                return
                            }

                            if(list_view_panel.selectedMission) {
                                list_view_panel.selectedMission.deselect()
                            }

                            list_view_panel.selectedMission = mission
                        }
                    }

                    property var jsonValue: json

                    onJsonValueChanged: {
                        mission.populate(JSON.parse(jsonValue))

                        if(list_view_panel.selectedMission == mission) {
                            list_view_panel.updateMission()
                        }
                    }

                    Component.onCompleted: {
                        mission.setup(JSON.parse(jsonValue))
                    }
                }

                onSelectedMissionChanged: {
                    if(selectedMission) {
                        selectedMission.select()
                    }

                    updateMission()
                }

                ScrollBar.vertical: ScrollBar {
                    active: true
                }


                property int animation_duration: 800

                move: Transition {
                    id: moveTrans
                    SequentialAnimation {
                        NumberAnimation {
                            properties: "x,y"
                            duration: list_view_panel.animation_duration
                            easing.type: Easing.OutBack
                        }
                    }
                }

                displaced: Transition {
                    NumberAnimation {
                        properties: "x,y"
                        duration: list_view_panel.animation_duration
                        easing.type: Easing.OutBack
                    }
                }
            }
        }

        Item {
            id: information_container
            Layout.preferredWidth: 300
            Layout.fillHeight: true
            Layout.fillWidth: false

            Image {
                id: background
                visible: true
                anchors.fill: parent
                source: "images/Background.png"
                fillMode: Image.PreserveAspectCrop

                Item {
                    id: layout_container
                    anchors.fill: parent
                    anchors.bottomMargin: 35
                    anchors.topMargin: 35

                    ColumnLayout {
                        id: columnLayout
                        anchors.fill: parent
                        anchors.rightMargin: 10
                        anchors.leftMargin: 10
                        spacing: 30

                        property int textSize: 15
                        Text {
                            id: title_information_text
                            color: "#ffffff"
                            text: mission_data.title_string
                            visible: mission_data.selection
                            font.pixelSize: 25
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                            wrapMode: Text.WordWrap
                            Layout.rightMargin: 20
                            Layout.leftMargin: 20
                            font.bold: true
                            Layout.fillHeight: false
                            Layout.fillWidth: true
                        }

                        Item {
                            id: header
                            width: 200
                            height: 200
                            Layout.fillHeight: true
                            Layout.fillWidth: true
                        }

                        Text {
                            id: duration_information_text
                            color: "#ffffff"
                            text: qsTr("Mission duration: %1").arg(mission_data.duration_string)
                            visible: mission_data.selection && mission_data.duration > 0
                            font.pixelSize: columnLayout.textSize
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                            wrapMode: Text.WordWrap
                            Layout.fillHeight: false
                            Layout.fillWidth: true
                        }

                        Text {
                            id: create_information_text
                            color: "#ffffff"
                            text: qsTr("Activated: %1").arg(mission_data.create_date_string)
                            visible: mission_data.progression && mission_data.duration > 0
                            font.pixelSize: columnLayout.textSize
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                            wrapMode: Text.WordWrap
                            Layout.fillHeight: false
                            Layout.fillWidth: true
                        }

                        Text {
                            id: expire_information_text
                            color: "#ffffff"
                            text: qsTr("Expired: %1").arg(mission_data.expire_date_string)
                            visible: mission_data.expired && mission_data.duration > 0
                            font.pixelSize: columnLayout.textSize
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                            wrapMode: Text.WordWrap
                            Layout.fillHeight: false
                            Layout.fillWidth: true
                        }

                        Text {
                            id: finish_information_text
                            color: "#ffffff"
                            text: qsTr("Finished: %1").arg(mission_data.finish_date_string)
                            visible: mission_data.finished
                            font.pixelSize: columnLayout.textSize
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                            wrapMode: Text.WordWrap
                            Layout.fillHeight: false
                            Layout.fillWidth: true
                        }

                        Text {
                            id: reward_information_text
                            color: "#ffffff"
                            text: qsTr("Reward will be credited instantly upon completion")
                            font.pixelSize: columnLayout.textSize
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                            wrapMode: Text.WordWrap
                            Layout.fillHeight: false
                            Layout.fillWidth: true
                        }

                        Text {
                            id: restriction_information_text
                            color: "#ffffff"
                            text: qsTr("Players can activate a total of %1 missions simultaneously").arg(object_data.activation_max)
                            font.pixelSize: columnLayout.textSize
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                            wrapMode: Text.WordWrap
                            Layout.fillHeight: false
                            Layout.fillWidth: true
                        }

                        Item {
                            id: footer
                            width: 200
                            height: 200
                            Layout.fillHeight: true
                            Layout.fillWidth: true
                        }

                        Rectangle {
                            id: activation_button
                            height: 45
                            color: "transparent"
                            radius: height/2
                            border.color: "#45da84"
                            border.width: 4
                            Layout.preferredHeight: 45
                            Layout.rightMargin: 20
                            Layout.leftMargin: 20
                            Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                            Layout.fillHeight: false
                            Layout.fillWidth: true
                            visible: mission_data.activation

                            Text {
                                id: activation_text
                                text: qsTr("Activate")
                                color: activation_button.border.color
                                anchors.fill: parent
                                font.pixelSize: 50
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                                fontSizeMode: Text.Fit
                                anchors.rightMargin: 15
                                anchors.leftMargin: 15
                                anchors.bottomMargin: 8
                                anchors.topMargin: 8
                            }

                            SequentialAnimation {
                                id: animation_bounce
                                property int animation_duration: 300
                                ScaleAnimator {
                                    target: activation_button
                                    from: 1
                                    to: 1.1
                                    easing.type: Easing.OutExpo
                                    duration: animation_bounce.animation_duration/2
                                }
                                ScaleAnimator {
                                    target: activation_button
                                    from: 1.1
                                    to: 1.0
                                    easing.type: Easing.OutExpo
                                    duration: animation_bounce.animation_duration/2
                                }
                            }

                            MouseArea {
                                anchors.fill: parent
                                enabled: mission_data.activation
                                onClicked: {
                                    animation_bounce.start()

                                    if(typeof cpp != "undefined") {
                                        cpp.onActivate(mission_data.mission_id)
                                    }
                                }
                            }
                        }

                    }
                }

                Text {
                    height: 35
                    text: "<style>a:link { color: #ffffff; } </style><a href=https://coinpoker.com/promotions/launchpad>What is Launchpad?</a>"
                    textFormat: Text.RichText
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.bottom: parent.bottom
                    font.pixelSize: 16
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    onLinkActivated: Qt.openUrlExternally(link)
                }
            }
        }
    }

    Connections {
        id: connections
        ignoreUnknownSignals: true

        function onClearMissions() {
            list_view_panel.clearMissions()
        }

        onSetInformation: {
            object_data.activation_max = max
            object_data.activation_remaining = available
        }

        onSetDeadline: {
            object_data.activation_time = time
            object_data.activation_deadline = deadline
        }

        onUpdateTime: {
            Constants.signals.update()
        }

        Component.onCompleted: {
            if(typeof cpp != "undefined") {
                target = cpp
            }
        }
    }
}



/*##^##
Designer {
    D{i:0;formeditorZoom:1.1;height:720;width:1280}
}
##^##*/
