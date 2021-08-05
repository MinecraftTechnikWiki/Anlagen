# Die Koordinaten des Spielers werden ausgelesen und in Variablen gespeichert.
execute store result score VarKaefZ.3SpielerX PZKaefZ.3Groes run data get entity @p Pos[0]
execute store result score VarKaefZ.3SpielerY PZKaefZ.3Groes run data get entity @p Pos[1]
execute store result score VarKaefZ.3SpielerZ PZKaefZ.3Groes run data get entity @p Pos[2]

# Um die drei Katheten zu erhalten, wird von der Spieler-Koordinate die Zonen-Koordinate abgezogen und gespeichert.
scoreboard players operation VarKaefZ.3SpielerX PZKaefZ.3Groes -= VarKaefZ.3X PZKaefZ.3Groes
scoreboard players operation VarKaefZ.3SpielerY PZKaefZ.3Groes -= VarKaefZ.3Y PZKaefZ.3Groes
scoreboard players operation VarKaefZ.3SpielerZ PZKaefZ.3Groes -= VarKaefZ.3Z PZKaefZ.3Groes

# Nach Pythagoras (a^2 + b^2 = c^2) werden die Katheten quadriert.
scoreboard players operation VarKaefZ.3SpielerX PZKaefZ.3Groes *= VarKaefZ.3SpielerX PZKaefZ.3Groes
scoreboard players operation VarKaefZ.3SpielerY PZKaefZ.3Groes *= VarKaefZ.3SpielerY PZKaefZ.3Groes
scoreboard players operation VarKaefZ.3SpielerZ PZKaefZ.3Groes *= VarKaefZ.3SpielerZ PZKaefZ.3Groes

# Nach der Quadrierung werden alle Quadrate aufsummiert und in den Punktestand des Spielers gespeichert.
scoreboard players operation @p PZKaefZ.3Ausl = VarKaefZ.3SpielerX PZKaefZ.3Groes
scoreboard players operation @p PZKaefZ.3Ausl += VarKaefZ.3SpielerY PZKaefZ.3Groes
scoreboard players operation @p PZKaefZ.3Ausl += VarKaefZ.3SpielerZ PZKaefZ.3Groes

# Bei der Distanz müsste die Wurzel gezogen werden, stattdessen wurde der Wert für die Distanz der Zone quadriert und nun verglichen. Wenn die Distanz kleiner ist, wird der Spieler in der Zone sein und erhält ein Etikett.
execute if score @p PZKaefZ.3Ausl <= @s PZKaefZ.3Groes run tag @p add EtiKaefZ.3InZone
scoreboard players set @p PZKaefZ.3Ausl 0

# Spieler die sich in der Zone befinden, erhalten eine Nachricht und die Zeit für die Gefangenschaft. Ebenfalls erhalten sie ein Etikett zur Markierung.
tellraw @p[distance=..0.1,tag=EtiKaefZ.3InZone,tag=!EtiKaefZ.3Gefangen] ["Käfigzone.3:\n",{"text":"Du hast dich der Käfigzone zu stark genähert, dafür musst du ","color":"red","bold":true},{"score":{"name":"VarKaefZ.3Gefangen","objective":"PZKaefZ.3Zeit"},"color":"dark_purple","bold":true},{"text":" Ticks lang hier bleiben!","color":"red","bold":true}]
scoreboard players operation @p[distance=..0.1,tag=EtiKaefZ.3InZone,tag=!EtiKaefZ.3Gefangen] PZKaefZ.3Zeit += VarKaefZ.3Gefangen PZKaefZ.3Zeit
tag @p[distance=..0.1,tag=EtiKaefZ.3InZone,tag=!EtiKaefZ.3Gefangen] add EtiKaefZ.3Gefangen
