# Spieler die den Rüstungsständer in der Schnellleiste ausgewählt haben, erhalten ein Etikett.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigStaMa.3Alle:true}] run tag @s add EtiStaMa.3Ausgewaehlt

# Damit Spieler beim Auswählen des Rüstungsständers die Auslöser-Nachricht erhalten, wird ihnen ein Wert ohne weitere Funktion gegeben. 
scoreboard players set @a[tag=EtiStaMa.3Ausgewaehlt,tag=!EtiStaMa.3Auswahl] PZStaMa.3Wert -99

# Wenn der Spieler den Rüstungsständer ausgewählt hat und nicht den Wert null besitzt, wird die Auslöser-Funktion durch ihn aufgerufen.
execute as @a[tag=EtiStaMa.3Ausgewaehlt] unless entity @s[scores={PZStaMa.3Wert=0}] run function standort-markierung:v3ausloeser

# Je nach Auswahl wird dem Spieler das Etikett gegeben oder genommen.
tag @a[tag=EtiStaMa.3Ausgewaehlt,tag=!EtiStaMa.3Auswahl] add EtiStaMa.3Auswahl
tag @a[tag=!EtiStaMa.3Ausgewaehlt,tag=EtiStaMa.3Auswahl] remove EtiStaMa.3Auswahl

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiStaMa.3Ausgewaehlt] remove EtiStaMa.3Ausgewaehlt

# Vom Rüstungsständer aus, wird die Zonen-Funktion aufgerufen.
execute as @e[type=minecraft:armor_stand,tag=EtiStaMa.3Zone] at @s run function standort-markierung:v3zone
