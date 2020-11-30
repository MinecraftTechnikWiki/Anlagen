# Die Punkte-Ziele werden entfernt.
scoreboard objectives remove PZTuTor.4Tor
scoreboard objectives remove PZTuTor.4Zeit

# Der Rüstungsständer wird aus dem Inventar entfernt.
clear @a minecraft:armor_stand{EigTuTor.4Alle:true}

# Das Tor inklusivem Torrahmen wird durch Luft ersetzt.
execute at @e[type=minecraft:armor_stand,tag=EtiTuTor.4Torrahmen] run fill ^-3 ^ ^-1 ^3 ^5 ^1 minecraft:air replace

# Alle Gegenstände und Rüstungsständer werden entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{tuer-_und_toranlage:"v1gegenstand"} } }] add EtiTuTor.4Alle
kill @e[tag=EtiTuTor.4Alle]
