# Zuerst wird ein roter Boden gesetzt, der später für die Redstone-Blöcke verwendet wird.
fill ~-1 ~ ~-2 ~ ~ ~1 minecraft:red_terracotta replace

# Es werden vier Konstruktionsblöcke gesetzt, die schon ein paar Daten enthalten.
fill ~-1 ~ ~-1 ~ ~ ~ minecraft:structure_block{mode:"LOAD",name:"konstruktionsgeruest:v4volumen",posY:1} replace

# Einer davon wird als Speicherblock ausgewählt.
data merge block ~-1 ~ ~-1 {mode:"SAVE",posX:-7,posZ:-7,sizeX:8,sizeY:8,sizeZ:8}

# Während die drei Ladeblöcke ihre Rotationsdaten erhalten.
data merge block ~ ~ ~-1 {rotation:"CLOCKWISE_90",posX:7,posZ:-7}
data merge block ~ ~ ~ {rotation:"CLOCKWISE_180",posX:7,posZ:7}
data merge block ~-1 ~ ~ {rotation:"COUNTERCLOCKWISE_90",posX:-7,posZ:7}

# Die Größe des Speicherbereichs ist immer die Hälfte des gesamten Gerüstes. So wird dem entsprechend die Hälfte ausgelesen und in den Speicherblock gespeichert.
execute store result block ~-1 ~ ~-1 sizeX int 1 store result block ~-1 ~ ~-1 sizeY int 1 store result block ~-1 ~ ~-1 sizeZ int 1 run scoreboard players get VarKonG.4Haelfte PZKonG.4Wert

# Die Positionen der Konstuktionen ist immer ein Block weniger als die Hälfte. So wird die Hälften-Variable um eins reduziert und dessen Wert wird in all den Konstruktionsblöcken gespeichert.
execute store result block ~-1 ~ ~-1 posX int -1 store result block ~-1 ~ ~-1 posZ int -1 store result block ~ ~ ~-1 posX int 1 store result block ~ ~ ~-1 posZ int -1 store result block ~ ~ ~ posX int 1 store result block ~ ~ ~ posZ int 1 store result block ~-1 ~ ~ posX int -1 store result block ~-1 ~ ~ posZ int 1 run scoreboard players remove VarKonG.4Haelfte PZKonG.4Wert 1

# Falls die Mittelpunkt-Option aktiviert ist, werden die Positionen um eins angepasst, sodass die Bereiche wieder passen.
execute if entity @s[tag=EtiKonG.4Mittelpunkt] store result block ~ ~ ~-1 posX int 1 store result block ~ ~ ~ posX int 1 store result block ~ ~ ~ posZ int 1 store result block ~-1 ~ ~ posZ int 1 run scoreboard players add VarKonG.4Haelfte PZKonG.4Wert 1
execute if entity @s[tag=EtiKonG.4Mittelpunkt] store result block ~-1 ~ ~-1 sizeX int 1 run scoreboard players add VarKonG.4Haelfte PZKonG.4Wert 1
execute if entity @s[tag=EtiKonG.4Mittelpunkt] run scoreboard players remove VarKonG.4Haelfte PZKonG.4Wert 2

# Die roten Keramikblöcke können dann durch Redstone-Blöcke ersetzt werden und diese haben zur Folge, dass die Speicher- und Ladeblöcke ihrer Arbeit nachgehen können.
fill ~-1 ~ ~-2 ~ ~ ~1 minecraft:redstone_block replace minecraft:red_terracotta

# Damit die Gerüst-Ketten-Funktion aufgerufen werden kann, müssen die Variablen gesetzt und vorbereitet werden.
scoreboard players set VarKonG.4Hoch PZKonG.4Wert 0
scoreboard players operation VarKonG.4Runter PZKonG.4Wert = VarKonG.4Haelfte PZKonG.4Wert
scoreboard players add VarKonG.4Haelfte PZKonG.4Wert 1
execute positioned ~-2 ~ ~-1 run function konstruktionsgeruest:v4geruest_kette

# Die Partikelwolke wird entfernt.
kill @e[type=minecraft:area_effect_cloud,tag=EtiKonG.4Mitte,sort=nearest,limit=1]
