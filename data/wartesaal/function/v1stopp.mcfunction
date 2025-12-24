# Punkte-Ziele werden entfernt.
scoreboard objectives remove PZWartS.1Wert
scoreboard objectives remove PZWartS.1Verlassen

# Mannschaften werden entfernt.
team remove TMWartS.1Lobby
team remove TMWartS.1Spielen

# Bossleiste wird entfernt.
bossbar remove wartesaal:v1lobby

# Der datenspeicher wird geleert.
data remove storage wartesaal:v1daten "EigWartS.1Name"

# Betten werden aus den Inventaren gelöscht.
clear @a minecraft:red_bed[minecraft:custom_data~{EigWartS.1Alle:true}]

# Das Teleporter-Bauwerk wird entfernt.
execute at @n[type=minecraft:text_display,tag=EtiWartS.1Teleporter] run fill ~-8 ~-3 ~-8 ~8 ~15 ~8 minecraft:air replace

# Das Spielfeld wird entfernt.
execute at @n[type=minecraft:marker,tag=EtiWartS.1Spielfeld] run fill ~ ~ ~ ~26 ~33 ~26 minecraft:air replace
execute at @n[type=minecraft:marker,tag=EtiWartS.1Spielfeld] run fill ~ ~ ~ ~-26 ~33 ~26 minecraft:air replace
execute at @n[type=minecraft:marker,tag=EtiWartS.1Spielfeld] run fill ~ ~ ~ ~26 ~33 ~-26 minecraft:air replace
execute at @n[type=minecraft:marker,tag=EtiWartS.1Spielfeld] run fill ~ ~ ~ ~-26 ~33 ~-26 minecraft:air replace

# Der Wartesaal wird entfern.
execute at @n[type=minecraft:interaction,tag=EtiWartS.1Wartesaal] run fill ~-11 ~-1 ~-11 ~11 ~6 ~11 minecraft:air replace

# Alle Spieler werden vom spielfeld weg teleportiert die noch darin waren.
execute at @n[type=minecraft:marker,tag=EtiWartS.1Spielfeld] positioned ~-22 ~-1 ~-22 as @a[dx=44,dy=44,dz=44] at @s run function wartesaal:v1verlassen

# Alle Gegenstände und Objekte des wartesaals werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigWartS.1Alle:true}] run kill @s
kill @e[tag=EtiWartS.1Alle]

# Der Chunk wird entladen.
forceload remove ~ ~

# Nur wenn die Partikelwolke von der Einschaltsicherung nicht vorhanden ist, wird eine Nachricht ausgegeben.
execute unless entity @e[type=minecraft:area_effect_cloud,tag=EtiWartS.1Start] run tellraw @a[distance=..25] ["Wartesaal.1:\n",{text:"Die Lobby wurde entfernt!",bold:true}]
