# Je nach dem ob das Tor geöffnet oder geschlossen werden soll, wird für diesen Rüstungsständer der Wert hoch oder runtergezählt.
scoreboard players remove @s[tag=!EtiTuTor.1SpielerBeimTor,scores={PZTuTor.1Tor=1..}] PZTuTor.1Tor 1
scoreboard players add @s[tag=EtiTuTor.1SpielerBeimTor,scores={PZTuTor.1Tor=..2}] PZTuTor.1Tor 1

# Abhängig von der Richtung des Rüstungsständers wird ein Konstruktionsblock mit dem ausgerichteten ersten Tor platziert.
execute if entity @s[tag=EtiTuTor.1Aequator,scores={PZTuTor.1Tor=1..}] run setblock ~ ~ ~1 minecraft:structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-1,name:"tuer-_und_toranlage:v1tor_1"} replace
execute if entity @s[tag=EtiTuTor.1Pole,scores={PZTuTor.1Tor=1..}] run setblock ~1 ~ ~ minecraft:structure_block{mode:"LOAD",rotation:"CLOCKWISE_90",posX:2,posY:0,posZ:0,name:"tuer-_und_toranlage:v1tor_2"} replace
execute if entity @s[scores={PZTuTor.1Tor=1..}] run setblock ~ ~ ~ minecraft:redstone_block replace

# Die Variable für die Tor-Öffnungsstufe wird auf null gesetzt und danach wird die Tor-Bewegen-Funktion geladen.
scoreboard players set VarTuTor.1Stufe PZTuTor.1Tor 0
execute if score @s PZTuTor.1Tor matches 1.. run function tuer-_und_toranlage:v1tor_bewegen

# Das zweite Tor auf der gegenüberliegenden Seite wird gelaen, solange der Wert für die Tor-Öffnungsstufe nicht bei null liegt.
execute if entity @s[tag=EtiTuTor.1Aequator,scores={PZTuTor.1Tor=1..}] run setblock ~ ~ ~-1 minecraft:structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-2,name:"tuer-_und_toranlage:v1tor_2"} replace
execute if entity @s[tag=EtiTuTor.1Pole,scores={PZTuTor.1Tor=1..}] run setblock ~-1 ~ ~ minecraft:structure_block{mode:"LOAD",rotation:"CLOCKWISE_90",posX:1,posY:0,posZ:0,name:"tuer-_und_toranlage:v1tor_1"} replace

# Wenn das Tor verschlossen sein soll und den Wert dafür hat, wird das verschlossene Tor geladen.
execute if entity @s[tag=EtiTuTor.1Aequator,scores={PZTuTor.1Tor=0}] run setblock ~ ~1 ~ minecraft:structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-1,posZ:-3,name:"tuer-_und_toranlage:v1tor"} replace
execute if entity @s[tag=EtiTuTor.1Pole,scores={PZTuTor.1Tor=0}] run setblock ~ ~1 ~ minecraft:structure_block{mode:"LOAD",rotation:"CLOCKWISE_90",posX:3,posY:-1,posZ:0,name:"tuer-_und_toranlage:v1tor"} replace

# Der Redstone-Block aktiviert den Konstruktionsblock.
setblock ~ ~ ~ minecraft:redstone_block replace

# Die Variable für die Tor-Öffnungsstufe wird erneut auf null gesetzt und die Tor-Bewegen-Funktion wird geladen.
tag @s add EtiTuTor.1Tor2
scoreboard players set VarTuTor.1Stufe PZTuTor.1Tor 0
execute if score @s PZTuTor.1Tor matches 1.. run function tuer-_und_toranlage:v1tor_bewegen
tag @s remove EtiTuTor.1Tor2
