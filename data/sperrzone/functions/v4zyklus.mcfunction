# Wenn der Spieler den Rüstungsständer ausgewählt hat, erhält er ein Etikett.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigSperrZ.4Alle:true}] run tag @s add EtiSperrZ.4Zone

# Wenn der Spieler gerade den Rüstungsständer ausgewählt hat, wird sein Auslöser-Wert gesetzt, damit er die Funktion lädt.
scoreboard players set @a[tag=EtiSperrZ.4Zone,tag=!EtiSperrZ.4Auswahl] PZSperrZ.4Ausl -99

# Wenn der Spieler gerade erst die Auswahl getroffen hat, erhält er ein Etikett. Es wird entfernt sobald er den Rüstungsständer nicht mehr ausgewählt hat.
tag @a[tag=EtiSperrZ.4Zone,tag=!EtiSperrZ.4Auswahl] add EtiSperrZ.4Auswahl
tag @a[tag=!EtiSperrZ.4Zone,tag=EtiSperrZ.4Auswahl] remove EtiSperrZ.4Auswahl

# Wenn der Spieler den Rüstungsständer ausgewählt hat und einen Auslöser-Wert besitzt, der nicht null ist, so wird die Auslöser-Funktion geladen.
execute as @a[tag=EtiSperrZ.4Zone] unless entity @s[scores={PZSperrZ.4Ausl=0}] run function sperrzone:v4ausloeser

# Das Etikett wird entfernt.
tag @a[tag=EtiSperrZ.4Zone] remove EtiSperrZ.4Zone

# Jeder Zonen-Rüstungsständer lädt die Positions-Zonen-Funktion.
execute as @e[type=minecraft:armor_stand,tag=EtiSperrZ.4Zone] at @s run function sperrzone:v4position_zone

# Etiketten der Spieler werden entfernt.
tag @a[tag=!EtiSperrZ.4InZone,tag=EtiSperrZ.4Nachricht] remove EtiSperrZ.4Nachricht
tag @a[tag=EtiSperrZ.4InZone] remove EtiSperrZ.4InZone
