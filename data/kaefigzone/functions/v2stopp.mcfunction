# Das Punkte-Ziel wird wieder entfernt.
scoreboard objectives remove PZKaefZ.2Zeit

# Die eventuell noch vorhandenen Etiketten werden entfernt.
tag @a[tag=EtiKaefZ.2InZone] remove EtiKaefZ.2InZone
tag @a[tag=EtiKaefZ.2Gefangen] remove EtiKaefZ.2Gefangen

# Die Rüstungsständer im Inventar werden entfernt.
clear @a minecraft:armor_stand[minecraft:custom_data~{EigKaefZ.2Alle:true}]

# Die Zonen und die auf den Boden geworfenen Rüstungsständer werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigKaefZ.2Alle:true}] run kill @s
kill @e[tag=EtiKaefZ.2Alle]
