Scriptname Assimilation:ASS_HitSquadAlias extends RefCollectionAlias
	{Collection of hit squad actors}

Group ModScripts
	Assimilation:ASS_HitSquad Property ASS_HitSquad Auto Const Mandatory
		{Hit Squad script}
EndGroup

Event OnDeath(ObjectReference akSenderRef, Actor akKiller)
	Actor a = akSenderRef as Actor
	ASS_HitSquad.RemoveHitSquadActor(a, true)
EndEvent