# Wenn der Rüstungsständer noch keinen Wert besitzt, erhält er den, der zuletzt vom Spieler eingestellt wurde. Ebenfalls wird im gleichen Augenblick der Wert für die Größe quadriert, um die Raum-Diagonale zu erhalten.
execute unless score @s PZSperrZ.3Ausl matches 0.. store result score @s PZSperrZ.3Groes run scoreboard players operation @s PZSperrZ.3Ausl = @p[scores={PZSperrZ.3Groes=5..}] PZSperrZ.3Groes
execute if score @s PZSperrZ.3Groes = @s PZSperrZ.3Ausl run scoreboard players operation @s PZSperrZ.3Groes *= @s PZSperrZ.3Groes

# Die Koordinaten werden ausgelesen und werden in Variablen gespeichert.
execute store result score VarSperrZ.3X PZSperrZ.3Groes run data get entity @s Pos[0]
execute store result score VarSperrZ.3Y PZSperrZ.3Groes run data get entity @s Pos[1]
execute store result score VarSperrZ.3Z PZSperrZ.3Groes run data get entity @s Pos[2]

# Alle Spieler im Umkreis von 100 Metern, laden von ihrer Position die Positions-Spieler-Funktion.
execute at @a[distance=..100] run function sperrzone:v3position_spieler

# Um die Zone sichtbar zu machen wird die Zonen-Funktion geladen.
scoreboard players set VarSperrZ.3Zahl PZSperrZ.3Groes 0
function sperrzone:v3zone
