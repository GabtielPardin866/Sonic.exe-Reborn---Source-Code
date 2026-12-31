function onEvent(name, value1, value2)
	if name == 'Change Focus' then
		if value1 == 'dad' or value1 == 'enemy' then
			cameraSetTarget('dad');
		else
			cameraSetTarget('boyfriend');
		end
	end
end