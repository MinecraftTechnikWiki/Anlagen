# Je nach dem ob das Tor geöffnet oder geschlossen werden soll, wird für diesen Rüstungsständer der Wert hoch oder runtergezählt.
scoreboard players remove @s[tag=!EtiTuTor.2SpielerBeimTor,scores={PZTuTor.2Tor=1..}] PZTuTor.2Tor 1
scoreboard players add @s[tag=EtiTuTor.2SpielerBeimTor,scores={PZTuTor.2Tor=..6}] PZTuTor.2Tor 1

# Je nach Himmelsrichtung, wird das entsprechende Tor durch den Konstruktionsblock geladen und platziert.
execute if entity @s[tag=EtiTuTor.2Aequator] run setblock ~ ~ ~ minecraft:structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-3,name:"tuer-_und_toranlage:v2tor"} replace
execute if entity @s[tag=EtiTuTor.2Pole] run setblock ~ ~ ~ minecraft:structure_block{mode:"LOAD",rotation:"CLOCKWISE_90",posX:3,posY:0,posZ:0,name:"tuer-_und_toranlage:v2tor"} replace
setblock ~ ~1 ~ minecraft:redstone_block replace

# Falls das Tor geschlossen werden soll, wird es um einen Block nach unten bewegt.
execute if entity @s[tag=EtiTuTor.2Aequator,scores={PZTuTor.2Tor=0}] run clone ~ ~1 ~-3 ~ ~9 ~3 ~ ~ ~-3 replace move
execute if entity @s[tag=EtiTuTor.2Pole,scores={PZTuTor.2Tor=0}] run clone ~-3 ~1 ~ ~3 ~9 ~ ~-3 ~ ~ replace move

# Die Variable für die Tor-Öffnungsstufe wird auf eins gesetzt um anschließend in der geladenen Tor-Bewegen-Funktion verwendet zu werden.
scoreboard players set VarTuTor.2Stufe PZTuTor.2Tor 1
execute if score @s PZTuTor.2Tor matches 2.. run function tuer-_und_toranlage:v2tor_bewegen
