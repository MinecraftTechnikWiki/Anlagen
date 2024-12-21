# Zuerst wird ein roter Boden gesetzt, der später für die Redstone-Blöcke verwendet wird.
fill ~-1 ~ ~-2 ~ ~ ~1 minecraft:red_terracotta replace

# Es werden vier Konstruktionsblöcke gesetzt die bereits Daten enthalten.
execute if entity @s[tag=!EtiKonG.3Spiegel] run fill ~-1 ~ ~-1 ~ ~ ~ minecraft:structure_block{mode:"LOAD",name:"konstruktionsgeruest:v3volumen",posY:1} replace

# Anschließend wird einer davon als Speicherblock verwendet.
execute if entity @s[tag=!EtiKonG.3Spiegel] run data merge block ~-1 ~ ~-1 {mode:"SAVE",posX:-7,posZ:-7,sizeX:8,sizeY:8,sizeZ:8}

# Während die anderen drei Ladeblöcke Rotationsdaten erhalten.
execute if entity @s[tag=!EtiKonG.3Spiegel] run data merge block ~ ~ ~-1 {rotation:"CLOCKWISE_90",posX:7,posZ:-7}
execute if entity @s[tag=!EtiKonG.3Spiegel] run data merge block ~ ~ ~ {rotation:"CLOCKWISE_180",posX:7,posZ:7}
execute if entity @s[tag=!EtiKonG.3Spiegel] run data merge block ~-1 ~ ~ {rotation:"COUNTERCLOCKWISE_90",posX:-7,posZ:7}

# Wenn es eine Spiegelung geben soll, wird nur ein Speicherblock mit entsprechenden Daten gesetzt.
execute if entity @s[tag=EtiKonG.3Spiegel] run setblock ~-1 ~ ~-1 minecraft:structure_block{mode:"SAVE",posX:-7,posY:1,posZ:-7,sizeX:8,sizeY:8,sizeZ:16,name:"konstruktionsgeruest:v3volumen"}

# Ebenso wird nur ein Ladeblock gesetzt, der die Spiegelung ermöglicht.
execute if entity @s[tag=EtiKonG.3Spiegel] run setblock ~ ~ ~-1 minecraft:structure_block{mode:"LOAD",rotation:"CLOCKWISE_180",mirror:"LEFT_RIGHT",posX:7,posY:1,posZ:-7,name:"konstruktionsgeruest:v3volumen"}

# Der Speicherbereich ist immer halb so groß wie die Gesamtfläche des Gerüstes, so wird in dem Speicherblock die Größe in X, Y und Z entsprechend gesetzt.
execute store result block ~-1 ~ ~-1 sizeX int 1 store result block ~-1 ~ ~-1 sizeY int 1 store result block ~-1 ~ ~-1 sizeZ int 1 run scoreboard players get VarKonG.3Haelfte PZKonG.3Wert

# Falls es eine Spiegel-Variante ist, wird die Z-Größe verdoppelt, da das halbe Brett dann gespeichert wird.
execute if entity @s[tag=EtiKonG.3Spiegel] store result block ~-1 ~ ~-1 sizeZ int 2 run scoreboard players get VarKonG.3Haelfte PZKonG.3Wert

# Die X- und Z-Positionen werden abhängig der Größe des Bretts entsprechend mit Werten versehen.
execute store result block ~-1 ~ ~-1 posX int -1 store result block ~-1 ~ ~-1 posZ int -1 store result block ~ ~ ~-1 posX int 1 store result block ~ ~ ~-1 posZ int -1 run scoreboard players remove VarKonG.3Haelfte PZKonG.3Wert 1
execute if entity @s[tag=!EtiKonG.3Spiegel] store result block ~ ~ ~ posX int 1 store result block ~ ~ ~ posZ int 1 store result block ~-1 ~ ~ posX int -1 store result block ~-1 ~ ~ posZ int 1 run scoreboard players get VarKonG.3Haelfte PZKonG.3Wert
scoreboard players add VarKonG.3Haelfte PZKonG.3Wert 1

# Falls die Option vertauschen ausgewählt ist, besitzt das Gerüst den Wert zwei und so werden weitere Daten in den Ladeblock gespeichert.
execute if entity @s[tag=EtiKonG.3Spiegel,scores={PZKonG.3Ausl=2}] run data merge block ~ ~ ~-1 {mirror:"NONE"}
execute if entity @s[tag=EtiKonG.3Spiegel,scores={PZKonG.3Ausl=2}] store result block ~ ~ ~-1 posZ int 1 run scoreboard players get VarKonG.3Haelfte PZKonG.3Wert

# Die ganz zu Anfang gesetzten Keramikblöcke können jetzt mit einer Ersetzung zu Redstone-Blöcken umgewandelt werden, sodass die Speicher- und Ladeblöcke sofort ihre Aufgabe nachgehen können.
fill ~-1 ~ ~-2 ~ ~ ~1 minecraft:redstone_block replace minecraft:red_terracotta

# Die Partikelwolke wird entfernt.
kill @e[type=minecraft:area_effect_cloud,tag=EtiKonG.3Mitte,sort=nearest,limit=1]
