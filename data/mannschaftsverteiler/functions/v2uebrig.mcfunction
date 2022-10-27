# Es wird eine Partikelwolke erzeugt, die nur für einen Tick existiert.
summon minecraft:area_effect_cloud ~ ~ ~ {Duration:1,Tags:["EtiManSV.2Alle","EtiManSV.2Reihenfolge","EtiManSV.2Wert"]}

# In die Partikelwolke wird der Schleifen-Wert gespeichert, der einem der Mannschaften entspricht.
execute as @e[type=minecraft:area_effect_cloud,tag=EtiManSV.2Wert,sort=nearest,limit=1] store result score @s PZManSV.2Wert run scoreboard players get VarManSV.2Schleife PZManSV.2Wert
tag @e[type=minecraft:area_effect_cloud,tag=EtiManSV.2Wert,sort=nearest,limit=1] remove EtiManSV.2Wert

# Die Übrig-Funktion ruft sich solange erneut auf, bis der Variablen-Wert null erreicht.
scoreboard players remove VarManSV.2Schleife PZManSV.2Wert 1
execute if score VarManSV.2Schleife PZManSV.2Wert matches 1.. run function mannschaftsverteiler:v2uebrig
