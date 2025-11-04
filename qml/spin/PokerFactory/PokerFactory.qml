import QtQuick 2.10
import Poker 1.0

QtObject {
    id: pokerFactory

    signal ready()

    function createLobbyBackground(obj) {
        __createObjectFromUrl(__skin("Lobby_background.qml"), obj)
    }

    function createLobbyContent(obj) {
        var result = __createObjectFromUrl(__skin("Lobby_content.qml"), obj)

        createLobbyHeader(result)
        createLobbyFooter(result)
    }

    function createLobbyHeader(obj) {
        return __createObjectFromUrl(__skin("Lobby_header.qml"), obj.header)
    }

    function createLobbyCounterButton(obj) {
        return __createObjectFromUrl(__skin("Lobby_counter_button.qml"), obj)
    }

    function createLobbyView(obj) {
        var result = __createObjectFromUrl(__skin("Lobby_view.qml"), obj)

        createLobbyBackground(result.background)
        createLobbyContent(result.content)

        if(typeof cpp != "undefined") {
            cpp.onCompleted()
        }

        return result
    }

    function createLobbyFooter(obj) {
        return __createObjectFromUrl(__skin("Lobby_footer.qml"), obj.footer)
    }

    function createBuyinItem(obj, spinId, spinMain, spinOffset, spinBuyin, spinWin, spinOptions) {
        var result = __createObjectFromUrl(__common("Common_lobby_buyin_item.qml"), obj)

        result.spinId   = spinId
        result.interval = 150*spinOffset

        if(result !== "undefined") {
            var content = spinMain ? createLobbyBuyinMain(result.content) : createLobbyBuyinDefault(result.content)
            content.buyinAmountText = spinBuyin
            content.upToAmountText  = spinWin
            content.options = spinOptions

            return result
        }
    }

    function createLobbyBuyinDefault(obj) {
        return __createObjectFromUrl(__skin("Lobby_buyin_item_default.qml"), obj)
    }

    function createLobbyBuyinMain(obj) {
        return __createObjectFromUrl(__skin("Lobby_buyin_item_main.qml"), obj)
    }

    function createGameView(obj) {
        var result = __createObjectFromUrl(__skin("Game_view.qml"), obj)

        return result
    }

    function createSpinItem(obj, id, win, main) {
        var result = __createObjectFromUrl(__skin("Game_spinner_item.qml"), obj)

        result.winId   = id
        result.winText = win
        result.winMain = main

        return result
    }

    function createLobbyDebug(obj) {
        return __createObjectFromUrl(__debug("Lobby_debug.qml"), obj)
    }

    function createGameDebug(obj) {
        return __createObjectFromUrl(__debug("Game_debug.qml"), obj)
    }

    function __createObjectFromUrl(url, p) {
        var component = Qt.createComponent(url)

        if (component.status === Component.Ready) {
            return component.createObject(p)
        }
    }

    function __common(value) {
        return "Common/" + value
    }

    function __skin(value) {
        return Poker.skin + "/" + value
    }

    function __debug(value) {
         return "Developer/" + value
    }

    Component.onCompleted: {
        Poker.poker_font.ready.connect(ready)
        Poker.poker_font.load(Qt.resolvedUrl(".")+"Font/Subset.ttf")
    }

    Component.onDestruction: {
         Poker.poker_font.ready.disconnect(ready)
    }
}
