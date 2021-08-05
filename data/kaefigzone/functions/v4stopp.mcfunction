# Die Punkte-Ziele werden entfernt.
scoreboard objectives remove PZKaefZ.4Ausl
scoreboard objectives remove PZKaefZ.4Groes
scoreboard objectives remove PZKaefZ.4Zeit

# Der Rüstungsständer wird aus dem Inventar gelöscht.
clear @a minecraft:armor_stand{EigKaefZ.4Alle:true}

# Die eventuell vorhandenen Etiketten werden entfernt.
tag @a[tag=EtiKaefZ.4Nachricht] remove EtiKaefZ.4Nachricht
tag @a[tag=EtiKaefZ.4Auswahl] remove EtiKaefZ.4Auswahl
tag @a[tag=EtiKaefZ.4Gefangen] remove EtiKaefZ.4Gefangen

# Rüstungsständer auf dem Boden oder platzierte Rüstungsständer werden entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigKaefZ.4Alle:true} } }] add EtiKaefZ.4Alle
kill @e[tag=EtiKaefZ.4Alle]
