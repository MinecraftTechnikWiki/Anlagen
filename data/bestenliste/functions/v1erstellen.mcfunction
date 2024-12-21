# Ein Textdarsteller wird erzeugt, um später einen der Mitspieler aufzulisten.
summon minecraft:text_display ~ ~ ~ {billboard:"center",Tags:["EtiBestLi.1Alle","EtiBestLi.1Rang"]}

# Der Textdarsteller erhält die Nummer, die später auch den Rang des Spielers abbildet.
scoreboard players operation @e[type=minecraft:text_display,tag=EtiBestLi.1Rang,sort=nearest,limit=1] PZBestLi.1Wert = VarBestLi.1Rang PZBestLi.1Wert

# Die Erstellen-Funktion wird so oft erneut um ca. einen halben Meter höher aufgerufen, wie viel die Tafel an Spieler auflisten soll. Der Tafel-Rüstungsständer wird ganz zuletzt einen halben Meter über den höchst positionierten Textdarsteller teleportiert.
scoreboard players remove VarBestLi.1Rang PZBestLi.1Wert 1
execute if score VarBestLi.1Rang PZBestLi.1Wert matches 0 run teleport @s ~ ~-0.8 ~
execute if score VarBestLi.1Rang PZBestLi.1Wert matches 1.. positioned ~ ~0.4 ~ run function bestenliste:v1erstellen
