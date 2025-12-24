# Wenn der Spieler den Rüstungsständer platziert hat, so wird die Erstellen-Funktion durch diesen aufgerufen.
execute as @e[type=minecraft:armor_stand,tag=EtiTuTor.1Erstellen] at @s run function tuer-_und_toranlage:v1erstellen

# Jeden Tick wird der Wert des Rüstungsständers um eins hochgezählt und nur wenn er den Wert zehn erreicht wird er wieder auf null gesetzt.
execute as @e[type=minecraft:armor_stand,tag=EtiTuTor.1Torrahmen] store result score @s PZTuTor.1Zeit run scoreboard players add @s[scores={PZTuTor.1Zeit=..10}] PZTuTor.1Zeit 1

# Einmal nach zehn Ticks wird geprüft kein Spieler sich im Umkreis von acht Blöcken am Tor befindet und nur dann wird das Etikett entfernt.
execute as @e[type=minecraft:armor_stand,tag=EtiTuTor.1SpielerBeimTor,scores={PZTuTor.1Zeit=1}] at @s unless entity @p[distance=..8,gamemode=!spectator] run tag @s remove EtiTuTor.1SpielerBeimTor

# Es wird geprüft ob sich ein Spieler im Umkreis von acht Blöcken am Tor befindet, nur dann wird dem Rüstungsständer ein Etikett gegeben und sein Wert für die Zeit auf eins gesetzt.
execute as @e[type=minecraft:armor_stand,tag=EtiTuTor.1Torrahmen,tag=!EtiTuTor.1SpielerBeimTor] at @s if entity @p[distance=..8,gamemode=!spectator] store success score @s PZTuTor.1Zeit run tag @s add EtiTuTor.1SpielerBeimTor

# Einmal alle zehn Ticks wird vom Rüstungsständer aus die Tor-Funktion aufgerufen.
execute as @e[type=minecraft:armor_stand,tag=EtiTuTor.1Torrahmen,scores={PZTuTor.1Zeit=1}] at @s positioned ~ ~1 ~ run function tuer-_und_toranlage:v1tor
