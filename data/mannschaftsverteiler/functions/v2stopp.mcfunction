# Die zwei Punkte-Ziele werden entfernt.
scoreboard objectives remove PZManSV.2Ausl
scoreboard objectives remove PZManSV.2Wert

# die vier Mannschaften werden entfernt.
team remove TMManSV.2Team1
team remove TMManSV.2Team2
team remove TMManSV.2Team3
team remove TMManSV.2Team4

# Aus den Inventaren der Spieler werden die Stöcke und Helme entfernt.
clear @a minecraft:stick{EigManSV.2Alle:true}
clear @a minecraft:leather_helmet{EigManSV.2Alle:true}

# Das eventuell vorhandene Etikett wird entfernt.
tag @a[tag=EtiManSV.2Auswahl] remove EtiManSV.2Auswahl

# Die Plattform an der Position des Markierers wird entfernt.
execute at @e[type=minecraft:marker,tag=EtiManSV.2Plattform] run fill ~-5 ~ ~-5 ~5 ~ ~5 minecraft:air replace minecraft:gray_concrete

# Drops die auf den Boden geworfen wurden, erhalten ein Etikett und alle Objekte mit dem Etikett werden entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigManSV.2Alle:true} } }] add EtiManSV.2Alle
kill @e[tag=EtiManSV.2Alle]
