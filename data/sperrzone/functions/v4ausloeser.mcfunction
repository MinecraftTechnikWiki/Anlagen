# Wenn der Spieler auf eine der beiden Optionen im Chat geklickt hat, wird sein Wert um eins erhöht oder erniedrigt.
scoreboard players add @s[scores={PZSperrZ.4Ausl=1,PZSperrZ.4Groes=..63}] PZSperrZ.4Groes 1
scoreboard players remove @s[scores={PZSperrZ.4Ausl=-1,PZSperrZ.4Groes=6..}] PZSperrZ.4Groes 1

# Der Spieler erhält im Chat zwei Werte zur Auswahl und kann auf diese klicken um sie einzustellen.
tellraw @s ["Sperrzone.4:\n",{"text":"kubus = ","bold":true},{"text":"kubus + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für den Kubus + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZSperrZ.4Ausl set 1"} },"\n",{"text":"kubus = ","bold":true},{"text":"kubus - 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für den Kubus - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZSperrZ.4Ausl set -1"} },"\n",{"text":"kubus == ","bold":true},{"score":{"name":"@s","objective":"PZSperrZ.4Groes"},"color":"dark_purple","bold":true}]

# Der Spieler erhält die Berechtigung den Auslöser zu betätigen und sein Wert wird wieder auf null gesetzt.
scoreboard players enable @s PZSperrZ.4Ausl
scoreboard players set @s PZSperrZ.4Ausl 0
