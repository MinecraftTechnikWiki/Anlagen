# Das Punkte-Ziel wird entfernt.
scoreboard objectives remove PZKonG.2Wert

# Die Rüstungsständer werden aus dem Inventar entfernt.
clear @a minecraft:armor_stand{EigKonG.2Alle:true}

# Die Plattform des Gerüsts wird entfernt.
execute at @e[type=minecraft:armor_stand,tag=EtiKonG.2Geruest] run fill ~ ~ ~ ~15 ~15 ~15 minecraft:air replace

# Herumliegende Drops und die Rüstungsständer in der Welt, werden entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigKonG.2Alle:true} } }] add EtiKonG.2Alle
kill @e[tag=EtiKonG.2Alle]
