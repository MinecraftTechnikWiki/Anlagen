# Die beiden Punkte-Ziele werden wieder gelöscht.
scoreboard objectives remove PZKonG.3Ausl
scoreboard objectives remove PZKonG.3Wert

# Das Etikett wird entfernt.
tag @a[tag=EtiKonG.3Auswahl] remove EtiKonG.3Auswahl

# Die Rüstungsständer werden aus dem Inventar entfernt.
clear @a minecraft:armor_stand{EigKonG.3Alle:true}

# Die Blöcke für das Gerüst werden entfernt.
execute at @e[type=minecraft:armor_stand,tag=EtiKonG.3Geruest] run fill ~ ~ ~ ~47 ~7 ~47 minecraft:air replace

# Drops und die Gerüste werden entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigKonG.3Alle:true} } }] add EtiKonG.3Alle
kill @e[tag=EtiKonG.3Alle]
