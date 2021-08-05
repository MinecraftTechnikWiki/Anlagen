# Das Punkte-Ziel wird wieder entfernt.
scoreboard objectives remove PZBeScSt.1Ausl

# Das Etikett zur Auswahl des Stockes wird wieder entfernt, falls es vorhanden ist.
tag @a[tag=EtiBeScSt.1Auswahl] remove EtiBeScSt.1Auswahl

# Der Stock wird entfernt.
clear @a minecraft:stick{EigBeScSt.1Alle:true}

# Falls der Stock auf den Boden geworfen wurde, wird er entfernt. Die beiden Rüstungsständer werden ebenfalls entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigBeScSt.1Alle:true} } }] add EtiBeScSt.1Alle
kill @e[tag=EtiBeScSt.1Alle]
