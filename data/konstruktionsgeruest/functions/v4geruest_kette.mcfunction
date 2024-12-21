# Es wird ein roter Keramik-Bereich gesetzt um ihn später in einem Ruck ersetzen zu können.
fill ~ ~ ~-1 ~ ~ ~2 minecraft:red_terracotta replace

# Es wird ein Speicherblock gesetzt, der die Grunddaten besitzt.
setblock ~ ~ ~ minecraft:structure_block{mode:"SAVE",posX:1,posY:1,posZ:-7,sizeX:1,sizeY:8,sizeZ:8,name:"konstruktionsgeruest:v4volumen"} replace

# Anschließend wird die Z-Position, wie auch die Y- und Z-Größe angepasst.
execute store result block ~ ~ ~ posZ int -1 run scoreboard players remove VarKonG.4Haelfte PZKonG.4Wert 1
execute store result block ~ ~ ~ sizeY int 1 run scoreboard players add VarKonG.4Haelfte PZKonG.4Wert 1
execute store result block ~ ~ ~ sizeZ int 1 run scoreboard players get VarKonG.4Runter PZKonG.4Wert

# Der Ladeblock wird gesetzt. Hierbei besitzt er schon manche Grunddaten.
setblock ~ ~ ~1 minecraft:structure_block{mode:"LOAD",ignoreEntities:true,rotation:"CLOCKWISE_90",mirror:"LEFT_RIGHT",posX:0,posY:1,posZ:-7,name:"konstruktionsgeruest:v4volumen"} replace

# Der Ladeblock bekommt anschließend die X- und Z-Position abhängig der Variablen gesetzt.
execute store result block ~ ~ ~1 posX int -1 run scoreboard players remove VarKonG.4Runter PZKonG.4Wert 1
execute store result block ~ ~ ~1 posZ int -1 run scoreboard players add VarKonG.4Hoch PZKonG.4Wert 1

# Die roten Keramikblöcke werden durch Redstone-Blöcke ersetzt und aktivieren so den Speicher- und Ladeblock.
fill ~ ~ ~-1 ~ ~ ~2 minecraft:redstone_block replace minecraft:red_terracotta

# Solange die Runter-Variable noch mindestens den Wert eins besitzt wird diese Funktion selbst um einen Block gegen die X-Richtung aufgerufen.
execute if score VarKonG.4Runter PZKonG.4Wert matches 1.. positioned ~-1 ~ ~ run function konstruktionsgeruest:v4geruest_kette
