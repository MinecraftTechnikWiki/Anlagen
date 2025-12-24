# Die Anzahl der belegten Slots, in der schwebende Güterlore, wird ausgelesen und nur wenn sie nicht übereinstimmt, wird die Funktion geladen.
execute as @n[type=minecraft:chest_minecart,tag=EtiBeOFl.1GUI] store result score @s PZBeOFl.1Wert run data get entity @s Items
execute as @n[type=minecraft:chest_minecart,tag=EtiBeOFl.1GUI] unless entity @s[scores={PZBeOFl.1Wert=11}] at @s run function benutzeroberflaeche:v1menu
