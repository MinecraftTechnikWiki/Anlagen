# Die Punkte-Ziele werden entfernt.
scoreboard objectives remove PZSperrZ.4Ausl
scoreboard objectives remove PZSperrZ.4Groes

# Der Rüstungsständer wird aus dem Inventar gelöscht.
clear @a minecraft:armor_stand[minecraft:custom_data~{EigSperrZ.4Alle:true}]

# Die eventuell vorhandenen Etiketten werden entfernt.
tag @a[tag=EtiSperrZ.4Nachricht] remove EtiSperrZ.4Nachricht
tag @a[tag=EtiSperrZ.4Auswahl] remove EtiSperrZ.4Auswahl

# Rüstungsständer auf dem Boden oder platzierte Rüstungsständer werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigSperrZ.4Alle:true}] run kill @s
kill @e[tag=EtiSperrZ.4Alle]
