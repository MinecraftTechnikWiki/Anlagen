# Es wird eine Partikelwolke erzeugt die nur einen Tick lang existiert, sie wird dazu genutzt um aus ihrerer UUID eine Zufallszahl zu entnehmen. Dieser Wert liegt bei null oder eins.
summon minecraft:area_effect_cloud ~ ~ ~ {Duration:1,Tags:["EtiManSV.1Alle","EtiManSV.1Zufall"]}
execute store result score VarManSV.1Zufallszahl PZManSV.1Wert run data get entity @e[type=minecraft:area_effect_cloud,tag=EtiManSV.1Zufall,sort=nearest,limit=1] UUID[0]
scoreboard players operation VarManSV.1Zufallszahl PZManSV.1Wert %= KonstManSV.1ZWEI PZManSV.1Wert

# Falls der Zufallswert eins ist, wird ein zufälliger Spieler von der zweiten Mannschaft in die erste gesteckt.
execute if score VarManSV.1Zufallszahl PZManSV.1Wert matches 1 run team join TMManSV.1Team1 @r[team=TMManSV.1Team2]
