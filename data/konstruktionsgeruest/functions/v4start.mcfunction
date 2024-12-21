# Zwei Punkte-Ziele werden erstellt.
scoreboard objectives add PZKonG.4Ausl trigger ["Konstruktionsgerüst.4: ",{"text":"Auslöser für Nachrichten","bold":true}]
scoreboard objectives add PZKonG.4Wert dummy ["Konstruktionsgerüst.4: ",{"text":"Wert der Variablen","bold":true}]

# Die Konstante für den Wert zwei wird gesetzt.
scoreboard players set KonstKonG.4ZWEI PZKonG.4Wert 2

# Die Ticks-Variable wird gesetzt.
scoreboard players set VarKonG.4Ticks PZKonG.4Wert 20

# Spieler im Umkreis von 15 Blöcken erhalten zwei Rüstungsständer.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={Invisible:true,NoGravity:true,Small:true,Tags:["EtiKonG.4Alle","EtiKonG.4Geruest","EtiKonG.4Erstellen"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um das Konstruktionsgerüst"','"zu erstellen."'],minecraft:custom_name='{"text":"Konstruktionsgerüst","color":"green","bold":true}',minecraft:custom_data={EigKonG.4Alle:true,EigKonG.4Geruest:true}] 16

give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={Invisible:true,NoGravity:true,Small:true,Tags:["EtiKonG.4Alle","EtiKonG.4Entfernen"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"an einem Konstruktionsgerüstes"','"um es zu entfernen."'],minecraft:custom_name='{"text":"Konstruktionsgerüst entfernen","color":"red","bold":true}',minecraft:custom_data={EigKonG.4Alle:true}] 16
