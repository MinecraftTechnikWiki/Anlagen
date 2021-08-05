# Wenn der Rüstungsständer noch keinen Wert besitzt, erhält er den, der zuletzt vom Spieler eingestellt wurde.
execute unless score @s PZKaefZ.4Ausl matches 0.. store result score @s PZKaefZ.4Groes run scoreboard players operation @s PZKaefZ.4Ausl = @p[scores={PZKaefZ.4Groes=5..}] PZKaefZ.4Groes

# Die Koordinaten der Zone werden ausgelesen und in jeweils zwei Variablen gespeichert.
execute store result score VarKaefZ.4XUrsprung PZKaefZ.4Groes store result score VarKaefZ.4XDelta PZKaefZ.4Groes run data get entity @s Pos[0]
execute store result score VarKaefZ.4YUrsprung PZKaefZ.4Groes store result score VarKaefZ.4YDelta PZKaefZ.4Groes run data get entity @s Pos[1]
execute store result score VarKaefZ.4ZUrsprung PZKaefZ.4Groes store result score VarKaefZ.4ZDelta PZKaefZ.4Groes run data get entity @s Pos[2]

# Um die komplette Zone abzudecken, werden Variablen für den Ursprung um die Größe der Zone reduziert.
scoreboard players operation VarKaefZ.4XUrsprung PZKaefZ.4Groes -= @s PZKaefZ.4Groes
scoreboard players operation VarKaefZ.4YUrsprung PZKaefZ.4Groes -= @s PZKaefZ.4Groes
scoreboard players operation VarKaefZ.4ZUrsprung PZKaefZ.4Groes -= @s PZKaefZ.4Groes

# Ebenfalls werden die Variablen für das Delta der Zone um die Größe addiert.
scoreboard players operation VarKaefZ.4XDelta PZKaefZ.4Groes += @s PZKaefZ.4Groes
scoreboard players operation VarKaefZ.4YDelta PZKaefZ.4Groes += @s PZKaefZ.4Groes
scoreboard players operation VarKaefZ.4ZDelta PZKaefZ.4Groes += @s PZKaefZ.4Groes

# Von allen Spielern im Umkreis von 100 Blöcken wird die Positions-Spieler-Funktion an deren Position geladen.
execute at @a[distance=..100] run function kaefigzone:v4position_spieler

# Um die Zone auch visuell anzuzeigen, wird die Zonen-Funktion geladen.
scoreboard players set VarKaefZ.4Zahl PZKaefZ.4Groes 0
function kaefigzone:v4zone
