# Das Punkte-Ziel wird erstellt und die Variable gesetzt.
scoreboard objectives add PZStaMa.3Wert trigger ["Standort-Markierung.3: ",{"text":"Wert der Variablen","bold":true}]
scoreboard players set VarStaMa.3Variable PZStaMa.3Wert 5

# Spieler in einem Umkreis von 15 Blöcken erhalten einen Rüstungsständer.
give @a[distance=..15] minecraft:armor_stand{EigStaMa.3Alle:true,display:{Name:'{"text":"Kugel","color":"green","bold":true}',Lore:['"Platziere den Rüstungsständer"','"um eine Markierung zu setzen."','"Um im Chat-Menü"','"Werte zu ändern"','"wähle diesen Rüstungsständer aus."']},EntityTag:{Small:true,Invisible:true,NoGravity:true,CustomNameVisible:true,CustomName:'{"text":"Kugel","color":"green","bold":true}',Tags:["EtiStaMa.3Alle","EtiStaMa.3Zentrum"]} }
