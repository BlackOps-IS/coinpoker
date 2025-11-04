import QtQuick 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.11
import Qt5Compat.GraphicalEffects
import Launchpad 1.0

Rectangle {
    id: root
    width: parent ? parent.width : 800
    height: 100
    color: "transparent"

    QtObject {
        id: mission_information

        property int mission_id: 0
        property int duration: 0

        property string description: ""
        property string duration_string: value

        property bool activation: false

        property color color: mission_statistic.active ? color_active : color_inactive
        property color color_active: "#3b3b43"
        property color color_inactive: "#25252d"
    }

    QtObject {
        id: mission_statistic

        property int create_date: 0
        property int expire_date: 0
        property int finish_date: 0

        property string deadline_timer: ""

        property int target: 0
        property int source: 0

        property bool active: false
        property bool finished: false
        property bool expired: false
        property bool progression: finished || expired || active
        property bool populated: false

        property color color: "#3cc58a"
        property color color_active: "#3cc58a"
        property color color_finished: "#3cc58a"

        property string create_date_string: ""
        property string expire_date_string: ""
        property string finish_date_string: ""

        onCreate_dateChanged: {
            create_date_string = dateToString(create_date)
        }

        onExpire_dateChanged: {
            expire_date_string = dateToString(expire_date)
        }

        onFinish_dateChanged: {
            finish_date_string = dateToString(finish_date)
        }

        function dateToString(utc) {

            if(utc <= 0) {
                return ""
            }

            return new Date(utc * 1000).toLocaleDateString(Constants.locale, "yyyy.MM.dd") + " " + new Date(utc * 1000).toLocaleTimeString(Constants.locale, "HH:mm:ss")
        }

        function reset() {
            create_date = 0
            expire_date = 0
            finish_date = 0

            deadline_timer = ""

            target = 0
            source = 0

            active = false
            finished = false
            expired = false
            populated = false
        }
    }

    QtObject {
        id: mission_award

        property int count: 0
        property int type: 0
        property int value: 0
        property string description: ""
        property string icon: mission_statistic.finished ? "launch_pad_cash_icon_green.png" : "launch_pad_cash_icon.png"

        property color color_finished: "#3cc58a"
        property color color_expired: color_finished

        property color color_default: "#8f8f8f"
        property color color_active: "#db495a"

        property color color: color_default
        property color color_border: mission_statistic.active || mission_statistic.finished || mission_statistic.expired ? color : "transparent"
    }

    QtObject {
        id: mission_group

        property string group: ""
        property string icon: ""

        property color color_finished: "#3cc58a"
        property color color_expired: color_finished

        property color color_active: "#db495a"
        property color color_default: "#8f8f8f"

        property color color: color_default

        onGroupChanged: {
            var result = group.toString().toLowerCase()

            if(result == "mtt") {
                result = "launch_pad_mtt_icon"
            } else if(result == "deposit") {
                result = "launch_pad_deposit_icon"
            } else if(result == "cash") {
                result = "launch_pad_cash_icon"
            } else if(result == "spin") {
                result = "launch_pad_spin_icon"
            } else if(result == "sportsbook") {
                result = "launch_pad_sportsbook_icon"
            } else {
                result = "wincup"
            }

            icon = "images/" + result + ".png"
        }
    }

    Component.onCompleted: {
        Constants.signals.update.connect(update)

        update()
    }

    Component.onDestruction: {
        Constants.signals.update.disconnect(update)
    }

    function getInformation() {
        return mission_information
    }

    function getStatistic() {
        return mission_statistic
    }

    function select() {
        z = 2

        animation_bounce.start()
        animation_border.start()

        border_overlay.border.color = "#8f8f8f"
    }

    function deselect() {
        scale = 1
        z = 1

        border_overlay.border.color = "transparent"
    }

    function setup(json) {
        mission_information.mission_id = json.mission.id

        populate(json)
    }

    function populate(json) {
        mission_information.description = json.mission.description
        mission_information.activation = json.mission.activation
        mission_information.duration = json.mission.duration

        mission_group.group = json.mission.group

        mission_award.description = json.award.description
        mission_award.count = json.award.count
        mission_award.type = json.award.type
        mission_award.value = json.award.value

        if(json.statistic) {
            mission_statistic.expire_date = json.statistic.expire_date
            mission_statistic.create_date = json.statistic.create_date
            mission_statistic.finish_date = json.statistic.finish_date

            mission_information.duration = mission_statistic.expire_date - mission_statistic.create_date

            mission_statistic.active = json.statistic.active
            mission_statistic.finished = json.statistic.finished
            mission_statistic.expired = json.statistic.expired

            mission_statistic.target = json.statistic.target
            mission_statistic.source = json.statistic.source

            mission_statistic.populated = true
        } else {
            if(mission_statistic.populated) {
                mission_statistic.reset()
            }
        }

        mission_information.duration_string = Constants.getHoursString(mission_information.duration)

        update()
    }

    function update() {
        if(!mission_statistic.active) {
            if(mission_statistic.finished) {
                progress_text.text = qsTr("Finished")
                mission_group.color = mission_group.color_finished
                mission_award.color = mission_award.color_finished
            } else if(mission_statistic.expired) {
                progress_text.text = qsTr("Expired")
                mission_group.color = mission_group.color_expired
                mission_award.color = mission_award.color_expired
            } else {
                progress_text.text = "";
                mission_group.color = mission_group.color_default
                mission_award.color = mission_award.color_default
            }

            return
        }

        mission_group.color = mission_group.color_active
        mission_award.color = mission_award.color_active

        progress_text.text = progress_bar.value + " / " + progress_bar.to

        mission_statistic.deadline_timer = Constants.getHoursString(getRemainingTime())
    }

    function getRemainingTime() {
        var utc = Math.floor(Date.now() / 1000);
        var result = mission_statistic.expire_date - utc

        if(result > mission_information.duration) {
            return mission_information.duration
        }
        else if(result < 0) {
            return 0
        }

        return result
    }

    SequentialAnimation {
        id: animation_bounce
        property int animation_duration: 300
        ScaleAnimator {
            target: root
            from: 1
            to: 1.01
            easing.type: Easing.OutExpo
            duration: animation_bounce.animation_duration/2
        }
        ScaleAnimator {
            target: root
            from: 1.01
            to: 1.0
            easing.type: Easing.OutExpo
            duration: animation_bounce.animation_duration/2
        }
    }


    SequentialAnimation {
        id: animation_border
        property int animation_duration: 1000
        loops: Animation.Infinite
        PropertyAnimation {
            target: border_overlay
            property: "border.width"
            easing.type: Easing.OutExpo
            to: 3
            duration: animation_border.animation_duration/2
        }
        PropertyAnimation {
            target: border_overlay
            property: "border.width"
            easing.type: Easing.OutExpo
            to: 1
            duration: animation_border.animation_duration/2
        }
    }


    Item {
        id: container
        anchors.fill: parent

        RowLayout {
            id: columnLayout
            anchors.fill: parent
            spacing: 2

            Rectangle {
                id: icon_container
                width: 200
                height: 200
                Layout.preferredWidth: 160
                Layout.fillHeight: true
                color: mission_information.color

                ColumnLayout {
                    id: info_column_layout
                    anchors.fill: parent
                    anchors.bottomMargin: 15
                    anchors.topMargin: 15

                    Item {
                        width: 200
                        height: 200
                        Layout.fillHeight: true
                        Layout.fillWidth: true
                        Rectangle {
                            id: info_circle
                            width: parent.height
                            height: parent.height
                            color: "transparent"
                            radius: height/2
                            border.width: 2
                            anchors.verticalCenter: parent.verticalCenter
                            anchors.horizontalCenter: parent.horizontalCenter
                            border.color: mission_group.color

                            Image {
                                id: image
                                anchors.fill: parent
                                source: mission_group.icon
                                anchors.rightMargin: 10
                                anchors.leftMargin: 10
                                anchors.bottomMargin: 10
                                anchors.topMargin: 10
                                Layout.fillHeight: true
                                Layout.fillWidth: true
                                fillMode: Image.PreserveAspectFit
                            }
                        }
                    }

                    Text {
                        id: group_description_text
                        text: mission_group.group
                        font.pixelSize: 48
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        font.bold: false
                        rightPadding: 12
                        leftPadding: 12
                        font.weight: Font.Bold
                        Layout.preferredHeight: 25
                        fontSizeMode: Text.Fit
                        Layout.fillWidth: true
                        color: info_circle.border.color
                    }
                }
            }

            Rectangle {
                id: info_container
                width: 200
                height: 200
                Layout.fillHeight: true
                Layout.fillWidth: true
                color: mission_information.color

                ColumnLayout {
                    id: info_layout
                    anchors.fill: parent

                    Item {
                        id: header
                        width: 200
                        height: 200
                        Layout.preferredHeight: 10
                        Layout.fillWidth: true
                    }

                    Text {
                        id: description_text
                        y: 15
                        height: 20
                        text: qsTr(mission_information.description)
                        font.pixelSize: 18
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        Layout.preferredHeight: -1
                        Layout.alignment: Qt.AlignLeft | Qt.AlignBottom
                        Layout.rightMargin: 0
                        fontSizeMode: Text.Fit
                        minimumPointSize: 10
                        minimumPixelSize: 6
                        Layout.bottomMargin: 0
                        Layout.topMargin: 0
                        Layout.fillHeight: true
                        Layout.fillWidth: true
                        color: "#cdcdcd"
                    }

                    ProgressBar {
                        id: progress_bar
                        Layout.rightMargin: 12
                        Layout.leftMargin: 12
                        Layout.bottomMargin: 0
                        Layout.preferredHeight: 12
                        Layout.fillHeight: false
                        Layout.fillWidth: true
                        from: 0
                        to: mission_statistic.target
                        value: mission_statistic.source
                        onValueChanged: {
                            progress_bar_progression_behavior.enabled = mission_statistic.active
                        }

                        background: Rectangle {
                            anchors.fill: parent
                            color: "#25252d"
                            gradient: Gradient {
                                orientation: Gradient.Vertical
                                GradientStop {
                                    position: 1
                                    color: "#202027"
                                }
                                GradientStop {
                                    position: 0
                                    color: "#2f2f3a"
                                }
                            }
                            radius: parent.height / 2
                            border.color: mission_statistic.active ? "#306653" : "#31313c"
                            border.width: 1
                        }

                        contentItem: Item {
                            anchors.fill: parent
                            anchors.rightMargin: progress_bar.background.border.width + 2
                            anchors.leftMargin: progress_bar.background.border.width + 2
                            anchors.bottomMargin: progress_bar.background.border.width + 2
                            anchors.topMargin: progress_bar.background.border.width + 2

                            Rectangle {
                                width: progress_bar.visualPosition * parent.width
                                height: parent.height
                                radius: parent.height / 2
                                Behavior on width {
                                    id: progress_bar_progression_behavior
                                    enabled: false
                                    NumberAnimation {
                                        duration: 500
                                        easing.type: Easing.OutCubic
                                        onRunningChanged: {
                                            if(!running) {
                                                progress_bar_progression_behavior.enabled = false
                                            }
                                        }
                                    }
                                }

                                gradient: Gradient {
                                    orientation: Gradient.Horizontal
                                    GradientStop {
                                        position: 0
                                        color: "#32684f"
                                    }
                                    GradientStop {
                                        position: 1
                                        color: "#3ba36a"
                                    }
                                }

                                Rectangle {
                                    id: progress_bar_indicator
                                    radius: parent.radius
                                    visible: mission_statistic.active
                                    color: "#45da84"
                                    x: parent.width - parent.x - width
                                    y: parent.y
                                    height: parent.height
                                    width: parent.width > 10 ? 10 : parent.width

                                    SequentialAnimation {
                                       loops: Animation.Infinite
                                       PropertyAnimation {
                                           target: progress_bar_indicator
                                           property: "opacity"
                                           from: 1.0
                                           to: 0.25
                                           duration: 1500
                                       }
                                       PropertyAnimation {
                                           target: progress_bar_indicator
                                           property: "opacity"
                                           from: 0.25
                                           to: 1.0
                                           duration: 1500
                                       }
                                       Component.onCompleted: {
                                           start()
                                       }
                                   }

                                    Image {
                                        visible: progress_bar_indicator.width > 0 && progress_bar_indicator.visible
                                        x: progress_bar_indicator.width / 2 - width / 2
                                        y: progress_bar_indicator.height / 2 - height / 2
                                        width: 32
                                        height: 32
                                        source: "images/progress_glow.png"
                                        fillMode: Image.PreserveAspectFit
                                    }
                                }
                            }
                        }
                    }

                    Item {
                        id: progress_container
                        width: 200
                        height: 200
                        Layout.leftMargin: 12
                        Layout.rightMargin: 12
                        Layout.preferredHeight: 16
                        Layout.fillHeight: true
                        Layout.fillWidth: true

                        Text {
                            id: progress_text
                            text: ""
                            anchors.fill: parent
                            font.pixelSize: 64
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignBottom
                            Layout.rightMargin: parent.width / 2
                            Layout.alignment: Qt.AlignLeft | Qt.AlignTop
                            Layout.fillHeight: false
                            font.weight: Font.Bold
                            fontSizeMode: Text.VerticalFit
                            Layout.preferredHeight: 16
                            Layout.fillWidth: true
                            color: mission_statistic.color
                        }

                        Text {
                            id: deadline_text
                            x: 345
                            width: 58
                            color: "#ffffff"
                            text: mission_statistic.deadline_timer
                            visible: mission_statistic.active && mission_information.duration > 0
                            anchors.right: parent.right
                            anchors.top: parent.top
                            anchors.bottom: parent.bottom
                            font.pixelSize: 13
                            horizontalAlignment: Text.AlignLeft
                            verticalAlignment: Text.AlignVCenter
                            anchors.rightMargin: 0
                            fontSizeMode: Text.FixedSize

                            Image {
                                id: clock_image
                                width: 24
                                visible: true
                                anchors.left: parent.left
                                anchors.top: parent.top
                                anchors.bottom: parent.bottom
                                source: "images/launch_pad_timer_icon.png"
                                anchors.bottomMargin: 3
                                anchors.topMargin: 3
                                anchors.leftMargin: -25
                                fillMode: Image.PreserveAspectFit
                            }
                        }
                    }

                    Item {
                        id: footer
                        width: 200
                        height: 200
                        Layout.preferredHeight: 10
                        Layout.fillHeight: false
                        Layout.fillWidth: true
                    }
                }
            }

            Item {
                id: award_container
                width: 200
                height: 200
                Layout.preferredWidth: 200
                Layout.fillHeight: true
                Layout.fillWidth: false

                Rectangle {
                    width: 200
                    color: mission_information.color
                    anchors.fill: parent
                    anchors.leftMargin: 0

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.rightMargin: 5
                        anchors.leftMargin: 5
                        anchors.bottomMargin: 15
                        anchors.topMargin: 15

                        Image {
                            id: award_image
                            width: 100
                            height: 100
                            source: "images/"+ mission_award.icon
                            Layout.bottomMargin: 0
                            Layout.fillHeight: true
                            Layout.fillWidth: true
                            fillMode: Image.PreserveAspectFit
                        }
                        Text {
                            id: award_text
                            color: mission_statistic.finished ? mission_award.color_finished : "#ffffff"
                            text: qsTr(mission_award.description)
                            font.pixelSize: 48
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                            font.weight: Font.Bold
                            fontSizeMode: Text.Fit
                            Layout.preferredHeight: 30
                            Layout.fillHeight: true
                            Layout.fillWidth: true
                        }
                    }
                }
            }
        }
    }

    Rectangle {
        id: border_indicator
        width: 2
        color:mission_award.color_border
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.bottom: parent.bottom
    }

    Rectangle {
        id: border_overlay
        color: "#00000000"
        anchors.fill: parent
    }

}



/*##^##
Designer {
    D{i:0;height:100;width:800}
}
##^##*/
