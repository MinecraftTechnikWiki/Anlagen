# Zwei Punkte-Ziele werden erstellt.
scoreboard objectives add PZBestLi.1Ausl trigger ["Bestenliste.1: ",{"text":"Auslöser für Nachrichten","bold":true}]
scoreboard objectives add PZBestLi.1Wert dummy ["Bestenliste.1: ",{"text":"Punktestände der Spieler","bold":true}]

# Eine Variable und eine Konstante werden gesetzt.
scoreboard players set VarBestLi.1Max PZBestLi.1Wert 5
scoreboard players set KonstBestLi.1HUNDERT PZBestLi.1Wert 100

# Alle Spieler im Umkreis von 15 Blöcken erhalten den Wert eins und ein Etikett.
scoreboard players add @a[distance=..15] PZBestLi.1Wert 1
tag @a[distance=..15] add EtiBestLi.1Mitspieler

# Spieler im Umkreis von 15 Blöcken erhalten einen Rüstungsständer der die Bestenliste ermöglicht.
give @a[distance=..15] minecraft:armor_stand{EigBestLi.1Alle:true,EigBestLi.1Tafel:true,Enchantments:[{id:-1}],display:{Name:'{"text":"Bestenliste","color":"red","bold":true}',Lore:['"Wähle den Rüstungsständer aus"','"um die Einstellungs-"','"Optionen anzeigen zu lassen."'] },EntityTag:{Small:true,Invisible:true,NoGravity:true,CustomNameVisible:true,CustomName:'{"text":"Bestenliste","color":"red","bold":true}',Tags:["EtiBestLi.1Alle","EtiBestLi.1Tafel","EtiBestLi.1TafelErstellen"] } }

# Spieler im Umkreis von 15 Blöcken erhalten einen Rüstungsständer mit dem man weitere Mitspieler erzeugen kann.
give @a[distance=..15] minecraft:armor_stand{EigBestLi.1Alle:true,Enchantments:[{id:-1}],display:{Name:'{"text":"Mitspieler","color":"gold","bold":true}',Lore:['"Platziere den Rüstungsständer"','"um die weitere"','"Mitspieler zu erzeugen."'] },EntityTag:{Small:true,NoGravity:true,CustomNameVisible:true,CustomName:'{"text":"Mitspieler","color":"gold","bold":true}',Tags:["EtiBestLi.1Alle","EtiBestLi.1Mitspieler","EtiBestLi.1Name"] } }

# Es wird ein Markierer erzeugt, an dessen Stelle ein Schild positioniert wird, mit welchen man die Namen übertragen kann.
summon minecraft:marker ~ ~1 ~ {Tags:["EtiBestLi.1Alle","EtiBestLi.1Schild"]}
execute at @e[type=minecraft:marker,tag=EtiBestLi.1Schild] run setblock ~ ~ ~ minecraft:oak_sign[rotation=12] replace
