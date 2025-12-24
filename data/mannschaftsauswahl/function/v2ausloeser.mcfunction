# Wenn der Spieler auf die Variablen-Option geklickt hat, wird die Variable entweder um eins erhöht oder verringert.
execute if entity @s[scores={PZManSA.2Ausl=1}] if score VarManSA.2Mannschaften PZManSA.2Ausl matches ..3 run scoreboard players add VarManSA.2Mannschaften PZManSA.2Ausl 1
execute if entity @s[scores={PZManSA.2Ausl=-1}] if score VarManSA.2Mannschaften PZManSA.2Ausl matches 3.. run scoreboard players remove VarManSA.2Mannschaften PZManSA.2Ausl 1

# Dem Spieler wird im Chat die Einstellungsmöglichkeit gezeigt, um die Anzahl der Teams zu bestimmen.
tellraw @s ["Mannschaftsauswahl.2:\n",{text:"mannschaften = ",bold:true},{text:"mannschaften + 1",color:"gray",bold:true,underlined:true,hover_event:{action:"show_text",value:{text:"Tippe für Mannschaften + 1"} },click_event:{action:"run_command",command:"/trigger PZManSA.2Ausl set 1"} },"\n",{text:"mannschaften = ",bold:true},{text:"mannschaften - 1",color:"gray",bold:true,underlined:true,hover_event:{action:"show_text",value:{text:"Tippe für Mannschaften - 1"} },click_event:{action:"run_command",command:"/trigger PZManSA.2Ausl set -1"} },"\n",{text:"mannschaften == ",bold:true},{score:{name:"VarManSA.2Mannschaften",objective:"PZManSA.2Ausl"},color:"dark_purple",bold:true} ]

# Damit der Spieler nach dem anklicken der Optionen erneut die Berechtigung erhält um nochmals eine Option aktivieren zu können.
scoreboard players enable @s PZManSA.2Ausl
scoreboard players set @s PZManSA.2Ausl 0
