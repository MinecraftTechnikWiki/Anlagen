# Das Punkte-Ziel wird gelöscht
scoreboard objectives remove PZTagZWS.3Wert

# Der Rüstungsständer und die Uhr werden aus dem Inventar der Spieler entfernt
clear @a *[minecraft:custom_data~{EigTagZWS.3Alle:true}]

# Der Tageslichtsensor wird durch Luft ersetzt
execute at @e[type=minecraft:armor_stand,tag=EtiTagZWS.3TagNachtAnlage] run setblock ~ ~ ~ minecraft:air replace

# Alle Gegenstände die auf den Boden geworfen wurden und eine bestimmte Eigenschaft besitzen werden mit einem Etikett ausgestattet. Alle mit diesem Etikett werden gelöscht
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigTagZWS.3Alle:true}] run kill @s
kill @e[tag=EtiTagZWS.3Alle]

# Die Spielregel für den Tag-Nacht-Rhythmus wird wieder auf zirkulierend gestellt
gamerule doDaylightCycle true
