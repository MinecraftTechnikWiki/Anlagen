# Wenn der Spieler den Rüstungsständer ausgewählt hat, erhält er ein Etikett.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigSperrZ.3Alle:true}] run tag @s add EtiSperrZ.3Zone

# Wenn der Spieler gerade den Rüstungsständer ausgewählt hat, wird sein Auslöser-Wert gesetzt, damit er die Funktion lädt.
scoreboard players set @a[tag=EtiSperrZ.3Zone,tag=!EtiSperrZ.3Auswahl] PZSperrZ.3Ausl -99

# Wenn der Spieler gerade erst die Auswahl getroffen hat, erhält er ein Etikett. Es wird entfernt sobald er den Rüstungsständer nicht mehr ausgewählt hat.
tag @a[tag=EtiSperrZ.3Zone,tag=!EtiSperrZ.3Auswahl] add EtiSperrZ.3Auswahl
tag @a[tag=!EtiSperrZ.3Zone,tag=EtiSperrZ.3Auswahl] remove EtiSperrZ.3Auswahl

# Wenn der Spieler den Rüstungsständer ausgewählt hat und einen Auslöser-Wert besitzt, der nicht null ist, so wird die Auslöser-Funktion geladen.
execute as @a[tag=EtiSperrZ.3Zone] unless entity @s[scores={PZSperrZ.3Ausl=0}] run function sperrzone:v3ausloeser

# Das Etikett wird entfernt.
tag @a[tag=EtiSperrZ.3Zone] remove EtiSperrZ.3Zone

# Jeder Zonen-Rüstungsständer lädt die Positions-Zonen-Funktion.
execute as @e[type=minecraft:armor_stand,tag=EtiSperrZ.3Zone] at @s run function sperrzone:v3position_zone

# Etiketten der Spieler werden entfernt.
tag @a[tag=!EtiSperrZ.3InZone,tag=EtiSperrZ.3Nachricht] remove EtiSperrZ.3Nachricht
tag @a[tag=EtiSperrZ.3InZone] remove EtiSperrZ.3InZone
