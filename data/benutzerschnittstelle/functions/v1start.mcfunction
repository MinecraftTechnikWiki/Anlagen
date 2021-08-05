# Ein Punkte-Ziel wird erstellt.
scoreboard objectives add PZBeScSt.1Ausl trigger ["Benutzerschnittstelle.1: ",{"text":"Auslöser für Nachrichten","bold":true}]

# Die Variable wird mit dem Wert null ausgestattet.
scoreboard players set VarBeScSt.1Variable PZBeScSt.1Ausl 0

# Spieler im Umkreis von 15 Blöcken erhalten einen Stock mit Verzauberungsschimmer.
give @a[distance=..15] minecraft:stick{EigBeScSt.1Alle:true,EigBeScSt.1Stock:true,Enchantments:[{id:-1}],display:{Name:'{"text":"Benutzerschnittstelle","color":"dark_purple","bold":true}',Lore:['"Wähle den Stock aus"','"um die Einstellungs-"','"Optionen anzeigen zu lassen."'] } }

# Ein Rüstungsständer mit einem zweiten huckepack, wird erzeugt.
summon minecraft:armor_stand ~ ~1 ~ {Small:true,NoGravity:true,CustomNameVisible:true,CustomName:'{"text":"Westen","color":"gold","bold":true}',Tags:["EtiBeScSt.1Alle","EtiBeScSt.1Richtung"],Rotation:[90.0f,0.0f],Passengers:[{id:"minecraft:armor_stand",Small:true,NoGravity:true,CustomNameVisible:true,CustomName:'{"text":"wahr","color":"green","bold":true}',Tags:["EtiBeScSt.1Alle","EtiBeScSt.1Logik"],Rotation:[90.0f,0.0f]}]}
