# Die Tick-Variable wird wieder auf null zurückgesetzt.
scoreboard players set #VarKonG.3Tick PZKonG.3Wert 0

# Wenn das Gerüst noch nicht die Werte besitzt, werden diese übertragen.
scoreboard players operation @s[tag=!EtiKonG.3Wert] PZKonG.3Wert = @p[distance=..5,scores={PZKonG.3Wert=16..}] PZKonG.3Wert
scoreboard players operation @s[tag=!EtiKonG.3Wert] PZKonG.3Ausl = VarKonG.3Spiegelung PZKonG.3Wert

# Anschließend erhält es ein Etikett.
tag @s[tag=!EtiKonG.3Wert] add EtiKonG.3Wert

# Die Hälften-Variable wird angelegt.
scoreboard players operation VarKonG.3Haelfte PZKonG.3Wert = @s PZKonG.3Wert
scoreboard players operation VarKonG.3Haelfte PZKonG.3Wert /= KonstKonG.3ZWEI PZKonG.3Wert

# Die Breiten-Variable wird auf null gesetzt und anschließend in der Breiten-Funktion verwendet.
scoreboard players set VarKonG.3Breite PZKonG.3Wert 0
function konstruktionsgeruest:v3geruest_breite

# In der Mitte des Gerüstes befindet sich nach dem Aufbau eine Partikelwolke von der aus die Gerüst-Mitten-Funktion aufgerufen wird.
execute at @e[type=minecraft:area_effect_cloud,tag=EtiKonG.3Mitte,sort=nearest,limit=1] run function konstruktionsgeruest:v3geruest_mitte
