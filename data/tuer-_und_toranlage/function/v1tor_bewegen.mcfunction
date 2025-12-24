# Das erste Tor wird um einen Block zur Seite verschoben.
execute if entity @s[tag=EtiTuTor.1Aequator,tag=!EtiTuTor.1Tor2] run clone ~ ~ ~ ~ ~6 ~2 ~ ~ ~1 replace move
execute if entity @s[tag=EtiTuTor.1Pole,tag=!EtiTuTor.1Tor2] run clone ~ ~ ~ ~2 ~6 ~ ~1 ~ ~ replace move

# Das zweite Tor wird um einen Block zur Seite verschoben.
execute if entity @s[tag=EtiTuTor.1Aequator,tag=EtiTuTor.1Tor2] run clone ~ ~ ~ ~ ~6 ~-2 ~ ~ ~-3 replace move
execute if entity @s[tag=EtiTuTor.1Pole,tag=EtiTuTor.1Tor2] run clone ~ ~ ~ ~-2 ~6 ~ ~-3 ~ ~ replace move

# Die Tor-Öffnungsstufe wird um eins erhöht und die Tor-Bewegen-Funktion wird erneut aufgerufen, wenn die Tor-Stufe kleiner ist, als das Tor geöffnet sein soll.
scoreboard players add VarTuTor.1Stufe PZTuTor.1Tor 1
execute if score VarTuTor.1Stufe PZTuTor.1Tor < @s PZTuTor.1Tor run function tuer-_und_toranlage:v1tor_bewegen
