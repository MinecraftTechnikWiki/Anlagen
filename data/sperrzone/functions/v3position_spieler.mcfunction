# Die Koordinaten des Spielers werden ausgelesen und in Variablen gespeichert.
execute store result score VarSperrZ.3SpielerX PZSperrZ.3Groes run data get entity @p Pos[0]
execute store result score VarSperrZ.3SpielerY PZSperrZ.3Groes run data get entity @p Pos[1]
execute store result score VarSperrZ.3SpielerZ PZSperrZ.3Groes run data get entity @p Pos[2]

# Um die drei Katheten zu erhalten, wird von der Spieler-Koordinate die Zonen-Koordinate abgezogen und gespeichert.
scoreboard players operation VarSperrZ.3SpielerX PZSperrZ.3Groes -= VarSperrZ.3X PZSperrZ.3Groes
scoreboard players operation VarSperrZ.3SpielerY PZSperrZ.3Groes -= VarSperrZ.3Y PZSperrZ.3Groes
scoreboard players operation VarSperrZ.3SpielerZ PZSperrZ.3Groes -= VarSperrZ.3Z PZSperrZ.3Groes

# Nach Pythagoras (a^2 + b^2 = c^2) werden die Katheten quadriert.
scoreboard players operation VarSperrZ.3SpielerX PZSperrZ.3Groes *= VarSperrZ.3SpielerX PZSperrZ.3Groes
scoreboard players operation VarSperrZ.3SpielerY PZSperrZ.3Groes *= VarSperrZ.3SpielerY PZSperrZ.3Groes
scoreboard players operation VarSperrZ.3SpielerZ PZSperrZ.3Groes *= VarSperrZ.3SpielerZ PZSperrZ.3Groes

# Nach der Quadrierung werden alle Quadrate aufsummiert und in den Punktestand des Spielers gespeichert.
scoreboard players operation @p PZSperrZ.3Ausl = VarSperrZ.3SpielerX PZSperrZ.3Groes
scoreboard players operation @p PZSperrZ.3Ausl += VarSperrZ.3SpielerY PZSperrZ.3Groes
scoreboard players operation @p PZSperrZ.3Ausl += VarSperrZ.3SpielerZ PZSperrZ.3Groes

# Bei der Distanz müsste die Wurzel gezogen werden, stattdessen wurde der Wert für Distanz der Zone quadriert und nun verglichen. Wenn die Distanz kleiner ist, wird der Spieler in der Zone sein und erhält ein Etikett.
execute if score @p PZSperrZ.3Ausl <= @s PZSperrZ.3Groes run tag @p add EtiSperrZ.3InZone
scoreboard players set @p PZSperrZ.3Ausl 0

# Wenn der Spieler sich innerhalb der Zone befindet, erhält er eine Warnmeldung und anschließend ein Etikett, damit er sie nicht sofort wieder erhält.
tellraw @p[distance=..0.1,tag=EtiSperrZ.3InZone,tag=!EtiSperrZ.3Nachricht] ["Sperrzone.3:\n",{"text":"Dies ist eine Sperrzone, Personen ist es nicht gestattet sie zu betreten!","color":"red","bold":true} ]
tag @p[distance=..0.1,tag=EtiSperrZ.3InZone,tag=!EtiSperrZ.3Nachricht] add EtiSperrZ.3Nachricht

# Ist der Spieler innerhalb der Zone, wird er nach und nach aus der Zone teleportiert.
execute facing entity @s eyes as @p[distance=..0.1,tag=EtiSperrZ.3InZone] positioned as @s run teleport @s ^ ^ ^-0.3
