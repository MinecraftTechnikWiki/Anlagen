# Die Punkte-Ziele werden entfernt.
scoreboard objectives remove PZSperrZ.3Ausl
scoreboard objectives remove PZSperrZ.3Groes

# Die Rüstungsständer werden aus dem Inventar entfernt.
clear @a minecraft:armor_stand{EigSperrZ.3Alle:true}

# Die eventuell vorhandenen Etiketten werden entfernt.
tag @a[tag=EtiSperrZ.3Nachricht] remove EtiSperrZ.3Nachricht
tag @a[tag=EtiSperrZ.3Auswahl] remove EtiSperrZ.3Auswahl

# Die Rüstungsständer die platziert wurden oder auf den Boden geworfen wurden, werden entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigSperrZ.3Alle:true} } }] add EtiSperrZ.3Alle
kill @e[tag=EtiSperrZ.3Alle]
