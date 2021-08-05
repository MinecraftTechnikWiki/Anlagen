# Die Variable für den Selbstaufruf wird um eins erhöht.
scoreboard players add VarKaefZ.4Zahl PZKaefZ.4Groes 1

# Bevor die Zonen-Abstands-Funktion geladen wird, werden die Variablen dafür vorbereitet.
scoreboard players set VarKaefZ.4Abstand PZKaefZ.4Ausl 0
scoreboard players operation VarKaefZ.4Laenge PZKaefZ.4Ausl = @s PZKaefZ.4Ausl
scoreboard players operation VarKaefZ.4Laenge PZKaefZ.4Ausl *= KonstKaefZ.4MINUSEINS PZKaefZ.4Ausl
execute positioned ^1 ^ ^-1 run function kaefigzone:v4zone_abstand

# Diese Funktion wird dreimal sich selbst aufrufen und dabei die Rotion jeweils um 90° drehen.
execute if score VarKaefZ.4Zahl PZKaefZ.4Groes matches 1..3 rotated ~90 0 run function kaefigzone:v4zone
