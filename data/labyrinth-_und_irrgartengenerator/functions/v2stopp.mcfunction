# Das Punkte-Ziel wird entfernt.
scoreboard objectives remove PZLaUIr.2Gross

# Die Rüstungsständer mit der speziellen Eigenschaft werden aus allen Spielern-Inventaren gelöscht.
clear @a minecraft:armor_stand[minecraft:custom_data~{EigLaUIr.2Alle:true}]

# Das Etikett wird entfernt.
tag @a[tag=EtiLaUIr.2Auswahl] remove EtiLaUIr.2Auswahl

# An der Position des Markierers wird Luft platziert, sodass der gesamte Irrgarten entfernt wird.
execute at @e[type=minecraft:marker,tag=EtiLaUIr.2Gang] run fill ~ ~ ~ ~-2 ~3 ~-2 minecraft:air replace

# Die gedroppten Rüstungsständer erhalten ein Etikett und alle Objekte mit diesem Etikett werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigLaUIr.2Alle:true}] run kill @s
kill @e[tag=EtiLaUIr.2Alle]
