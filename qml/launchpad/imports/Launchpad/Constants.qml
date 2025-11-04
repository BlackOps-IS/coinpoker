pragma Singleton
import QtQuick 2.12

QtObject {
    readonly property int width: 1000
    readonly property int height: 550

    readonly property FontLoader mySystemFont: FontLoader { name: "Arial" }

    property alias fontDirectory: directoryFontLoader.fontDirectory
    property alias relativeFontDirectory: directoryFontLoader.relativeFontDirectory

    /* Edit this comment to add your custom font */
    readonly property font font: Qt.font({
                                             family: mySystemFont.name,
                                             pixelSize: Qt.application.font.pixelSize
                                         })
    readonly property font largeFont: Qt.font({
                                                  family: mySystemFont.name,
                                                  pixelSize: Qt.application.font.pixelSize * 1.6
                                              })
    readonly property color backgroundColor: "#c2c2c2"

    property DirectoryFontLoader directoryFontLoader: DirectoryFontLoader {
        id: directoryFontLoader
    }

    property var signals: QtObject {
        signal update()
    }

    function getHoursString(difference) {
        var seconds = 0
        var minutes = 0
        var hours = 0

        if (difference > 0) {
            seconds = difference % 60
            minutes = Math.floor((difference / 60) % 60)
            hours  = Math.floor(difference / 3600)
        } else {
            difference = 0
        }

        return  hours.toString().padStart(2, "0") + ":" + minutes.toString().padStart(2, "0") + ":" + seconds.toString().padStart(2, "0")
    }

    function getDurationString(difference) {
        var day = 60*60*24
        var days = Math.floor(difference / day)

        var result = ""

        if(days > 0) {
            result = days.toString() + " day"

            if(days > 1) {
                result += "s"
            }

            difference -= days * day
        }

        if(difference > 0)
        {
            result += " " + getHoursString(difference)
        }

        return result.trim()
    }

    property var locale: Qt.locale()
}
