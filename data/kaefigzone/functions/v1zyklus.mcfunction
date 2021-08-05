# Kugel- und Kubus-Rüstungsständer werden entsprechenden gedreht und an deren Positionen werden Partikel erzeugt, die die Zone erkennbar machen.
execute as @e[type=minecraft:armor_stand,tag=EtiKaefZ.1Kugel] at @s run teleport @s ~ ~ ~ ~5 0
execute at @e[type=minecraft:armor_stand,tag=EtiKaefZ.1Kugel] run particle minecraft:campfire_cosy_smoke ^ ^0.5 ^5 0 0 0 0 10 force @a[distance=..25]
execute as @e[type=minecraft:armor_stand,tag=EtiKaefZ.1Kubus] at @s run teleport @s ~ ~ ~ ~90 0
execute as @e[type=minecraft:armor_stand,tag=EtiKaefZ.1Kubus,y_rotation=135..45] unless entity @s[y_rotation=-135..-45] at @s run particle minecraft:campfire_cosy_smoke ^5.5 ^0.5 ^ 0 0 2 0 10 force @a[distance=..25]
execute as @e[type=minecraft:armor_stand,tag=EtiKaefZ.1Kubus,y_rotation=135..45] unless entity @s[y_rotation=-135..-45] at @s run particle minecraft:campfire_cosy_smoke ^ ^0.5 ^5.5 2 0 0 0 10 force @a[distance=..25]

# Spieler die sich innerhalb einer Kugel- oder Kubus-Zone befinden, erhalten ein entsprechendes Etikett.
execute at @e[type=minecraft:armor_stand,tag=EtiKaefZ.1Kugel] run tag @a[distance=..5,gamemode=!spectator] add EtiKaefZ.1InZone
execute at @e[type=minecraft:armor_stand,tag=EtiKaefZ.1Kubus] positioned ~-5 ~ ~-5 run tag @a[dx=10,dy=10,dz=10,gamemode=!spectator,tag=!EtiKaefZ.1InZone] add EtiKaefZ.1InZone

# Spieler die in eine Käfigzone hinein gelaufen sind, erhaöten eine Nachricht und bekommen eine Zeit festgelegt, wie lange sie der Zone nicht entkommen können.
tellraw @a[tag=EtiKaefZ.1InZone,tag=!EtiKaefZ.1Gefangen] ["Käfigzone.1:\n",{"text":"Du hast dich der Käfigzone zu stark genähert, dafür musst du nun eine Zeit lang hier bleiben!","color":"red","bold":true} ]
scoreboard players add @a[tag=EtiKaefZ.1InZone,tag=!EtiKaefZ.1Gefangen] PZKaefZ.1Zeit 200
tag @a[tag=EtiKaefZ.1InZone,tag=!EtiKaefZ.1Gefangen] add EtiKaefZ.1Gefangen

# Damit die gefangenen Spieler wissen wie lange sie in Gefangenschaft verweilen müssen, wird ihnen über der Schnellleiste die Zeit in Ticks angezeigt.
execute as @a[tag=EtiKaefZ.1Gefangen,scores={PZKaefZ.1Zeit=0..}] run title @s actionbar ["",{"text":"Frei in ","color":"red","bold":true},{"score":{"name":"@s","objective":"PZKaefZ.1Zeit"},"color":"dark_purple","bold":true},{"text":" Ticks","color":"red","bold":true}]

# Spieler die aus der Zone ausbrechen wollen, werden wieder in Richtung Zonen-Zentrum teleportiert.
execute as @a[gamemode=!spectator,tag=EtiKaefZ.1Gefangen,tag=!EtiKaefZ.1InZone,scores={PZKaefZ.1Zeit=1..}] at @s facing entity @e[type=minecraft:armor_stand,tag=EtiKaefZ.1Zone,sort=nearest,limit=1] eyes run teleport @s ^ ^ ^0.4

# Wenn die Verweildauer erreicht ist und der Spieler sich befreit hat, wird ihm eine Nachricht angezeigt.
tellraw @a[tag=EtiKaefZ.1Gefangen,tag=!EtiKaefZ.1InZone,scores={PZKaefZ.1Zeit=..0}] ["Käfigzone.1:\n",{"text":"Du bist nun frei, kehre nicht zur Zone zurück!","color":"green","bold":true} ]
tag @a[tag=EtiKaefZ.1Gefangen,tag=!EtiKaefZ.1InZone,scores={PZKaefZ.1Zeit=..0}] remove EtiKaefZ.1Gefangen

# Solange der gefangene Spieler innerhalb einer Zone sitzt, wird seine Zeit reduziert.
scoreboard players remove @a[tag=EtiKaefZ.1Gefangen,tag=EtiKaefZ.1InZone,scores={PZKaefZ.1Zeit=1..}] PZKaefZ.1Zeit 1

# Damit erkannt werden kann ob der Spieler in der Zone ist, wird das Etikett jedesmal entfernt um es erneut geben zu können wenn er noch ditzt.
tag @a[tag=EtiKaefZ.1InZone] remove EtiKaefZ.1InZone
