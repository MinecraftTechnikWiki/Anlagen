# Die zwei Punkte-Ziele werden entfernt.
scoreboard objectives remove PZManSV.2Ausl
scoreboard objectives remove PZManSV.2Wert

# Die vier Mannschaften werden entfernt.
team remove TMManSV.2Team1
team remove TMManSV.2Team2
team remove TMManSV.2Team3
team remove TMManSV.2Team4

# Aus den Inventaren der Spieler werden die Stöcke und Helme entfernt.
clear @a *[minecraft:custom_data~{EigManSV.2Alle:true}]

# Das eventuell vorhandene Etikett wird entfernt.
tag @a[tag=EtiManSV.2Auswahl] remove EtiManSV.2Auswahl

# Die Plattform an der Position des Markierers wird entfernt.
execute at @e[type=minecraft:marker,tag=EtiManSV.2Wartesaal] run fill ~-5 ~ ~-5 ~5 ~ ~5 minecraft:air replace minecraft:gray_concrete

# Drops die auf den Boden geworfen wurden, erhalten ein Etikett und alle Objekte mit dem Etikett werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigManSV.2Alle:true}] run kill @s
kill @e[tag=EtiManSV.2Alle]
