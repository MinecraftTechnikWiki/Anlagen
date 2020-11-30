# Es wird getestet in welche der vier Himmelsrichtungen der Rüstungsständer schaut und danach wird er entsprechend ausgerichtet und erhält neue Etiketten.
data merge entity @s[y_rotation=135..-135] {Rotation:[0.0f,0.0f],Tags:["EtiTuTor.3Alle","EtiTuTor.3Torrahmen","EtiTuTor.3Sueden"]}
data merge entity @s[y_rotation=-135..-45,tag=EtiTuTor.3Erstellen] {Rotation:[90.0f,0.0f],Tags:["EtiTuTor.3Alle","EtiTuTor.3Torrahmen","EtiTuTor.3Westen"]}
data merge entity @s[y_rotation=-45..45,tag=EtiTuTor.3Erstellen] {Rotation:[180.0f,0.0f],Tags:["EtiTuTor.3Alle","EtiTuTor.3Torrahmen","EtiTuTor.3Norden"]}
data merge entity @s[y_rotation=45..135,tag=EtiTuTor.3Erstellen] {Rotation:[270.0f,0.0f],Tags:["EtiTuTor.3Alle","EtiTuTor.3Torrahmen","EtiTuTor.3Osten"]}

# Ein Konstruktionsblock wird gesetzt.
setblock ~ ~ ~ minecraft:structure_block{mode:"LOAD"} replace

# Je nach Himmelsrichtung bekommt der Konstruktionsblock entsprechende Daten übermittelt um den Torrahmen entsprechend zu laden.
execute if entity @s[tag=EtiTuTor.3Sueden] run data merge block ~ ~ ~ {rotation:"COUNTERCLOCKWISE_90",posX:-5,posY:0,posZ:3,name:"tuer-_und_toranlage:v3torrahmen"}
execute if entity @s[tag=EtiTuTor.3Westen] run data merge block ~ ~ ~ {rotation:"NONE",posX:-3,posY:0,posZ:-5,name:"tuer-_und_toranlage:v3torrahmen"}
execute if entity @s[tag=EtiTuTor.3Norden] run data merge block ~ ~ ~ {rotation:"CLOCKWISE_90",posX:5,posY:0,posZ:-3,name:"tuer-_und_toranlage:v3torrahmen"}
execute if entity @s[tag=EtiTuTor.3Osten] run data merge block ~ ~ ~ {rotation:"CLOCKWISE_180",posX:3,posY:0,posZ:5,name:"tuer-_und_toranlage:v3torrahmen"}

# Ein Redstone-Block wird gesetzt um den Konstruktionsblock zu aktivieren.
setblock ~1 ~ ~ minecraft:redstone_block replace

# Der Wert für die Tor-Öffnungszustände wird auf null gesetzt.
scoreboard players set @s PZTuTor.3Tor 0
