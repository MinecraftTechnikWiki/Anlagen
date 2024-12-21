# Das Punkte-Ziel wird entfernt.
scoreboard objectives remove PZMehrfA.1Klick

# Alle Rüstungsständer mit der speziellen Eigenschaft werden aus den Inventaren entfernt.
clear @a[distance=..50] minecraft:armor_stand[minecraft:custom_data~{EigMehrfA.1Alle:true}]

# Alle Rüstungsständer als Objekt in der Welt oder als Drop, werden gelöscht.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigMehrfA.1Alle:true}] run kill @s
kill @e[tag=EtiMehrfA.1Alle]
