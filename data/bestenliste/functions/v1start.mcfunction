# Zwei Punkte-Ziele werden erstellt.
scoreboard objectives add PZBestLi.1Ausl trigger ["Bestenliste.1: ",{"text":"Auslöser für Nachrichten","bold":true}]
scoreboard objectives add PZBestLi.1Wert dummy ["Bestenliste.1: ",{"text":"Punktestände der Spieler","bold":true}]

# Die Variable für die maximlae Anzahl an Plätzen in der Bestenliste, wird gesetzt.
scoreboard players set VarBestLi.1Max PZBestLi.1Wert 5

# Alle Spieler im Umkreis von 15 Blöcken erhalten den Wert eins und ein Etikett.
scoreboard players add @a[distance=..15] PZBestLi.1Wert 1
tag @a[distance=..15] add EtiBestLi.1Mitspieler

# Spieler im Umkreis von 15 Blöcken erhalten einen Rüstungsständer der die Bestenliste ermöglicht.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={CustomName:'{"text":"Bestenliste","color":"red","bold":true}',CustomNameVisible:true,Invisible:true,NoGravity:true,Small:true,Tags:["EtiBestLi.1Alle","EtiBestLi.1Tafel","EtiBestLi.1Erstellen"],id:"minecraft:armor_stand"},minecraft:lore=['"Wähle den Rüstungsständer aus"','"um die Einstellungs-"','"Optionen anzeigen zu lassen."'],minecraft:custom_name='{"text":"Bestenliste","color":"red","bold":true}',minecraft:custom_data={EigBestLi.1Alle:true,EigBestLi.1Tafel:true},minecraft:enchantment_glint_override=true]

# Spieler im Umkreis von 15 Blöcken erhalten einen Rüstungsständer mit dem man Mitspieler-Rüstungsständer erzeugen kann.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={CustomName:'{"text":"Mitspieler","color":"gold","bold":true}',CustomNameVisible:true,NoGravity:true,Small:true,Tags:["EtiBestLi.1Alle","EtiBestLi.1Mitspieler","EtiBestLi.1Name"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um die weitere"','"Mitspieler zu erzeugen."'],minecraft:custom_name='{"text":"Mitspieler","color":"gold","bold":true}',minecraft:custom_data={EigBestLi.1Alle:true},minecraft:enchantment_glint_override=true]

# Ein Textdarsteller wird erzeugt um mit dessen Hilfe die Namen der Mitspieler-Rüstungsständer zu generieren.
summon minecraft:text_display ~ ~1 ~ {billboard:"center",text:'""',Tags:["EtiBestLi.1Alle","EtiBestLi.1Text"]}
