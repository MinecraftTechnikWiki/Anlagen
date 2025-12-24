# Der Stock wird aus dem Inventar aller Spieler entfernt.
clear @a minecraft:stick[minecraft:custom_data~{EigWetWS.1Alle:true}]

tag @a[tag=EtiWetWS.1Auswahl] remove EtiWetWS.1Auswahl
tag @a[tag=EtiWetWS.1Nachricht] remove EtiWetWS.1Nachricht

# Falls der Stock auf den Boden geworfen wurde, wird er entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigWetWS.1Alle:true}] run kill @s
