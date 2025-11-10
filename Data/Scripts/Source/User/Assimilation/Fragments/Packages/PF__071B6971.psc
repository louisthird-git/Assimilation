;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:Packages:PF__071B6971 Extends Package Hidden Const

;BEGIN FRAGMENT Fragment_Begin
Function Fragment_Begin(Actor akActor)
;BEGIN CODE
If akActor != None
    akActor.StopCombat()
    akActor.StopCombatAlarm()
    Weapon kWeapon = akActor.GetEquippedWeapon()
    If kWeapon
       akActor.UnequipItem(kWeapon)
    EndIf
EndIf
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Change
Function Fragment_Change(Actor akActor)
;BEGIN CODE
If akActor != None
    akActor.StopCombat()
    akActor.StopCombatAlarm()
    Weapon kWeapon = akActor.GetEquippedWeapon()
    If kWeapon
       akActor.UnequipItem(kWeapon)
    EndIf
EndIf
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_End
Function Fragment_End(Actor akActor)
;BEGIN CODE
If akActor != None
    akActor.StopCombat()
    akActor.StopCombatAlarm()
    Weapon kWeapon = akActor.GetEquippedWeapon()
    If kWeapon
       akActor.UnequipItem(kWeapon)
    EndIf
EndIf
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
