import QtQuick 2.10

Item {
	signal clear()

    signal setScale(var w, var h)
    signal setState(var state)
	
    signal spinToId(var id, var duration)
	
    signal addSpinItem(var win, var id, var main)
	
    signal setSpinId(var id)

	signal setPlayerCount(var count)
	signal setSpinRestore(var win)
	signal setUnregisterVisible(var visible)

    signal spinAnimationStart()
    signal spinAnimationFinish()

    signal createSpinItem(var parent, var id, var win, var main)
}
