Scriptname GiveItem extends activemagiceffect

LeveledItem Property lvlItemToAdd Auto Const

Event OnEffectStart(Actor akTarget, Actor akCaster)
	akTarget.addItem(lvlItemToAdd, 1)
endEvent