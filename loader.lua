local base_url = "https://raw.githubusercontent.com/yuki-lua/catgirl-rbx/refs/heads/main"

repeat task.wait() until game:IsLoaded()

local game_files = {
	[6872274481] = "bedwars",
	[8444591321] = "bedwars",
	[8560631822] = "bedwars",
}

local universal_fn, universal_error = loadstring(game:HttpGet(base_url .. "/games/universal.lua", true))
if not universal_fn then
	warn("[Loader] Syntax error in universal.lua: " .. tostring(universal_error))
	return
end

local universal_ok, ui, sections = pcall(universal_fn)
if not universal_ok or not ui then
	warn("[Loader] Runtime error in universal.lua: " .. tostring(ui))
	return
end

local file = game_files[game.PlaceId]
if not file then return end

local game_fn, game_error = loadstring(game:HttpGet(base_url .. "/games/" .. file .. ".lua", true))
if not game_fn then
	warn("[Loader] Syntax error in game script " .. file .. ": " .. tostring(game_error))
	return
end

local game_ok, run_error = pcall(game_fn, ui, sections)
if not game_ok then
	warn("[Loader] Runtime error in game script " .. file .. ": " .. tostring(run_error))
end
