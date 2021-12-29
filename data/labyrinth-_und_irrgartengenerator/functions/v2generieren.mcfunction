# Von der aktuellen Position aus, können bis zu drei Markierer für jede Himmelsrichtung erzeugt, wenn sich in der Richtung ein Quarzblock befindet.
execute if block ~2 ~-1 ~ minecraft:quartz_block run summon minecraft:marker ~2 ~ ~ {Tags:["EtiLaUIr.2Alle","EtiLaUIr.2Richtung"]}
execute if block ~-2 ~-1 ~ minecraft:quartz_block run summon minecraft:marker ~-2 ~ ~ {Tags:["EtiLaUIr.2Alle","EtiLaUIr.2Richtung"]}
execute if block ~ ~-1 ~2 minecraft:quartz_block run summon minecraft:marker ~ ~ ~2 {Tags:["EtiLaUIr.2Alle","EtiLaUIr.2Richtung"]}
execute if block ~ ~-1 ~-2 minecraft:quartz_block run summon minecraft:marker ~ ~ ~-2 {Tags:["EtiLaUIr.2Alle","EtiLaUIr.2Richtung"]}

# Der Rüstungsständer wird zu einen zufälligen der vier Markierer gedreht.
teleport @s ~ ~ ~ facing entity @e[distance=..3,type=minecraft:marker,tag=EtiLaUIr.2Richtung,sort=random,limit=1]

# Je nach dem zu welchen Markierer der Rüstungsständer schaut, wird er entsprechend in diese Richtung einen Befehlsblock platzieren, der entsprechend ausgerichtet ist.
execute if block ~ ~-1 ~ minecraft:quartz_block run tag @s add EtiLaUIr.2Weg
execute if entity @s[tag=EtiLaUIr.2Weg,y_rotation=135..-135] run setblock ~ ~ ~ minecraft:command_block[facing=north] replace
execute if entity @s[tag=EtiLaUIr.2Weg,y_rotation=-135..-45] run setblock ~ ~ ~ minecraft:command_block[facing=east] replace
execute if entity @s[tag=EtiLaUIr.2Weg,y_rotation=-45..45] run setblock ~ ~ ~ minecraft:command_block[facing=south] replace
execute if entity @s[tag=EtiLaUIr.2Weg,y_rotation=45..135] run setblock ~ ~ ~ minecraft:command_block[facing=west] replace
tag @s[tag=EtiLaUIr.2Weg] remove EtiLaUIr.2Weg

# Eine Seelaterne wird im Boden platziert und es wird der obere Block durch Luft ersetzt. Ebenfalls wird ein weißer Betonblock auf dem Boden des Ganges gesetzt, wenn dort ein Gang bereits hinführt.
setblock ~ ~-1 ~ minecraft:sea_lantern replace
fill ~ ~1 ~ ~ ~2 ~ minecraft:air replace
execute if block ^ ^ ^-2 minecraft:command_block run setblock ^ ^-1 ^-1 minecraft:white_concrete replace

# Falls mindestens ein Markierer für eine zufällige Richtung existiert, wird der Rüstungsständer in Blickrichtung nach vorne teleportiert und in Blickrichtung wird Luft platziert.
execute if entity @e[distance=..3,type=minecraft:marker,tag=EtiLaUIr.2Richtung,sort=nearest,limit=1] at @s run teleport @s ^ ^ ^2
execute if entity @e[distance=..3,type=minecraft:marker,tag=EtiLaUIr.2Richtung,sort=nearest,limit=1] at @s run fill ^ ^ ^ ^ ^2 ^-1 minecraft:air

# Falls es keinen Markierer für die Richtung gibt und auch kein Befehlsblock an der aktuellen Stelle sich befindet, muss der Irrgarten fertig sein und dementsprechend wird eine Nachricht im Umkreis von 100 Metern ausgegeben. Ebenfalls wird der Rüstungsständer entfernt.
execute unless entity @e[distance=..3,type=minecraft:marker,tag=EtiLaUIr.2Richtung] unless block ~ ~ ~ minecraft:command_block run tellraw @a[distance=..100] ["Labyrinth- und Irrgartengenerator.2:\n",{"text":"Irrgarten wurde generiert","color":"gray","bold":true}]
execute unless entity @e[distance=..3,type=minecraft:marker,tag=EtiLaUIr.2Richtung] unless block ~ ~ ~ minecraft:command_block run kill @s

# Falls der Rüstungsständer nicht entfernt wurde, muss es einen Rückweg geben der durch die Befehlsblöcke markiert ist, dann wird die Abzweig-Funktion aufgerufen.
execute unless entity @e[distance=..3,type=minecraft:marker,tag=EtiLaUIr.2Richtung] at @s run function labyrinth-_und_irrgartengenerator:v2generieren_abzweig

# Alle möglichen drei Richtungs-Markierer werden gelöscht.
kill @e[distance=..3,type=minecraft:marker,tag=EtiLaUIr.2Richtung,sort=nearest,limit=3]
