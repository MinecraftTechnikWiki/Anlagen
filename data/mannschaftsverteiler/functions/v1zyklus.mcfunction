# Auf der Position des Markierers wird die Anzahl der Spieler auf der Plattform gezählt und in seinen Punktestand gespeichert. Ebenso erhalten alle Spieler ein Etikett.
execute as @e[type=minecraft:marker,tag=EtiManSV.1Plattform] at @s store result score @s PZManSV.1Wert positioned ~-5 ~ ~-5 run tag @a[dx=9,dy=9,dz=9] add EtiManSV.1AufPlattform

# Die Tick-Variable wird jeden Tick um eins erhöht und bei 20 wieder auf null gesetzt. Beim Zurücksetzen wird der Wert des Markierers für den Zähler entweder auf 15 gesetzt oder um eins reduziert, wenn Spieler vorhanden sind.
scoreboard players add VarManSV.1Tick PZManSV.1Wert 1
execute if score VarManSV.1Tick PZManSV.1Wert matches 20.. if entity @e[type=minecraft:marker,tag=EtiManSV.1Plattform,scores={PZManSV.1Wert=0}] run scoreboard players set VarManSV.1Zaehler PZManSV.1Wert 15
execute if score VarManSV.1Tick PZManSV.1Wert matches 20.. if entity @e[type=minecraft:marker,tag=EtiManSV.1Plattform,scores={PZManSV.1Wert=1..}] run scoreboard players remove VarManSV.1Zaehler PZManSV.1Wert 1
execute if score VarManSV.1Tick PZManSV.1Wert matches 20.. run scoreboard players set VarManSV.1Tick PZManSV.1Wert 0

# Die Spieler auf der Plattform erhalten eine Nachricht über der Schnellleiste.
title @a[tag=EtiManSV.1AufPlattform] actionbar ["",{"score":{"name":"VarManSV.1Zaehler","objective":"PZManSV.1Wert"},"color":"dark_purple","bold":true}]

# Wenn der Zähler null erreicht hat, wird vom Markierer aus, die Mannschafts-Funktion ausgelöst.
execute if score VarManSV.1Zaehler PZManSV.1Wert matches ..0 as @e[type=minecraft:marker,tag=EtiManSV.1Plattform,scores={PZManSV.1Wert=1..}] at @s run function mannschaftsverteiler:v1mannschaft

# Wenn Spieler nicht mehr auf der Plattform sind, wird ihnen der Kopfslot geleert und sie fliegen aus der Mannschaft. Ebenso wird das Etikett entfernt.
execute as @a[tag=!EtiManSV.1AufPlattform,scores={PZManSV.1Wert=1..}] store success score @s PZManSV.1Wert run item replace entity @s[nbt={Inventory:[{Slot:103b,tag:{EigManSV.1Alle:true} } ] }] armor.head with minecraft:air
team leave @a[tag=!EtiManSV.1AufPlattform,scores={PZManSV.1Wert=1..},team=!]
tag @a[tag=EtiManSV.1AufPlattform] remove EtiManSV.1AufPlattform
