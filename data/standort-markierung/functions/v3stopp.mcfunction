# Das Punkte-Ziel wird gelöscht.
scoreboard objectives remove PZStaMa.3Wert

# Das Etikett wird entfernt.
tag @a[tag=EtiStaMa.3Auswahl] remove EtiStaMa.3Auswahl

# Die Rüstungsständer werden aus dem Inventar gelöscht, sowie auf dem Boden als Drop und Objekt.
clear @a minecraft:armor_stand{EigStaMa.3Alle:true}
tag @e[type=minecraft:item,nbt={Item:{tag:{EigStaMa.3Alle:true} } }] add EtiStaMa.3Alle
kill @e[tag=EtiStaMa.3Alle]
