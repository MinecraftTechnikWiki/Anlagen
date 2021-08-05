# Die Koordinaten des Spielers werden ausgelesen und jeweils in eine Variable gespeichert.
execute store result score VarSperrZ.4SpielerX PZSperrZ.4Groes run data get entity @p Pos[0]
execute store result score VarSperrZ.4SpielerY PZSperrZ.4Groes run data get entity @p Pos[1]
execute store result score VarSperrZ.4SpielerZ PZSperrZ.4Groes run data get entity @p Pos[2]

# Wenn die Spieler-Koordinate größer als der Ursprung und kleiner als das Delta sind, wird dem Spieler der Wert um eins erhöht.
execute if score VarSperrZ.4SpielerX PZSperrZ.4Groes >= VarSperrZ.4XUrsprung PZSperrZ.4Groes if score VarSperrZ.4SpielerX PZSperrZ.4Groes <= VarSperrZ.4XDelta PZSperrZ.4Groes run scoreboard players add @p PZSperrZ.4Ausl 1
execute if score VarSperrZ.4SpielerY PZSperrZ.4Groes >= VarSperrZ.4YUrsprung PZSperrZ.4Groes if score VarSperrZ.4SpielerY PZSperrZ.4Groes <= VarSperrZ.4YDelta PZSperrZ.4Groes run scoreboard players add @p PZSperrZ.4Ausl 1
execute if score VarSperrZ.4SpielerZ PZSperrZ.4Groes >= VarSperrZ.4ZUrsprung PZSperrZ.4Groes if score VarSperrZ.4SpielerZ PZSperrZ.4Groes <= VarSperrZ.4ZDelta PZSperrZ.4Groes run scoreboard players add @p PZSperrZ.4Ausl 1

# Nur wenn der Spieler den Wert drei besitzt, befindet er sich in der Zone und erhält ein Etikett dafür.
tag @p[distance=..0.1,scores={PZSperrZ.4Ausl=3}] add EtiSperrZ.4InZone
scoreboard players set @p PZSperrZ.4Ausl 0

# Wenn der Spieler sich in der Zone aufhält, wird ihm eine Warnmeldung angezeigt und amit diese nur einmal pro Betreten der Zone erscheint, erhält im Anschluss ein Etikett.
tellraw @p[distance=..0.1,tag=EtiSperrZ.4InZone,tag=!EtiSperrZ.4Nachricht] ["Sperrzone.4:\n",{"text":"Dies ist eine Sperrzone, Personen ist es nicht gestattet sie zu betreten!","color":"red","bold":true} ]
tag @p[distance=..0.1,tag=EtiSperrZ.4InZone,tag=!EtiSperrZ.4Nachricht] add EtiSperrZ.4Nachricht

# Wenn der Spieler sich innerhalb der Zone aufhält, wird er nach und nach aus der Zone befördert.
execute facing entity @s eyes as @p[distance=..0.1,tag=EtiSperrZ.4InZone] positioned as @s run teleport @s ^ ^ ^-0.3
