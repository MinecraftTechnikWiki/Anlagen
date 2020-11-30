# Die Punkte-Ziele werden entfernt.
scoreboard objectives remove PZTuTor.3Tor
scoreboard objectives remove PZTuTor.3Zeit

# Der Rüstungsständer wird aus dem Inventar entfernt.
clear @a minecraft:armor_stand{EigTuTor.3Alle:true}

# Das Tor inklusivem Torrahmen wird durch Luft ersetzt.
execute at @e[type=minecraft:armor_stand,tag=EtiTuTor.3Torrahmen] run fill ^-5 ^ ^-2 ^5 ^8 ^3 minecraft:air replace

# Alle Gegenstände und Rüstungsständer werden entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigTuTor.3Alle:true} } }] add EtiTuTor.3Alle
kill @e[tag=EtiTuTor.3Alle]
