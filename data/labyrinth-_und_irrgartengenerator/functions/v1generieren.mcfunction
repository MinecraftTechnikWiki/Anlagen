# Die Querwand-Funktion wird vom Wand-Markierer aufgerufen, wenn der Generieren-Rüstungsständer an ihm fünf Blöcke an ihm vorbeigezogen ist und hinter ihm Quarzblöcke an entsprechender Stelle sich befinden, sodass man sicher sein kann, dass dort bereits der Teil des Labyrinths ist.
execute positioned ^ ^ ^-5 as @e[distance=..3,type=minecraft:marker,tag=EtiLaUIr.1Wand] at @s positioned ^5 ^ ^ positioned ^-5 ^ ^ if block ~ ~ ~ minecraft:white_concrete if block ~ ~1 ~ minecraft:air if block ^ ^ ^-2 minecraft:white_concrete if block ^ ^1 ^-2 minecraft:air if block ^1 ^ ^-1 minecraft:quartz_block if block ^1 ^1 ^-1 minecraft:quartz_block if block ^-1 ^ ^-1 minecraft:quartz_block if block ^-1 ^1 ^-1 minecraft:quartz_block run function labyrinth-_und_irrgartengenerator:v1generieren_waende

# Der Labyrinth-Schacht wird erzeugt, in dem weiße Beton- und Quarzblöcke entsprechend platziert werden.
fill ~-1 ~ ~-1 ~1 ~ ~1 minecraft:white_concrete replace
fill ^1 ^ ^-3 ^1 ^3 ^1 minecraft:quartz_block replace
fill ^ ^1 ^-2 ^ ^3 ^ minecraft:air replace minecraft:quartz_block
fill ^-1 ^ ^-1 ^-1 ^3 ^1 minecraft:quartz_block replace

# Der Generieren-Rüstungsständer wird zwei Meter in Blickrichtung nach vorne teleportiert, falls jedoch rechts von ihm in Blickrichtung keine Labyrinth-Wand sich befindet, wird er um 90° gedreht und entsprechend teleportiert, sodass er beim nächsten Schritt um die Ecke läuft.
teleport @s ^ ^ ^2
execute unless block ^-2 ^ ^ minecraft:quartz_block unless block ^-2 ^ ^ minecraft:white_concrete run teleport @s ^-2 ^ ^ ~90 ~

# Dem Rüstungsständer wird der Wert um eins verringert.
scoreboard players remove @s PZLaUIr.1Gross 1

# Ein Markierer wird erzeugt, damit das Labyrinth wieder entfernt werden kann, falls man den Generator wieder ausschaltet.
summon minecraft:marker ~1 ~ ~1 {Tags:["EtiLaUIr.1Alle","EtiLaUIr.1Gang"]}

# Wenn das Labyrinth fertig generiert ist, wird noch ein Quarzblock am Eingang platziert.
execute if entity @s[scores={PZLaUIr.1Gross=..0}] run setblock ^ ^3 ^1 minecraft:quartz_block replace

# Wenn der Größen-Wert des Generieren-Rüstungsständers auf null gelandet ist, wird den Spielern in einem Umkreis von 100 Metern die Nachricht ausgegeben und alle Rüstungsständer und Markierer die für das Generieren verantwortlich sind, werden entfernt.
execute if entity @s[scores={PZLaUIr.1Gross=..0}] run tellraw @a[distance=..100] ["Labyrinth- und Irrgartengenerator.1:\n",{"text":"Labyrinth wurde generiert","color":"gray","bold":true}]
execute if entity @s[scores={PZLaUIr.1Gross=..0}] run kill @e[distance=..100,tag=EtiLaUIr.1Entfernen,sort=nearest,limit=5]
