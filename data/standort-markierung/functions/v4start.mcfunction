# Das Punkte-Ziel wird erstellt und die Variablen gesetzt.
scoreboard objectives add PZStaMa.4Wert trigger ["Standort-Markierung.4: ",{"text":"Wert der Variablen","bold":true}]
scoreboard players set VarStaMa.4Variable PZStaMa.4Wert 5
scoreboard players set KonstStaMa.4MINUSEINS PZStaMa.4Wert -1

# Spieler in einem Umkreis von 15 Blöcken erhalten einen Rüstungsständer.
give @a[distance=..15] minecraft:armor_stand{EigStaMa.4Alle:true,display:{Name:'{"text":"Quadrat","color":"green","bold":true}',Lore:['"Platziere den Rüstungsständer"','"um eine Markierung zu setzen."','"Um im Chat-Menü"','"Werte zu ändern"','"wähle diesen Rüstungsständer aus."']},EntityTag:{Small:true,Invisible:true,NoGravity:true,CustomNameVisible:true,CustomName:'{"text":"Quadrat","color":"green","bold":true}',Tags:["EtiStaMa.4Alle","EtiStaMa.4Zone"]} }
