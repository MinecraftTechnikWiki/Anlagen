# Wenn der Spieler den Rüstungsständer ausgewählt hat und nicht den Wert null besitzt, wird die Auslöser-Funktion durch ihn aufgerufen.
execute as @a[distance=..50,nbt={SelectedItem:{tag:{EigStaMa.4Alle:true} } }] unless entity @s[scores={PZStaMa.4Wert=0}] run function standort-markierung:v4ausloeser

# Wenn der Rüstungsständer noch keinen Wert besitzt, erhält er den, der zuletzt vom Spieler eingestellt wurde.
execute as @e[type=minecraft:armor_stand,tag=EtiStaMa.4Zentrum] unless score @s PZStaMa.4Wert matches 0.. run scoreboard players operation @s PZStaMa.4Wert = VarStaMa.4Variable PZStaMa.4Wert

# Vom Rüstungsständer aus, wird die Zentrum-Funktion aufgerufen.
execute as @e[type=minecraft:armor_stand,tag=EtiStaMa.4Zentrum] at @s run function standort-markierung:v4zone
