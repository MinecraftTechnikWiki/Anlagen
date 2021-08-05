# Wenn der Rüstungsständer noch keinen Wert besitzt, erhält er den, der zuletzt vom Spieler eingestellt wurde.
execute unless score @s PZSperrZ.4Ausl matches 0.. store result score @s PZSperrZ.4Groes run scoreboard players operation @s PZSperrZ.4Ausl = @p[scores={PZSperrZ.4Groes=5..}] PZSperrZ.4Groes

# Die Koordinaten der Zone werden ausgelesen und in jeweils zwei Variablen gespeichert.
execute store result score VarSperrZ.4XUrsprung PZSperrZ.4Groes store result score VarSperrZ.4XDelta PZSperrZ.4Groes run data get entity @s Pos[0]
execute store result score VarSperrZ.4YUrsprung PZSperrZ.4Groes store result score VarSperrZ.4YDelta PZSperrZ.4Groes run data get entity @s Pos[1]
execute store result score VarSperrZ.4ZUrsprung PZSperrZ.4Groes store result score VarSperrZ.4ZDelta PZSperrZ.4Groes run data get entity @s Pos[2]

# Um die komplette Zone abzudecken, werden Variablen für den Ursprung um die Größe der Zone reduziert.
scoreboard players operation VarSperrZ.4XUrsprung PZSperrZ.4Groes -= @s PZSperrZ.4Groes
scoreboard players operation VarSperrZ.4YUrsprung PZSperrZ.4Groes -= @s PZSperrZ.4Groes
scoreboard players operation VarSperrZ.4ZUrsprung PZSperrZ.4Groes -= @s PZSperrZ.4Groes

# Ebenfalls werden die Variablen für das Delta der Zone um die Größe addiert.
scoreboard players operation VarSperrZ.4XDelta PZSperrZ.4Groes += @s PZSperrZ.4Groes
scoreboard players operation VarSperrZ.4YDelta PZSperrZ.4Groes += @s PZSperrZ.4Groes
scoreboard players operation VarSperrZ.4ZDelta PZSperrZ.4Groes += @s PZSperrZ.4Groes

# Von allen Spielern im Umkreis von 100 Blöcken wird die Positions-Spieler-Funktion an deren Position geladen.
execute at @a[distance=..100] run function sperrzone:v4position_spieler

# Um die Zone auch visuell anzuzeigen, wird die Zonen-Funktion geladen.
scoreboard players set VarSperrZ.4Zahl PZSperrZ.4Groes 0
function sperrzone:v4zone
