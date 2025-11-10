;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:Quests:QF_AssimilationClosestEnemyQ_071B2786 Extends Quest Hidden Const

;BEGIN FRAGMENT Fragment_Stage_0000_Item_00
Function Fragment_Stage_0000_Item_00()
;BEGIN CODE
Actor found = Alias_ClosestEnemy.GetActorRef()
If found
    ASS_Player.StartBehavior(found)
Else
    ASS_Message.Show(208)
EndIf
Stop()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment

Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
Assimilation:ASS_Player Property ASS_Player Auto Const Mandatory
ReferenceAlias Property Alias_ClosestEnemy Auto Const Mandatory
