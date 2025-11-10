Scriptname Assimilation:ASS_AssimilationPlayerRef extends ReferenceAlias

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{utilities script}
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
		{Deps script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{Player}
EndGroup

Group ModAssets
	Keyword Property AssimilationGagged Auto Const Mandatory
		{If the player is wearing a gag}
EndGroup

; ======================================== EVENTS

Event OnAliasInit()
	ASS_Util.ConditionalActorKeyword(ASS_Deps.IsWearingGag(PlayerRef), PlayerRef, AssimilationGagged)
EndEvent

Event OnAliasShutdown()
	ASS_Util.ActorKeyword(PlayerRef, AssimilationGagged, true)
EndEvent
