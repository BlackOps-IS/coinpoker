import QtQuick 2.12
import Poker 1.0

Item {
    id: spinner
    width: 422
    height: 399
    clip: true

    property int counter: 0
    property real offsetCur: 0
    property real offsetPrev: 0
    property int item_h: 133
    property var items: []
    property int winner: 0
    property bool interpolate_height: true

    signal positioning()
    signal win(string info)

    ListModel {
        id: modelData
    }

    onOffsetCurChanged: {
        var delta = offsetCur - offsetPrev
        if(Math.abs(delta) > Poker.epsilon) {
            for (var i = 0; i < items.length; ++i) {
                items[i].y += delta
            }
            reposition()
        }
        offsetPrev = offsetCur
    }

    onWin: {
        Poker.callbackGame.setSpinRestore(info)
    }

    onPositioning: {
        if(typeof cpp != "undefined") {
            cpp.onPositioning()
        }
    }

    function reposition() {
        var done = false
        var h = getItemHeight()
        while(!done) {
            done = true
            for (var i = 0; i < items.length; ++i) {
                if(items[i].y >= spinner.y + spinner.height) {
                    items[i].y -= h
                    done = false
                }
            }
        }
    }

    function pushItem(id, text, main) {
        modelData.append({ itemWinText: text, itemWinId: id, itemWinMain: main, itemWinIndex: counter++})
        reposition()
    }

    function getItemHeight() {
        return col.implicitHeight + col.spacing
    }

    function getOffsetScroll(index) {
        var result = 0
        for (var i = 0; i < items.length; i++) {
            if(items[i].winIndex === index) {
                result = spinner.height/2 - items[i].y - (items[i].height + col.spacing) / 2
            }
        }

        var h = getItemHeight()

        while(result < 0 && h > 0) {
            result += getItemHeight()
        }

        return result
    }

    function getItemCount() {
        return items.length
    }

    function getOffsetNumber(index) {
        return getOffsetScroll(index) + getItemHeight() * 3
    }

    function getItemText(index) {
        for (var i = 0; i < items.length; i++) {
            if(items[i].winIndex === index) {
                return items[i].winText
            }
        }
        return ""
    }

    function getIndexFromId(id) {
        for (var i = 0; i < items.length; i++) {
            if(items[i].winId === id) {
                return items[i].winIndex
            }
        }
        return -1
    }

    function setCurrentIndex(index) {
        offsetPrev = 0
        offsetCur  = getOffsetScroll(index)
        reposition()
    }

    function setCurrentId(id) {
        setCurrentIndex(getIndexFromId(id))
    }

    function spinToIndex(index, duration) {
        offsetPrev = 0
        offsetCur  = 0
        animation.duration = typeof duration != "undefined" ? duration : 3000
        animation.running = false
        animation.from = 0
        animation.to = 0 + getOffsetNumber(index)
        animation.running = true
        winner = index
    }

    function spinToId(id, duration) {
        var index = getIndexFromId(id)
        if(index >= 0) {
            spinToIndex(index, duration)
            return
        }
        console.log("Error, can't find spind id index: ", id)
    }

    function clear() {
        offsetPrev = 0
        offsetCur  = 0
        counter = 0
        items = []
        modelData.clear()
    }

    NumberAnimation {
        id: animation
        loops: 1
        duration: 3000
        target: spinner
        properties: "offsetCur"
        easing.type: Easing.InOutCirc
        onFinished: {
            Poker.callbackGame.spinAnimationFinish()

            spinner.win(getItemText(winner))
        }

        onStarted: {
            Poker.callbackGame.spinAnimationStart()
        }
    }

    Column {
        id: col
        anchors.rightMargin: 0
        anchors.leftMargin: 0
        anchors.fill: parent
        spacing: 0
        Repeater {
            model: modelData
            delegate: Item {
                width: col.width
                height: spinner.item_h
                property int winIndex: itemWinIndex
                property int winId: itemWinId
                property string winText: itemWinText

                function getScale() {
                    var result = 1.0

                    if(!spinner.interpolate_height) {
                        return result
                    }

                    var h = spinner.height/2
                    var p = spinner.y + h
                    var k = Math.abs(p - (y + height/2))
                    var t = 1.0 - k / h

                    return Poker.interpolate(0.8, 1, t)
                }

                Item {
                    id: content
                    anchors.fill: parent
                    scale: getScale()
                }

                Component.onCompleted: {
                    Poker.callbackGame.createSpinItem(content, itemWinId, itemWinText, itemWinMain)

                    spinner.items.push(this)
                }
            }
        }
        onPositioningComplete: {
            if(spinner.items.length > 0) {
                spinner.positioning()
            }
        }
    }

    Component.onCompleted: {
        Poker.callbackGame.clear.connect(clear)
        Poker.callbackGame.addSpinItem.connect(pushItem)

        Poker.callbackGame.setSpinId.connect(setCurrentId)
        Poker.callbackGame.spinToId.connect(spinToId)
    }

    Component.onDestruction: {
        Poker.callbackGame.clear.disconnect(clear)
        Poker.callbackGame.addSpinItem.disconnect(pushItem)

        Poker.callbackGame.setSpinId.disconnect(setCurrentId)
        Poker.callbackGame.spinToId.disconnect(spinToId)
    }
}
