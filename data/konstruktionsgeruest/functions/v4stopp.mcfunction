# Die beiden Punkte-Ziele werden entfernt.
scoreboard objectives remove PZKonG.4Ausl
scoreboard objectives remove PZKonG.4Wert

# Die Etiketten werden entfernt.
tag @a[tag=EtiKonG.4Auswahl] remove EtiKonG.4Auswahl
tag @a[tag=EtiKonG.4Mittelpunkt] remove EtiKonG.4Mittelpunkt

# Die Rüstungsständer aus dem Inventar werden entfernt.
clear @a minecraft:armor_stand{EigKonG.4Alle:true}

# Der Boden der Gerüste wird entfernt.
execute at @e[type=minecraft:armor_stand,tag=EtiKonG.4Geruest] run fill ~ ~ ~ ~47 ~7 ~47 minecraft:air replace

# Drops und die Gerüste werden entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigKonG.4Alle:true} } }] add EtiKonG.4Alle
kill @e[tag=EtiKonG.4Alle]
