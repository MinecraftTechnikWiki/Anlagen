# Die Punkte-Ziele werden entfernt.
scoreboard objectives remove PZBestLi.1Ausl
scoreboard objectives remove PZBestLi.1Wert

# Die Rüstungsständer werden aus den Inventaren der Spieler entfernt.
clear @a minecraft:armor_stand[minecraft:custom_data~{EigBestLi.1Alle:true}]

# Die Etiketten werden entfernt.
tag @a[tag=EtiBestLi.1Auswahl] remove EtiBestLi.1Auswahl
tag @a[tag=EtiBestLi.1Mitspieler] remove EtiBestLi.1Mitspieler

# Gedroppte Gegenstände und Objekte werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigBestLi.1Alle:true}] run kill @s
kill @e[tag=EtiBestLi.1Alle]
