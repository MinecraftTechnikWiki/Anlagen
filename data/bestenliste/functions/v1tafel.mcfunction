# Wenn der Tafel-Rüstungsständer neu platziert wurde, wird die Erstellen-Funktion geladen und anschließend wird das Etikett entfernt, damit die Erstellen-Funktion nicht erneut aufgerufen wird.
execute store result score @s[tag=EtiBestLi.1Erstellen] PZBestLi.1Wert run scoreboard players operation VarBestLi.1Rang PZBestLi.1Wert = VarBestLi.1Max PZBestLi.1Wert
execute if entity @s[tag=EtiBestLi.1Erstellen] positioned ~ ~2 ~ run function bestenliste:v1erstellen
execute if entity @s[tag=EtiBestLi.1Erstellen] run return run tag @s remove EtiBestLi.1Erstellen

# Bevor die Rang-Funktion geladen wird, werden die Variablen vorher festgelegt und die Texte der Textdarsteller werden geleert.
scoreboard players set VarBestLi.1Rang PZBestLi.1Wert 0
execute store result score VarBestLi.1Mitspieler PZBestLi.1Wert if entity @e[tag=EtiBestLi.1Mitspieler]
execute positioned ~-0.5 ~ ~-0.5 as @e[dx=0,dy=-10,dz=0,type=minecraft:text_display,tag=EtiBestLi.1Rang] run data merge entity @s {text:'""'}
execute if score VarBestLi.1Mitspieler PZBestLi.1Wert matches 1.. positioned ~ ~0.8 ~ run function bestenliste:v1rang

# Zuletzt werden alle Etiketten die zuvor von der Rang-Funktion vergeben wurden, wieder entfernt.
tag @e[tag=EtiBestLi.1Erledigt] remove EtiBestLi.1Erledigt
