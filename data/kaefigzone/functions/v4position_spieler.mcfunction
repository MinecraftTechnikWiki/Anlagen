# Die Koordinaten des Spielers werden ausgelesen und jeweils in eine Variable gespeichert.
execute store result score VarKaefZ.4SpielerX PZKaefZ.4Groes run data get entity @p Pos[0]
execute store result score VarKaefZ.4SpielerY PZKaefZ.4Groes run data get entity @p Pos[1]
execute store result score VarKaefZ.4SpielerZ PZKaefZ.4Groes run data get entity @p Pos[2]

# Wenn die Spieler-Koordinate größer als der Ursprung und kleiner als das Delta sind, wird dem Spieler der Wert um eins erhöht.
execute if score VarKaefZ.4SpielerX PZKaefZ.4Groes >= VarKaefZ.4XUrsprung PZKaefZ.4Groes if score VarKaefZ.4SpielerX PZKaefZ.4Groes <= VarKaefZ.4XDelta PZKaefZ.4Groes run scoreboard players add @p PZKaefZ.4Ausl 1
execute if score VarKaefZ.4SpielerY PZKaefZ.4Groes >= VarKaefZ.4YUrsprung PZKaefZ.4Groes if score VarKaefZ.4SpielerY PZKaefZ.4Groes <= VarKaefZ.4YDelta PZKaefZ.4Groes run scoreboard players add @p PZKaefZ.4Ausl 1
execute if score VarKaefZ.4SpielerZ PZKaefZ.4Groes >= VarKaefZ.4ZUrsprung PZKaefZ.4Groes if score VarKaefZ.4SpielerZ PZKaefZ.4Groes <= VarKaefZ.4ZDelta PZKaefZ.4Groes run scoreboard players add @p PZKaefZ.4Ausl 1

# Nur wenn der Spieler den Wert drei besitzt, befindet er sich in der Zone und erhält ein Etikett dafür.
tag @p[distance=..0.1,scores={PZKaefZ.4Ausl=3}] add EtiKaefZ.4InZone
scoreboard players set @p PZKaefZ.4Ausl 0

# Spieler die sich in der Zone befinden, erhalten eine Nachricht und die Zeit für die Gefangenschaft. Ebenfalls erhalten sie ein Etikett zur Markierung.
tellraw @p[distance=..0.1,tag=EtiKaefZ.4InZone,tag=!EtiKaefZ.4Gefangen] ["Käfigzone.4:\n",{"text":"Du hast dich der Käfigzone zu stark genähert, dafür musst du ","color":"red","bold":true},{"score":{"name":"VarKaefZ.4Gefangen","objective":"PZKaefZ.4Zeit"},"color":"dark_purple","bold":true},{"text":" Ticks lang hier bleiben!","color":"red","bold":true}]
scoreboard players operation @p[distance=..0.1,tag=EtiKaefZ.4InZone,tag=!EtiKaefZ.4Gefangen] PZKaefZ.4Zeit += VarKaefZ.4Gefangen PZKaefZ.4Zeit
tag @p[distance=..0.1,tag=EtiKaefZ.4InZone,tag=!EtiKaefZ.4Gefangen] add EtiKaefZ.4Gefangen
