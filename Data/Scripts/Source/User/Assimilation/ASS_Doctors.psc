Scriptname Assimilation:ASS_Doctors extends RefCollectionAlias
	{Handle things related to assimilation doctors}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{The Utilities script}
	Assimilation:ASS_Talk Property ASS_Talk Auto Const Mandatory
		{The Talk script}
EndGroup

; ======================================== EVENTS

Event OnDeath(ObjectReference akSenderRef, Actor akKiller)
	Actor kActor = akSenderRef as Actor
	If kActor != None
		ASS_Util.DetailedDebug("Assimilation Doctor:" + kActor + " was killed by Actor:" + akKiller)
		ASS_Talk.ClearDoctor(kActor)
	EndIf
EndEvent