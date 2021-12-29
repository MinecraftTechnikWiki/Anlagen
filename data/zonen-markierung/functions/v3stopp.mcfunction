# Die beiden Punkte-Ziele werden entfernt.
scoreboard objectives remove PZZonMa.3ZonenNr
scoreboard objectives remove PZZonMa.3Rang

# Das Etikett, das eventuell noch vorhanden sien kann, wird entfernt.
tag @a[tag=EtiZonMa.3Nachricht] remove EtiZonMa.3Nachricht

# Die Gegenstände mit der speziellen Eigenschaft werden gelöscht.
clear @a minecraft:armor_stand{EigZonMa.3Alle:true}
clear @a minecraft:crafting_table{EigZonMa.3Alle:true}
clear @a minecraft:chest{EigZonMa.3Alle:true}
clear @a minecraft:furnace{EigZonMa.3Alle:true}

# Das Schild an der Position der Partikelwolke wird entfernt.
execute at @e[type=minecraft:marker,tag=EtiZonMa.3Schild] run setblock ~ ~ ~ minecraft:air replace

# Alle Gegenstände die evnetuell vom Spieler auf den Boden geworfen wurden werden mit einem Etikett ausgestattet und alle Objekte mit diesem werden gelöscht.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigZonMa.3Alle:true} } }] add EtiZonMa.3Alle
kill @e[tag=EtiZonMa.3Alle]
