# Wenn der Spieler den Rüstungsständer platziert hat, so wird die Erstellen-Funktion durch diesen aufgerufen.
execute as @e[type=minecraft:armor_stand,tag=EtiTuTor.2Erstellen] at @s run function tuer-_und_toranlage:v2erstellen

# Jeden Tick wird der Wert des Rüstungsständers um eins hochgezählt und nur wenn er den Wert fünf erreicht wird er wieder auf null gesetzt.
execute as @e[type=minecraft:armor_stand,tag=EtiTuTor.2Torrahmen] store result score @s PZTuTor.2Zeit run scoreboard players add @s[scores={PZTuTor.2Zeit=..5}] PZTuTor.2Zeit 1

# Einmal nach fünf Ticks wird geprüft kein Spieler sich im Umkreis von acht Blöcken am Tor befindet und nur dann wird das Etikett entfernt.
execute as @e[type=minecraft:armor_stand,tag=EtiTuTor.2SpielerBeimTor,scores={PZTuTor.2Zeit=1}] at @s unless entity @p[distance=..10,gamemode=!spectator] run tag @s remove EtiTuTor.2SpielerBeimTor

# Es wird geprüft ob sich ein Spieler im Umkreis von acht Blöcken am Tor befindet, nur dann wird dem Rüstungsständer ein Etikett gegeben und sein Wert für die Zeit auf eins gesetzt.
execute as @e[type=minecraft:armor_stand,tag=EtiTuTor.2Torrahmen,tag=!EtiTuTor.2SpielerBeimTor] at @s if entity @p[distance=..10,gamemode=!spectator] store success score @s PZTuTor.2Zeit run tag @s add EtiTuTor.2SpielerBeimTor

# Einmal alle fünf Ticks wird vom Rüstungsständer aus die Tor-Funktion aufgerufen.
execute as @e[type=minecraft:armor_stand,tag=EtiTuTor.2Torrahmen,scores={PZTuTor.2Zeit=1}] at @s positioned ~ ~1 ~ run function tuer-_und_toranlage:v2tor
