# Die Punkte-Ziele werden entfernt.
scoreboard objectives remove PZTuTor.3Tor
scoreboard objectives remove PZTuTor.3Zeit

# Der Rüstungsständer wird aus dem Inventar entfernt.
clear @a minecraft:armor_stand[minecraft:custom_data~{EigTuTor.3Alle:true}]

# Das Tor inklusivem Torrahmen wird durch Luft ersetzt.
execute at @e[type=minecraft:armor_stand,tag=EtiTuTor.3Torrahmen] run fill ^-5 ^ ^-2 ^5 ^8 ^3 minecraft:air replace

# Alle Gegenstände und Rüstungsständer werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigTuTor.3Alle:true}] run kill @s
kill @e[tag=EtiTuTor.3Alle]
