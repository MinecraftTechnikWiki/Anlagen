# Die Tick-Variable wird wieder auf null zurückgesetzt.
scoreboard players set #VarKonG.2Tick PZKonG.2Wert 0

# Objekte die per Konstruktionsblock kopiert werden, werden bei jedem Aufruf erneut gelöscht, damit sie nicht sich rasant vervielfältigen.
execute if entity @s[tag=!EtiKonG.2Spiegel] as @e[type=!minecraft:player,tag=!EtiKonG.2Geruest,dx=15,dy=15,dz=15] unless entity @s[dx=7,dy=15,dz=7] run kill @s
execute if entity @s[tag=EtiKonG.2Spiegel] run kill @e[type=!minecraft:player,tag=!EtiKonG.2Geruest,dx=7,dy=15,dz=15]

# Die Quarzplattform wird gesetzt und je nach dem ob das Gerüst die Spiegelung unterstützen soll, wird der blaue Bereich entsprechend groß erzeugt.
fill ~ ~ ~ ~15 ~ ~15 minecraft:quartz_block replace
execute if entity @s[tag=!EtiKonG.2Spiegel] run fill ~ ~ ~ ~7 ~ ~7 minecraft:blue_terracotta replace
execute if entity @s[tag=EtiKonG.2Spiegel] run fill ~ ~ ~ ~7 ~ ~15 minecraft:blue_terracotta replace

# Es wird rote Keramik platziert, damit diese später durch Redstone-Blöcke ersetzt werden kann.
fill ~7 ~ ~6 ~8 ~ ~9 minecraft:red_terracotta replace

# Es werden vier Konstruktionsblöcke platziert, die anschließend modifiziert werden.
execute if entity @s[tag=!EtiKonG.2Spiegel] run fill ~7 ~ ~7 ~8 ~ ~8 minecraft:structure_block{mode:"LOAD",name:"konstruktionsgeruest:v2volumen",posY:1} replace

# Ein Konstruktionsblock wird zum Speicherblock und bekommt die Größe des Bereichs zugewiesen.
execute if entity @s[tag=!EtiKonG.2Spiegel] run data merge block ~7 ~ ~7 {mode:"SAVE",posX:-7,posZ:-7,sizeX:8,sizeY:8,sizeZ:8}

# Die anderen drei Ladeblöcke bekommen ihre Daten, um die Konstruktion nachher richtig zu platzieren.
execute if entity @s[tag=!EtiKonG.2Spiegel] run data merge block ~8 ~ ~7 {rotation:"CLOCKWISE_90",posX:7,posZ:-7}
execute if entity @s[tag=!EtiKonG.2Spiegel] run data merge block ~8 ~ ~8 {rotation:"CLOCKWISE_180",posX:7,posZ:7}
execute if entity @s[tag=!EtiKonG.2Spiegel] run data merge block ~7 ~ ~8 {rotation:"COUNTERCLOCKWISE_90",posX:-7,posZ:7}

# Falls die Spiegel-Variante eingeschaltet ist, wird ein Speicherblock gesetzt, der die ganze Hälfte der Plattform speichern kann.
execute if entity @s[tag=EtiKonG.2Spiegel] run setblock ~7 ~ ~7 minecraft:structure_block{mode:"SAVE",posX:-7,posY:1,posZ:-7,sizeX:8,sizeY:8,sizeZ:16,name:"konstruktionsgeruest:v2volumen"}

# Ebenso wird dann ein Ladeblock gesetzt der die gespiegelte Konstruktion laden kann.
execute if entity @s[tag=EtiKonG.2Spiegel] run setblock ~8 ~ ~7 minecraft:structure_block{mode:"LOAD",rotation:"CLOCKWISE_180",mirror:"LEFT_RIGHT",posX:7,posY:1,posZ:-7,name:"konstruktionsgeruest:v2volumen"}

# Damit die Speicher- und Ladeblöcke aktiviert werden, wird die Keramik-Schicht durch Redstone-Blöcke ersetzt.
fill ~7 ~ ~6 ~8 ~ ~9 minecraft:redstone_block replace minecraft:red_terracotta
