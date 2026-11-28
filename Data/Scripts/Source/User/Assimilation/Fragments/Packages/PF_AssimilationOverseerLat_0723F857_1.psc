;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:Packages:PF_AssimilationOverseerLat_0723F857_1 Extends Package Hidden Const

;BEGIN FRAGMENT Fragment_Begin
Function Fragment_Begin(Actor akActor)
;BEGIN CODE
If akActor.IsInInterior() == Game.GetPlayer().IsInInterior()
    ASS_LateOverseer.RemovePunishKeywords()
    ASS_LateOverseer.StartTorture(akActor)
EndIf
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Change
Function Fragment_Change(Actor akActor)
;BEGIN CODE
ASS_LateOverseer.StopTorture()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_End
Function Fragment_End(Actor akActor)
;BEGIN CODE
ASS_LateOverseer.StopTorture()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment

Group ModScripts
	Assimilation:ASS_LateOverseer Property ASS_LateOverseer Auto Const Mandatory
		{Late Overseer script}
EndGroup
