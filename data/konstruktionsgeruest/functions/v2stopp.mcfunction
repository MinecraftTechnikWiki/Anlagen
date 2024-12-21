# Das Punkte-Ziel wird entfernt.
scoreboard objectives remove PZKonG.2Wert

# Die Rüstungsständer werden aus dem Inventar entfernt.
clear @a minecraft:armor_stand[minecraft:custom_data~{EigKonG.2Alle:true}]

# Die Plattform des Gerüsts wird entfernt.
execute at @e[type=minecraft:armor_stand,tag=EtiKonG.2Geruest] run fill ~ ~ ~ ~15 ~15 ~15 minecraft:air replace

# Herumliegende Drops und die Rüstungsständer in der Welt, werden entfernt.
execute at @e[type=minecraft:armor_stand,tag=EtiKonG.2Geruest] run kill @e[type=!minecraft:player,dx=15,dy=15,dz=15]
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigKonG.2Alle:true}] run kill @s
kill @e[tag=EtiKonG.2Alle]
