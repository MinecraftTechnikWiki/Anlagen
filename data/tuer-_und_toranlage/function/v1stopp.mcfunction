# Die Punkte-Ziele werden entfernt.
scoreboard objectives remove PZTuTor.1Tor
scoreboard objectives remove PZTuTor.1Zeit

# Der Rüstungsständer wird aus dem Inventar entfernt.
clear @a minecraft:armor_stand[minecraft:custom_data~{EigTuTor.1Alle:true}]

# Das Tor inklusivem Torrahmen wird durch Luft ersetzt.
execute at @e[type=minecraft:armor_stand,tag=EtiTuTor.1Torrahmen] run fill ^-4 ^ ^-2 ^4 ^8 ^2 minecraft:air replace

# Alle Gegenstände und Rüstungsständer werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigTuTor.1Alle:true}] run kill @s
kill @e[tag=EtiTuTor.1Alle]
