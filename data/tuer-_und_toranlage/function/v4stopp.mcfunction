# Die Punkte-Ziele werden entfernt.
scoreboard objectives remove PZTuTor.4Tor
scoreboard objectives remove PZTuTor.4Zeit

# Der Rüstungsständer wird aus dem Inventar entfernt.
clear @a minecraft:armor_stand[minecraft:custom_data~{EigTuTor.4Alle:true}]

# Das Tor inklusivem Torrahmen wird durch Luft ersetzt.
execute at @e[type=minecraft:armor_stand,tag=EtiTuTor.4Torrahmen] run fill ^-3 ^ ^-1 ^3 ^5 ^1 minecraft:air replace

# Alle Gegenstände und Rüstungsständer werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigTuTor.4Alle:true}] run kill @s
kill @e[tag=EtiTuTor.4Alle]
