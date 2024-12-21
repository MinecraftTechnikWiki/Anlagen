# Die beiden Punkte-Ziele werden entfernt.
scoreboard objectives remove PZKonG.4Ausl
scoreboard objectives remove PZKonG.4Wert

# Die Etiketten werden entfernt.
tag @a[tag=EtiKonG.4Auswahl] remove EtiKonG.4Auswahl
tag @a[tag=EtiKonG.4Mittelpunkt] remove EtiKonG.4Mittelpunkt

# Die Rüstungsständer aus dem Inventar werden entfernt.
clear @a minecraft:armor_stand[minecraft:custom_data~{EigKonG.4Alle:true}]

# Der Boden der Gerüste wird entfernt.
execute at @e[type=minecraft:armor_stand,tag=EtiKonG.4Geruest] run fill ~ ~ ~ ~47 ~7 ~47 minecraft:air replace
execute at @e[type=minecraft:armor_stand,tag=EtiKonG.4Geruest] if block ~48 ~ ~ quartz_block run fill ~48 ~ ~ ~95 ~7 ~47 minecraft:air replace
execute at @e[type=minecraft:armor_stand,tag=EtiKonG.4Geruest] if block ~ ~ ~48 quartz_block run fill ~ ~ ~48 ~47 ~7 ~95 minecraft:air replace
execute at @e[type=minecraft:armor_stand,tag=EtiKonG.4Geruest] if block ~48 ~ ~48 quartz_block run fill ~48 ~ ~48 ~95 ~7 ~95 minecraft:air replace

# Drops und die Gerüste werden entfernt.
execute at @e[type=minecraft:armor_stand,tag=EtiKonG.4Geruest] run kill @e[type=!minecraft:player,dx=47,dy=7,dz=47]
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigKonG.4Alle:true}] run kill @s
kill @e[tag=EtiKonG.4Alle]
