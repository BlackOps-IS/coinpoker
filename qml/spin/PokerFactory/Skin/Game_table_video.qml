import QtQuick 2.12

import "../Components"

Html_video {
    anchors.fill: parent
    video_play: false
    video_loop: false

    onLoadSuccess: {
        setVideoSource("background/table-scan.webm")
        playVideo()
    }

    onVideoEnded: {
        destroy()
    }
}
