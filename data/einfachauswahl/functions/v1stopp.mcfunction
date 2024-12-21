# Das Punkte-Ziel wird gelöscht.
scoreboard objectives remove PZEinfA.1Klick

# Die Rüstungsständer mit der bestimmten Eigenschaft werden entfernt
clear @a[distance=..50] minecraft:armor_stand[minecraft:custom_data~{EigEinfA.1Alle:true}]

# Alle platzierten und auf dem Boden liegende Rüstungsständer werden gelöscht.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigEinfA.1Alle:true}] run kill @s
kill @e[tag=EtiEinfA.1Alle]
