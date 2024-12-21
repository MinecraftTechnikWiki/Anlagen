# Ein Punkte-Ziel wird erstellt, dass für das Hochzählen der Ticks verwendet wird.
scoreboard objectives add PZKonG.2Wert dummy ["Konstruktionsgerüst.2: ",{"text":"Wert der Variablen","bold":true}]

# Spieler im Umkreis von 15 Blöcken erhalten drei Rüstungsständer. Mit diesen lassen sich Konstruktionsgerüste platzieren und entfernen.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={Invisible:true,NoGravity:true,Small:true,Tags:["EtiKonG.2Alle","EtiKonG.2Geruest"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um das Konstruktionsgerüst"','"zu erstellen."'],minecraft:custom_name='{"text":"Konstruktionsgerüst","color":"green","bold":true}',minecraft:custom_data={EigKonG.2Alle:true,EigKonG.2Geruest:true}] 16

give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={Invisible:true,NoGravity:true,Small:true,Tags:["EtiKonG.2Alle","EtiKonG.2Geruest","EtiKonG.2Spiegel"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um das Konstruktionsgerüst"','"zu erstellen."'],minecraft:custom_name='{"text":"Konstruktionsgerüst (Spiegel)","color":"green","bold":true}',minecraft:custom_data={EigKonG.2Alle:true,EigKonG.2Geruest:true}] 16

give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={Invisible:true,NoGravity:true,Small:true,Tags:["EtiKonG.2Alle","EtiKonG.2Entfernen"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"an einem Konstruktionsgerüstes"','"um es zu entfernen."'],minecraft:custom_name='{"text":"Konstruktionsgerüst entfernen","color":"red","bold":true}',minecraft:custom_data={EigKonG.2Alle:true}] 16
