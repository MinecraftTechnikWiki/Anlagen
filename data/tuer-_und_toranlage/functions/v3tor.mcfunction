# Je nach dem ob das Tor geöffnet oder geschlossen werden soll, wird für diesen Rüstungsständer der Wert hoch oder runtergezählt.
scoreboard players remove @s[tag=!EtiTuTor.3SpielerBeimTor,scores={PZTuTor.3Tor=1..}] PZTuTor.3Tor 1
scoreboard players add @s[tag=EtiTuTor.3SpielerBeimTor,scores={PZTuTor.3Tor=..3}] PZTuTor.3Tor 1

# Zwei Konstruktionsblöcke werden an den Seiten platziert, um dort die beiden Tore zu laden.
setblock ^3 ^ ^ minecraft:structure_block{mode:"LOAD",mirror:"NONE",name:"tuer-_und_toranlage:v3tor_1"} replace
setblock ^-3 ^ ^ minecraft:structure_block{mode:"LOAD",mirror:"FRONT_BACK",name:"tuer-_und_toranlage:v3tor_1"} replace
execute if entity @s[scores={PZTuTor.3Tor=3..4}] run data merge block ^3 ^ ^ {mirror:"LEFT_RIGHT"}
execute if entity @s[scores={PZTuTor.3Tor=3..4}] run data merge block ^-3 ^ ^ {mirror:"NONE"}

# Je nach Ausrichtung des Torrahmens, werden die Konstruktionsblöcke mit entsprechenden Daten ausgestattet. Auch die Tor-Öffnungsstufe wird berücksichtigt.
execute if entity @s[tag=EtiTuTor.3Sueden] run data merge block ^3 ^ ^ {rotation:"COUNTERCLOCKWISE_90",posX:-3,posY:0,posZ:3}
execute if entity @s[tag=EtiTuTor.3Sueden] run data merge block ^-3 ^ ^ {rotation:"CLOCKWISE_90",posX:3,posY:0,posZ:3}
execute if entity @s[tag=EtiTuTor.3Sueden,scores={PZTuTor.3Tor=3..4}] run data merge block ^3 ^ ^ {rotation:"NONE"}
execute if entity @s[tag=EtiTuTor.3Sueden,scores={PZTuTor.3Tor=3..4}] run data merge block ^-3 ^ ^ {rotation:"CLOCKWISE_180"}

execute if entity @s[tag=EtiTuTor.3Westen] run data merge block ^3 ^ ^ {rotation:"NONE",posX:-3,posY:0,posZ:-3}
execute if entity @s[tag=EtiTuTor.3Westen] run data merge block ^-3 ^ ^ {rotation:"CLOCKWISE_180",posX:-3,posY:0,posZ:3}
execute if entity @s[tag=EtiTuTor.3Westen,scores={PZTuTor.3Tor=3..4}] run data merge block ^3 ^ ^ {rotation:"CLOCKWISE_90"}
execute if entity @s[tag=EtiTuTor.3Westen,scores={PZTuTor.3Tor=3..4}] run data merge block ^-3 ^ ^ {rotation:"COUNTERCLOCKWISE_90"}

execute if entity @s[tag=EtiTuTor.3Norden] run data merge block ^3 ^ ^ {rotation:"CLOCKWISE_90",posX:3,posY:0,posZ:-3}
execute if entity @s[tag=EtiTuTor.3Norden] run data merge block ^-3 ^ ^ {rotation:"COUNTERCLOCKWISE_90",posX:-3,posY:0,posZ:-3}
execute if entity @s[tag=EtiTuTor.3Norden,scores={PZTuTor.3Tor=3..4}] run data merge block ^3 ^ ^ {rotation:"CLOCKWISE_180"}
execute if entity @s[tag=EtiTuTor.3Norden,scores={PZTuTor.3Tor=3..4}] run data merge block ^-3 ^ ^ {rotation:"NONE"}

execute if entity @s[tag=EtiTuTor.3Osten] run data merge block ^3 ^ ^ {rotation:"CLOCKWISE_180",posX:3,posY:0,posZ:3}
execute if entity @s[tag=EtiTuTor.3Osten] run data merge block ^-3 ^ ^ {rotation:"NONE",posX:3,posY:0,posZ:-3}
execute if entity @s[tag=EtiTuTor.3Osten,scores={PZTuTor.3Tor=3..4}] run data merge block ^3 ^ ^ {rotation:"COUNTERCLOCKWISE_90"}
execute if entity @s[tag=EtiTuTor.3Osten,scores={PZTuTor.3Tor=3..4}] run data merge block ^-3 ^ ^ {rotation:"CLOCKWISE_90"}

# Je nach Tor-Öffnung wird ein anderes Tor geladen, damit das Tor die entsprechende Tor-Animation durchläuft.
execute if entity @s[scores={PZTuTor.3Tor=1..3}] run data merge block ^3 ^ ^ {name:"tuer-_und_toranlage:v3tor_2"}
execute if entity @s[scores={PZTuTor.3Tor=1..3}] run data merge block ^-3 ^ ^ {name:"tuer-_und_toranlage:v3tor_2"}

execute if entity @s[scores={PZTuTor.3Tor=2}] run data merge block ^3 ^ ^ {name:"tuer-_und_toranlage:v3tor_3"}
execute if entity @s[scores={PZTuTor.3Tor=2}] run data merge block ^-3 ^ ^ {name:"tuer-_und_toranlage:v3tor_3"}

# Es wird eine Reihe an Redstone-Blöcken platziert, die beide Konstruktionsblöcke aktiviert.
fill ^2 ^ ^ ^-2 ^ ^ minecraft:redstone_block replace
