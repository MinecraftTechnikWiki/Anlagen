# Das Punkte-Ziel wird wieder entfernt.
scoreboard objectives remove PZBeOFl.1Wert

# Falls Spieler einen der Menü-Gegenstände noch besitzen, werden diese entfernt.
clear @a #benutzeroberflaeche:v1menu{EigBeOFl.1Alle:true}

# Damit die Güterlore beim späteren Entfernen nichts droppt, werden alle Gegenstände entfernt.
data remove entity @e[type=minecraft:chest_minecart,tag=EtiBeOFl.1GUI,sort=nearest,limit=1] Items

# Gegenstände als Drop und die Güterlore werden entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigBeOFl.1Alle:true} } }] add EtiBeOFl.1Alle
kill @e[tag=EtiBeOFl.1Alle]
