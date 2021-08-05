# Die Kugel-Rüstungsständer werden rotiert und je nach Zonen-Art mit einem bestimmten Partikel-Effekt markiert.
execute as @e[type=minecraft:armor_stand,tag=EtiSperrZ.2Kugel] at @s run teleport @s ~ ~ ~ ~5 0
execute at @e[type=minecraft:armor_stand,tag=EtiSperrZ.2Kugel,tag=EtiSperrZ.2Zone] run particle minecraft:campfire_cosy_smoke ^ ^0.5 ^10 0 0 0 0 10 force @a[distance=..25]
execute at @e[type=minecraft:armor_stand,tag=EtiSperrZ.2Kugel,tag=EtiSperrZ.2Frei] run particle minecraft:totem_of_undying ^ ^0.5 ^5 0 0 0 0.1 10 force @a[distance=..25]

# Die Kubus-Rüstungsständer drehen sich jeweils um 90° und dabei wird in die vier Richtungen für Partikel-Effekte gesorgt.
execute as @e[type=minecraft:armor_stand,tag=EtiSperrZ.2Kubus] at @s run teleport @s ~ ~ ~ ~90 0
execute as @e[type=minecraft:armor_stand,tag=EtiSperrZ.2Kubus,y_rotation=135..45] unless entity @s[y_rotation=-135..-45] run tag @s add EtiSperrZ.2Pole
execute at @e[type=minecraft:armor_stand,tag=EtiSperrZ.2Kubus,tag=EtiSperrZ.2Zone,tag=EtiSperrZ.2Pole] run particle minecraft:campfire_cosy_smoke ^ ^0.5 ^10.5 4 0 0 0 10 force @a[distance=..25]
execute at @e[type=minecraft:armor_stand,tag=EtiSperrZ.2Kubus,tag=EtiSperrZ.2Frei,tag=EtiSperrZ.2Pole] run particle minecraft:totem_of_undying ^ ^0.5 ^5.5 2 0 0 0.1 10 force @a[distance=..25]
execute at @e[type=minecraft:armor_stand,tag=EtiSperrZ.2Kubus,tag=EtiSperrZ.2Zone,tag=EtiSperrZ.2Pole] run particle minecraft:campfire_cosy_smoke ^10.5 ^0.5 ^ 0 0 4 0 10 force @a[distance=..25]
execute at @e[type=minecraft:armor_stand,tag=EtiSperrZ.2Kubus,tag=EtiSperrZ.2Frei,tag=EtiSperrZ.2Pole] run particle minecraft:totem_of_undying ^5.5 ^0.5 ^ 0 0 2 0.1 10 force @a[distance=..25]
tag @e[type=minecraft:armor_stand,tag=EtiSperrZ.2Kubus,tag=EtiSperrZ.2Pole] remove EtiSperrZ.2Pole

# Wenn sich der Spieler einer Kugel-Zone nähert, wird geprüft ob er sich in ihr befindet und ob sich andere Zonen mit dieser überlappen. Wenn der Spieler in einer überlappenden Zone ist in der er sich aufhalten darf, wird ihm das Etikett, was er sonst erhalten würde nicht gegeben.
execute at @e[type=minecraft:armor_stand,tag=EtiSperrZ.2Kugel,tag=EtiSperrZ.2Zone] as @a[distance=..10,gamemode=!spectator] at @s unless entity @e[distance=..5,type=minecraft:armor_stand,tag=EtiSperrZ.2Kugel,tag=EtiSperrZ.2Frei] positioned ~-5 ~-10 ~-5 unless entity @e[dx=10,dy=10,dz=10,type=minecraft:armor_stand,tag=EtiSperrZ.2Kubus,tag=EtiSperrZ.2Frei] run tag @s add EtiSperrZ.2InZone

# Wie bei der Kugel-Zone wird geprüft, ob der Spieler sich in einer Kubus-Zone aufhält und nicht in einer überlappenden freien Kubus-Zone. Wenn er sich nur in Kubus-Zonen aufhält, erhält er ein Etikett.
execute at @e[type=minecraft:armor_stand,tag=EtiSperrZ.2Kubus,tag=EtiSperrZ.2Zone] positioned ~-10 ~ ~-10 as @a[dx=20,dy=10,dz=20,gamemode=!spectator,tag=!EtiSperrZ.2InZone] at @s unless entity @e[distance=..5,type=minecraft:armor_stand,tag=EtiSperrZ.2Kugel,tag=EtiSperrZ.2Frei] positioned ~-5 ~-10 ~-5 unless entity @e[dx=10,dy=10,dz=10,type=minecraft:armor_stand,tag=EtiSperrZ.2Kubus,tag=EtiSperrZ.2Frei] run tag @s add EtiSperrZ.2InZone

# Damit der Spieler auch innerhalb von Kugel- und Kubus-Zonen in die richtige Richtung teleportiert wird, wird geprüft ob der Spieler sich in einer Pufferzone aufhält. Dann wird er anders teleportiert, wie wenn er von außen die Zone berührt.
execute at @e[type=minecraft:armor_stand,tag=EtiSperrZ.2Kugel,tag=EtiSperrZ.2Frei] run tag @a[distance=..7,tag=EtiSperrZ.2InZone] add EtiSperrZ.2InPuffer
execute at @e[type=minecraft:armor_stand,tag=EtiSperrZ.2Kubus,tag=EtiSperrZ.2Frei] positioned ~-7 ~ ~-7 run tag @a[dx=14,dy=10,dz=14,tag=EtiSperrZ.2InZone,tag=!EtiSperrZ.2InPuffer] add EtiSperrZ.2InPuffer

# Wenn der Spieler sich innerhalb einer Zone befindet, erhält er einen Warnhinweis. Dieser wird nur einmal ausgesendet. Man erhält ihn erst wieder wenn man die Zone verlassen hat und erneut hinein gehen will.
tellraw @a[tag=EtiSperrZ.2InZone,tag=!EtiSperrZ.2Nachricht] ["Sperrzone.2:\n",{"text":"Dies ist eine Sperrzone, Personen ist es nicht gestattet sie zu betreten!","color":"red","bold":true} ]
tag @a[tag=EtiSperrZ.2InZone,tag=!EtiSperrZ.2Nachricht] add EtiSperrZ.2Nachricht

# Je nach dem ob der Spieler von außen oder in eine Pufferzone eingetrungen ist, wird entsprechend verfahren. Der Spieler wird hinausteleportiert.
execute as @a[tag=EtiSperrZ.2InZone,tag=EtiSperrZ.2InPuffer] at @s facing entity @e[type=minecraft:armor_stand,tag=EtiSperrZ.2Frei,sort=nearest,limit=1] eyes run teleport @s ^ ^ ^0.4
execute as @a[tag=EtiSperrZ.2InZone,tag=!EtiSperrZ.2InPuffer] at @s facing entity @e[type=minecraft:armor_stand,tag=EtiSperrZ.2Zone,sort=nearest,limit=1] eyes run teleport @s ^ ^ ^-0.4

# Die Etiketten werden entfernt.
tag @a[tag=!EtiSperrZ.2InZone,tag=EtiSperrZ.2Nachricht] remove EtiSperrZ.2Nachricht
tag @a[tag=EtiSperrZ.2InZone] remove EtiSperrZ.2InZone
tag @a[tag=EtiSperrZ.2InPuffer] remove EtiSperrZ.2InPuffer
