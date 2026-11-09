Scriptname AbLegendaryScript extends ActiveMagicEffect

;-------------------------------------------------------------
bool Property PoweredUp Auto

ActorValue Property Health Auto Const
Sound Property PowerUpSound Auto Const
Spell[] Property LegendaryPowerUps Auto Const

float bellCurveThreshold
Spell mutationSpell 

;-------------------------------------------------------------
Event OnEffectStart(Actor akTarget, Actor akCaster)
	if IsBoundGameObjectAvailable()
		registerForMutationListener(akCaster)
	endif
EndEvent


Event OnHit(ObjectReference akTarget, ObjectReference akAggressor, Form akSource, Projectile akProjectile, bool abPowerAttack, bool abSneakAttack, bool abBashAttack, bool abHitBlocked, string apMaterial)

	if akTarget.GetValuePercentage(Health) < bellCurveThreshold && PoweredUp == false
		if akTarget.GetParentCell() && akTarget.GetParentCell().IsLoaded()
			mutationSpell.cast(akTarget, akTarget)
			debug.trace(self + " Mutating legendary enemy " + akTarget+ ": " + mutationSpell)
		endif
		
		if (akTarget as Actor).GetCombatTarget() == Game.GetPlayer()
			;Debug.notification(akTarget + " is mutating!")
			PowerUpSound.Play(akTarget)
		endif

		PoweredUp = true

		if utility.RandomInt(0, 100) < (akTarget as Actor).getLevel() * akTarget.GetValuePercentage(Health)
				registerForMutationListener(akTarget as Actor)
		endIf
	elseif IsBoundGameObjectAvailable()
		RegisterForHitEvent(akTarget)
	endif
EndEvent

Event OnEffectFinish(Actor akTarget, Actor akCaster)
	if IsBoundGameObjectAvailable()
		UnregisterForHitEvent(akCaster)
	endif
EndEvent

function registerForMutationListener(Actor akCaster)
	float halfCurrentHealthPercentage = akCaster.GetValuePercentage(Health)/2
	bellCurveThreshold = utility.RandomFloat(0, halfCurrentHealthPercentage )  + utility.RandomFloat(0, halfCurrentHealthPercentage )
	mutationSpell = LegendaryPowerUps[utility.RandomInt(0, LegendaryPowerUps.length-1)]
	debug.trace(self + ":" + getBaseObject() + "- Registering legendary enemy " + akCaster+ " for mutation " + mutationSpell + ", at " + bellCurveThreshold*100 + "%")
	RegisterForHitEvent(akCaster)
endFunction