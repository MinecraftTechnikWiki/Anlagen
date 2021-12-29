# Wenn die Option für die Ticks angeklickt wurde, wird eine Variable entsprechend hoch oder runter gesetzt.
execute if entity @s[scores={PZKonG.3Ausl=3}] run scoreboard players add VarKonG.3Ticks PZKonG.3Wert 1
execute if entity @s[scores={PZKonG.3Ausl=-3}] if score VarKonG.3Ticks PZKonG.3Wert matches 3.. run scoreboard players remove VarKonG.3Ticks PZKonG.3Wert 1

# Die Größe des Gerüst wird in Achter-Schritten angepasst.
scoreboard players add @s[scores={PZKonG.3Ausl=4,PZKonG.3Wert=..40}] PZKonG.3Wert 8
scoreboard players remove @s[scores={PZKonG.3Ausl=-4,PZKonG.3Wert=24..}] PZKonG.3Wert 8

# Für die Spiegelung wird eine Variable entsprechend geändert.
execute if entity @s[scores={PZKonG.3Ausl=1..2}] run scoreboard players operation VarKonG.3Spiegelung PZKonG.3Wert = @s PZKonG.3Ausl

# Der Spieler erhält durch die Chat-Nachricht die Möglichkeit, die Ticks, die Größe und die Spiegelung festzulegen.
tellraw @s ["Konstruktionsgerüst.3:\n",{"text":"ticks = ","bold":true},{"text":"ticks + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Ticks + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZKonG.3Ausl set 3"} },"\n",{"text":"ticks = ","bold":true},{"text":"ticks - 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Ticks - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZKonG.3Ausl set -3"} },"\n",{"text":"ticks == ","bold":true},{"score":{"name":"VarKonG.3Ticks","objective":"PZKonG.3Wert"},"color":"dark_purple","bold":true},"\n",{"text":"groesse = ","bold":true},{"text":"groesse + 8","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Größe + 8"} },"clickEvent":{"action":"run_command","value":"/trigger PZKonG.3Ausl set 4"} },"\n",{"text":"groesse = ","bold":true},{"text":"groesse - 8","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Größe - 8"} },"clickEvent":{"action":"run_command","value":"/trigger PZKonG.3Ausl set -4"} },"\n",{"text":"groesse == ","bold":true},{"score":{"name":"@s","objective":"PZKonG.3Wert"},"color":"dark_purple","bold":true},"\n",{"text":"spiegelung = ","bold":true},{"text":"normal","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Spiegelung vorne hinten"} },"clickEvent":{"action":"run_command","value":"/trigger PZKonG.3Ausl set 1"} },"\n",{"text":"spiegelung = ","bold":true},{"text":"vertauscht","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Spiegelung vertauscht"} },"clickEvent":{"action":"run_command","value":"/trigger PZKonG.3Ausl set 2"} } ]

# Je nach Spiegelung die eingestellt wurde, wird der entsprechende Zustand im Chat angezeigt.
execute if score VarKonG.3Spiegelung PZKonG.3Wert matches 1 run tellraw @s ["",{"text":"spiegelung == ","bold":true},{"text":"normal","color":"blue","bold":true}]
execute if score VarKonG.3Spiegelung PZKonG.3Wert matches 2 run tellraw @s ["",{"text":"spiegelung == ","bold":true},{"text":"vertauscht","color":"yellow","bold":true}]

# Der Spieler erhält erneut die Berechtigung und sein Wert wird zurückgesetzt.
scoreboard players enable @s PZKonG.3Ausl
scoreboard players set @s PZKonG.3Ausl 0
