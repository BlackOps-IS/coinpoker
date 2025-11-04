import QtQuick 2.10

Item {
    signal clear()
    signal reset()

    signal moveUp()
    signal moveDown()

    signal setScale(var w, var h)
    signal setState(var state)

    signal addItem(var spinBuyin, var spinWin, var spinId, var spinMain, var spinOptions)
    signal addItemsJson(var json)

    signal clearConfigWaiting()
    signal setConfigWaiting(var id, var count)

    signal createBuyin(var obj, var spinId, var spinMain, var spinOffset, var spinBuyin, var spinWin, var spinOptions)

    signal setGameCount(var count)

    property var counter: 1
    property var selected: 0

    onCounterChanged: {
        if(typeof cpp != "undefined")
        {
            cpp.onGameCount(counter)
        }
    }
}
