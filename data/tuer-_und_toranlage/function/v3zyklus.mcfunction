# Wenn der Spieler den Rüstungsständer platziert hat, so wird die Erstellen-Funktion durch diesen aufgerufen.
execute as @e[type=minecraft:armor_stand,tag=EtiTuTor.3Erstellen] at @s run function tuer-_und_toranlage:v3erstellen

# Jeden Tick wird der Wert des Rüstungsständers um eins hochgezählt und nur wenn er den Wert zehn erreicht wird er wieder auf null gesetzt.
execute as @e[type=minecraft:armor_stand,tag=EtiTuTor.3Torrahmen] store result score @s PZTuTor.3Zeit run scoreboard players add @s[scores={PZTuTor.3Zeit=..10}] PZTuTor.3Zeit 1

# Einmal nach zehn Ticks wird geprüft kein Spieler sich im Umkreis von acht Blöcken am Tor befindet und nur dann wird das Etikett entfernt.
execute as @e[type=minecraft:armor_stand,tag=EtiTuTor.3SpielerBeimTor,scores={PZTuTor.3Zeit=1}] at @s unless entity @p[distance=..10,gamemode=!spectator] run tag @s remove EtiTuTor.3SpielerBeimTor

# Es wird geprüft ob sich ein Spieler im Umkreis von acht Blöcken am Tor befindet, nur dann wird dem Rüstungsständer ein Etikett gegeben und sein Wert für die Zeit auf eins gesetzt.
execute as @e[type=minecraft:armor_stand,tag=EtiTuTor.3Torrahmen,tag=!EtiTuTor.3SpielerBeimTor] at @s if entity @p[distance=..10,gamemode=!spectator] store success score @s PZTuTor.3Zeit run tag @s add EtiTuTor.3SpielerBeimTor

# Einmal alle zehn Ticks wird vom Rüstungsständer aus die Tor-Funktion aufgerufen.
execute as @e[type=minecraft:armor_stand,tag=EtiTuTor.3Torrahmen,scores={PZTuTor.3Zeit=1}] at @s positioned ~ ~1 ~ run function tuer-_und_toranlage:v3tor
