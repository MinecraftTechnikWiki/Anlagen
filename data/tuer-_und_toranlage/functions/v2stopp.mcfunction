# Die Punkte-Ziele werden entfernt.
scoreboard objectives remove PZTuTor.2Tor
scoreboard objectives remove PZTuTor.2Zeit

# Der Rüstungsständer wird aus dem Inventar entfernt.
clear @a minecraft:armor_stand{EigTuTor.2Alle:true}

# Das Tor inklusivem Torrahmen wird durch Luft ersetzt.
execute at @e[type=minecraft:armor_stand,tag=EtiTuTor.2Torrahmen] run fill ^-5 ^ ^-2 ^5 ^11 ^2 minecraft:air replace

# Alle Gegenstände und Rüstungsständer werden entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigTuTor.2Alle:true} } }] add EtiTuTor.2Alle
kill @e[tag=EtiTuTor.2Alle]
