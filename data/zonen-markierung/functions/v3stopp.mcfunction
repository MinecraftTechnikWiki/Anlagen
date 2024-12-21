# Die beiden Punkte-Ziele werden entfernt.
scoreboard objectives remove PZZonMa.3ZonenNr
scoreboard objectives remove PZZonMa.3Rang

# Das Etikett, das eventuell noch vorhanden sien kann, wird entfernt.
tag @a[tag=EtiZonMa.3Nachricht] remove EtiZonMa.3Nachricht

# Die Gegenstände mit der speziellen Eigenschaft werden gelöscht.
clear @a *[minecraft:custom_data~{EigZonMa.3Alle:true}]

# Das Schild an der Position des Markierers wird entfernt.
execute at @e[type=minecraft:marker,tag=EtiZonMa.3Schild] run setblock ~ ~ ~ minecraft:air replace

# Alle Gegenstände die evnetuell vom Spieler auf den Boden geworfen wurden werden mit einem Etikett ausgestattet und alle Objekte mit diesem werden gelöscht.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigZonMa.3Alle:true}] run kill @s
kill @e[tag=EtiZonMa.3Alle]
