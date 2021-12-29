# Je nach dem ob der Rüstungsständer in Richtung der Pole oder dem Äquator schaut, wird er entsprechend ausgerichtet und er bekommt neue Etikette.
execute if entity @s[y_rotation=-135..135] unless entity @s[y_rotation=-45..45] run data merge entity @s {Rotation:[90.0f,0.0f],Tags:["EtiTuTor.1Alle","EtiTuTor.1Torrahmen","EtiTuTor.1Aequator"]}
execute if entity @s[y_rotation=135..45] unless entity @s[y_rotation=-135..-45] run data merge entity @s {Rotation:[0.0f,0.0f],Tags:["EtiTuTor.1Alle","EtiTuTor.1Torrahmen","EtiTuTor.1Pole"]}

setblock ~ ~ ~ minecraft:structure_block{mode:"LOAD",posY:0,name:"tuer-_und_toranlage:v1torrahmen"} replace

# Je nach Richtung wird ein entsprechender Konstruktionsblock platziert, der den Torrahmen lädt.
execute if entity @s[tag=EtiTuTor.1Aequator] run data merge block ~ ~ ~ {rotation:"NONE",posX:-2,posZ:-4}
execute if entity @s[tag=EtiTuTor.1Pole] run data merge block ~ ~ ~ {rotation:"CLOCKWISE_90",posX:4,posZ:-2}

# Der Redstone-Block aktiviert den Konstruktionsblock.
setblock ~1 ~ ~ minecraft:redstone_block replace

# Der Wert für die Tor-Öffnungszustände wird auf null gesetzt.
scoreboard players set @s PZTuTor.1Tor 0
