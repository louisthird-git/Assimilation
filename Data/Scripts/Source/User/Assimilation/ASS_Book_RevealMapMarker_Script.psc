Scriptname Assimilation:ASS_Book_RevealMapMarker_Script extends ObjectReference Const

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utility script}
	Assimilation:ASS_HelpMail Property ASS_HelpMail Auto Const Mandatory
		{Help mail script}
EndGroup

Group ModAssets
	Int Property MapMarkerId Auto Const
		{the form id of the map marker when MapMarkerRef not used}
	String Property MapMarkerPlugin Auto Const
		{the plugin file of the map marker when MapMarkerRef not used}
	ObjectReference Property MapMarkerRef Auto Const
		{the map marker reference}
	Bool Property AllowFastTravel Auto Const
		{is fast travel allowed to the map marker immediately}
EndGroup

Event OnRead()
	; flag in the main mail quest that the parcel was opened, it checks if mail quest is running
	ASS_HelpMail.SetParcelOpened(true)

	; reveal the map marker to the player
	If MapMarkerId != 0 && MapMarkerPlugin != ""
		ObjectReference myMarker = Game.GetFormFromFile(MapMarkerId, MapMarkerPlugin) as ObjectReference
		If myMarker != None && !myMarker.IsMapMarkerVisible()
			ASS_Util.Debug("ASS_Book_RevealMapMarker_Script: Revealing map marker " + myMarker + " using id " + MapMarkerId + " from plugin " + MapMarkerPlugin)
			myMarker.AddToMap(AllowFastTravel)
		Else
			ASS_Util.Debug("ASS_Book_RevealMapMarker_Script: Could not reveal map marker using id " + MapMarkerId + " from plugin " + MapMarkerPlugin)
		EndIf
	ElseIf MapMarkerRef != None
		If !MapMarkerRef.IsMapMarkerVisible()
			ASS_Util.Debug("ASS_Book_RevealMapMarker_Script: Revealing map marker " + MapMarkerRef)
			MapMarkerRef.AddToMap(AllowFastTravel)
		Else
			ASS_Util.Debug("ASS_Book_RevealMapMarker_Script: Could not reveal map marker " + MapMarkerRef)
		EndIf
	Else
		ASS_Util.Debug("ASS_Book_RevealMapMarker_Script: No valid map marker provided!")
	EndIf
EndEvent


