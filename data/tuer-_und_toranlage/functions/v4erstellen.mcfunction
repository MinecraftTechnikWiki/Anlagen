# Je nach dem ob der Rüstungsständer in Richtung der Pole oder dem Äquator schaut, wird er entsprechend ausgerichtet und er bekommt neue Etikette.
execute if entity @s[y_rotation=-135..135] unless entity @s[y_rotation=-45..45] run data merge entity @s {Rotation:[90.0f,0.0f],Tags:["EtiTuTor.4Alle","EtiTuTor.4Torrahmen","EtiTuTor.4Aequator"]}
execute if entity @s[y_rotation=135..45] unless entity @s[y_rotation=-135..-45] run data merge entity @s {Rotation:[0.0f,0.0f],Tags:["EtiTuTor.4Alle","EtiTuTor.4Torrahmen","EtiTuTor.4Pole"]}

# Je nach Richtung wird ein entsprechender Konstruktionsblock platziert, der den Torrahmen lädt.
execute if entity @s[tag=EtiTuTor.4Aequator] run setblock ~ ~ ~ minecraft:structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:0,posZ:-3,name:"tuer-_und_toranlage:v4torrahmen"} replace
execute if entity @s[tag=EtiTuTor.4Pole] run setblock ~ ~ ~ minecraft:structure_block{mode:"LOAD",rotation:"CLOCKWISE_90",posX:3,posY:0,posZ:-1,name:"tuer-_und_toranlage:v4torrahmen"} replace

# Der Redstone-Block aktiviert den Konstruktionsblock.
setblock ~1 ~ ~ minecraft:redstone_block replace

# Der Wert für die Tor-Öffnungszustände wird auf null gesetzt.
scoreboard players set @s PZTuTor.4Tor 0

# Es werden neun unsichtbare Rüstungsständer erzeugt, von denen aus sich die Tor-Blöcke bewegen sollen.
summon minecraft:armor_stand ~ ~ ~ {Small:true,Invisible:true,NoGravity:true,Tags:["EtiTuTor.4Alle","EtiTuTor.4TorPosition"]}
summon minecraft:armor_stand ^1 ^ ^ {Small:true,Invisible:true,NoGravity:true,Tags:["EtiTuTor.4Alle","EtiTuTor.4TorPosition"]}
summon minecraft:armor_stand ^-1 ^ ^ {Small:true,Invisible:true,NoGravity:true,Tags:["EtiTuTor.4Alle","EtiTuTor.4TorPosition"]}

summon minecraft:armor_stand ~ ~1 ~ {Small:true,Invisible:true,NoGravity:true,Tags:["EtiTuTor.4Alle","EtiTuTor.4TorPosition","EtiTuTor.4TorMitte"]}
summon minecraft:armor_stand ^1 ^1 ^ {Small:true,Invisible:true,NoGravity:true,Tags:["EtiTuTor.4Alle","EtiTuTor.4TorPosition"]}
summon minecraft:armor_stand ^-1 ^1 ^ {Small:true,Invisible:true,NoGravity:true,Tags:["EtiTuTor.4Alle","EtiTuTor.4TorPosition"]}

summon minecraft:armor_stand ~ ~2 ~ {Small:true,Invisible:true,NoGravity:true,Tags:["EtiTuTor.4Alle","EtiTuTor.4TorPosition"]}
summon minecraft:armor_stand ^1 ^2 ^ {Small:true,Invisible:true,NoGravity:true,Tags:["EtiTuTor.4Alle","EtiTuTor.4TorPosition"]}
summon minecraft:armor_stand ^-1 ^2 ^ {Small:true,Invisible:true,NoGravity:true,Tags:["EtiTuTor.4Alle","EtiTuTor.4TorPosition"]}
