# Wenn Spieler den Stock ausgewählt haben, wird ihnen das Etikett gegeben.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigManSV.2Stock:true}] run tag @s add EtiManSV.2Ausgewaehlt

# Wenn Spieler den Stock gerade erst ausgewählt haben, wird ihnen der Wert auf -99 gesetzt.
scoreboard players set @a[tag=EtiManSV.2Ausgewaehlt,tag=!EtiManSV.2Auswahl] PZManSV.2Ausl -99

# Wenn Spieler den Stock gerade auswählen, wird ihnen noch eine Nachricht geschickt.
execute as @a[tag=EtiManSV.2Ausgewaehlt] unless entity @s[scores={PZManSV.2Ausl=0}] run function mannschaftsverteiler:v2ausloeser

# Es wird ein Etikett gegeben oder genommen, je nach dem ob man gerade den Stock ausgewählt hat, oder nicht.
tag @a[tag=EtiManSV.2Ausgewaehlt,tag=!EtiManSV.2Auswahl] add EtiManSV.2Auswahl
tag @a[tag=!EtiManSV.2Ausgewaehlt,tag=EtiManSV.2Auswahl] remove EtiManSV.2Auswahl

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiManSV.2Ausgewaehlt] remove EtiManSV.2Ausgewaehlt

# Von der Position des Markierers aus, werden alle Spieler die sich auf der Plattform befinden gezählt und die Spieler bekommen ein Etikett.
execute at @n[type=minecraft:marker,tag=EtiManSV.2Wartesaal] store result score VarManSV.2Wartende PZManSV.2Wert positioned ~-5 ~ ~-5 run tag @a[dx=9,dy=9,dz=9] add EtiManSV.2AufPlattform

# Alle Spieler auf der Plattform bekommen den Zählerstand in der Nachricht angezeigt.
title @a[tag=EtiManSV.2AufPlattform] actionbar ["",{score:{name:"VarManSV.2Beginnen",objective:"PZManSV.2Wert"},color:"dark_purple",bold:true}]

# Wenn die Beginnen-Variable bei null angekommen ist, wird vom Markierer aus die Mannschafts-Funktion geladen.
execute if score VarManSV.2Beginnen PZManSV.2Wert matches ..0 if score VarManSV.2Wartende PZManSV.2Wert matches 1.. as @n[type=minecraft:marker,tag=EtiManSV.2Wartesaal] at @s run function mannschaftsverteiler:v2mannschaft

# Alle Spieler die nicht mehr auf der Plattform sind, bekommen ihren Helm entfernt und werden aus der Mannschaft geworfen.
execute as @a[tag=!EtiManSV.2AufPlattform,scores={PZManSV.2Wert=1..}] store success score @s PZManSV.2Wert run item replace entity @s[nbt={equipment:{head:{components:{"minecraft:custom_data":{EigManSV.2Alle:true} } } } }] armor.head with minecraft:air
team leave @a[tag=!EtiManSV.2AufPlattform,scores={PZManSV.2Wert=1..},team=!]

# Ebenso wird das Etikett entfernt.
tag @a[tag=EtiManSV.2AufPlattform] remove EtiManSV.2AufPlattform

# Jeden Sekunde (20 Ticks) werden einmal alle darunter liegenden Befehle ausgeführt. Beim Zurücksetzen wird der Wert der Beginnen-Variable entweder auf 15 gesetzt oder um eins reduziert, wenn wartende Spieler vorhanden sind.
scoreboard players add #VarManSV.2Tick PZManSV.2Wert 1
execute if score #VarManSV.2Tick PZManSV.2Wert matches 1..19 run return 0
scoreboard players set #VarManSV.2Tick PZManSV.2Wert 0

# Wenn es keine wartende Spieler gibt, wird der Zähler auf den Höchstwert gesetzt, ansonsten wird er runter gezählt.
execute if score VarManSV.2Wartende PZManSV.2Wert matches 0 run scoreboard players set VarManSV.2Beginnen PZManSV.2Wert 15
execute if score VarManSV.2Wartende PZManSV.2Wert matches 1.. run scoreboard players remove VarManSV.2Beginnen PZManSV.2Wert 1
