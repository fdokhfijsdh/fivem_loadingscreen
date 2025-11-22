local isLoadingActive = false

AddEventHandler("playerSpawned", function() -- Wait for player to spawn
	if not isLoadingActive then
		ShutdownLoadingScreenNui() -- Close loading screen resource
		isLoadingActive = true
	end
end)