# Das Punkte-Ziel wird gelöscht.
scoreboard objectives remove PZKaefZ.1Zeit

# Alle Etiketten, die die Spieler eventuell noch besitzen werden entfernt.
tag @a[tag=EtiKaefZ.1InZone] remove EtiKaefZ.1InZone
tag @a[tag=EtiKaefZ.1Gefangen] remove EtiKaefZ.1Gefangen

# Alle Rüstungsständer mit entsprechender Eigenschaft, im Inventar werden entfernt.
clear @a minecraft:armor_stand[minecraft:custom_data~{EigKaefZ.1Alle:true}]

# Die Zonen sowie Rüstungsständer die auf den Boden geworfen wurden, werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigKaefZ.1Alle:true}] run kill @s
kill @e[tag=EtiKaefZ.1Alle]
