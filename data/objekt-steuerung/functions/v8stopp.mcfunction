# Die Rüstungsständer werden aus dem Inventar gelöscht und alle platzieren aus der Welt entfernt.
clear @a[distance=..15] minecraft:armor_stand[minecraft:custom_data~{EigObjSt.8Alle:true}]
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigObjSt.8Alle:true}] run kill @s
kill @e[tag=EtiObjSt.8Alle]
