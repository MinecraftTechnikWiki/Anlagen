# Das Punkte-Ziel wird gelöscht.
scoreboard objectives remove PZStaMa.4Wert

# Das Etikett wird entfernt.
tag @a[tag=EtiStaMa.4Auswahl] remove EtiStaMa.4Auswahl

# Die Rüstungsständer werden aus dem Inventar gelöscht, sowie auf dem Boden als Drop und Objekt.
clear @a minecraft:armor_stand[minecraft:custom_data~{EigStaMa.4Alle:true}]
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigStaMa.4Alle:true}] run kill @s
kill @e[tag=EtiStaMa.4Alle]
