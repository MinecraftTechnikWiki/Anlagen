# Das Punkte-Ziel wird gelöscht.
scoreboard objectives remove PZStaMa.4Wert

# Das Etikett wird entfernt.
tag @a[tag=EtiStaMa.4Auswahl] remove EtiStaMa.4Auswahl

# Die Rüstungsständer werden aus dem Inventar gelöscht, sowie auf dem Boden als Drop und Objekt.
clear @a minecraft:armor_stand{EigStaMa.4Alle:true}
tag @e[type=minecraft:item,nbt={Item:{tag:{EigStaMa.4Alle:true} } }] add EtiStaMa.4Alle
kill @e[tag=EtiStaMa.4Alle]
