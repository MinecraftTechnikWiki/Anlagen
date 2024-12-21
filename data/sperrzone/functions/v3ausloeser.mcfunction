# Wenn der Spieler auf eine der beiden Optionen im Chat geklickt hat, wird sein Wert um eins erhöht oder erniedrigt.
scoreboard players add @s[scores={PZSperrZ.3Ausl=1,PZSperrZ.3Groes=..63}] PZSperrZ.3Groes 1
scoreboard players remove @s[scores={PZSperrZ.3Ausl=-1,PZSperrZ.3Groes=6..}] PZSperrZ.3Groes 1

# Der Spieler erhält im Chat zwei Werte zur Auswahl und kann auf diese klicken um sie einzustellen.
tellraw @s ["Sperrzone.3:\n",{"text":"radius = ","bold":true},{"text":"radius + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für den Radius + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZSperrZ.3Ausl set 1"} },"\n",{"text":"radius = ","bold":true},{"text":"radius - 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für den Radius - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZSperrZ.3Ausl set -1"} },"\n",{"text":"radius == ","bold":true},{"score":{"name":"@s","objective":"PZSperrZ.3Groes"},"color":"dark_purple","bold":true}]

# Der Spieler erhält die Berechtigung den Auslöser zu betätigen und sein Wert wird wieder auf null gesetzt.
scoreboard players enable @s PZSperrZ.3Ausl
scoreboard players set @s PZSperrZ.3Ausl 0
