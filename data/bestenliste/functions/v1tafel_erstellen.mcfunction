# Ein unsichtbarer und schwebender Rüstungsständer wird erzeugt, um später einen der Mitspieler aufzulisten.
summon minecraft:armor_stand ~ ~ ~ {Small:true,Invisible:true,NoGravity:true,CustomNameVisible:false,CustomName:'""',Tags:["EtiBestLi.1Alle","EtiBestLi.1TafelRang"]}

# Der Rüstungsständer erhält die Nummer, die später auch den Rang des Spielers abbildet.
scoreboard players operation @e[type=minecraft:armor_stand,tag=EtiBestLi.1TafelRang,sort=nearest,limit=1] PZBestLi.1Wert = VarBestLi.1Rangliste PZBestLi.1Wert

# Die Tafel-Erstellen-Funktion wird so oft erneut um ca. einen halben Meter höher aufgerufen, wie die Tafel an Spieler auflisten soll. Der Tafel-Rüstungsständer wird ganz zuletzt einen halben Meter über diese teleportiert.
scoreboard players remove VarBestLi.1Rangliste PZBestLi.1Wert 1
execute if score VarBestLi.1Rangliste PZBestLi.1Wert matches 0 run teleport @s ~ ~0.5 ~
execute if score VarBestLi.1Rangliste PZBestLi.1Wert matches 1.. positioned ~ ~0.4 ~ run function bestenliste:v1tafel_erstellen
