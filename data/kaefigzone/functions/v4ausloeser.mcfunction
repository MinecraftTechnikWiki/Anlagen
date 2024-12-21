# Wenn der Spieler auf eine der beiden Optionen im Chat geklickt hat, wird sein Wert um eins erhöht oder erniedrigt.
scoreboard players add @s[scores={PZKaefZ.4Ausl=1,PZKaefZ.4Groes=..63}] PZKaefZ.4Groes 1
scoreboard players remove @s[scores={PZKaefZ.4Ausl=-1,PZKaefZ.4Groes=6..}] PZKaefZ.4Groes 1

# Der Spieler hat die Möglichkeit die Zeit der Gefangeschaft zu erhöhen oder zu erniedrigen.
execute if entity @s[scores={PZKaefZ.4Ausl=2}] run scoreboard players add VarKaefZ.4Gefangen PZKaefZ.4Zeit 50
execute if entity @s[scores={PZKaefZ.4Ausl=-2}] if score VarKaefZ.4Gefangen PZKaefZ.4Zeit matches 150.. run scoreboard players remove VarKaefZ.4Gefangen PZKaefZ.4Zeit 50

# Der Spieler erhält im Chat die Möglichkeit, die Größe der Zone einzustellen, sowie die Zeit der Gefangenschaft.
tellraw @s ["Käfigzone.4:\n",{"text":"kubus = ","bold":true},{"text":"kubus + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für den Kubus + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZKaefZ.4Ausl set 1"} },"\n",{"text":"kubus = ","bold":true},{"text":"kubus - 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für den Kubus - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZKaefZ.4Ausl set -1"} },"\n",{"text":"kubus == ","bold":true},{"score":{"name":"@s","objective":"PZKaefZ.4Groes"},"color":"dark_purple","bold":true},"\n",{"text":"gefangen = ","bold":true},{"text":"gefangen + 50","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für den Gefangen + 50"} },"clickEvent":{"action":"run_command","value":"/trigger PZKaefZ.4Ausl set 2"} },"\n",{"text":"gefangen = ","bold":true},{"text":"gefangen - 50","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für den Gefangen - 50"} },"clickEvent":{"action":"run_command","value":"/trigger PZKaefZ.4Ausl set -2"} },"\n",{"text":"gefangen == ","bold":true},{"score":{"name":"VarKaefZ.4Gefangen","objective":"PZKaefZ.4Zeit"},"color":"dark_purple","bold":true}]

# Der Spieler erhält die Berechtigung den Auslöser zu betätigen und sein Wert wird wieder auf null gesetzt.
scoreboard players enable @s PZKaefZ.4Ausl
scoreboard players set @s PZKaefZ.4Ausl 0
