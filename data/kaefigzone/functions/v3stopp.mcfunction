# Die Punkte-Ziele werden entfernt.
scoreboard objectives remove PZKaefZ.3Ausl
scoreboard objectives remove PZKaefZ.3Groes
scoreboard objectives remove PZKaefZ.3Zeit

# Die Rüstungsständer werden aus dem Inventar entfernt.
clear @a minecraft:armor_stand[minecraft:custom_data~{EigKaefZ.3Alle:true}]

# Die eventuell vorhandenen Etiketten werden entfernt.
tag @a[tag=EtiKaefZ.3Nachricht] remove EtiKaefZ.3Nachricht
tag @a[tag=EtiKaefZ.3Auswahl] remove EtiKaefZ.3Auswahl
tag @a[tag=EtiKaefZ.3Gefangen] remove EtiKaefZ.3Gefangen

# Die Rüstungsständer die platziert wurden oder auf den Boden geworfen wurden, werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigKaefZ.3Alle:true}] run kill @s
kill @e[tag=EtiKaefZ.3Alle]
