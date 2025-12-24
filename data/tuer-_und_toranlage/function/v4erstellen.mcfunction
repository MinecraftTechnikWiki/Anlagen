# Je nach dem ob der Rüstungsständer in Richtung der Pole oder dem Äquator schaut, wird er entsprechend ausgerichtet und er bekommt neue Etikette.
execute if entity @s[y_rotation=-135..135] unless entity @s[y_rotation=-45..45] run data merge entity @s {Rotation:[90.0f,0.0f],Tags:["EtiTuTor.4Alle","EtiTuTor.4Torrahmen","EtiTuTor.4Aequator"]}
execute if entity @s[y_rotation=135..45] unless entity @s[y_rotation=-135..-45] run data merge entity @s {Rotation:[0.0f,0.0f],Tags:["EtiTuTor.4Alle","EtiTuTor.4Torrahmen","EtiTuTor.4Pole"]}

setblock ~ ~ ~ minecraft:structure_block{mode:"LOAD",posY:0,name:"tuer-_und_toranlage:v4torrahmen"} replace

# Je nach Richtung wird ein entsprechender Konstruktionsblock platziert, der den Torrahmen lädt.
execute if entity @s[tag=EtiTuTor.4Aequator] run data merge block ~ ~ ~ {rotation:"NONE",posX:-1,posZ:-3}
execute if entity @s[tag=EtiTuTor.4Pole] run data merge block ~ ~ ~ {rotation:"CLOCKWISE_90",posX:3,posZ:-1}

# Der Redstone-Block aktiviert den Konstruktionsblock.
setblock ~1 ~ ~ minecraft:redstone_block replace

# Der Wert für die Tor-Öffnungszustände wird auf null gesetzt.
scoreboard players set @s PZTuTor.4Tor 0

# Es werden neun unsichtbare Rüstungsständer erzeugt, von denen aus sich die Tor-Blöcke bewegen sollen.
summon minecraft:marker ~ ~ ~ {Tags:["EtiTuTor.4Alle","EtiTuTor.4TorPosition"]}
summon minecraft:marker ^1 ^ ^ {Tags:["EtiTuTor.4Alle","EtiTuTor.4TorPosition"]}
summon minecraft:marker ^-1 ^ ^ {Tags:["EtiTuTor.4Alle","EtiTuTor.4TorPosition"]}

summon minecraft:marker ~ ~1 ~ {Tags:["EtiTuTor.4Alle","EtiTuTor.4TorPosition","EtiTuTor.4TorMitte"]}
summon minecraft:marker ^1 ^1 ^ {Tags:["EtiTuTor.4Alle","EtiTuTor.4TorPosition"]}
summon minecraft:marker ^-1 ^1 ^ {Tags:["EtiTuTor.4Alle","EtiTuTor.4TorPosition"]}

summon minecraft:marker ~ ~2 ~ {Tags:["EtiTuTor.4Alle","EtiTuTor.4TorPosition"]}
summon minecraft:marker ^1 ^2 ^ {Tags:["EtiTuTor.4Alle","EtiTuTor.4TorPosition"]}
summon minecraft:marker ^-1 ^2 ^ {Tags:["EtiTuTor.4Alle","EtiTuTor.4TorPosition"]}
