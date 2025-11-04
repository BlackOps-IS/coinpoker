pragma Singleton
import QtQuick 2.10

QtObject {

    readonly property int lobby_width: 1008
    readonly property int lobby_height: 560

    readonly property int game_width: 1014
    readonly property int game_height: 724

    readonly property real epsilon: 0.00001

    property string skin: "Skin"
    property string provider: ""

    property bool shaders: true

    function interpolate(a, b, t) {
        return a + (b-a)*t
    }

    function clamp(a, b, t) {
        return Math.min(Math.max(t, a), b)
    }

    function randomInt(max) {
      return Math.floor(Math.random() * Math.floor(max))
    }

    property var callbackLobby : Poker_callback_lobby { }
    property var callbackGame : Poker_callback_game { }

    property var poker_font : FontLoader {

        signal ready()

        onStatusChanged: {
            if (status === FontLoader.Error) {
                name = "Arial"
            } else if (status == FontLoader.Ready) {
                ready()
            }
        }

        function load(src) {
            if(source == Qt.resolvedUrl(src)) {
                if(status === FontLoader.Ready) {
                    ready()
                }
            } else {
                source = src
            }
        }
    }

    Component.onCompleted: {
        if(typeof backend != "undefined") {
            shaders = backend.getShaderSupport()
            provider = backend.getImageProvider()
        }
    }
}
