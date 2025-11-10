;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:Packages:PF_AssimilationOverseerLateL_0724C54F Extends Package Hidden Const

;BEGIN FRAGMENT Fragment_Begin
Function Fragment_Begin(Actor akActor)
;BEGIN CODE
ASS_Overseer.StopTorture()
If Game.GetPlayer().HasKeyword(AssimilationPunish)
    Game.GetPlayer().RemoveKeyword(AssimilationPunish)
EndIf
If Game.GetPlayer().HasKeyword(AssimilationPunishHard)
    Game.GetPlayer().RemoveKeyword(AssimilationPunishHard)
EndIf
GetOwningQuest().SetStage(500)
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment

Keyword Property AssimilationPunish Auto Const

Keyword Property AssimilationPunishHard Auto Const

Group ModScripts
	Assimilation:ASS_Overseer Property ASS_Overseer Auto Const Mandatory
		{Overseer script}
EndGroup
