# Auf der Position des Markierers wird die Anzahl der Spieler auf der Plattform gezählt und in seinen Punktestand gespeichert. Ebenso erhalten alle Spieler ein Etikett.
execute at @n[type=minecraft:marker,tag=EtiManSV.1Wartesaal] store result score VarManSV.1Wartende PZManSV.1Wert positioned ~-5 ~ ~-5 run tag @a[dx=9,dy=9,dz=9] add EtiManSV.1AufPlattform

# Die Spieler auf der Plattform erhalten eine Nachricht über der Schnellleiste.
title @a[tag=EtiManSV.1AufPlattform] actionbar ["",{score:{name:"VarManSV.1Beginnen",objective:"PZManSV.1Wert"},color:"dark_purple",bold:true}]

# Wenn die Beginnen-Variable null erreicht hat, wird vom Markierer aus, die Mannschafts-Funktion ausgelöst.
execute if score VarManSV.1Beginnen PZManSV.1Wert matches ..0 if score VarManSV.1Wartende PZManSV.1Wert matches 1.. as @n[type=minecraft:marker,tag=EtiManSV.1Wartesaal] at @s run function mannschaftsverteiler:v1mannschaft

# Wenn Spieler nicht mehr auf der Plattform sind, wird ihnen der Kopfslot geleert und sie fliegen aus der Mannschaft.
execute as @a[tag=!EtiManSV.1AufPlattform,scores={PZManSV.1Wert=1..}] store success score @s PZManSV.1Wert run item replace entity @s[nbt={equipment:{head:{components:{"minecraft:custom_data":{EigManSV.1Alle:true} } } } }] armor.head with minecraft:air
team leave @a[tag=!EtiManSV.1AufPlattform,scores={PZManSV.1Wert=1..},team=!]

# Ebenso wird das Etikett entfernt.
tag @a[tag=EtiManSV.1AufPlattform] remove EtiManSV.1AufPlattform

# Jeden Sekunde (20 Ticks) werden einmal alle darunter liegenden Befehle ausgeführt. Beim Zurücksetzen wird der Wert der Beginnen-Variable entweder auf 15 gesetzt oder um eins reduziert, wenn wartende Spieler vorhanden sind.
scoreboard players add #VarManSV.1Tick PZManSV.1Wert 1
execute if score #VarManSV.1Tick PZManSV.1Wert matches 1..19 run return 0
scoreboard players set #VarManSV.1Tick PZManSV.1Wert 0

# Wenn es keine wartende Spieler gibt, wird der Zähler auf den Höchstwert gesetzt, ansonsten wird er runter gezählt.
execute if score VarManSV.1Wartende PZManSV.1Wert matches 0 run scoreboard players set VarManSV.1Beginnen PZManSV.1Wert 15
execute if score VarManSV.1Wartende PZManSV.1Wert matches 1.. run scoreboard players remove VarManSV.1Beginnen PZManSV.1Wert 1
