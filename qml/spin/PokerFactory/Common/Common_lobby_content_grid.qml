import QtQuick 2.12
import QtQuick.Layouts 1.3
import Poker 1.0

GridView {
    id: gridView
    height: 284
    interactive: true
    enabled: true
    highlightRangeMode: GridView.StrictlyEnforceRange
    snapMode: GridView.SnapToRow
    anchors.rightMargin: 200
    flow: GridView.FlowLeftToRight
    contentHeight: 0
    contentWidth: 0
    clip: true
    anchors.bottomMargin: 64
    anchors.topMargin: 64
    anchors.fill: parent
    cellWidth: 250
    cellHeight: 145

    property alias gridModel: gridModel

    model: ListModel {
        id: gridModel
    }

    NumberAnimation {
        id: animGrid
        target: gridView
        property: "contentY"
        duration: 350
        running: false
        easing.type: Easing.InOutBack
        easing.overshoot: 2
    }

    function getItemsInRow() {
        return Math.floor(gridView.width / gridView.cellWidth)
    }

    function getItemsInColumn() {
        return Math.round(gridView.height / gridView.cellHeight)
    }

    function moveDown() {
        if(gridView.currentIndex+getItemsInRow() * getItemsInColumn() < gridView.count) {
            gotoIndex(gridView.currentIndex+getItemsInRow())
        }
    }

    function moveUp() {
        if(gridView.currentIndex-getItemsInRow() >= 0) {
            gotoIndex(gridView.currentIndex-getItemsInRow())
        }
    }

    function gotoIndex(idx) {
        var pos = gridView.contentY
        var destPos
        gridView.positionViewAtIndex(idx, GridView.Beginning)
        destPos = gridView.contentY
        animGrid.from = pos
        animGrid.to = destPos
        animGrid.running = true
    }

    function addItem(value) {
        gridModel.append(value)
    }

    function addItemObject(spinBuyin, spinWin, spinId, spinMain, options) {
        gridView.addItem({spin_buyin: spinBuyin, spin_win: spinWin, spin_id: spinId, spin_main: spinMain, spin_offset: gridModel.count+1, spin_options: options})
    }

    function addItemsJson(json) {
        try {
            var result = JSON.parse(json)

            // scan
            let currentItems = [];
            let toRemove = [];
            for (let i=0; i<gridModel.count; ++i) {
                let id = gridModel.get(i).spin_id;
                if (result.find(e => e.spinId == id)) {
                    currentItems.push(id);
                } else {
                    toRemove.push(id);
                }
            }

            // remove
            for (let r of toRemove) {
                for (let i=0; i<gridModel.count; ++i) {
                    if (gridModel.get(i).spin_id == r) {
                        gridModel.remove(i);
                        break;
                    }
                }
            }

            // add
            for(var i = 0; i < result.length; i++) {
                if (!currentItems.includes(result[i].spinId)) {
                    addItemObject(result[i].spinBuyin, result[i].spinWin, result[i].spinId, result[i].spinMain, result[i])
                }
            }
        } catch(e) {
            console.log(e);
        }
    }

    Component.onCompleted: {
        Poker.callbackLobby.addItemsJson.connect(addItemsJson)
        Poker.callbackLobby.addItem.connect(addItemObject)
        Poker.callbackLobby.clear.connect(gridModel.clear)
        Poker.callbackLobby.moveUp.connect(moveUp)
        Poker.callbackLobby.moveDown.connect(moveDown)
    }

    Component.onDestruction: {
        Poker.callbackLobby.addItemsJson.disconnect(addItemsJson)
        Poker.callbackLobby.addItem.disconnect(addItemObject)
        Poker.callbackLobby.clear.disconnect(gridModel.clear)
        Poker.callbackLobby.moveUp.disconnect(moveUp)
        Poker.callbackLobby.moveDown.disconnect(moveDown)
    }
}
