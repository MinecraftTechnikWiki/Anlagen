# Die beiden Punkte-Ziele werden wieder gelöscht.
scoreboard objectives remove PZKonG.3Ausl
scoreboard objectives remove PZKonG.3Wert

# Die Rüstungsständer werden aus dem Inventar entfernt.
clear @a minecraft:armor_stand[minecraft:custom_data~{EigKonG.3Alle:true}]

# Das Etikett wird entfernt.
tag @a[tag=EtiKonG.3Auswahl] remove EtiKonG.3Auswahl

# Die Blöcke für das Gerüst werden entfernt.
execute at @e[type=minecraft:armor_stand,tag=EtiKonG.3Geruest] run fill ~ ~ ~ ~47 ~7 ~47 minecraft:air replace

# Drops und die Gerüste werden entfernt.
execute at @e[type=minecraft:armor_stand,tag=EtiKonG.3Geruest] run kill @e[type=!minecraft:player,dx=47,dy=7,dz=47]
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigKonG.3Alle:true}] run kill @s
kill @e[tag=EtiKonG.3Alle]
