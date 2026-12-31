local defaultNotePos = {}
local spin = true
local arrowMoveX = 0
local arrowMoveY = 0

function onSongStart()
    for i = 0,7 do
        x = getPropertyFromGroup('strumLineNotes', i, 'x')

        y = getPropertyFromGroup('strumLineNotes', i, 'y')

        table.insert(defaultNotePos, {x,y})
      --  debugPrint("{" .. x .. "," .. y .. "}" .. " i:".. i)
    end
end

function onUpdate(elapsed)
    songPos = getPropertyFromClass('Conductor',  'songPosition')

    currentBeat = (songPos / 1000) * (bpm / 60)

    if  spin == true then
        for i = 0,7 do
            setPropertyFromGroup('strumLineNotes', i, 'x', defaultNotePos[i + 1][1] + arrowMoveX * math.sin((currentBeat + i*0.15) * math.pi))

            setPropertyFromGroup('strumLineNotes', i, 'y', defaultNotePos[i + 1][2] + arrowMoveY * math.cos((currentBeat + i*0.15) * math.pi))
        end
    end
end

function onEvent(name,value1,value2)
	if name == 'movimentu' then 
		if value1 == 'parar' then
		    arrowMoveX = 0
            arrowMoveY = 0
		end
        if value1 == 'ini' then
            arrowMoveX = 1
            arrowMoveY = 1
        end
        if value1 == 'pouco' then
            arrowMoveX = 3
            arrowMoveY = 3
        end
        if value1 == 'medio' then
            arrowMoveX = 5
            arrowMoveY = 5
        end
        if value1 == 'muito' then
            arrowMoveX = 7
            arrowMoveY = 7
        end
	end
end
