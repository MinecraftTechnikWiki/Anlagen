# Die Variable für den Selbstaufruf wird um eins erhöht.
scoreboard players add VarSperrZ.4Zahl PZSperrZ.4Groes 1

# Bevor die Zonen-Abstands-Funktion geladen wird, werden die Variablen dafür vorbereitet.
scoreboard players set VarSperrZ.4Abstand PZSperrZ.4Ausl 0
scoreboard players operation VarSperrZ.4Laenge PZSperrZ.4Ausl = @s PZSperrZ.4Ausl
scoreboard players operation VarSperrZ.4Laenge PZSperrZ.4Ausl *= KonstSperrZ.4MINUSEINS PZSperrZ.4Ausl
execute positioned ^1 ^ ^-1 run function sperrzone:v4zone_abstand

# Diese Funktion wird dreimal sich selbst aufrufen und dabei die Rotion jeweils um 90° drehen.
execute if score VarSperrZ.4Zahl PZSperrZ.4Groes matches 1..3 rotated ~90 0 run function sperrzone:v4zone
