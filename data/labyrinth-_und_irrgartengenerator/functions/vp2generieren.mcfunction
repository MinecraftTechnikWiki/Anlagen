# Von der aktuellen Position aus werden vier Rüstungsständer in jede Himmelsrichtung erzeugt, wenn sich in der Richtung ein Quarzblock befindet.
execute if block ~4 ~-1 ~ minecraft:white_stained_glass run summon minecraft:marker ~4 ~ ~ {Tags:["EtiLaUIr.p2Alle","EtiLaUIr.p2Richtung"]}
execute if block ~-4 ~-1 ~ minecraft:white_stained_glass run summon minecraft:marker ~-4 ~ ~ {Tags:["EtiLaUIr.p2Alle","EtiLaUIr.p2Richtung"]}
execute if block ~ ~-1 ~4 minecraft:white_stained_glass run summon minecraft:marker ~ ~ ~4 {Tags:["EtiLaUIr.p2Alle","EtiLaUIr.p2Richtung"]}
execute if block ~ ~-1 ~-4 minecraft:white_stained_glass run summon minecraft:marker ~ ~ ~-4 {Tags:["EtiLaUIr.p2Alle","EtiLaUIr.p2Richtung"]}
execute if block ~ ~-5 ~ minecraft:white_stained_glass run summon minecraft:marker ~ ~-4 ~ {Tags:["EtiLaUIr.p2Alle","EtiLaUIr.p2Richtung"]}
execute if block ~ ~4 ~ minecraft:white_stained_glass run summon minecraft:marker ~ ~4 ~ {Tags:["EtiLaUIr.p2Alle","EtiLaUIr.p2Richtung"]}

# Der Rüstungsständer schaut zufällig zu einem der maximal fünf erzeugten Markierern.
teleport @s ~ ~ ~ facing entity @e[distance=..5,type=minecraft:marker,tag=EtiLaUIr.p2Richtung,sort=random,limit=1]

# Je nach dem zu welchen Rüstungsständer er schaut wird er entsprechend in diese Richtung einen Befehlsblock ausgerichtet platzieren.
execute if block ~ ~-1 ~ minecraft:white_stained_glass run tag @s add EtiLaUIr.p2Weg
execute if block ~ ~-1 ~ minecraft:cave_air run tag @s add EtiLaUIr.p2Weg
execute if entity @s[tag=EtiLaUIr.p2Weg,y_rotation=135..-135,x_rotation=-30..30] run setblock ~ ~ ~ minecraft:command_block[facing=north] replace
execute if entity @s[tag=EtiLaUIr.p2Weg,y_rotation=-135..-45,x_rotation=-30..30] run setblock ~ ~ ~ minecraft:command_block[facing=east] replace
execute if entity @s[tag=EtiLaUIr.p2Weg,y_rotation=-45..45,x_rotation=-30..30] run setblock ~ ~ ~ minecraft:command_block[facing=south] replace
execute if entity @s[tag=EtiLaUIr.p2Weg,y_rotation=45..135,x_rotation=-30..30] run setblock ~ ~ ~ minecraft:command_block[facing=west] replace
execute if entity @s[tag=EtiLaUIr.p2Weg,x_rotation=-90..-30] run setblock ~ ~ ~ minecraft:command_block[facing=up] replace
execute if entity @s[tag=EtiLaUIr.p2Weg,x_rotation=30..90] run setblock ~ ~ ~ minecraft:command_block[facing=down] replace
tag @s[tag=EtiLaUIr.p2Weg] remove EtiLaUIr.p2Weg

execute if block ~ ~ ~ minecraft:command_block[facing=up] run tag @s add EtiLaUIr.p2Leiter
execute if block ~ ~4 ~ minecraft:command_block[facing=down] run tag @s add EtiLaUIr.p2Leiter
execute if entity @s[tag=EtiLaUIr.p2Leiter] run fill ~-1 ~ ~-1 ~-1 ~2 ~-1 minecraft:oak_planks replace
execute if entity @s[tag=EtiLaUIr.p2Leiter] run fill ~ ~ ~-1 ~ ~2 ~-1 minecraft:ladder[facing=east] replace
execute if entity @s[tag=EtiLaUIr.p2Leiter] run fill ~-1 ~ ~ ~-1 ~2 ~ minecraft:ladder[facing=south] replace
execute if entity @s[tag=EtiLaUIr.p2Leiter] run fill ~1 ~ ~1 ~1 ~2 ~1 minecraft:oak_planks replace
execute if entity @s[tag=EtiLaUIr.p2Leiter] run fill ~ ~ ~1 ~ ~2 ~1 minecraft:ladder[facing=west] replace
execute if entity @s[tag=EtiLaUIr.p2Leiter] run fill ~1 ~ ~ ~1 ~2 ~ minecraft:ladder[facing=north] replace

execute if entity @s[tag=EtiLaUIr.p2Leiter] if block ~ ~4 ~ minecraft:command_block[facing=down] run clone ~-1 ~2 ~-1 ~1 ~2 ~1 ~-1 ~3 ~-1 replace
execute if entity @s[tag=EtiLaUIr.p2Leiter] if block ~ ~-4 ~ minecraft:command_block[facing=up] run clone ~-1 ~-2 ~-1 ~1 ~-2 ~1 ~-1 ~-1 ~-1 replace

tag @s[tag=EtiLaUIr.p2Leiter] remove EtiLaUIr.p2Leiter

# Falls mindestens ein Rüstungsständer für eine zufällige Richtung existiert, wird der Rüstungsständer in Blickrichtung nach vorne teleportiert und in Blickrichtung wird Luft platziert.
execute if entity @e[distance=..5,type=minecraft:marker,tag=EtiLaUIr.p2Richtung,limit=1] at @s run teleport @s ^ ^ ^4
execute if entity @e[distance=..5,type=minecraft:marker,tag=EtiLaUIr.p2Richtung,limit=1] at @s positioned ~ ~1 ~ run fill ^-1 ^-1 ^-2 ^1 ^1 ^-2 minecraft:cave_air replace minecraft:white_stained_glass

# Seelaterne im 3x3-Bereich werden im Boden platziert und es wird Luftsäule darüber gesetzt.
fill ~-1 ~-1 ~-1 ~1 ~-1 ~1 minecraft:sea_lantern replace minecraft:white_stained_glass
fill ~-1 ~ ~-1 ~1 ~2 ~1 minecraft:air replace minecraft:white_stained_glass

# Falls es keinen Markierer für die Richtung gibt und auch kein Befehlsblock an der aktuellen Stelle sich befindet, muss der Irrgarten fertig sein und dementsprechend wird eine Nachricht im Umkreis von 100 Metern ausgegeben. Ebenfalls wird der Rüstungsständer entfernt.
execute unless entity @e[distance=..5,type=minecraft:marker,tag=EtiLaUIr.p2Richtung] unless block ~ ~ ~ minecraft:command_block run tellraw @a[distance=..100] ["Labyrinth- und Irrgartengenerator.erweitert.2:\n",{"text":"Irrgarten wurde generiert!","color":"gray","bold":true}]
execute unless entity @e[distance=..5,type=minecraft:marker,tag=EtiLaUIr.p2Richtung] unless block ~ ~ ~ minecraft:command_block run kill @s

# Falls der Rüstungsständer nicht entfernt wurde, muss es einen Rückweg geben der durch die Befehlsblöcke markiert ist, dann wird die Abzweig-Funktion aufgerufen.
execute unless entity @e[distance=..5,type=minecraft:marker,tag=EtiLaUIr.p2Richtung] at @s run function labyrinth-_und_irrgartengenerator:vp2generieren_abzweig

# Alle möglichen fünf Richtungs-Markierer werden gelöscht.
kill @e[distance=..5,type=minecraft:marker,tag=EtiLaUIr.p2Richtung,sort=nearest,limit=5]
