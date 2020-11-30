# Wenn der Spieler den Rüstungsständer ausgewählt hat und nicht den Wert null besitzt, wird die Auslöser-Funktion durch ihn aufgerufen.
execute as @a[distance=..50,nbt={SelectedItem:{id:"minecraft:armor_stand",tag:{EigStaMa.3Alle:true} } }] unless entity @s[scores={PZStaMa.3Wert=0}] run function standort-markierung:v3ausloeser

# Vom Rüstungsständer aus, wird die Zentrum-Funktion aufgerufen.
execute as @e[type=minecraft:armor_stand,tag=EtiStaMa.3Zentrum] at @s run function standort-markierung:v3zentrum
