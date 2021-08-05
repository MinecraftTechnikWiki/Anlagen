# Die Punkte-Ziele werden entfernt.
scoreboard objectives remove PZSperrZ.4Ausl
scoreboard objectives remove PZSperrZ.4Groes

# Der Rüstungsständer wird aus dem Inventar gelöscht.
clear @a minecraft:armor_stand{EigSperrZ.4Alle:true}

# Die eventuell vorhandenen Etiketten werden entfernt.
tag @a[tag=EtiSperrZ.4Nachricht] remove EtiSperrZ.4Nachricht
tag @a[tag=EtiSperrZ.4Auswahl] remove EtiSperrZ.4Auswahl

# Rüstungsständer auf dem Boden oder platzierte Rüstungsständer werden entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigSperrZ.4Alle:true} } }] add EtiSperrZ.4Alle
kill @e[tag=EtiSperrZ.4Alle]
