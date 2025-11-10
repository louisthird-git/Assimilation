;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:TopicInfos:TIF_AssimilationHelpRivalRai_071988D9 Extends TopicInfo Hidden Const

;BEGIN FRAGMENT Fragment_Begin
Function Fragment_Begin(ObjectReference akSpeakerRef)
Actor akSpeaker = akSpeakerRef as Actor
;BEGIN AUTOCAST TYPE Assimilation:ASS_HelpRivalRaiderReturn
Assimilation:ASS_HelpRivalRaiderReturn kmyQuest = GetOwningQuest() as Assimilation:ASS_HelpRivalRaiderReturn
;END AUTOCAST
;BEGIN CODE
kmyQuest.GiveSkullToRaiderBoss()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
