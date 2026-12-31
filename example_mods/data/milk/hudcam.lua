function onCreate()
	makeLuaSprite('healthBarOver', 'healthBarOver', 0, 0)
	setObjectCamera('healthBarOver', 'hud')
	setScrollFactor('healthBarOver', 0.9, 0.9)
	addLuaSprite('healthBarOver', true)

end

function onCreatePost()
    setProperty('healthBarOver.alpha',  getPropertyFromClass('ClientPrefs', 'healthBarAlpha'))
    setProperty('healthBarOver.x', getProperty('healthBar.x') - 4)
    setProperty('healthBarOver.angle', getProperty('healthBar.angle'))
    setProperty('healthBarOver.y', getProperty('healthBar.y') - 4)
    setProperty('healthBarOver.scale.x', getProperty('healthBar.scale.x'))
    setProperty('healthBarOver.scale.y', getProperty('healthBar.scale.y'))
    setProperty('healthBarBG.visible', false)
    setObjectOrder('healthBarOver', 4)
	setObjectOrder('healthBar', 3)
	setObjectOrder('healthBarBG', 2)
end

function onUpdatePost(elapsed)
    setProperty('iconP1.x', 800) -- original 800 / 950 with sonic hud
    setProperty('iconP2.x', 300) -- original 300 / 480 with sonic hud
end