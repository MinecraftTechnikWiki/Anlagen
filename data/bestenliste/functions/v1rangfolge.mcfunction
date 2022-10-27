# Zuerst wird die Rangfolge-Nummer bestimmt und anschließend wird von allen Mitspielern die noch nicht aufgelistet sind der Punktestand genommen und nur der mit dem höchsten Wert wird in die Variable gespeichert.
scoreboard players add VarBestLi.1Rangfolge PZBestLi.1Wert 1
scoreboard players set VarBestLi.1HoechsterWert PZBestLi.1Wert 0
scoreboard players operation VarBestLi.1HoechsterWert PZBestLi.1Wert > @e[tag=EtiBestLi.1Mitspieler,tag=!EtiBestLi.1Erledigt] PZBestLi.1Wert

# Der Spieler mit dem höchsten Punktestand wird herausgesucht. Allerdings kann es sein, dass es mehrere sind.
execute as @e[tag=EtiBestLi.1Mitspieler,tag=!EtiBestLi.1Erledigt] if score @s PZBestLi.1Wert = VarBestLi.1HoechsterWert PZBestLi.1Wert run tag @s add EtiBestLi.1Ranghoechste

# Damit nur einer ausgewählt wird, wird von denen die den höchsten Wert hat, der erste genommen.
tag @e[tag=EtiBestLi.1Ranghoechste,sort=arbitrary,limit=1] add EtiBestLi.1Erledigt

# An der Position des Markierers befindet sich das Schild und der Name des Mitspielers mit dem höchsten Wert in diesen Aufruf wird auf das Schild geschrieben, inklusive Rang und Punktzahl.
execute at @e[type=minecraft:marker,tag=EtiBestLi.1Schild,sort=nearest,limit=1] run data merge block ~ ~ ~ {Text1:'["",{"score":{"name":"VarBestLi.1Rangfolge","objective":"PZBestLi.1Wert"},"color":"aqua","bold":true},{"text":". ","color":"aqua","bold":true},{"selector":"@e[tag=EtiBestLi.1Ranghoechste,tag=EtiBestLi.1Erledigt,sort=nearest,limit=1]"},{"text":" - ","color":"gray","bold":true},{"score":{"name":"@e[tag=EtiBestLi.1Ranghoechste,tag=EtiBestLi.1Erledigt,sort=nearest,limit=1]","objective":"PZBestLi.1Wert"},"color":"dark_purple","bold":true}]'}

# Der Rüstungsständer der den aktuellen Rang wiederspiegelt bekommt in seinen Namen den Text vom Schild gespeichert.
execute as @e[distance=..0.5,type=minecraft:armor_stand,tag=EtiBestLi.1TafelRang] if score @s PZBestLi.1Wert = VarBestLi.1Rangfolge PZBestLi.1Wert at @e[type=minecraft:marker,tag=EtiBestLi.1Schild,sort=nearest,limit=1] store success entity @s CustomNameVisible byte 1 run data modify entity @s CustomName set from block ~ ~ ~ Text1

# Das Etikett wird wieder entfernt, damit es beim nächsten Aufruf dieser Funktion wieder verwendet werden kann.
tag @e[tag=EtiBestLi.1Ranghoechste] remove EtiBestLi.1Ranghoechste

# Die Variable die die Anzahl der Mitspieler repräsentiert wird um eins reduziert. Nur wenn es noch weitere Mitspieler gibt und die Tafel noch nicht den letzten Rang erreicht hat, wird die Rangfolge-Funktion erneut aufgerufen.
scoreboard players remove VarBestLi.1Mitspieler PZBestLi.1Wert 1
execute if score VarBestLi.1Mitspieler PZBestLi.1Wert matches 1.. if score VarBestLi.1Rangfolge PZBestLi.1Wert <= @s PZBestLi.1Wert positioned ~ ~-0.4 ~ run function bestenliste:v1rangfolge
