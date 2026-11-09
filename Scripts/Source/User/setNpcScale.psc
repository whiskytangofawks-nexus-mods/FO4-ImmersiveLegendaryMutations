Scriptname setNpcScale extends activemagiceffect

Float Property finalScale Auto Const
Float Property stepSize Auto Const
Float Property secondsDelay Auto Const


Event OnEffectStart(Actor akTarget, Actor akCaster)
	while akTarget.getScale() < finalScale
		akTarget.setScale(akTarget.getScale() + stepSize)
		utility.wait(secondsDelay )
	endWhile
endEvent

