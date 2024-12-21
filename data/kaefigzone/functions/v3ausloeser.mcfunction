# Wenn der Spieler auf eine der beiden Optionen im Chat geklickt hat, wird sein Wert um eins erhöht oder erniedrigt.
scoreboard players add @s[scores={PZKaefZ.3Ausl=1,PZKaefZ.3Groes=..63}] PZKaefZ.3Groes 1
scoreboard players remove @s[scores={PZKaefZ.3Ausl=-1,PZKaefZ.3Groes=6..}] PZKaefZ.3Groes 1

# Wenn der Spieler auf die Gefangenen-Zeit geklickt hat, wird die Zeit der Gefangenschaft entsprechend hoch oder runter gesetzt.
execute if entity @s[scores={PZKaefZ.3Ausl=2}] run scoreboard players add VarKaefZ.3Gefangen PZKaefZ.3Zeit 50
execute if entity @s[scores={PZKaefZ.3Ausl=-2}] if score VarKaefZ.3Gefangen PZKaefZ.3Zeit matches 150.. run scoreboard players remove VarKaefZ.3Gefangen PZKaefZ.3Zeit 50

# Der Spieler erhält im Chat die Möglichkeit, den Radius der Zone einzustellen, sowie die Zeit der Gefangenschaft.
tellraw @s ["Käfigzone.3:\n",{"text":"radius = ","bold":true},{"text":"radius + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für den Radius + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZKaefZ.3Ausl set 1"} },"\n",{"text":"radius = ","bold":true},{"text":"radius - 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für den Radius - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZKaefZ.3Ausl set -1"} },"\n",{"text":"radius == ","bold":true},{"score":{"name":"@s","objective":"PZKaefZ.3Groes"},"color":"dark_purple","bold":true},"\n",{"text":"gefangen = ","bold":true},{"text":"gefangen + 50","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für den Gefangen + 50"} },"clickEvent":{"action":"run_command","value":"/trigger PZKaefZ.3Ausl set 2"} },"\n",{"text":"gefangen = ","bold":true},{"text":"gefangen - 50","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für den Gefangen - 50"} },"clickEvent":{"action":"run_command","value":"/trigger PZKaefZ.3Ausl set -2"} },"\n",{"text":"gefangen == ","bold":true},{"score":{"name":"VarKaefZ.3Gefangen","objective":"PZKaefZ.3Zeit"},"color":"dark_purple","bold":true}]

# Der Spieler erhält die Berechtigung den Auslöser wieder zu betätigen und sein Wert wird wieder auf null gesetzt.
scoreboard players enable @s PZKaefZ.3Ausl
scoreboard players set @s PZKaefZ.3Ausl 0
