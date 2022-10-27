# Die Punkte-Ziele werden entfernt.
scoreboard objectives remove PZBestLi.1Ausl
scoreboard objectives remove PZBestLi.1Wert

# Die Rüstungsständer werden aus den Inventaren der Spieler entfernt.
clear @a minecraft:armor_stand{EigBestLi.1Alle:true}

# Die Etiketten werden entfernt.
tag @a[tag=EtiBestLi.1Auswahl] remove EtiBestLi.1Auswahl
tag @a[tag=EtiBestLi.1Mitspieler] remove EtiBestLi.1Mitspieler

# Das Schild wird durch Luft ersetzt.
execute at @e[type=minecraft:marker,tag=EtiBestLi.1Schild] run setblock ~ ~ ~ minecraft:air replace

# Gedroppte Gegenstände und Objekte werden entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigBestLi.1Alle:true} } }] add EtiBestLi.1Alle
kill @e[tag=EtiBestLi.1Alle]
