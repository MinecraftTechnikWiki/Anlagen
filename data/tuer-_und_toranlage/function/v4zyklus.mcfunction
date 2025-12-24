# Wenn der Spieler den Rüstungsständer platziert hat, so wird die Erstellen-Funktion durch ihn aufgerufen.
execute as @e[type=minecraft:armor_stand,tag=EtiTuTor.4Erstellen] at @s run function tuer-_und_toranlage:v4erstellen

# Jeden Tick wird der Wert des Rüstungsständers um eins hochgezählt und nur wenn er den Wert vier erreicht wird er wieder auf null gesetzt.
execute as @e[type=minecraft:armor_stand,tag=EtiTuTor.4Torrahmen] store result score @s PZTuTor.4Zeit run scoreboard players add @s[scores={PZTuTor.4Zeit=..4}] PZTuTor.4Zeit 1

# Einmal nach vier Ticks wird geprüft kein Spieler sich im Umkreis von acht Blöcken am Tor befindet und nur dann wird das Etikett entfernt.
execute as @e[type=minecraft:armor_stand,tag=EtiTuTor.4SpielerBeimTor,scores={PZTuTor.4Zeit=1}] at @s unless entity @p[distance=..8,gamemode=!spectator] run tag @s remove EtiTuTor.4SpielerBeimTor

# Es wird geprüft ob sich ein Spieler im Umkreis von acht Blöcken am Tor befindet, nur dann wird dem Rüstungsständer ein Etikett gegeben und sein Wert für die Zeit auf eins gesetzt.
execute as @e[type=minecraft:armor_stand,tag=EtiTuTor.4Torrahmen,tag=!EtiTuTor.4SpielerBeimTor] at @s if entity @p[distance=..8,gamemode=!spectator] store success score @s PZTuTor.4Zeit run tag @s add EtiTuTor.4SpielerBeimTor

# Einmal alle vier Ticks wird vom Rüstungsständer aus die Tor-Funktion aufgerufen.
execute as @e[type=minecraft:armor_stand,tag=EtiTuTor.4Torrahmen,scores={PZTuTor.4Zeit=1}] at @s positioned ~ ~1 ~ run function tuer-_und_toranlage:v4tor
