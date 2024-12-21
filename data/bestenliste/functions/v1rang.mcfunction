# Zuerst wird die Rang-Nummer bestimmt und anschließend wird von allen Mitspielern die noch nicht aufgelistet sind der Punktestand genommen und nur der mit dem höchsten Wert wird in die Variable gespeichert.
scoreboard players add VarBestLi.1Rang PZBestLi.1Wert 1
scoreboard players set VarBestLi.1HoechsterWert PZBestLi.1Wert 0
scoreboard players operation VarBestLi.1HoechsterWert PZBestLi.1Wert > @e[tag=EtiBestLi.1Mitspieler,tag=!EtiBestLi.1Erledigt] PZBestLi.1Wert

# Der Spieler mit dem höchsten Punktestand wird herausgesucht. Allerdings kann es sein, dass es mehrere Spieler sind.
execute as @e[tag=EtiBestLi.1Mitspieler,tag=!EtiBestLi.1Erledigt] if score @s PZBestLi.1Wert = VarBestLi.1HoechsterWert PZBestLi.1Wert run tag @s add EtiBestLi.1Hoechste

# Damit nur einer ausgewählt wird, wird von denen die den höchsten Wert hat, der erste genommen.
tag @e[tag=EtiBestLi.1Hoechste,sort=arbitrary,limit=1] add EtiBestLi.1Erledigt

# Der Textdarsteller der den aktuellen Rang wiederspiegelt bekommt in seinen Namen den Text des Namen des Mitspielers mit dem höchsten Wert.
execute as @e[distance=..0.5,type=minecraft:text_display,tag=EtiBestLi.1Rang] if score @s PZBestLi.1Wert = VarBestLi.1Rang PZBestLi.1Wert run data modify entity @s text set value '["",{"score":{"name":"VarBestLi.1Rang","objective":"PZBestLi.1Wert"},"color":"aqua","bold":true},{"text":". ","color":"aqua","bold":true},{"selector":"@e[tag=EtiBestLi.1Hoechste,tag=EtiBestLi.1Erledigt,sort=nearest,limit=1]"},{"text":" - ","color":"gray","bold":true},{"score":{"name":"@e[tag=EtiBestLi.1Hoechste,tag=EtiBestLi.1Erledigt,sort=nearest,limit=1]","objective":"PZBestLi.1Wert"},"color":"dark_purple","bold":true}]'

# Das Etikett wird wieder entfernt, damit es beim nächsten Aufruf dieser Funktion wieder verwendet werden kann.
tag @e[tag=EtiBestLi.1Hoechste] remove EtiBestLi.1Hoechste

# Die Variable die die Anzahl der Mitspieler repräsentiert wird um eins reduziert. Nur wenn es noch weitere Mitspieler gibt und die Tafel noch nicht den letzten Rang erreicht hat, wird die Rang-Funktion erneut aufgerufen.
scoreboard players remove VarBestLi.1Mitspieler PZBestLi.1Wert 1
execute if score VarBestLi.1Mitspieler PZBestLi.1Wert matches 1.. if score VarBestLi.1Rang PZBestLi.1Wert <= @s PZBestLi.1Wert positioned ~ ~-0.4 ~ run function bestenliste:v1rang
