# Der Stock wird aus dem Inventar aller Spieler entfernt.
clear @a minecraft:stick{EigWetWS.1Alle:true}

tag @a[tag=EtiWetWS.1Auswahl] remove EtiWetWS.1Auswahl
tag @a[tag=EtiWetWS.1Nachricht] remove EtiWetWS.1Nachricht

# Falls der Stock auf den Boden geworfen wurde, wird er entfernt.
kill @e[type=minecraft:item,nbt={Item:{tag:{EigWetWS.1Alle:true} } }]
