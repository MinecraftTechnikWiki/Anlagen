# Als Einschaltsicherung wird eine Partikelwolke für 20 Sekunden erzeugt. Legt man zu schnell den Hebel mehrmals um, wird die Start-Funktion übersprungen und die Bauwerke werden nicht geladen.
execute if entity @e[type=minecraft:area_effect_cloud,tag=EtiWartS.1Start] run return run tellraw @a[distance=..25] ["Wartesaal.1:\n",{text:"Die Lobby wurde nicht erstellt! Warte einen Moment um sie zu erstellen!",color:"red",bold:true}]
summon minecraft:area_effect_cloud ~ ~ ~ {Duration:400,custom_particle:{type:"minecraft:block",block_state:"minecraft:air"},Radius:0.0f,Tags:["EtiWartS.1Start"]}

# Zwei Punkte-Ziele werden erstellt.
scoreboard objectives add PZWartS.1Wert dummy ["Wartesaal.1: ",{text:"Wert der Variablen",bold:true}]
scoreboard objectives add PZWartS.1Verlassen minecraft.custom:minecraft.leave_game ["Wartesaal.1: ",{text:"Spiel verlassen",bold:true}]

# Konstante
scoreboard players set KonstWartS.1FUENF PZWartS.1Wert 5

# Variablen
scoreboard players set VarWartS.1Spielen PZWartS.1Wert 0
scoreboard players set VarWartS.1Wartende PZWartS.1Wert 0

# Mannschaften
team add TMWartS.1Lobby ["Wartesaal.1: ",{text:"Lobby",color:"yellow",bold:true}]
team modify TMWartS.1Lobby color white
team modify TMWartS.1Lobby friendlyFire false

team add TMWartS.1Spielen ["Wartesaal.1: ",{text:"Spiel",color:"blue",bold:true}]
team modify TMWartS.1Spielen color blue
team modify TMWartS.1Spielen friendlyFire false

# Bossleiste
bossbar add wartesaal:v1lobby ["",{text:"Lobby - Spieler anwesend ",bold:true},{text:"0",color:"green",bold:true}]
bossbar set wartesaal:v1lobby color white
bossbar set wartesaal:v1lobby visible true
bossbar set wartesaal:v1lobby max 10

# Name des Minispiels
data modify storage wartesaal:v1daten "EigWartS.1Name" set value ["",{text:"[",color:"dark_gray"},{text:"?-Minispiel",color:"gray",bold:true},{text:"]",color:"dark_gray"}," "]

# Textdarsteller für Teleporter
summon minecraft:text_display ~-10 ~3 ~ {text:["",{text:"Lobby",color:"yellow",bold:true},"\n",{text:"0",color:"dark_purple",bold:true},{text:"/",bold:true},{text:"10",color:"dark_purple",bold:true}],billboard:"center",Tags:["EtiWartS.1Alle","EtiWartS.1Teleporter"]}
execute at @n[type=minecraft:text_display,tag=EtiWartS.1Teleporter] run place template wartesaal:v1teleporter ~-9 ~-3 ~-8 none

# Markierer für das Spielfeld des Minispiels.
summon minecraft:marker ~-40 ~ ~ {Tags:["EtiWartS.1Alle","EtiWartS.1Spielfeld"]}
execute at @n[type=minecraft:marker,tag=EtiWartS.1Spielfeld] run place template wartesaal:v1gebiet ~-22 ~ ~-22 none
execute as @n[type=minecraft:marker,tag=EtiWartS.1Spielfeld] store result score @s PZWartS.1Wert run data get entity @s Pos[1]
execute as @n[type=minecraft:marker,tag=EtiWartS.1Spielfeld] store result entity @s data."EigWartS.1Argumente".Y int 1 run scoreboard players add @s PZWartS.1Wert 5

# Interaktionsobjekt für Wartesaal.
execute at @n[type=minecraft:marker,tag=EtiWartS.1Spielfeld] run summon minecraft:interaction ~ ~36.5 ~ {width:21,height:3,Tags:["EtiWartS.1Alle","EtiWartS.1Wartesaal"]}
execute at @n[type=minecraft:interaction,tag=EtiWartS.1Wartesaal] run place template wartesaal:v1wartesaal ~-11 ~-1 ~-11 none

# Damit Spieler beim Einschalten vom Spielfeld weg teleportiert werden.
execute at @n[type=minecraft:marker,tag=EtiWartS.1Spielfeld] positioned ~-22 ~-1 ~-22 as @a[dx=44,dy=44,dz=44] at @s run function wartesaal:v1verlassen

# Chunk wird dauerhaft geladen
forceload add ~ ~

# Mitteilung
tellraw @a[distance=..25] ["Wartesaal.1:\n",{text:"Die Lobby wurde erstellt und ist bereit!",bold:true}]
