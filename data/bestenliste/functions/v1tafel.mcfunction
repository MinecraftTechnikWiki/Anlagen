# Wenn der Tafel-Rüstungsständer platziert wurde, wird die Tafel-Erstellen-Funktion geladen und anschließend wird das Etikett entfernt.
execute store result score @s[tag=EtiBestLi.1TafelErstellen] PZBestLi.1Wert run scoreboard players operation VarBestLi.1Rangliste PZBestLi.1Wert = VarBestLi.1Max PZBestLi.1Wert
execute if entity @s[tag=EtiBestLi.1TafelErstellen] run function bestenliste:v1tafel_erstellen
tag @s[tag=EtiBestLi.1TafelErstellen] remove EtiBestLi.1TafelErstellen

# Bevor die Rangfolgen-Funktion geladen wird, werden die Variablen vorher festgelegt und die Tafel-Rang-Rüstungsständer werden geleert.
scoreboard players set VarBestLi.1Rangfolge PZBestLi.1Wert 0
execute store result score VarBestLi.1Mitspieler PZBestLi.1Wert if entity @e[tag=EtiBestLi.1Mitspieler]
execute positioned ~-0.5 ~ ~-0.5 as @e[dx=0,dy=-10,dz=0,type=minecraft:armor_stand,tag=EtiBestLi.1TafelRang] run data merge entity @s {CustomNameVisible:false,CustomName:'""'}
execute if score VarBestLi.1Mitspieler PZBestLi.1Wert matches 1.. run function bestenliste:v1rangfolge

# Zuletzt werden alle Etiketten die zuvor von der Rangfolgen-Funktion vergeben wurden, wieder entfernt.
tag @e[tag=EtiBestLi.1Erledigt] remove EtiBestLi.1Erledigt
