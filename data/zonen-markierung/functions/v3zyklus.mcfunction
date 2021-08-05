# Wenn eine Zone in form eines Rüstungsständers gerade platziert wurde, wird diesem der nächste Wert zugewiesen und danach das Etikett entfernt.
execute as @e[type=minecraft:armor_stand,tag=EtiZonMa.3Rangfolge] store result score @s PZZonMa.3Rang run scoreboard players add VarZonMa.3Rangfolge PZZonMa.3Rang 1
tag @e[type=minecraft:armor_stand,tag=EtiZonMa.3Rangfolge] remove EtiZonMa.3Rangfolge

# Alle Rüstungsständer die als Zone fungieren, rufen die Markierungs-Funktion an ihrer Position auf.
execute as @e[type=minecraft:armor_stand,tag=EtiZonMa.3Zone] at @s run function zonen-markierung:v3markierung

# Spieler die das Spiel verlassen haben, bekommen das Etikett entfernt, damit sie beim Beitreten innerhalb einer Zone erneut die Nachricht erhalten.
tag @a[tag=EtiZonMa.3Nachricht,scores={PZZonMa.3Rang=1..}] remove EtiZonMa.3Nachricht

# Alle Spieler erhalten zuerst die größte Ganzzahl und anschließend bekommt der Spieler den niedrigsten Wert von zwei oder mehr überlappenden Zonen.
scoreboard players set @a PZZonMa.3Rang 2147483647
execute as @e[type=minecraft:armor_stand,tag=EtiZonMa.3Kugel] at @s run scoreboard players operation @a[distance=..5] PZZonMa.3Rang < @s PZZonMa.3Rang
execute as @e[type=minecraft:armor_stand,tag=EtiZonMa.3Kubus] at @s positioned ~-5 ~ ~-5 run scoreboard players operation @a[dx=10,dy=5,dz=10] PZZonMa.3Rang < @s PZZonMa.3Rang

# Wenn der Spieler innerhalb einer Zone sich befindet, die mit einer anderen Zone überlappt, wird geprüft welche der beiden Zonen zuerst platziert wurde und falls der Spieler nicht die gleiche Nummer besitzt, wird ihm das Etikett für die Nachricht entfernt.
execute as @e[type=minecraft:armor_stand,tag=EtiZonMa.3Zone] at @s at @a[distance=..15,tag=EtiZonMa.3Nachricht] if score @s PZZonMa.3Rang = @p PZZonMa.3Rang unless score @p PZZonMa.3ZonenNr = @s PZZonMa.3ZonenNr run tag @p remove EtiZonMa.3Nachricht
execute as @e[type=minecraft:armor_stand,tag=EtiZonMa.3Zone] at @s at @a[distance=..15] if score @s PZZonMa.3Rang = @p PZZonMa.3Rang run scoreboard players operation @p PZZonMa.3ZonenNr = @s PZZonMa.3ZonenNr

# Von der Position der Zone aus, wird geprüft ob die Spieler noch nicht die Nachricht erhalten haben und einen Wert der kleiner als die größte Ganzzahl besitzen. Und nur wenn die Spieler den gleichen Wert wie die Zone besitzen, erhalten sie von dieser Zone eine Nachricht für das Betreten.
execute as @e[type=minecraft:armor_stand,tag=EtiZonMa.3Zone] at @s at @a[distance=..15,tag=!EtiZonMa.3Nachricht,scores={PZZonMa.3Rang=..2147483646}] if score @s PZZonMa.3Rang = @p PZZonMa.3Rang run tellraw @p ["Zonen-Markierung.3:\n",{"text":"Sie betreten [","color":"gray","bold":true},{"entity":"@s","nbt":"CustomName","interpret":true},{"text":"]","color":"gray","bold":true}]
execute as @e[type=minecraft:armor_stand,tag=EtiZonMa.3Zone] at @s at @a[distance=..15,tag=!EtiZonMa.3Nachricht,scores={PZZonMa.3Rang=..2147483646}] if score @s PZZonMa.3Rang = @p PZZonMa.3Rang run title @p actionbar ["",{"text":"Sie betreten [","color":"gray","bold":true},{"entity":"@s","nbt":"CustomName","interpret":true},{"text":"]","color":"gray","bold":true}]

# Alle Spieler die eine Zone betreten haben (Wert kleiner als größte Ganzzahl) und das Etikett für die Nachricht nicht besitzen, erhalten das Etikett.
tag @a[tag=!EtiZonMa.3Nachricht,scores={PZZonMa.3Rang=..2147483646}] add EtiZonMa.3Nachricht

# Spieler die das Etikett für die Nachricht besitzen und auf keiner Zone mehr sind, erhalten die Nachricht. Anschließend wird das Etikett entfernt.
tellraw @a[tag=EtiZonMa.3Nachricht,scores={PZZonMa.3Rang=2147483647}] ["Zonen-Markierung.3:\n",{"text":"Sie verlassen die Zone","color":"gray","bold":true}]
title @a[tag=EtiZonMa.3Nachricht,scores={PZZonMa.3Rang=2147483647}] actionbar ["",{"text":"Sie verlassen die Zone","color":"gray","bold":true}]
tag @a[tag=EtiZonMa.3Nachricht,scores={PZZonMa.3Rang=2147483647}] remove EtiZonMa.3Nachricht

# Damit beim erneuten Durchlauf das Verlassen des Spiels erkannt werden kann, wird der Wert wieder auf null gesetzt.
scoreboard players set @a[scores={PZZonMa.3Rang=1..}] PZZonMa.3Rang 0

# An der Position der Spieler wird geprüft ob sich in der Nähe Zonen befinden. Wenn das zutrifft, wird von in der Nähe liegenden Drops die Drop-Funktion aufgerufen.
execute at @a as @e[distance=..5,type=minecraft:armor_stand,tag=EtiZonMa.3Zone,tag=!EtiZonMa.3Symbol] at @s if entity @e[distance=..3,type=minecraft:item,sort=nearest,limit=1] run function zonen-markierung:v3drop
