Scriptname setNpcScale extends activemagiceffect

Float Property finalScale Auto Const
Float Property stepSize Auto Const
Float Property secondsDelay Auto Const


; getScale includes the actor's own height, setScale does not
Event OnEffectStart(Actor akTarget, Actor akCaster)
	float currentScale = akTarget.getScale()
	akTarget.setScale(1.0)
	float refScale = currentScale / akTarget.getScale()
	akTarget.setScale(refScale)

	while refScale < finalScale
		refScale = Math.Min(refScale + stepSize, finalScale)
		akTarget.setScale(refScale)
		utility.wait(secondsDelay)
	endWhile
endEvent
