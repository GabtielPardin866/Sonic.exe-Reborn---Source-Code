local healthBarHQOffsetX = -30 -- move right/left; positive = right
local healthBarHQOffsetY = -62 -- move up/down; positive = down

function onCreate()
	makeLuaSprite('healthBarHQ', 'healthBarHQ', 0, 0)
	setObjectCamera('healthBarHQ', 'hud')
	setScrollFactor('healthBarHQ', 0, 0)
	addLuaSprite('healthBarHQ', true)
    scaleObject('healthBarHQ', 0.9, 0.9)
end

function onCreatePost()
    setProperty('healthBar.width', 620)
    setProperty('healthBar.x', 550)
    setProperty('healthBarBG.visible', false)

    setProperty('healthBarHQ.alpha', getPropertyFromClass('ClientPrefs', 'healthBarAlpha'))
    setProperty('healthBarHQ.angle', getProperty('healthBar.angle'))
    setProperty('healthBarHQ.x', getProperty('healthBar.x') + healthBarHQOffsetX)
    setProperty('healthBarHQ.y', getProperty('healthBar.y') + healthBarHQOffsetY)

    setObjectOrder('healthBarHQ', 4)
	setObjectOrder('healthBar', 3)
	setObjectOrder('healthBarBG', 2)
end

function onUpdatePost(elapsed)
    setProperty('iconP1.x', 1000) -- original 800 / 950 with sonic hud
    setProperty('iconP2.x', 500) -- original 300 / 480 with sonic hud
    setProperty('iconP1.scale.x', 0.75)
    setProperty('iconP1.scale.y', 0.75)
    setProperty('iconP2.scale.x', 0.75)
    setProperty('iconP2.scale.y', 0.75)

    setProperty('healthBarHQ.alpha', getPropertyFromClass('ClientPrefs', 'healthBarAlpha'))
    setProperty('healthBarHQ.x', getProperty('healthBar.x') + healthBarHQOffsetX)
    setProperty('healthBarHQ.y', getProperty('healthBar.y') + healthBarHQOffsetY)
end