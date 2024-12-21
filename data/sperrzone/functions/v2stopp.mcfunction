# Die Rüstungsständer werden wieder aus dem Inventar gelöscht.
clear @a minecraft:armor_stand[minecraft:custom_data~{EigSperrZ.2Alle:true}]

# Die platzierten und auf den Boden geworfenen Rüstungsständer werden gelöscht.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigSperrZ.2Alle:true}] run kill @s
kill @e[tag=EtiSperrZ.2Alle]
