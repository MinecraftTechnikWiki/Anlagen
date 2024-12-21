# Die Tick-Variable wird wieder zurück gesetzt.
scoreboard players set #VarKonG.4Tick PZKonG.4Wert 0

# Falls das Gerüst noch keine Werte besitzt, werden diese vom Spieler übertragen.
scoreboard players operation @s[tag=!EtiKonG.4Wert] PZKonG.4Wert = @p[distance=..5,scores={PZKonG.4Wert=16..}] PZKonG.4Wert
execute if entity @s[tag=!EtiKonG.4Wert] if entity @p[distance=..5,tag=EtiKonG.4Mittelpunkt,scores={PZKonG.4Wert=16..}] run tag @s add EtiKonG.4Mittelpunkt

# Das Gerüst erhält ein Etikett zur Markierung.
tag @s[tag=!EtiKonG.4Wert] add EtiKonG.4Wert

# Die Hälften-Variable wird angelegt.
scoreboard players operation VarKonG.4Haelfte PZKonG.4Wert = @s PZKonG.4Wert
scoreboard players operation VarKonG.4Haelfte PZKonG.4Wert /= KonstKonG.4ZWEI PZKonG.4Wert

# Die Breiten-Variable wird auf null gesetzt und anschließend in der Breiten-Funktion verwendet.
scoreboard players set VarKonG.4Breite PZKonG.4Wert 0
function konstruktionsgeruest:v4geruest_breite

# In der Mitte des Gerüstes befindet sich nach dem Aufbau eine Partikelwolke von der aus die Gerüst-Mitten-Funktion aufgerufen wird.
execute at @e[type=minecraft:area_effect_cloud,tag=EtiKonG.4Mitte,sort=nearest,limit=1] run function konstruktionsgeruest:v4geruest_mitte
