# Der Wert der Beginnen-Variable wird auf 15 gesetzt.
scoreboard players set VarManSV.1Beginnen PZManSV.1Wert 15

# Die Anzahl der Spieler wird in zwei Variablen gespeichert und dann verrechnet.
execute store result score VarManSV.1Uebrig PZManSV.1Wert run scoreboard players operation VarManSV.1Aufteilung PZManSV.1Wert = VarManSV.1Wartende PZManSV.1Wert
scoreboard players operation VarManSV.1Aufteilung PZManSV.1Wert /= KonstManSV.1ZWEI PZManSV.1Wert
scoreboard players operation VarManSV.1Uebrig PZManSV.1Wert %= KonstManSV.1ZWEI PZManSV.1Wert

# Alle Spieler auf der Plattform bekommen eine Nummer für eine zufällige Reihenfolge.
scoreboard players set VarManSV.1Reihenfolge PZManSV.1Wert 0
execute as @a[tag=EtiManSV.1AufPlattform,sort=random] store result score @s PZManSV.1Wert run scoreboard players add VarManSV.1Reihenfolge PZManSV.1Wert 1

# Grundsätzlich werden alle Spieler in die erste Mannschaft gesteckt um anschließend die Hälfte davon in die zweite Mannschaft zu verschieben.
team join TMManSV.1Team1 @a[tag=EtiManSV.1AufPlattform]
execute as @a[team=TMManSV.1Team1] if score @s PZManSV.1Wert > VarManSV.1Aufteilung PZManSV.1Wert run team join TMManSV.1Team2 @s

# Falls die Anzahl der Spieler ungerade ist, wird eine Zufallszahl erzeugt, deren Wert bei null oder eins liegt. Falls der Zufallswert eins ist, wird ein zufälliger Spieler von der zweiten Mannschaft in die erste gesteckt.
execute if score VarManSV.1Uebrig PZManSV.1Wert matches 1 store result score VarManSV.1Zufallszahl PZManSV.1Wert run random value 0..1 mannschaftsverteiler:v1zufall
execute if score VarManSV.1Uebrig PZManSV.1Wert matches 1 if score VarManSV.1Zufallszahl PZManSV.1Wert matches 1 run team join TMManSV.1Team1 @r[team=TMManSV.1Team2]

# Spieler in den beiden Teams erhalten im Kopfslot einen farbenen Helm mit der Mannschaftsfarbe.
item replace entity @a[team=TMManSV.1Team1] armor.head with minecraft:leather_helmet[minecraft:enchantments={"minecraft:binding_curse":1},minecraft:tooltip_display={hidden_components:["minecraft:enchantments","minecraft:dyed_color"]},minecraft:custom_data={EigManSV.1Alle:true},minecraft:dyed_color=16711680]
item replace entity @a[team=TMManSV.1Team2] armor.head with minecraft:leather_helmet[minecraft:enchantments={"minecraft:binding_curse":1},minecraft:tooltip_display={hidden_components:["minecraft:enchantments","minecraft:dyed_color"]},minecraft:custom_data={EigManSV.1Alle:true},minecraft:dyed_color=255]

# Die Spieler erhalten in ihrer Farbe eine Titelnachricht.
title @a[team=TMManSV.1Team1] title ["",{text:"Mannschaft 1!",color:"red",bold:true}]
title @a[team=TMManSV.1Team2] title ["",{text:"Mannschaft 2!",color:"blue",bold:true}]

# Alle Spieler werden auf der Plattform verteilt.
spreadplayers ~ ~ 2 4 true @a[tag=EtiManSV.1AufPlattform]
