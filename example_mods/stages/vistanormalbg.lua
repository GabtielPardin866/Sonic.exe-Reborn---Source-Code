function onCreate()

precacheImage('vistacorruptedbg')
precacheImage('AmyScared')
precacheImage('CharmyScared')
precacheImage('EspioScared')
precacheImage('KnuxScared')
precacheImage('MightyScared')
precacheImage('VectorScared')

	makeLuaSprite('vistanormalbg', 'vistanormalbg', -600, -300);
	setScrollFactor('vistanormalbg', 0.9, 0.9);

        makeAnimatedLuaSprite('amynormal','AmyBop',-150,400)addAnimationByPrefix('amynormal','dance','AmyBop',24,true)
        objectPlayAnimation('amynormal','dance',true)
        setScrollFactor('amynormal', 0.9, 0.9);

        makeAnimatedLuaSprite('knuxnormal','KnuxBop',-600,150)addAnimationByPrefix('knuxnormal','dance','KNUXBOP',24,true)
        objectPlayAnimation('knuxnormal','dance',true)
        setScrollFactor('knuxnormal', 0.9, 0.9);

        makeAnimatedLuaSprite('mightynormal','MightyBop',-400,100)addAnimationByPrefix('mightynormal','dance','MIGHTYBOP',24,true)
        objectPlayAnimation('mightynormal','dance',true)
        setScrollFactor('mightynormal', 0.9, 0.9);

        makeAnimatedLuaSprite('vectornormal','VectorBop',1100,-50)addAnimationByPrefix('vectornormal','dance','VectorBop',24,true)
        objectPlayAnimation('vectornormal','dance',true)
        setScrollFactor('vectornormal', 0.9, 0.9);

        makeAnimatedLuaSprite('charmynormal','CharmyBop',700,-190)addAnimationByPrefix('charmynormal','dance','CharmyBop idle',24,true)
        objectPlayAnimation('charmynormal','dance',true)
        setScrollFactor('charmynormal', 0.9, 0.9);

        makeAnimatedLuaSprite('espionormal','EspioBop',1500,120)addAnimationByPrefix('espionormal','dance','EspioBop',24,true)
        objectPlayAnimation('espionormal','dance',true)
        setScrollFactor('espionormal', 0.9, 0.9);

	addLuaSprite('vistanormalbg', false);
        addLuaSprite('amynormal', true);
	addLuaSprite('knuxnormal', true);
	addLuaSprite('vectornormal', false);
	addLuaSprite('charmynormal', false);
        addLuaSprite('mightynormal', false);
	addLuaSprite('espionormal', false);

function onUpdate(elapsed)
if curStep == 705 then

        makeLuaSprite('corruptedbg', 'vistacorruptedbg', -600, -300);
	setScrollFactor('corruptedbg', 0.9, 0.9);

        makeAnimatedLuaSprite('amyscared','AmyScared',-450,50)addAnimationByPrefix('amyscared','dance','AmyScared instance 1',24,true)
        objectPlayAnimation('amyscared','dance',true)
        setScrollFactor('amyscared', 0.9, 0.9);

        makeAnimatedLuaSprite('knuxscared','KnuxScared',-1200,100)addAnimationByPrefix('knuxscared','dance','KnuxScaredBop instance 1',24,true)
        objectPlayAnimation('knuxscared','dance',true)
        setScrollFactor('knuxscared', 0.9, 0.9);

        makeAnimatedLuaSprite('mightyscared','MightyScared',-700,100)addAnimationByPrefix('mightyscared','dance','MightyScaredBop instance 1',24,true)
        objectPlayAnimation('mightyscared','dance',true)
        setScrollFactor('mightyscared', 0.9, 0.9);

        makeAnimatedLuaSprite('vectorscared','VectorScared',1100,0)addAnimationByPrefix('vectorscared','dance','VectorScaredBop instance 1',24,true)
        objectPlayAnimation('vectorscared','dance',true)
        setScrollFactor('vectorscared', 0.9, 0.9);

        makeAnimatedLuaSprite('charmyscared','CharmyScared',700,-190)addAnimationByPrefix('charmyscared','dance','CharmyScaredBop instance 1',24,true)
        objectPlayAnimation('charmyscared','dance',true)
        setScrollFactor('charmyscared', 0.9, 0.9);

        makeAnimatedLuaSprite('espioscared','EspioScared',1400,275)addAnimationByPrefix('espioscared','dance','EspioScaredBop instance 1',24,true)
        objectPlayAnimation('espioscared','dance',true)
        setScrollFactor('espioscared', 0.9, 0.9);

	addLuaSprite('corruptedbg', false);
	addLuaSprite('amyscared', false);
	addLuaSprite('knuxscared', true);
	addLuaSprite('mightyscared', false);
	addLuaSprite('vectorscared', false);
	addLuaSprite('charmyscared', false);
	addLuaSprite('espioscared', false);

        removeLuaSprite('amynormal');
        removeLuaSprite('knuxnormal');

end
end
end