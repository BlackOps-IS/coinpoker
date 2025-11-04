import QtQuick 2.12
import QtWebEngine 1.8
import QtWebChannel 1.0
import Poker 1.0

WebEngineView {
    id: webview
    settings.showScrollBars: false
    opacity: 1
    visible: true
    backgroundColor: "#00000000"
    activeFocusOnPress: false
    audioMuted: true
    zoomFactor: 1
    focus: false
    url: "video_player.html"

    property var video_loop: true
    property var video_play: true

    signal loadSuccess()
    signal videoEnded()

    onLoadingChanged: {
        if (loadRequest.status == WebEngineView.LoadSucceededStatus) {
            loadSuccess()
        }
        else if (loadRequest.status == WebEngineView.LoadFailedStatus) {
            console.log("WebEngineLoadRequest failure: " + loadRequest.url + " error code: " + loadRequest.errorCode)
        }
    }

    function setVideoSource(value) {
        setVideoAutoPlay(video_play)
        setVideoLoop(video_loop)

        var path = "../" + Poker.skin + "/" + value

        runJavaScript("setSrc('" + path + "')")
    }

    function setVideoAutoPlay(value) {
        runJavaScript("setAutoPlay(" + value + ")")
    }

    function setVideoLoop(value) {
        runJavaScript("setVideoLoop(" + value + ")")
    }

    function playVideo() {
        runJavaScript("playVideo()")
    }

    QtObject {
        id: callbackObject

        // ID, under which this object will be known at WebEngineView side
        WebChannel.id: "backend"

        function videoEnded() {
            webview.videoEnded()
        }
    }

    webChannel: WebChannel {
        registeredObjects: [callbackObject]
    }
}
