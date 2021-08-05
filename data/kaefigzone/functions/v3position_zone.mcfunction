# Wenn der Rüstungsständer noch keinen Wert besitzt, erhält er den, der zuletzt vom Spieler eingestellt wurde. Ebenfalls wird im gleichen Augenblick der Wert für die Größe quadriert, um diesen für das Berechnen der Raum-Diagonale zu verwenden zu können.
execute unless score @s PZKaefZ.3Ausl matches 0.. store result score @s PZKaefZ.3Groes run scoreboard players operation @s PZKaefZ.3Ausl = @p[scores={PZKaefZ.3Groes=5..}] PZKaefZ.3Groes
execute if score @s PZKaefZ.3Groes = @s PZKaefZ.3Ausl run scoreboard players operation @s PZKaefZ.3Groes *= @s PZKaefZ.3Groes

# Die Koordinaten werden ausgelesen und werden in Variablen gespeichert.
execute store result score VarKaefZ.3X PZKaefZ.3Groes run data get entity @s Pos[0]
execute store result score VarKaefZ.3Y PZKaefZ.3Groes run data get entity @s Pos[1]
execute store result score VarKaefZ.3Z PZKaefZ.3Groes run data get entity @s Pos[2]

# Alle Spieler im Umkreis von 100 Metern, laden von ihrer Position die Positions-Spieler-Funktion.
execute at @a[distance=..100,tag=!EtiKaefZ.3InZone] run function kaefigzone:v3position_spieler

# Um die Zone sichtbar zu machen wird die Zonen-Funktion geladen.
scoreboard players set VarKaefZ.3Zahl PZKaefZ.3Groes 0
function kaefigzone:v3zone
