# Zwei Punkte-Ziele werden erstellt.
scoreboard objectives add PZKonG.3Ausl trigger ["Konstruktionsgerüst.3: ",{"text":"Auslöser für Nachrichten","bold":true}]
scoreboard objectives add PZKonG.3Wert dummy ["Konstruktionsgerüst.3: ",{"text":"Wert der Variablen","bold":true}]

# Eine Konstante mit dem Wert zwei wird erstellt.
scoreboard players set KonstKonG.3ZWEI PZKonG.3Wert 2

# Zwei Variablen für die Ticks und der Spiegelung werden erstellt.
scoreboard players set VarKonG.3Ticks PZKonG.3Wert 20
scoreboard players set VarKonG.3Spiegelung PZKonG.3Wert 1

# Spieler im Umkreis von 15 Blöcken erhalten drei Rüstungsständer. Mit diesen kann man ein Gerüst und ein gespiegeltes Gerüst setzen. Während man diese mit dem dritten Rüstungsständer wieder entfernen kann.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={Invisible:true,NoGravity:true,Small:true,Tags:["EtiKonG.3Alle","EtiKonG.3Geruest","EtiKonG.3Erstellen"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um das Konstruktionsgerüst"','"zu erstellen."'],minecraft:custom_name='{"text":"Konstruktionsgerüst","color":"green","bold":true}',minecraft:custom_data={EigKonG.3Alle:true,EigKonG.3Geruest:true}] 16

give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={Invisible:true,NoGravity:true,Small:true,Tags:["EtiKonG.3Alle","EtiKonG.3Geruest","EtiKonG.3Erstellen","EtiKonG.3Spiegel"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um das Konstruktionsgerüst"','"zu erstellen."'],minecraft:custom_name='{"text":"Konstruktionsgerüst (Spiegel)","color":"green","bold":true}',minecraft:custom_data={EigKonG.3Alle:true,EigKonG.3Geruest:true}] 16

give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={Invisible:true,NoGravity:true,Small:true,Tags:["EtiKonG.3Alle","EtiKonG.3Entfernen"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"an einem Konstruktionsgerüstes"','"um es zu entfernen."'],minecraft:custom_name='{"text":"Konstruktionsgerüst entfernen","color":"red","bold":true}',minecraft:custom_data={EigKonG.3Alle:true}] 16
