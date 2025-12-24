# Der Wert des Zählers wird auf 15 gesetzt.
scoreboard players set VarManSA.2Beginnen PZManSA.2Wert 15

# Die Spieler die ihre Wahl getroffen haben, werden in das gewünschte Team eingefügt.
team join TMManSA.2Team1 @a[scores={PZManSA.2Wert=1}]
team join TMManSA.2Team2 @a[scores={PZManSA.2Wert=2}]
team join TMManSA.2Team3 @a[scores={PZManSA.2Wert=3}]
team join TMManSA.2Team4 @a[scores={PZManSA.2Wert=4}]

# Die Spieler erhalten in ihrer Farbe eine Titelnachricht.
title @a[team=TMManSA.2Team1] title ["",{text:"Mannschaft 1!",color:"red",bold:true}]
title @a[team=TMManSA.2Team2] title ["",{text:"Mannschaft 2!",color:"blue",bold:true}]
title @a[team=TMManSA.2Team3] title ["",{text:"Mannschaft 3!",color:"green",bold:true}]
title @a[team=TMManSA.2Team4] title ["",{text:"Mannschaft 4!",color:"yellow",bold:true}]

# Alle Spieler werden auf der Plattform verteilt.
spreadplayers ~ ~ 2 4 true @a[tag=EtiManSA.2InWartesaal]
