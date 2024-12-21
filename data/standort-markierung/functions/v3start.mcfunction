# Das Punkte-Ziel wird erstellt und die Variable gesetzt.
scoreboard objectives add PZStaMa.3Wert trigger ["Standort-Markierung.3: ",{"text":"Wert der Variablen","bold":true}]
scoreboard players set VarStaMa.3Variable PZStaMa.3Wert 5

# Spieler in einem Umkreis von 15 Blöcken erhalten einen Rüstungsständer.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={CustomName:'{"text":"Kreis","color":"green","bold":true}',CustomNameVisible:true,Invisible:true,NoGravity:true,Small:true,Tags:["EtiStaMa.3Alle","EtiStaMa.3Zone"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um eine Markierung zu setzen."','"Um im Chat-Menü"','"Werte zu ändern"','"wähle diesen Rüstungsständer aus."'],minecraft:custom_name='{"text":"Kreis","color":"green","bold":true}',minecraft:custom_data={EigStaMa.3Alle:true}]
