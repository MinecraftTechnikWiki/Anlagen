# Je nach Himmelsrichtung wird das Tor entsprechend um einen Block nach oben bewegt.
execute if entity @s[tag=EtiTuTor.2Aequator] run clone ~ ~ ~-3 ~ ~8 ~3 ~ ~1 ~-3 replace move
execute if entity @s[tag=EtiTuTor.2Pole] run clone ~-3 ~ ~ ~3 ~8 ~ ~-3 ~1 ~ replace move

# Die Tor-Öffnungsstufe wird um eins erhöht und die Tor-Bewegen-Funktion wird erneut aufgerufen, wenn die Tor-Stufe kleiner ist, als das Tor geöffnet sein soll.
scoreboard players add VarTuTor.2Stufe PZTuTor.2Tor 1
execute if score VarTuTor.2Stufe PZTuTor.2Tor < @s PZTuTor.2Tor run function tuer-_und_toranlage:v2tor_bewegen
