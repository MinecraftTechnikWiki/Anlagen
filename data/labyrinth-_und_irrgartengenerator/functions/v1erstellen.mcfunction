# Der Wert der Größen-Variable wird auf den Generieren-Rüstungsständer übertragen.
scoreboard players operation @s PZLaUIr.1Gross = VarLaUIr.1Groesse PZLaUIr.1Gross

# Vier Wand-Markierer in bestimmten Abständen zum Generieren-Rüstungsständer werden erzeugt.
summon minecraft:marker ^ ^ ^6 {Tags:["EtiLaUIr.1Alle","EtiLaUIr.1Entfernen","EtiLaUIr.1Wand"]}
summon minecraft:marker ^ ^ ^-4 {Tags:["EtiLaUIr.1Alle","EtiLaUIr.1Entfernen","EtiLaUIr.1Wand"]}
summon minecraft:marker ^-6 ^ ^ {Tags:["EtiLaUIr.1Alle","EtiLaUIr.1Entfernen","EtiLaUIr.1Wand","EtiLaUIr.1Waende"]}
summon minecraft:marker ^8 ^ ^ {Tags:["EtiLaUIr.1Alle","EtiLaUIr.1Entfernen","EtiLaUIr.1Wand","EtiLaUIr.1Waende"]}

# Alle vier Wand-Markierer schauen in das Zentrum des Labyrinths, in dem sie zum Generieren-Rüstungsständer rotiert werden.
execute as @e[type=minecraft:marker,tag=EtiLaUIr.1Wand] positioned as @s facing entity @e[type=minecraft:armor_stand,tag=EtiLaUIr.1Erstellen,sort=nearest,limit=1] feet run teleport @s ~ ~ ~ ~ 0

# Die Wand-Markierer werden genau in die vier Himmelsrichtungen ausgerichtet.
execute as @e[distance=..10,type=minecraft:marker,tag=EtiLaUIr.1Wand,y_rotation=135..-135] at @s run teleport @s ~ ~ ~ 180 0
execute as @e[distance=..10,type=minecraft:marker,tag=EtiLaUIr.1Wand,y_rotation=-135..-45] at @s run teleport @s ~ ~ ~ -90 0
execute as @e[distance=..10,type=minecraft:marker,tag=EtiLaUIr.1Wand,y_rotation=-45..45] at @s run teleport @s ~ ~ ~ 0 0
execute as @e[distance=..10,type=minecraft:marker,tag=EtiLaUIr.1Wand,y_rotation=45..135] at @s run teleport @s ~ ~ ~ 90 0

# Das Erstellen-Etikett wird entfernt.
tag @s remove EtiLaUIr.1Erstellen
