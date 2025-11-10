Scriptname Assimilation:ASS_HelpMail_WeatherOverrideScript extends ObjectReference
	{This script will override the weather}

Group ModAssets
	Weather Property OverridingWeather Auto Const Mandatory
		{Override with this weather}
EndGroup

Bool bOverrideActive = False

Event OnContainerChanged(ObjectReference akNewContainer, ObjectReference akOldContainer)
	If akNewContainer == Game.GetPlayer()
		ActivateOverride()
	ElseIf akOldContainer == Game.GetPlayer()
		ReleaseOverride()
	EndIf
EndEvent

Event OnLoad()
	; when entering new cell activate weather if held by player or not in container and in the same cell
	If (GetContainer() == Game.GetPlayer()) || ((GetContainer() == None) && (GetParentCell() == Game.GetPlayer().GetParentCell()))
		ActivateOverride()
	EndIf
EndEvent

Event OnUnload()
	ReleaseOverride()
EndEvent

Function ActivateOverride()
	If !bOverrideActive
		bOverrideActive = True
		OverridingWeather.ForceActive(True)
	EndIf
EndFunction

Function ReleaseOverride()
	If bOverrideActive
		bOverrideActive = False
		Weather.ReleaseOverride()
	EndIf
EndFunction