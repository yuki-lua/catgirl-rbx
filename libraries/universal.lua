local players = game:GetService("Players")
local user_input_service = game:GetService("UserInputService")
local asset_service = game:GetService("AssetService")
local tween_service = game:GetService("TweenService")
local http_service = game:GetService("HttpService")
local starter_gui = game:GetService("StarterGui")
local run_service = game:GetService("RunService")
local lighting_service = game:GetService("Lighting")
local replicated_storage = game:GetService("ReplicatedStorage")

local utility = {}

local services = {
	ReplicatedStorage = replicated_storage,
	UserInputService = user_input_service,
	AssetService = asset_service,
	TweenService = tween_service,
	HttpService = http_service,
	StarterGui = starter_gui,
	RunService = run_service,
	Lighting = lighting_service,
	Players = players,
}

local raycast_params = RaycastParams.new()
raycast_params.FilterType = Enum.RaycastFilterType.Exclude

local event_binds = {RenderStepped = {}, Heartbeat = {}, Stepped = {}}

local current_camera = workspace.CurrentCamera
local local_player = players.LocalPlayer
local mouse = local_player:GetMouse()

local function wrapper(label, fn)
	local ok, err = pcall(fn)
	if not ok then
		warn("[CatgirlClient] " .. label .. " failed: " .. tostring(err))
	end
	return ok, err
end

local function get_id(id)
	local success, result = pcall(asset_service.GetGamePlacesAsync, asset_service)
	if success and result then
		while true do
			for _, place in result:GetCurrentPage() do
				if place.PlaceId == id then
					return true, place.PlaceId
				end
			end
			if result.IsFinished then
				break
			end
			result:AdvanceToNextPageAsync()
		end
	else
		warn("util.misc.getid: " .. tostring(result))
	end
	return false, nil
end

local function get_device()
	if user_input_service and not user_input_service.MouseEnabled then
		return "Mobile"
	elseif user_input_service.KeyboardEnabled or user_input_service.MouseEnabled then
		return "Computer"
	end
	return "Computer"
end

local function add_event(event_name, name, interval, callback)
	if event_binds[event_name][name] then return end
	local bind = {
		interval = interval or 0,
		elapsed = 0,
		callback = callback,
	}

	local handler
	if bind.interval > 0 then
		handler = function(delta_time)
			bind.elapsed += delta_time
			if bind.elapsed < bind.interval then return end
			bind.elapsed = 0
			bind.callback(delta_time)
		end
	else
		handler = bind.callback
	end
	bind.connection = run_service[event_name]:Connect(handler)
	event_binds[event_name][name] = bind
	return bind
end

local function remove_event(event_name, name)
	local bind = event_binds[event_name][name]
	if not bind then return end
	bind.connection:Disconnect()
	event_binds[event_name][name] = nil
end

local function update_event(event_name, name, interval)
	local bind = event_binds[event_name][name]
	if not bind then return end
	if bind.interval == interval then return end
	bind.connection:Disconnect()
	bind.interval = interval or 0
	bind.elapsed = 0

	local handler
	if bind.interval > 0 then
		handler = function(delta_time)
			bind.elapsed += delta_time
			if bind.elapsed < bind.interval then return end
			bind.elapsed = 0
			bind.callback()
		end
	else
		handler = bind.callback
	end
	bind.connection = run_service[event_name]:Connect(handler)
end

local function is_alive(obj)
	if not obj then return nil end
	local character = obj:IsA("Player") and obj.Character or obj
	if not character then return false end
	local primary = character.PrimaryPart
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	return primary ~= nil and humanoid ~= nil and humanoid.Health > 0
end

local function get_character(player)
	player = player or local_player
	local character = player.Character
	if not character then return nil end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local root = character:FindFirstChild("HumanoidRootPart")
	if not humanoid or not root or humanoid.Health <= 0 then return nil end
	return character, humanoid, root, character:FindFirstChild("Head")
end

local function get_hip_height(humanoid, root)
	return humanoid.HipHeight + root.Size.Y * 0.5 + (humanoid.RigType == Enum.HumanoidRigType.R6 and 2 or 0)
end

local function get_filter(character)
	local filter = { character }
	for _, v in players:GetPlayers() do
		local other = v.Character
		if other and other ~= character then
			table.insert(filter, other)
		end
	end
	return filter
end

local function get_raycast(character, respect_can_collide, filter_others)
	raycast_params.RespectCanCollide = respect_can_collide == true
	raycast_params.FilterDescendantsInstances = filter_others and get_filter(character) or { character, current_camera }
	return raycast_params
end

local function get_perspective()
	if not is_alive(local_player) then return end
	local head = local_player.Character:FindFirstChild("Head")
	local distance = (head.Position - current_camera.CFrame.Position).Magnitude
	return distance < 1 and "First" or "Third"
end

local function get_team(obj)
	if not obj then return nil end
	local entity = obj:IsA("Player") and obj or obj.Character
	if not entity then return nil end
	if not entity.Team or not local_player.Team then return nil end
	if entity.Team == local_player.Team then return local_player.Team end
	if entity.Team.Name == local_player.Team.Name then return local_player.Team end
	if entity.Team.TeamColor == local_player.Team.TeamColor then return local_player.Team end
	if entity:GetAttribute("Team") == local_player:GetAttribute("Team") then return local_player.Team end
	return nil
end

local function get_prediction(obj, origin, speed, ping)
	local relative = obj.Position - origin
	local velocity = obj.AssemblyLinearVelocity

	local a = velocity:Dot(velocity) - speed * speed
	local b = 2 * relative:Dot(velocity)
	local c = relative:Dot(relative)
	local disc = b * b - 4 * a * c
	if disc < 0 then
		return obj.Position
	end

	local sqrt_disc = math.sqrt(disc)
	local t1 = (-b + sqrt_disc) / (2 * a)
	local t2 = (-b - sqrt_disc) / (2 * a)

	local t
	if t1 > 0 and t2 > 0 then
		t = math.min(t1, t2)
	else
		t = math.max(t1, t2)
	end
	if t <= 0 then
		return obj.Position
	end

	t += ping or 0
	return obj.Position + velocity * t
end

local function get_magnitude(origin, target)
	return (origin - target).Magnitude
end

local function has_line_of_sight(obj)
	if not is_alive(local_player) or not is_alive(obj) then return false end
	raycast_params.FilterDescendantsInstances = {local_player.Character}
	local origin = local_player.Character.PrimaryPart.Position
	local result = workspace:Raycast(origin, obj.Character.PrimaryPart.Position - origin, raycast_params)
	return not result or result.Instance:IsDescendantOf(obj.Character)
end

local function backpack_find(tool_name)
	for _, v in local_player.Backpack:GetChildren() do
		if v:IsA("Tool") and v.Name:lower():find(tool_name:lower(), 1, true) then
			return v
		end
	end
end

local function backpack_get()
	for _, v in local_player.Backpack:GetChildren() do
		if v:IsA("Tool") then
			return v
		end
	end
end

local function character_find(tool_name)
	for _, v in local_player.Character:GetChildren() do
		if v:IsA("Tool") and v.Name:lower():find(tool_name:lower(), 1, true) then
			return v
		end
	end
end

local function character_get()
	for _, v in local_player.Character:GetChildren() do
		if v:IsA("Tool") then
			return v
		end
	end
end

local function get_distance(max_dist, mode, player_check, team_check, wall_check, direction)
	local entity, min_dist = nil, math.huge
	for _, v in workspace:QueryDescendants("Model:has(> Humanoid)") do
		local player = players:FindFirstChild(v.Name)
		if not player_check or player then
			v = player or v
			if v ~= local_player and is_alive(v) then
				if team_check and v:IsA("Player") and get_team(v) then continue end
				if wall_check and v:IsA("Player") and not has_line_of_sight(v) then continue end

				local character = v:IsA("Player") and v.Character or v
				local distance = character.PrimaryPart.Position - local_player.Character.PrimaryPart.Position
				if distance.Magnitude <= max_dist then
					local angle = math.deg(local_player.Character.PrimaryPart.CFrame.LookVector:Angle(distance.Unit))
					if direction and direction < 360 then
						if angle > (direction / 2) then continue end
					end
					local selected
					if mode == "Closest" then
						selected = distance.Magnitude
					elseif mode == "Lowest" then
						selected = character:FindFirstChildOfClass("Humanoid").Health
					elseif mode == "Angle" then
						selected = angle
					end
					if selected and selected < min_dist then
						min_dist = selected
						entity = character
					end
				end
			end
		end
	end
	return entity
end

local function get_mouse(max_dist, fov, player_check, team_check, wall_check)
	local entity, min_dist = nil, math.huge
	for _, v in workspace:QueryDescendants("Model:has(> Humanoid)") do
		local player = players:FindFirstChild(v.Name)
		if not player_check or player then
			v = player or v
			if v ~= local_player and is_alive(v) then
				if team_check and get_team(v) then continue end
				if wall_check and v:IsA("Player") and not has_line_of_sight(v) then continue end

				local character = v:IsA("Player") and v.Character or v
				local distance = character.PrimaryPart.Position - local_player.Character.PrimaryPart.Position
				if distance.Magnitude <= max_dist then
					local vector, on_screen = current_camera:WorldToViewportPoint(character.PrimaryPart.Position)
					if on_screen then
						local dist = (Vector2.new(vector.X, vector.Y) - Vector2.new(mouse.X, mouse.Y)).Magnitude
						if dist <= fov and dist < min_dist then
							min_dist = dist
							entity = character
						end
					end
				end
			end
		end
	end
	return entity
end

local function get_body(obj)
	local r6 = {"Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg"}
	local r15 = {
		"Head", "UpperTorso", "LowerTorso",
		"LeftUpperArm", "LeftLowerArm", "LeftHand",
		"RightUpperArm", "RightLowerArm", "RightHand",
		"LeftUpperLeg", "LeftLowerLeg", "LeftFoot",
		"RightUpperLeg", "RightLowerLeg", "RightFoot",
	}
	if not obj or not obj:IsA("Model") then return nil end
	local humanoid = obj:WaitForChild("Humanoid", 67)
	local rig_type = humanoid.RigType
	local parts = {}
	if rig_type == Enum.HumanoidRigType.R6 then
		for _, v in ipairs(r6) do
			local part = obj:FindFirstChild(v)
			if part and part:IsA("BasePart") then
				table.insert(parts, part)
			end
		end
	elseif rig_type == Enum.HumanoidRigType.R15 then
		for _, v in ipairs(r15) do
			local part = obj:FindFirstChild(v)
			if part and part:IsA("BasePart") then
				table.insert(parts, part)
			end
		end
	else
		return nil
	end
	if #parts == 0 then return nil end
	local body_part = nil
	local min_dist = math.huge
	for _, part in ipairs(parts) do
		local vector, on_screen = current_camera:WorldToViewportPoint(part.Position)
		if on_screen then
			local distance = Vector2.new(vector.X, vector.Y) - Vector2.new(mouse.X, mouse.Y)
			if distance.Magnitude < min_dist then
				min_dist = distance
				body_part = part
			end
		end
	end
	return body_part
end

local function highlight_add(obj)
	if not obj or not obj:IsA("Model") then return end
	if obj:FindFirstChildWhichIsA("Highlight") then return end

	local highlight = Instance.new("Highlight")
	highlight.FillTransparency = 1
	highlight.OutlineTransparency = 0

	local default_color = Color3.fromRGB(255, 255, 255)
	local new_color = default_color
	local entity = players:GetPlayerFromCharacter(obj)
	if entity and entity.Team and not entity.Neutral then
		new_color = entity.Team.TeamColor.Color
	end
	highlight.OutlineColor = new_color
	highlight.Parent = obj
end

local function highlight_remove(obj)
	if not obj or not obj:IsA("Model") then return end
	local highlight = obj:FindFirstChildWhichIsA("Highlight")
	if highlight then highlight:Destroy() end
end

local function billboard_create(obj)
	if not obj or not (obj:IsA("Model") or obj:IsA("BasePart")) then return end
	if obj:FindFirstChildWhichIsA("BillboardGui") then return end

	local billboard = Instance.new("BillboardGui")
	billboard.Parent = obj
	billboard.Adornee = obj
	billboard.AlwaysOnTop = true
	billboard.StudsOffsetWorldSpace = Vector3.new(0, 3, 0)
	billboard.Size = UDim2.fromOffset(36, 36)
	billboard.ClipsDescendants = false

	local frame = Instance.new("Frame")
	frame.Size = UDim2.fromScale(1, 1)
	frame.BackgroundTransparency = 1
	frame.Parent = billboard

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 4)
	corner.Parent = frame

	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Horizontal
	layout.Padding = UDim.new(0, 4)
	layout.VerticalAlignment = Enum.VerticalAlignment.Center
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout.Parent = frame
	layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		billboard.Size = UDim2.fromOffset(math.max(layout.AbsoluteContentSize.X + 8, 36), 36)
	end)
end

local function billboard_container(obj)
	if not obj or not (obj:IsA("Model") or obj:IsA("BasePart")) then return nil end
	local billboard = obj:FindFirstChildWhichIsA("BillboardGui")
	if not billboard then return nil end
	return billboard:FindFirstChildWhichIsA("Frame")
end

local function billboard_add_image(obj, image, size)
	local container = billboard_container(obj)
	if not container then return end

	local image_label = Instance.new("ImageLabel")
	image_label.Size = size or UDim2.fromOffset(32, 32)
	image_label.BackgroundTransparency = 1
	image_label.Image = image
	image_label.Parent = container
	return image_label
end

local function billboard_add_text(obj, text, size)
	local container = billboard_container(obj)
	if not container then return end

	local text_label = Instance.new("TextLabel")
	text_label.Size = size or UDim2.fromOffset(48, 32)
	text_label.BackgroundTransparency = 1
	text_label.Text = tostring(text)
	text_label.TextScaled = true
	text_label.Font = Enum.Font.GothamBold
	text_label.TextColor3 = Color3.new(1, 1, 1)
	text_label.TextStrokeTransparency = 0
	text_label.Parent = container
	return text_label
end

local function billboard_remove_image(obj, image)
	local container = billboard_container(obj)
	if not container then return end
	for _, v in container:GetChildren() do
		if v:IsA("ImageLabel") and v.Image == image then
			v:Destroy()
		end
	end
end

local function billboard_remove_text(obj, text)
	local container = billboard_container(obj)
	if not container then return end
	for _, v in container:GetChildren() do
		if v:IsA("TextLabel") and v.Text == tostring(text) then
			v:Destroy()
		end
	end
end

local function billboard_remove_object(obj, target)
	local container = billboard_container(obj)
	if not container then return end
	for _, v in container:GetChildren() do
		if v == target then
			v:Destroy()
		end
	end
end

local function billboard_delete(obj)
	if not obj or not (obj:IsA("Model") or obj:IsA("BasePart")) then return end
	local billboard = obj:FindFirstChildWhichIsA("BillboardGui")
	if billboard then
		billboard:Destroy()
	end
end

utility.wrapper = wrapper
utility.Services = services

utility.Misc = {
	GetId = get_id,
	GetDevice = get_device,
	Events = {
		Add = add_event,
		Remove = remove_event,
		Update = update_event,
	},
}

utility.Entity = {
	IsAlive = is_alive,
	GetPerspective = get_perspective,
	GetTeam = get_team,
	GetPrediction = get_prediction,
	GetMagnitude = get_magnitude,
	HasLineOfSight = has_line_of_sight,
	Inventory = {
		Backpack = {
			Find = backpack_find,
			Get = backpack_get,
		},
		Character = {
			Find = character_find,
			Get = character_get,
		},
	},
	Get = {
		Character = get_character,
		HipHeight = get_hip_height,
		Filter = get_filter,
		Raycast = get_raycast,
		Distance = get_distance,
		Mouse = get_mouse,
		Body = get_body,
	},
}

utility.Visual = {
	Highlight = {
		Add = highlight_add,
		Remove = highlight_remove,
	},
	BillBoard = {
		Create = billboard_create,
		Add = {
			Image = billboard_add_image,
			Text = billboard_add_text,
		},
		Remove = {
			Image = billboard_remove_image,
			Text = billboard_remove_text,
			Object = billboard_remove_object,
		},
		Delete = billboard_delete,
	},
}

return utility
