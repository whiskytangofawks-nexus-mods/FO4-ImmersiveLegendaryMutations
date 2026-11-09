Scriptname setLevelAV extends activemagiceffect

ActorValue Property ilm_actorLevel Auto Const

Event OnEffectStart(Actor akTarget, Actor akCaster)
	akTarget.setValue(ilm_actorLevel, akTarget.getLevel())
	debug.trace(self + " Level actor value set to " + akTarget.getValue(ilm_actorLevel))
EndEvent