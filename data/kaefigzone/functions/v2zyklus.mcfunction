# Der Kugel-Rüstungsständer wird um fünf Grad gedreht und dabei werden in Blickrichtung Partikel erzeugt, die die Zone markieren.
execute as @e[type=minecraft:armor_stand,tag=EtiKaefZ.2Kugel] at @s run teleport @s ~ ~ ~ ~5 0
execute at @e[type=minecraft:armor_stand,tag=EtiKaefZ.2Kugel,tag=EtiKaefZ.2Zone] run particle minecraft:campfire_cosy_smoke ^ ^0.5 ^10 0 0 0 0 10 force @a[distance=..25]
execute at @e[type=minecraft:armor_stand,tag=EtiKaefZ.2Kugel,tag=EtiKaefZ.2Freizone] run particle minecraft:totem_of_undying ^ ^0.5 ^5 0 0 0 0.1 10 force @a[distance=..25]

# Kubus-Rüstungsständer werden um 90° gedreht und es wird immer überprüft in welche Richtung er gerade schaut und nur dann erscheinen in der richtigen Ausdehnung die Partikel, sodass eine gute Markierung entsteht.
execute as @e[type=minecraft:armor_stand,tag=EtiKaefZ.2Kubus] at @s run teleport @s ~ ~ ~ ~90 0
execute as @e[type=minecraft:armor_stand,tag=EtiKaefZ.2Kubus,y_rotation=135..45] unless entity @s[y_rotation=-135..-45] run tag @s add EtiKaefZ.2Pole
execute at @e[type=minecraft:armor_stand,tag=EtiKaefZ.2Kubus,tag=EtiKaefZ.2Zone,tag=EtiKaefZ.2Pole] run particle minecraft:campfire_cosy_smoke ^10.5 ^0.5 ^ 0 0 4 0 10 force @a[distance=..25]
execute at @e[type=minecraft:armor_stand,tag=EtiKaefZ.2Kubus,tag=EtiKaefZ.2Freizone,tag=EtiKaefZ.2Pole] run particle minecraft:totem_of_undying ^ ^0.5 ^5.5 2 0 0 0.1 10 force @a[distance=..25]
execute at @e[type=minecraft:armor_stand,tag=EtiKaefZ.2Kubus,tag=EtiKaefZ.2Zone,tag=EtiKaefZ.2Pole] run particle minecraft:campfire_cosy_smoke ^ ^0.5 ^10.5 4 0 0 0 10 force @a[distance=..25]
execute at @e[type=minecraft:armor_stand,tag=EtiKaefZ.2Kubus,tag=EtiKaefZ.2Freizone,tag=EtiKaefZ.2Pole] run particle minecraft:totem_of_undying ^5.5 ^0.5 ^ 0 0 2 0.1 10 force @a[distance=..25]
tag @e[type=minecraft:armor_stand,tag=EtiKaefZ.2Kubus,tag=EtiKaefZ.2Pole] remove EtiKaefZ.2Pole

# An der Position von Kugel- und Kubus-Rüstungsständern wird geprüft ob sich dort Spieler aufhalten und falls das der Fall ist, bekommen sie ein Etikett. Es wird allerdings nur vergeben, wenn die Spieler dabei nicht in einer Freizone sind.
execute at @e[type=minecraft:armor_stand,tag=EtiKaefZ.2Kugel,tag=EtiKaefZ.2Zone] as @a[distance=..10,gamemode=!spectator] at @s unless entity @e[distance=..5,type=minecraft:armor_stand,tag=EtiKaefZ.2Kugel,tag=EtiKaefZ.2Freizone] positioned ~-5 ~-10 ~-5 unless entity @e[dx=10,dy=10,dz=10,type=minecraft:armor_stand,tag=EtiKaefZ.2Kubus,tag=EtiKaefZ.2Freizone] run tag @s add EtiKaefZ.2InZone

execute at @e[type=minecraft:armor_stand,tag=EtiKaefZ.2Kubus,tag=EtiKaefZ.2Zone] positioned ~-10 ~ ~-10 as @a[dx=20,dy=10,dz=20,gamemode=!spectator,tag=!EtiKaefZ.2InZone] at @s unless entity @e[distance=..5,type=minecraft:armor_stand,tag=EtiKaefZ.2Kugel,tag=EtiKaefZ.2Freizone] positioned ~-5 ~-10 ~-5 unless entity @e[dx=10,dy=10,dz=10,type=minecraft:armor_stand,tag=EtiKaefZ.2Kubus,tag=EtiKaefZ.2Freizone] run tag @s add EtiKaefZ.2InZone

# Spieler die in die Käfigzone hinein gegangen sind, erhalten eine Nachricht und bekommen eine Zeit aufgedrückt, wie lange sie dort verweilen müssen.
tellraw @a[tag=EtiKaefZ.2InZone,tag=!EtiKaefZ.2Gefangen] ["Käfigzone.2:\n",{"text":"Du hast dich der Käfigzone zu stark genähert, dafür musst du nun eine Zeit lang hier bleiben!","color":"red","bold":true} ]
scoreboard players add @a[tag=EtiKaefZ.2InZone,tag=!EtiKaefZ.2Gefangen] PZKaefZ.2Zeit 200
tag @a[tag=EtiKaefZ.2InZone,tag=!EtiKaefZ.2Gefangen] add EtiKaefZ.2Gefangen

# Damit die Gefangenen wissen wie lange sie fest sitzen, erhalten sie über der Schnellleiste eine Zeitangabe.
execute as @a[tag=EtiKaefZ.2Gefangen,scores={PZKaefZ.2Zeit=0..}] run title @s actionbar ["",{"text":"Frei in ","color":"red","bold":true},{"score":{"name":"@s","objective":"PZKaefZ.2Zeit"},"color":"dark_purple","bold":true},{"text":" Ticks","color":"red","bold":true}]

# Wenn Gefangene in Freizonen flüchten wollen, erhalten sie ein Etikett, damit man sie von dem normalen Fliehen unterscheiden kann.
execute as @a[gamemode=!spectator,tag=EtiKaefZ.2Gefangen,tag=!EtiKaefZ.2InZone,scores={PZKaefZ.2Zeit=1..}] at @s if entity @e[distance=..5,type=minecraft:armor_stand,tag=EtiKaefZ.2Kugel,tag=EtiKaefZ.2Freizone] run tag @s add EtiKaefZ.2InFreizone

execute as @a[gamemode=!spectator,tag=EtiKaefZ.2Gefangen,tag=!EtiKaefZ.2InZone,scores={PZKaefZ.2Zeit=1..}] at @s positioned ~-5 ~-10 ~-5 if entity @e[dx=10,dy=10,dz=10,type=minecraft:armor_stand,tag=EtiKaefZ.2Kubus,tag=EtiKaefZ.2Freizone] run tag @s add EtiKaefZ.2InFreizone

# Gefangene Spieler die flüchten, werden in Richtung des Zonen-Zentrums teleportiert.
execute as @a[gamemode=!spectator,tag=EtiKaefZ.2Gefangen,tag=!EtiKaefZ.2InZone,tag=!EtiKaefZ.2InFreizone,scores={PZKaefZ.2Zeit=1..}] at @s facing entity @e[type=minecraft:armor_stand,tag=EtiKaefZ.2Zone,sort=nearest,limit=1] eyes run teleport @s ^ ^ ^0.4

# Gefangene die in Richtung Freizone flüchten, werden aus der Freizone befördert.
execute as @a[gamemode=!spectator,tag=EtiKaefZ.2Gefangen,tag=!EtiKaefZ.2InZone,tag=EtiKaefZ.2InFreizone,scores={PZKaefZ.2Zeit=1..}] at @s facing entity @e[type=minecraft:armor_stand,tag=EtiKaefZ.2Freizone,sort=nearest,limit=1] eyes run teleport @s ^ ^ ^-0.4

# Das Etikett wird wieder entfernt, damit es nur vorhanden ist, wenn man noch in der Freizone steckt.
tag @a[tag=EtiKaefZ.2InFreizone] remove EtiKaefZ.2InFreizone

# Wenn die Zeit abgelaufen ist, kann man über die Zonengrenze laufen und erhält eine Nachricht. Das Etikett für die Gefangenschaft wird dabei ebenfalls entfernt.
tellraw @a[tag=EtiKaefZ.2Gefangen,tag=!EtiKaefZ.2InZone,scores={PZKaefZ.2Zeit=..0}] ["Käfigzone.2:\n",{"text":"Du bist nun frei, kehre nicht zur Zone zurück!","color":"green","bold":true} ]
tag @a[tag=EtiKaefZ.2Gefangen,tag=!EtiKaefZ.2InZone,scores={PZKaefZ.2Zeit=..0}] remove EtiKaefZ.2Gefangen

# Wenn man sich innerhalb der Käfigzone aufhält, wird einem die Zeit runtergezählt.
scoreboard players remove @a[tag=EtiKaefZ.2Gefangen,tag=EtiKaefZ.2InZone,scores={PZKaefZ.2Zeit=0..}] PZKaefZ.2Zeit 1

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiKaefZ.2InZone] remove EtiKaefZ.2InZone
