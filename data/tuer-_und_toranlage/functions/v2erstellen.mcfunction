# Je nach dem ob der Rüstungsständer in Richtung der Pole oder dem Äquator schaut, wird er entsprechend ausgerichtet und er bekommt neue Etikette.
execute if entity @s[y_rotation=-135..135] unless entity @s[y_rotation=-45..45] run data merge entity @s {Rotation:[90.0f,0.0f],Tags:["EtiTuTor.2Alle","EtiTuTor.2Torrahmen","EtiTuTor.2Aequator"]}
execute if entity @s[y_rotation=135..45] unless entity @s[y_rotation=-135..-45] run data merge entity @s {Rotation:[0.0f,0.0f],Tags:["EtiTuTor.2Alle","EtiTuTor.2Torrahmen","EtiTuTor.2Pole"]}

# Je nach Richtung wird ein entsprechender Konstruktionsblock platziert, der den Torrahmen lädt.
execute if entity @s[tag=EtiTuTor.2Aequator] run setblock ~ ~ ~ minecraft:structure_block{mode:"LOAD",rotation:"NONE",posX:-2,posY:0,posZ:-5,name:"tuer-_und_toranlage:v2torrahmen"} replace
execute if entity @s[tag=EtiTuTor.2Pole] run setblock ~ ~ ~ minecraft:structure_block{mode:"LOAD",rotation:"CLOCKWISE_90",posX:5,posY:0,posZ:-2,name:"tuer-_und_toranlage:v2torrahmen"} replace

# Der Redstone-Block aktiviert den Konstruktionsblock.
setblock ~1 ~ ~ minecraft:redstone_block replace

# Der Wert für die Tor-Öffnungszustände wird auf null gesetzt.
scoreboard players set @s PZTuTor.2Tor 0
