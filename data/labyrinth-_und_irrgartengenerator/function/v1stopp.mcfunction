# Das Punkte-Ziel wird entfernt.
scoreboard objectives remove PZLaUIr.1Gross

# Alle Rüstungsständer mit der entsprechenden Eigenschaft werden aus den Inventaren entfernt.
clear @a minecraft:armor_stand[minecraft:custom_data~{EigLaUIr.1Alle:true}]

# Das Etikett wird entfernt.
tag @a[tag=EtiLaUIr.1Auswahl] remove EtiLaUIr.1Auswahl

# An der Position der Markierer wird Luft platziert, sodass das gesamte Labyrinth entfernt wird.
execute at @e[type=minecraft:marker,tag=EtiLaUIr.1Gang] run fill ~ ~ ~ ~-2 ~3 ~-2 minecraft:air replace

# Die eventuell auf den Boden geworfenen Gegenstände für das Labyrinth werden etikettiert und anschließend werden alle Objekte mit diesem Etikett entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigLaUIr.1Alle:true}] run kill @s
kill @e[tag=EtiLaUIr.1Alle]
