# Die zwei Punkte-Ziele werden entfernt.
scoreboard objectives remove PZManSA.2Ausl
scoreboard objectives remove PZManSA.2Wert

# Die vier Mannschaften werden entfernt.
team remove TMManSA.2Team1
team remove TMManSA.2Team2
team remove TMManSA.2Team3
team remove TMManSA.2Team4

# Aus den Inventaren der Spieler werden die Stöcke und Helme entfernt.
clear @a *[minecraft:custom_data~{EigManSA.2Alle:true}]

# Das eventuell vorhandene Etikett wird entfernt.
tag @a[tag=EtiManSA.2Auswahl] remove EtiManSA.2Auswahl

# Die Plattform an der Position des Markierers wird entfernt.
execute at @e[type=minecraft:marker,tag=EtiManSA.2Wartesaal] run fill ~-5 ~ ~-5 ~5 ~ ~5 minecraft:air replace minecraft:gray_concrete

# Drops die auf den Boden geworfen wurden, erhalten ein Etikett und alle Objekte mit dem Etikett werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigManSA.2Alle:true}] run kill @s
kill @e[tag=EtiManSA.2Alle]
