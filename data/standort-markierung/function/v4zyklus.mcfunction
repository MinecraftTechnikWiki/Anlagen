# Alle Spieler die den Rüstungsständer in der Schnellleiste ausgewählt haben, erhalten ein Etikett.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigStaMa.4Alle:true}] run tag @s add EtiStaMa.4Ausgewaehlt

# Damit die Spieler eine Nachricht im Chat erhalten bekommen sie einen funktionslosen Wert zugewiesen.
scoreboard players set @a[tag=EtiStaMa.4Ausgewaehlt,tag=!EtiStaMa.4Auswahl] PZStaMa.4Wert -99

# Wenn der Spieler den Rüstungsständer ausgewählt hat und nicht den Wert null besitzt, wird die Auslöser-Funktion durch ihn aufgerufen.
execute as @a[tag=EtiStaMa.4Ausgewaehlt] unless entity @s[scores={PZStaMa.4Wert=0}] run function standort-markierung:v4ausloeser

# Je nach dem ob man den Rüstungsständer ausgewählt hat oder nicht wird das Etikett gegeben oder entfernt.
tag @a[tag=EtiStaMa.4Ausgewaehlt,tag=!EtiStaMa.4Auswahl] add EtiStaMa.4Auswahl
tag @a[tag=!EtiStaMa.4Ausgewaehlt,tag=EtiStaMa.4Auswahl] remove EtiStaMa.4Auswahl

# Das Etikett wird wieder entfernt, damit es nur vorhanden ist, wenn der Rüstungsständer ausgewählt wurde.
tag @a[tag=EtiStaMa.4Ausgewaehlt] remove EtiStaMa.4Ausgewaehlt

# Wenn der Rüstungsständer noch keinen Wert besitzt, erhält er den, der zuletzt vom Spieler eingestellt wurde.
execute as @e[type=minecraft:armor_stand,tag=EtiStaMa.4Zone] unless score @s PZStaMa.4Wert matches 0.. run scoreboard players operation @s PZStaMa.4Wert = VarStaMa.4Variable PZStaMa.4Wert

# Vom Rüstungsständer aus, wird die Zonen-Funktion aufgerufen.
execute as @e[type=minecraft:armor_stand,tag=EtiStaMa.4Zone] at @s run function standort-markierung:v4zone
