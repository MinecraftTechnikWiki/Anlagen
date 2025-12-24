# Die Punkte-Ziele werden entfernt.
scoreboard objectives remove PZSperrZ.3Ausl
scoreboard objectives remove PZSperrZ.3Groes

# Die Rüstungsständer werden aus dem Inventar entfernt.
clear @a minecraft:armor_stand[minecraft:custom_data~{EigSperrZ.3Alle:true}]

# Die eventuell vorhandenen Etiketten werden entfernt.
tag @a[tag=EtiSperrZ.3Nachricht] remove EtiSperrZ.3Nachricht
tag @a[tag=EtiSperrZ.3Auswahl] remove EtiSperrZ.3Auswahl

# Die Rüstungsständer die platziert wurden oder auf den Boden geworfen wurden, werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigSperrZ.3Alle:true}] run kill @s
kill @e[tag=EtiSperrZ.3Alle]
