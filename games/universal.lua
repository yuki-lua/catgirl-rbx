local players = game:GetService("Players")
local lighting = game:GetService("Lighting")
local user_input_service = game:GetService("UserInputService")
local tween_service = game:GetService("TweenService")
local teleport_service = game:GetService("TeleportService")
local http_service = game:GetService("HttpService")
local context_action_service = game:GetService("ContextActionService")
local base_url = "https://raw.githubusercontent.com/yuki-lua/catgirl-rbx/refs/heads/main"
local ui_library = loadstring(game:HttpGet(base_url .. "/library.lua", true))()
local utility = loadstring(game:HttpGet(base_url .. "/libraries/universal.lua", true))()
local ui = ui_library.new({
	name = "CatgirlClient",
	toggle_key = "RightShift",
	display_order = 20,
	auto_save_interval = 15,
})
if not ui then return end
local sections = {
	Combat = ui:create_section("Combat"),
	Entity = ui:create_section("Entity"),
	Visuals = ui:create_section("Visuals"),
	World = ui:create_section("World"),
}

local flight_active = false

utility.wrapper("combat/anti_bot", function()
	local ab_enabled = false

	ui.is_bot = function(model)
		if not model then return true end
		if players:GetPlayerFromCharacter(model) then return false end
		return ab_enabled
	end

	sections.Combat:create_toggle({
		name = "Anti Bot",
		callback = function(enabled)
			ab_enabled = enabled
		end,
	})
end)

utility.wrapper("combat/aim_assist", function()
	local aim_distance = 22
	local strength = 0.12
	local prediction = 0.03
	local tool_check = true
	local aim_target = nil
	local next_search = 0

	local aim_assist = sections.Combat:create_toggle({
		name = "Aim Assist",
		callback = function(enabled)
			if not enabled then
				utility.Misc.Events.Remove("Heartbeat", "AimAssist")
				return
			end
			utility.Misc.Events.Add("Heartbeat", "AimAssist", nil, function()
				local local_player = players.LocalPlayer
				if not utility.Entity.IsAlive(local_player) then return end
				if utility.Entity.GetPerspective() == "Third" then return end
				if user_input_service:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
					if os.clock() >= next_search then
						next_search = os.clock() + 0.05
						aim_target = utility.Entity.Get.Distance(aim_distance, "Angle", true, false, true, 120)
					end
					local entity = aim_target
					if entity and entity.Parent and utility.Entity.IsAlive(entity) then
						if tool_check and not utility.Entity.Inventory.Character.Get() then return end
						local primary = entity.PrimaryPart
						local final_pos = primary.Position + (primary.AssemblyLinearVelocity * prediction)
						local camera = workspace.CurrentCamera
						camera.CFrame = camera.CFrame:Lerp(CFrame.new(camera.CFrame.Position, final_pos), strength)
					end
				end
			end)
		end,
	})

	aim_assist:create_mini_toggle({
		name = "Tool Check",
		default = true,
		callback = function(value)
			tool_check = value
		end,
	})

	aim_assist:create_slider({
		name = "Distances",
		min = 0,
		max = 30,
		default = 22,
		step = 1,
		format = "%.0f",
		callback = function(value)
			aim_distance = value
		end,
	})

	aim_assist:create_slider({
		name = "Strength",
		min = 1,
		max = 15,
		default = 12,
		step = 1,
		format = "%.0f",
		callback = function(value)
			strength = value / 100
		end,
	})

	aim_assist:create_slider({
		name = "Prediction",
		min = 0,
		max = 10,
		default = 3,
		step = 1,
		format = "%.0f",
		callback = function(value)
			prediction = value / 100
		end,
	})
end)
utility.wrapper("combat/auto_clicker", function()
	local max_cps = 12
	local min_cps = 8
	local randomize = true

	local auto_clicker = sections.Combat:create_toggle({
		name = "Auto Clicker",
		callback = function(enabled)
			if not enabled then
				utility.Misc.Events.Remove("Heartbeat", "AutoClicker")
				return
			end
			utility.Misc.Events.Add("Heartbeat", "AutoClicker", 0, function()
				local local_player = players.LocalPlayer
				if not utility.Entity.IsAlive(local_player) then return end
				local tool = utility.Entity.Inventory.Character.Get()
				if not tool then return end
				local cps
				if randomize then
					local low = math.min(min_cps, max_cps)
					local high = math.max(min_cps, max_cps)
					cps = math.random(low, high)
				else
					cps = max_cps
				end
				if cps and cps > 0 then
					utility.Misc.Events.Update("Heartbeat", "AutoClicker", 1 / cps)
				end
				if user_input_service:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
					tool:Activate()
				end
			end)
		end,
	})

	auto_clicker:create_mini_toggle({
		name = "Randomize",
		default = true,
		callback = function(value)
			randomize = value
		end,
	})

	auto_clicker:create_slider({
		name = "Max",
		min = 1,
		max = 20,
		default = 12,
		step = 1,
		format = "%.0f",
		callback = function(value)
			max_cps = value
		end,
	})

	auto_clicker:create_slider({
		name = "Min",
		min = 1,
		max = 20,
		default = 8,
		step = 1,
		format = "%.0f",
		callback = function(value)
			min_cps = value
		end,
	})
end)
utility.wrapper("combat/trigger_bot", function()
	local trigger_distance = 14
	local mouse = players.LocalPlayer:GetMouse()
	local next_search = 0

	local trigger_bot = sections.Combat:create_toggle({
		name = "Trigger Bot",
		callback = function(enabled)
			if not enabled then
				utility.Misc.Events.Remove("Stepped", "TriggerBot")
				return
			end
			utility.Misc.Events.Add("Stepped", "TriggerBot", nil, function()
				if os.clock() < next_search then return end
				next_search = os.clock() + 0.05
				if not utility.Entity.IsAlive(players.LocalPlayer) then return end
				local entity = utility.Entity.Get.Distance(trigger_distance, "Angle", true, false, true, 120)
				if entity and mouse.Target and mouse.Target:IsDescendantOf(entity) then
					local tool = utility.Entity.Inventory.Character.Find("sword") or utility.Entity.Inventory.Character.Get()
					if not tool then return end
					tool:Activate()
				end
			end)
		end,
	})

	trigger_bot:create_slider({
		name = "Distance",
		min = 0,
		max = 16,
		default = 14,
		step = 1,
		format = "%.0f",
		callback = function(value)
			trigger_distance = value
		end,
	})
end)
utility.wrapper("entity/prevention", function()
	local prevention_enabled = false
	local afk_enabled = false
	local sit_enabled = false
	local fling_enabled = false
	local afk_connection = nil
	local fling_parts = {}
	local char_parts = {}
	local char_conns = {}

	local function track_character(character)
		local parts = char_parts[character]
		if parts then return parts end
		parts = {}
		for _, part in character:GetDescendants() do
			if part:IsA("BasePart") then
				table.insert(parts, part)
			end
		end
		char_parts[character] = parts
		char_conns[character] = character.DescendantAdded:Connect(function(descendant)
			if descendant:IsA("BasePart") and char_parts[character] then
				table.insert(char_parts[character], descendant)
			end
		end)
		return parts
	end

	local function apply_afk(enabled)
		if not enabled then
			if afk_connection then
				afk_connection:Disconnect()
				afk_connection = nil
			end
			return
		end
		if afk_connection then return end
		if getconnections then
			for _, connection in getconnections(players.LocalPlayer.Idled) do
				pcall(function()
					if connection.Disable then
						connection:Disable()
					elseif connection.Disconnect then
						connection:Disconnect()
					end
				end)
			end
		end
		afk_connection = players.LocalPlayer.Idled:Connect(function()
			local virtual_user = game:GetService("VirtualUser")
			virtual_user:CaptureController()
			virtual_user:ClickButton2(Vector2.new())
		end)
	end

	local function apply_sit(enabled)
		if not enabled then
			utility.Misc.Events.Remove("Stepped", "AntiSit")
			local local_player = players.LocalPlayer
			local humanoid = local_player.Character and local_player.Character:FindFirstChildOfClass("Humanoid")
			if humanoid then
				humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			end
			return
		end
		utility.Misc.Events.Add("Stepped", "AntiSit", 0, function()
			local local_player = players.LocalPlayer
			local humanoid = local_player.Character and local_player.Character:FindFirstChildOfClass("Humanoid")
			if not humanoid then return end
			humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
		end)
	end

	local function apply_fling(enabled)
		if not enabled then
			utility.Misc.Events.Remove("Stepped", "AntiFling")
			for part, collide in fling_parts do
				if part.Parent then
					part.CanCollide = collide
				end
			end
			table.clear(fling_parts)
			for _, connection in char_conns do
				connection:Disconnect()
			end
			table.clear(char_parts)
			table.clear(char_conns)
			return
		end
		utility.Misc.Events.Add("Stepped", "AntiFling", 0, function()
			local seen = {}
			for _, player in players:GetPlayers() do
				if player ~= players.LocalPlayer then
					local character = player.Character
					if character then
						seen[character] = true
						for _, part in track_character(character) do
							if fling_parts[part] == nil then
								fling_parts[part] = part.CanCollide
							end
							if part.CanCollide then
								part.CanCollide = false
							end
						end
					end
				end
			end
			for character in char_parts do
				if not seen[character] then
					local connection = char_conns[character]
					if connection then
						connection:Disconnect()
					end
					char_parts[character] = nil
					char_conns[character] = nil
				end
			end
		end)
	end

	local prevention = sections.Entity:create_toggle({
		name = "Prevention",
		callback = function(enabled)
			prevention_enabled = enabled
			apply_afk(enabled and afk_enabled)
			apply_sit(enabled and sit_enabled)
			apply_fling(enabled and fling_enabled)
		end,
	})

	prevention:create_mini_toggle({
		name = "Idle Guard",
		default = false,
		callback = function(value)
			afk_enabled = value
			if prevention_enabled then
				apply_afk(value)
			end
		end,
	})

	prevention:create_mini_toggle({
		name = "Anti Sit",
		default = false,
		callback = function(value)
			sit_enabled = value
			if prevention_enabled then
				apply_sit(value)
			end
		end,
	})

	prevention:create_mini_toggle({
		name = "Anti Fling",
		default = false,
		callback = function(value)
			fling_enabled = value
			if prevention_enabled then
				apply_fling(value)
			end
		end,
	})
end)
utility.wrapper("entity/flight", function()
	local flight_mode = "CFrame"
	local speed_mode = "Velocity"
	local horizontal_speed = 60
	local vertical_speed = 40
	local old_gravity = workspace.Gravity
	local old_y = nil
	local new_y = 0

	local function get_vertical(humanoid)
		if user_input_service:GetFocusedTextBox() then return 0 end
		local up = user_input_service:IsKeyDown(Enum.KeyCode.Space) or humanoid.Jump
		local down = user_input_service:IsKeyDown(Enum.KeyCode.LeftShift)
		return (up and 1 or 0) - (down and 1 or 0)
	end

	local horizontal = {
		CFrame = function(character, humanoid, root, move, dt)
			if move.Magnitude < 0.05 then return end
			local dest = move * math.max(horizontal_speed - humanoid.WalkSpeed, 0) * dt
			local ray = workspace:Raycast(root.Position, dest, utility.Entity.Get.Raycast(character, true))
			if ray then
				dest = (ray.Position + ray.Normal) - root.Position
			end
			root.CFrame = root.CFrame + dest
		end,
		Velocity = function(_, _, root, move)
			local velocity = root.AssemblyLinearVelocity
			root.AssemblyLinearVelocity = Vector3.new(move.X * horizontal_speed, velocity.Y, move.Z * horizontal_speed)
		end,
	}

	local vertical = {
		CFrame = function(_, _, root, value)
			if workspace.Gravity ~= 0 then
				old_gravity = workspace.Gravity
				workspace.Gravity = 0
			end
			if not old_y then
				old_y = root.Position.Y
				new_y = 0
			end
			if value > 0 then
				new_y += 0.8
			elseif value < 0 then
				new_y -= 0.8
			end
			local pos = root.Position
			root.CFrame = CFrame.new(pos.X, old_y + new_y, pos.Z) * root.CFrame.Rotation
		end,
		Velocity = function(_, _, root, value)
			if old_y then
				old_y = nil
				new_y = 0
				workspace.Gravity = old_gravity
			end
			local velocity = root.AssemblyLinearVelocity
			root.AssemblyLinearVelocity = Vector3.new(velocity.X, value * vertical_speed, velocity.Z)
		end,
	}

	local function apply_flight(character, humanoid, root, dt)
		local move = humanoid.MoveDirection
		horizontal[speed_mode](character, humanoid, root, move, dt)
		vertical[flight_mode](character, humanoid, root, get_vertical(humanoid), dt)
	end

	local flight = sections.Entity:create_toggle({
		name = "Flight",
		callback = function(enabled)
			flight_active = enabled
			if not enabled then
				utility.Misc.Events.Remove("Stepped", "Flight")
				if old_y then
					old_y = nil
					new_y = 0
					workspace.Gravity = old_gravity
				end
				return
			end
			local _, _, root = utility.Entity.Get.Character()
			if root then
				old_y = root.Position.Y
				new_y = 0
			end
			old_gravity = workspace.Gravity
			utility.Misc.Events.Add("Stepped", "Flight", nil, function(_, dt)
				local character, humanoid, r = utility.Entity.Get.Character()
				if not character then return end
				apply_flight(character, humanoid, r, dt)
			end)
		end,
	})

	flight:create_dropdown({
		name = "Float Mode",
		items = { "CFrame", "Velocity" },
		default = "CFrame",
		callback = function(value)
			flight_mode = value
			if value ~= "CFrame" and old_y then
				old_y = nil
				new_y = 0
				workspace.Gravity = old_gravity
			end
		end,
	})

	flight:create_dropdown({
		name = "Speed Mode",
		items = { "Velocity", "CFrame" },
		default = "Velocity",
		callback = function(value)
			speed_mode = value
		end,
	})

	flight:create_slider({
		name = "Horizontal Speed",
		min = 1,
		max = 150,
		default = 60,
		step = 1,
		format = "%.0f",
		callback = function(value)
			horizontal_speed = value
		end,
	})

	flight:create_slider({
		name = "Vertical Speed",
		min = 1,
		max = 150,
		default = 40,
		step = 1,
		format = "%.0f",
		callback = function(value)
			vertical_speed = value
		end,
	})
end)
utility.wrapper("entity/long_jump", function()
	local long_jump_mode = "Velocity"
	local jump_enabled = true
	local glide_enabled = false
	local long_jump_speed = 50
	local long_jump_steps = 8
	local steps_slider

	local function get_direction(humanoid, root)
		local move = humanoid.MoveDirection
		if move.Magnitude > 0.05 then return move.Unit end
		local look = Vector3.new(root.CFrame.LookVector.X, 0, root.CFrame.LookVector.Z)
		if look.Magnitude > 0.05 then return look.Unit end
		return nil
	end

	local methods = {
		Velocity = function(root, direction, state)
			if not state.launched or glide_enabled then
				local velocity = root.AssemblyLinearVelocity
				root.AssemblyLinearVelocity = Vector3.new(direction.X * long_jump_speed, velocity.Y, direction.Z * long_jump_speed)
			end
			state.launched = true
		end,
		CFrame = function(root, direction, state, dt)
			root.CFrame = root.CFrame + direction * long_jump_speed * dt
		end,
		["CFrame 2"] = function(root, direction, state, dt)
			state.step_timer = state.step_timer + dt
			if state.step_timer < 0.1 then return end
			state.step_timer = 0
			if state.steps < long_jump_steps then
				state.steps = state.steps + 1
				root.CFrame = root.CFrame + direction * long_jump_speed * 0.15
			elseif glide_enabled then
				root.CFrame = root.CFrame + direction * long_jump_speed * 0.15
			end
		end,
	}

	local long_jump

	long_jump = sections.Entity:create_toggle({
		name = "Long Jump",
		callback = function(enabled)
			if not enabled then
				utility.Misc.Events.Remove("Stepped", "LongJump")
				return
			end
			local character, humanoid, root = utility.Entity.Get.Character()
			local direction = character and get_direction(humanoid, root)
			if not direction then
				long_jump:set_enabled(false)
				return
			end
			if jump_enabled and humanoid.FloorMaterial ~= Enum.Material.Air then
				humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
			end
			local state = { started = os.clock(), launched = false, steps = 0, step_timer = 0 }
			local method = methods[long_jump_mode]
			utility.Misc.Events.Add("Stepped", "LongJump", nil, function(_, dt)
				local current_character, current_humanoid, current_root = utility.Entity.Get.Character()
				if not current_character or current_humanoid ~= humanoid then
					long_jump:set_enabled(false)
					return
				end
				local elapsed = os.clock() - state.started
				if elapsed > 3.5 or (elapsed > 0.25 and current_humanoid.FloorMaterial ~= Enum.Material.Air) then
					long_jump:set_enabled(false)
					return
				end
				method(current_root, direction, state, dt)
			end)
		end,
	})

	long_jump:create_dropdown({
		name = "Mode",
		items = { "Velocity", "CFrame", "CFrame 2" },
		default = "Velocity",
		fire_initial = false,
		callback = function(value)
			long_jump_mode = value
			if steps_slider then
				steps_slider:set_visible(value == "CFrame 2")
			end
		end,
	})

	long_jump:create_mini_toggle({
		name = "Jump",
		default = true,
		callback = function(value)
			jump_enabled = value
		end,
	})

	long_jump:create_mini_toggle({
		name = "Glide",
		default = false,
		callback = function(value)
			glide_enabled = value
		end,
	})

	long_jump:create_slider({
		name = "Speed",
		min = 1,
		max = 150,
		default = 50,
		step = 1,
		format = "%.0f",
		callback = function(value)
			long_jump_speed = value
		end,
	})

	steps_slider = long_jump:create_slider({
		name = "Steps",
		min = 1,
		max = 20,
		default = 8,
		step = 1,
		format = "%.0f",
		fire_initial = false,
		callback = function(value)
			long_jump_steps = value
		end,
	})
	steps_slider:set_visible(false)
end)
utility.wrapper("entity/phase", function()
	local phase_mode = "Collision"
	local wall_size = 8
	local modified = {}
	local overlap_params = OverlapParams.new()
	overlap_params.FilterType = Enum.RaycastFilterType.Exclude

	local function restore_collision()
		for part, collide in modified do
			if part.Parent then
				part.CanCollide = collide
			end
		end
		table.clear(modified)
	end

	local function collision_phase(character, humanoid, root)
		local hip_height = utility.Entity.Get.HipHeight(humanoid, root)
		overlap_params.FilterDescendantsInstances = { character }
		local center = root.Position + Vector3.new(0, hip_height * 0.4, 0)
		local size = root.Size + Vector3.new(6, hip_height * 1.8, 6)
		local parts = workspace:GetPartBoundsInBox(CFrame.new(center), size, overlap_params)
		local inside = {}
		for _, part in parts do
			inside[part] = true
			if part.CanCollide then
				modified[part] = true
				part.CanCollide = false
			end
		end
		for part, collide in modified do
			if not inside[part] then
				modified[part] = nil
				if part.Parent then
					part.CanCollide = collide
				end
			end
		end
	end

	local function wall_thickness(part, normal)
		local axis = math.abs(normal.X) > math.abs(normal.Z) and "X" or "Z"
		return part.Size[axis]
	end

	local function cframe_phase(character, humanoid, root, head)
		local move = humanoid.MoveDirection
		if move.Magnitude < 0.05 then return end
		overlap_params.FilterDescendantsInstances = utility.Entity.Get.Filter(character)
		local ray = workspace:Raycast(head.Position, move.Unit * 1.1, utility.Entity.Get.Raycast(character, true, true))
		if not ray then return end
		local thickness = wall_thickness(ray.Instance, ray.Normal)
		if thickness > wall_size then return end
		local dest = root.CFrame + ray.Normal * -(thickness + root.Size.X / 1.5)
		if #workspace:GetPartBoundsInBox(dest, Vector3.one, overlap_params) > 0 then return end
		root.CFrame = dest
	end

	local function velocity_phase(character, humanoid, root, dt)
		local move = humanoid.MoveDirection
		if move.Magnitude < 0.05 then return end
		local direction = move.Unit
		overlap_params.FilterDescendantsInstances = utility.Entity.Get.Filter(character)
		local center = root.Position + direction * 1.6
		local parts = workspace:GetPartBoundsInBox(CFrame.new(center), root.Size + Vector3.new(2, 2, 2), overlap_params)
		local blocked = false
		for _, part in parts do
			if part.CanCollide and math.min(part.Size.X, part.Size.Z) <= wall_size then
				blocked = true
				break
			end
		end
		if not blocked then return end
		root.CFrame = root.CFrame + direction * 6 * dt
	end

	local methods = {
		Collision = collision_phase,
		CFrame = cframe_phase,
		Velocity = velocity_phase,
	}

	local phase = sections.Entity:create_toggle({
		name = "Phase",
		callback = function(enabled)
			if not enabled then
				utility.Misc.Events.Remove("RenderStepped", "Phase")
				restore_collision()
				return
			end
			utility.Misc.Events.Add("RenderStepped", "Phase", nil, function(dt)
				local character, humanoid, root, head = utility.Entity.Get.Character()
				if not character or not head then return end
				methods[phase_mode](character, humanoid, root, head, dt)
			end)
		end,
	})

	local wall_size_slider

	phase:create_dropdown({
		name = "Mode",
		items = { "Collision", "CFrame", "Velocity" },
		default = "Collision",
		fire_initial = false,
		callback = function(value)
			phase_mode = value
			restore_collision()
			if wall_size_slider then
				wall_size_slider:set_visible(value ~= "Collision")
			end
		end,
	})

	wall_size_slider = phase:create_slider({
		name = "Wall Size",
		min = 1,
		max = 20,
		default = 8,
		step = 1,
		format = "%.0f",
		fire_initial = false,
		callback = function(value)
			wall_size = value
		end,
	})
	wall_size_slider:set_visible(false)
end)
utility.wrapper("entity/step", function()
	local step_speed = 28
	local step_mode = "Velocity"

	local function velocity_step(character, humanoid, root)
		local move = humanoid.MoveDirection
		if move.Magnitude < 0.05 then return end
		local origin = root.Position - Vector3.new(0, humanoid.HipHeight, 0)
		local result = workspace:Raycast(origin, move.Unit * 1.8, utility.Entity.Get.Raycast(character, false))
		if not result then return end
		local velocity = root.AssemblyLinearVelocity
		root.AssemblyLinearVelocity = Vector3.new(velocity.X, step_speed, velocity.Z)
	end

	local function cframe_step(character, humanoid, root)
		local move = humanoid.MoveDirection
		if move.Magnitude < 0.05 then return end
		local direction = move.Unit
		local origin = root.Position - Vector3.new(0, humanoid.HipHeight, 0)
		local params = utility.Entity.Get.Raycast(character, false)
		local wall = workspace:Raycast(origin, direction * 2.5, params)
		if not wall then return end
		local top = workspace:Raycast(Vector3.new(wall.Position.X, root.Position.Y + step_speed, wall.Position.Z) + direction * 0.6, Vector3.new(0, -(step_speed + 8), 0), params)
		if not top then return end
		local hip_height = utility.Entity.Get.HipHeight(humanoid, root)
		local delta = (top.Position.Y + hip_height) - root.Position.Y
		if delta < 0.2 or delta > step_speed then return end
		root.CFrame = CFrame.new(top.Position.X, top.Position.Y + hip_height, top.Position.Z) * root.CFrame.Rotation
	end

	local methods = {
		Velocity = velocity_step,
		CFrame = cframe_step,
	}

	local step = sections.Entity:create_toggle({
		name = "Step",
		callback = function(enabled)
			if not enabled then
				utility.Misc.Events.Remove("RenderStepped", "Step")
				return
			end
			utility.Misc.Events.Add("RenderStepped", "Step", nil, function()
				local character, humanoid, root = utility.Entity.Get.Character()
				if not character then return end
				methods[step_mode](character, humanoid, root)
			end)
		end,
	})

	step:create_dropdown({
		name = "Mode",
		items = { "Velocity", "CFrame" },
		default = "Velocity",
		callback = function(value)
			step_mode = value
		end,
	})

	step:create_slider({
		name = "Speed",
		min = 10,
		max = 60,
		default = 28,
		step = 1,
		format = "%.0f",
		callback = function(value)
			step_speed = value
		end,
	})
end)
utility.wrapper("entity/speed", function()
	local speed_mode = "Velocity"
	local speed_value = 50
	local always_jump = false

	local function velocity_speed(_, humanoid, root)
		local move = humanoid.MoveDirection
		local velocity = root.AssemblyLinearVelocity
		root.AssemblyLinearVelocity = Vector3.new(move.X * speed_value, velocity.Y, move.Z * speed_value)
	end

	local function cframe_speed(character, humanoid, root, dt)
		local move = humanoid.MoveDirection
		if move.Magnitude < 0.05 then return end
		local dest = move * math.max(speed_value - humanoid.WalkSpeed, 0) * dt
		local ray = workspace:Raycast(root.Position, dest, utility.Entity.Get.Raycast(character, true))
		if ray then
			dest = (ray.Position + ray.Normal) - root.Position
		end
		root.CFrame = root.CFrame + dest
	end

	local methods = {
		Velocity = velocity_speed,
		CFrame = cframe_speed,
	}

	local speed = sections.Entity:create_toggle({
		name = "Speed",
		callback = function(enabled)
			if not enabled then
				utility.Misc.Events.Remove("Stepped", "Speed")
				return
			end
			utility.Misc.Events.Add("Stepped", "Speed", nil, function(_, dt)
				if flight_active then return end
				local character, humanoid, root = utility.Entity.Get.Character()
				if not character then return end
				methods[speed_mode](character, humanoid, root, dt)
				if always_jump and humanoid.FloorMaterial ~= Enum.Material.Air then
					humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
				end
			end)
		end,
	})

	speed:create_dropdown({
		name = "Mode",
		items = { "Velocity", "CFrame" },
		default = "Velocity",
		callback = function(value)
			speed_mode = value
		end,
	})

	speed:create_slider({
		name = "Speed",
		min = 1,
		max = 150,
		default = 50,
		step = 1,
		format = "%.0f",
		callback = function(value)
			speed_value = value
		end,
	})

	speed:create_mini_toggle({
		name = "Always Jump",
		default = false,
		callback = function(value)
			always_jump = value
		end,
	})
end)
utility.wrapper("visuals/ambience", function()
	local ambience_values = {
		ClockTime = 14,
		Brightness = 2,
		ExposureCompensation = 0,
		FogStart = 0,
		FogEnd = 1000,
		EnvironmentDiffuseScale = 1,
		EnvironmentSpecularScale = 1,
		Ambient = Color3.fromHex("FFFFFF"),
		OutdoorAmbient = Color3.fromHex("FFFFFF"),
		FogColor = Color3.fromHex("C8C8C8"),
	}
	local original = {}
	local ambience_enabled = false

	local function apply()
		if not ambience_enabled then return end
		for property, value in ambience_values do
			lighting[property] = value
		end
	end

	local function set_value(property, value)
		ambience_values[property] = value
		apply()
	end

	local ambience = sections.Visuals:create_toggle({
		name = "Ambience",
		callback = function(enabled)
			ambience_enabled = enabled
			if not enabled then
				utility.Misc.Events.Remove("Heartbeat", "Ambience")
				for property, value in original do
					lighting[property] = value
				end
				table.clear(original)
				return
			end
			for property in ambience_values do
				original[property] = lighting[property]
			end
			apply()
			utility.Misc.Events.Add("Heartbeat", "Ambience", 0.5, apply)
		end,
	})

	ambience:create_slider({
		name = "Clock Time",
		min = 0,
		max = 24,
		default = 14,
		step = 0.5,
		format = "%.1f",
		callback = function(value)
			set_value("ClockTime", value)
		end,
	})

	ambience:create_slider({
		name = "Brightness",
		min = 0,
		max = 10,
		default = 2,
		step = 0.1,
		format = "%.1f",
		callback = function(value)
			set_value("Brightness", value)
		end,
	})

	ambience:create_slider({
		name = "Exposure",
		min = -3,
		max = 3,
		default = 0,
		step = 0.1,
		format = "%.1f",
		callback = function(value)
			set_value("ExposureCompensation", value)
		end,
	})

	ambience:create_slider({
		name = "Fog Start",
		min = 0,
		max = 1000,
		default = 0,
		step = 1,
		format = "%.0f",
		callback = function(value)
			set_value("FogStart", value)
		end,
	})

	ambience:create_slider({
		name = "Fog End",
		min = 0,
		max = 10000,
		default = 1000,
		step = 10,
		format = "%.0f",
		callback = function(value)
			set_value("FogEnd", value)
		end,
	})

	ambience:create_slider({
		name = "Diffuse Scale",
		min = 0,
		max = 1,
		default = 1,
		step = 0.05,
		format = "%.2f",
		callback = function(value)
			set_value("EnvironmentDiffuseScale", value)
		end,
	})

	ambience:create_slider({
		name = "Specular Scale",
		min = 0,
		max = 1,
		default = 1,
		step = 0.05,
		format = "%.2f",
		callback = function(value)
			set_value("EnvironmentSpecularScale", value)
		end,
	})

	ambience:create_color_picker({
		name = "Ambient",
		default = "FFFFFF",
		callback = function(value)
			set_value("Ambient", value)
		end,
	})

	ambience:create_color_picker({
		name = "Outdoor Ambient",
		default = "FFFFFF",
		callback = function(value)
			set_value("OutdoorAmbient", value)
		end,
	})

	ambience:create_color_picker({
		name = "Fog Color",
		default = "C8C8C8",
		callback = function(value)
			set_value("FogColor", value)
		end,
	})
end)
utility.wrapper("visuals/camera", function()
	local camera_fov = 80
	local camera_enabled = false
	local noclip_enabled = false
	local noclip_patched = false
	local original_fov = nil

	local function set_noclip(enabled)
		local sc = (debug and debug.setconstant) or setconstant
		local gc = (debug and debug.getconstants) or getconstants
		if not sc or not getgc or not gc then
			ui:notify("warning", "Camera No Clip", "Unsupported executor", "Missing setconstant or getconstants", 3)
			return false
		end
		local player_scripts = players.LocalPlayer:FindFirstChild("PlayerScripts")
		local player_module = player_scripts and player_scripts:FindFirstChild("PlayerModule")
		local camera_module = player_module and player_module:FindFirstChild("CameraModule")
		local zoom_controller = camera_module and camera_module:FindFirstChild("ZoomController")
		local popper = zoom_controller and zoom_controller:FindFirstChild("Popper")
		if not popper then
			ui:notify("warning", "Camera No Clip", "Camera module not found", "Try again in game", 3)
			return false
		end
		for _, func in pairs(getgc()) do
			if type(func) == "function" then
				local ok, env = pcall(getfenv, func)
				if ok and env.script == popper then
					for index, constant in pairs(gc(func)) do
						if tonumber(constant) == 0.25 then
							sc(func, index, 0)
						elseif tonumber(constant) == 0 then
							sc(func, index, 0.25)
						end
					end
				end
			end
		end
		noclip_patched = enabled
		return true
	end

	local camera_toggle = sections.Visuals:create_toggle({
		name = "Camera",
		callback = function(enabled)
			camera_enabled = enabled
			if not enabled then
				utility.Misc.Events.Remove("RenderStepped", "Camera")
				local current_camera = workspace.CurrentCamera
				if current_camera and original_fov then
					current_camera.FieldOfView = original_fov
				end
				original_fov = nil
				if noclip_patched then
					set_noclip(false)
				end
				return
			end
			local current_camera = workspace.CurrentCamera
			if current_camera then
				original_fov = current_camera.FieldOfView
			end
			utility.Misc.Events.Add("RenderStepped", "Camera", nil, function()
				local cam = workspace.CurrentCamera
				if cam then
					cam.FieldOfView = camera_fov
				end
			end)
			if noclip_enabled and not noclip_patched then
				set_noclip(true)
			end
		end,
	})

	camera_toggle:create_slider({
		name = "FOV",
		min = 60,
		max = 120,
		default = 80,
		step = 1,
		format = "%.0f",
		callback = function(value)
			camera_fov = value
		end,
	})

	camera_toggle:create_mini_toggle({
		name = "No Clip",
		default = false,
		callback = function(value)
			noclip_enabled = value
			if not camera_enabled then return end
			if value and not noclip_patched then
				if not set_noclip(true) then
					noclip_enabled = false
				end
			elseif not value and noclip_patched then
				set_noclip(false)
			end
		end,
	})
end)
utility.wrapper("visuals/chams", function()
	local chams_style = "Outline"
	local chams_color = Color3.fromHex("B8A4F8")
	local entries = {}

	local function apply_style(highlight)
		highlight.FillColor = chams_color
		highlight.OutlineColor = chams_color
		highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		if chams_style == "Filled" then
			highlight.FillTransparency = 0.5
			highlight.OutlineTransparency = 0
		elseif chams_style == "Glow" then
			highlight.FillTransparency = 0.35
			highlight.OutlineTransparency = 0
		else
			highlight.FillTransparency = 1
			highlight.OutlineTransparency = 0
		end
	end

	local function clear_chams()
		for _, entry in entries do
			entry.highlight:Destroy()
		end
		table.clear(entries)
	end

	local function update()
		local local_player = players.LocalPlayer
		local seen = {}
		local function apply_entry(key, character)
			seen[key] = true
			local entry = entries[key]
			if not entry or entry.character ~= character or not entry.highlight.Parent then
				if entry then entry.highlight:Destroy() end
				local highlight = Instance.new("Highlight")
				highlight.Adornee = character
				highlight.Parent = character
				entry = { character = character, highlight = highlight }
				entries[key] = entry
			end
			if entry.style ~= chams_style or entry.color ~= chams_color then
				apply_style(entry.highlight)
				entry.style = chams_style
				entry.color = chams_color
			end
		end

		for _, player in players:GetPlayers() do
			if player ~= local_player and utility.Entity.IsAlive(player) then
				apply_entry(player, player.Character)
			end
		end

		for _, model in workspace:QueryDescendants("Model:has(> Humanoid)") do
			if model ~= local_player.Character and not players:GetPlayerFromCharacter(model) and utility.Entity.IsAlive(model) then
				if not (ui.is_bot and ui.is_bot(model)) then
					apply_entry(model, model)
				end
			end
		end
		for player, entry in entries do
			if not seen[player] then
				entry.highlight:Destroy()
				entries[player] = nil
			end
		end
	end

	local chams = sections.Visuals:create_toggle({
		name = "Chams",
		callback = function(enabled)
			if not enabled then
				utility.Misc.Events.Remove("RenderStepped", "Chams")
				clear_chams()
				return
			end
			utility.Misc.Events.Add("RenderStepped", "Chams", nil, update)
		end,
	})

	chams:create_dropdown({
		name = "Style",
		items = { "Outline", "Filled", "Glow" },
		default = "Outline",
		callback = function(value)
			chams_style = value
		end,
	})

	chams:create_color_picker({
		name = "Fill Color",
		default = "B8A4F8",
		callback = function(value)
			chams_color = value
		end,
	})
end)
utility.wrapper("visuals/esp", function()
	local esp_color = Color3.fromHex("F2A6B8")
	local show_boxes = true
	local show_names = true
	local show_distance = false
	local show_tracers = false
	local objects = {}
	local screen_gui = nil

	local function ensure_gui()
		if screen_gui and screen_gui.Parent then return screen_gui end
		screen_gui = Instance.new("ScreenGui")
		screen_gui.Name = "CatgirlESP"
		screen_gui.ResetOnSpawn = false
		screen_gui.IgnoreGuiInset = true
		screen_gui.DisplayOrder = 5
		screen_gui.Parent = players.LocalPlayer:FindFirstChild("PlayerGui")
		return screen_gui
	end

	local function create_element(class_name, props)
		local element = Instance.new(class_name)
		for key, value in props do
			element[key] = value
		end
		element.Parent = screen_gui
		return element
	end

	local function get_objects(player)
		if objects[player] then return objects[player] end
		local entry = {}
		entry.box = create_element("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 1,
			Visible = false,
		})
		entry.name = create_element("TextLabel", {
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			TextSize = 13,
			TextStrokeTransparency = 0.6,
			TextStrokeColor3 = Color3.new(0, 0, 0),
			TextXAlignment = Enum.TextXAlignment.Center,
			Size = UDim2.fromOffset(160, 16),
			Visible = false,
		})
		entry.distance = create_element("TextLabel", {
			BackgroundTransparency = 1,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextStrokeTransparency = 0.6,
			TextStrokeColor3 = Color3.new(0, 0, 0),
			TextXAlignment = Enum.TextXAlignment.Center,
			Size = UDim2.fromOffset(100, 14),
			Visible = false,
		})
		entry.tracer = create_element("Frame", {
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Size = UDim2.fromOffset(0, 1),
			Visible = false,
		})
		objects[player] = entry
		return entry
	end

	local function hide_entry(entry)
		entry.box.Visible = false
		entry.name.Visible = false
		entry.distance.Visible = false
		entry.tracer.Visible = false
	end

	local function clear_objects()
		for _, entry in objects do
			for _, element in entry do
				element:Destroy()
			end
		end
		table.clear(objects)
	end

	local function set_line(frame, from, to)
		local delta = to - from
		local length = delta.Magnitude
		frame.Size = UDim2.fromOffset(length, 1)
		frame.Position = UDim2.fromOffset((from.X + to.X) * 0.5, (from.Y + to.Y) * 0.5)
		frame.Rotation = math.deg(math.atan2(delta.Y, delta.X))
	end

	local function update()
		local local_player = players.LocalPlayer
		local camera = workspace.CurrentCamera
		if not camera then return end
		local viewport = camera.ViewportSize
		local seen = {}

		local function draw_entry(key, label, humanoid, root, head)
			local hip_height = utility.Entity.Get.HipHeight(humanoid, root)
			local top_point, top_on = camera:WorldToViewportPoint(head.Position + Vector3.new(0, head.Size.Y * 0.5 + 0.25, 0))
			local bottom_point, bottom_on = camera:WorldToViewportPoint(root.Position - Vector3.new(0, hip_height, 0))
			local height = bottom_point.Y - top_point.Y
			if top_on and bottom_on and height > 1 then
				seen[key] = true
				local entry = get_objects(key)
				local width = math.max(height * 0.55, 4)
				local center_x = (top_point.X + bottom_point.X) * 0.5

				entry.box.Position = UDim2.fromOffset(center_x - width * 0.5, top_point.Y)
				entry.box.Size = UDim2.fromOffset(width, height)
				entry.box.BorderColor3 = esp_color
				entry.box.Visible = show_boxes

				entry.name.Text = label
				entry.name.Position = UDim2.fromOffset(center_x - 80, top_point.Y - 18)
				entry.name.TextColor3 = esp_color
				entry.name.Visible = show_names

				entry.distance.Text = tostring(math.floor((root.Position - camera.CFrame.Position).Magnitude)) .. " studs"
				entry.distance.Position = UDim2.fromOffset(center_x - 50, bottom_point.Y + 2)
				entry.distance.TextColor3 = esp_color
				entry.distance.Visible = show_distance

				set_line(entry.tracer, Vector2.new(viewport.X * 0.5, viewport.Y), Vector2.new(center_x, bottom_point.Y))
				entry.tracer.BackgroundColor3 = esp_color
				entry.tracer.Visible = show_tracers
			end
		end

		for _, player in players:GetPlayers() do
			if player ~= local_player then
				local character, humanoid, root, head = utility.Entity.Get.Character(player)
				if head then
					draw_entry(player, player.DisplayName ~= "" and player.DisplayName or player.Name, humanoid, root, head)
				end
			end
		end

		for _, model in workspace:QueryDescendants("Model:has(> Humanoid)") do
			if model ~= local_player.Character and not players:GetPlayerFromCharacter(model) and utility.Entity.IsAlive(model) then
				if not (ui.is_bot and ui.is_bot(model)) then
					local hum = model:FindFirstChildOfClass("Humanoid")
					local root = model.PrimaryPart or model:FindFirstChild("HumanoidRootPart")
					local head = model:FindFirstChild("Head")
					if hum and root and head then
						draw_entry(model, model.Name, hum, root, head)
					end
				end
			end
		end

		for player, entry in objects do
			if not seen[player] then
				hide_entry(entry)
			end
		end
	end

	local esp = sections.Visuals:create_toggle({
		name = "ESP",
		callback = function(enabled)
			if not enabled then
				utility.Misc.Events.Remove("RenderStepped", "ESP")
				clear_objects()
				if screen_gui then
					screen_gui:Destroy()
					screen_gui = nil
				end
				return
			end
			ensure_gui()
			utility.Misc.Events.Add("RenderStepped", "ESP", nil, update)
		end,
	})

	esp:create_mini_toggle({
		name = "Boxes",
		default = true,
		callback = function(value)
			show_boxes = value
		end,
	})

	esp:create_mini_toggle({
		name = "Names",
		default = true,
		callback = function(value)
			show_names = value
		end,
	})

	esp:create_mini_toggle({
		name = "Distance",
		default = false,
		callback = function(value)
			show_distance = value
		end,
	})

	esp:create_mini_toggle({
		name = "Tracers",
		default = false,
		callback = function(value)
			show_tracers = value
		end,
	})

	esp:create_color_picker({
		name = "ESP Color",
		default = "F2A6B8",
		callback = function(value)
			esp_color = value
		end,
	})
end)
utility.wrapper("visuals/freecam", function()
	local freecam_speed = 50
	local saved_behavior = nil
	local action_name = "CatgirlFreecam"

	local function move_freecam(dt)
		local current_camera = workspace.CurrentCamera
		if not current_camera then return end
		if user_input_service:GetFocusedTextBox() then return end
		local delta = user_input_service:GetMouseDelta()
		local rotation = current_camera.CFrame.Rotation
		if delta.X ~= 0 or delta.Y ~= 0 then
			rotation = rotation * CFrame.Angles(-delta.Y * 0.003, -delta.X * 0.003, 0)
		end
		local forward = (user_input_service:IsKeyDown(Enum.KeyCode.W) and 1 or 0) - (user_input_service:IsKeyDown(Enum.KeyCode.S) and 1 or 0)
		local side = (user_input_service:IsKeyDown(Enum.KeyCode.D) and 1 or 0) - (user_input_service:IsKeyDown(Enum.KeyCode.A) and 1 or 0)
		local vertical = (user_input_service:IsKeyDown(Enum.KeyCode.Space) and 1 or 0) - (user_input_service:IsKeyDown(Enum.KeyCode.LeftShift) and 1 or 0)
		local direction = rotation.RightVector * side + rotation.LookVector * forward + Vector3.new(0, vertical, 0)
		local position = current_camera.CFrame.Position + direction * freecam_speed * dt
		current_camera.CFrame = CFrame.new(position) * rotation
	end

	local freecam = sections.Visuals:create_toggle({
		name = "Freecam",
		callback = function(enabled)
			if not enabled then
				utility.Misc.Events.Remove("RenderStepped", "Freecam")
				pcall(function()
					context_action_service:UnbindAction(action_name)
				end)
				user_input_service.MouseBehavior = saved_behavior or Enum.MouseBehavior.Default
				user_input_service.MouseIconEnabled = true
				local current_camera = workspace.CurrentCamera
				if current_camera then
					current_camera.CameraType = Enum.CameraType.Custom
				end
				return
			end
			local current_camera = workspace.CurrentCamera
			if not current_camera then return end
			saved_behavior = user_input_service.MouseBehavior
			current_camera.CameraType = Enum.CameraType.Scriptable
			user_input_service.MouseBehavior = Enum.MouseBehavior.LockCenter
			user_input_service.MouseIconEnabled = false
			utility.Misc.Events.Add("RenderStepped", "Freecam", nil, move_freecam)
			pcall(function()
				context_action_service:BindActionAtPriority(action_name, function()
					return Enum.ContextActionResult.Sink
				end, false, Enum.ContextActionPriority.High.Value, Enum.KeyCode.W, Enum.KeyCode.A, Enum.KeyCode.S, Enum.KeyCode.D, Enum.KeyCode.Space, Enum.KeyCode.LeftShift)
			end)
		end,
	})

	freecam:create_slider({
		name = "Speed",
		min = 1,
		max = 150,
		default = 50,
		step = 1,
		format = "%.0f",
		callback = function(value)
			freecam_speed = value
		end,
	})
end)
utility.wrapper("visuals/fullbright", function()
	local original = nil

	local function apply()
		lighting.Brightness = 3
		lighting.Ambient = Color3.new(1, 1, 1)
		lighting.OutdoorAmbient = Color3.new(1, 1, 1)
	end

	sections.Visuals:create_toggle({
		name = "Fullbright",
		callback = function(enabled)
			if not enabled then
				utility.Misc.Events.Remove("Heartbeat", "Fullbright")
				if original then
					for property, value in original do
						lighting[property] = value
					end
					original = nil
				end
				return
			end
			original = {
				Brightness = lighting.Brightness,
				Ambient = lighting.Ambient,
				OutdoorAmbient = lighting.OutdoorAmbient,
			}
			apply()
			utility.Misc.Events.Add("Heartbeat", "Fullbright", 0.5, apply)
		end,
	})
end)
utility.wrapper("world/anti_void", function()
	local anti_void_method = "CFrame"
	local position_mode = "Auto"
	local custom_y = -100
	local visualize = false
	local last_pos = nil
	local last_trigger = 0
	local visual_part = nil
	local threshold_slider

	local function get_threshold(root)
		if position_mode == "Custom" then return custom_y end
		local base_y = last_pos and last_pos.Y or root.Position.Y
		return base_y - 60
	end

	local function update_visual(root, threshold)
		if not visualize then
			if visual_part then
				visual_part:Destroy()
				visual_part = nil
			end
			return
		end
		if not visual_part or not visual_part.Parent then
			visual_part = Instance.new("Part")
			visual_part.Size = Vector3.new(2048, 0.5, 2048)
			visual_part.Anchored = true
			visual_part.CanCollide = false
			visual_part.CanQuery = false
			visual_part.CanTouch = false
			visual_part.CastShadow = false
			visual_part.Material = Enum.Material.ForceField
			local accent = Color3.fromHex("F2A6B8")
			if ui.theme and ui.theme.accent then
				if typeof(ui.theme.accent) == "Color3" then
					accent = ui.theme.accent
				elseif type(ui.theme.accent) == "string" then
					local ok, c = pcall(Color3.fromHex, ui.theme.accent)
					if ok then accent = c end
				end
			end
			visual_part.Color = accent
			visual_part.Transparency = 0.65
			visual_part.Parent = workspace
		end
		visual_part.Position = Vector3.new(root.Position.X, threshold, root.Position.Z)
	end

	local methods = {
		Velocity = function(root, target)
			local gravity = workspace.Gravity > 0 and workspace.Gravity or 196.2
			local height = math.max(target.Y - root.Position.Y, 0) + 1
			local velocity = root.AssemblyLinearVelocity
			root.AssemblyLinearVelocity = Vector3.new(velocity.X, math.sqrt(2 * gravity * height), velocity.Z)
		end,
		CFrame = function(root, target)
			root.CFrame = CFrame.new(target + Vector3.new(0, 3, 0)) * root.CFrame.Rotation
		end,
		Tween = function(root, target)
			tween_service:Create(root, TweenInfo.new(0.25), { CFrame = CFrame.new(target + Vector3.new(0, 3, 0)) * root.CFrame.Rotation }):Play()
		end,
	}

	local anti_void = sections.World:create_toggle({
		name = "Anti Void",
		callback = function(enabled)
			if not enabled then
				utility.Misc.Events.Remove("RenderStepped", "AntiVoid")
				if visual_part then
					visual_part:Destroy()
					visual_part = nil
				end
				last_pos = nil
				return
			end
			utility.Misc.Events.Add("RenderStepped", "AntiVoid", nil, function()
				local character, humanoid, root = utility.Entity.Get.Character()
				if not character then return end
				if humanoid.FloorMaterial ~= Enum.Material.Air then
					last_pos = root.Position
				end
				local threshold = get_threshold(root)
				update_visual(root, threshold)
				if os.clock() - last_trigger < 0.5 then return end
				if root.Position.Y <= threshold then
					last_trigger = os.clock()
					local target = last_pos or Vector3.new(root.Position.X, threshold + 60, root.Position.Z)
					methods[anti_void_method](root, target)
				end
			end)
		end,
	})

	anti_void:create_dropdown({
		name = "Method",
		items = { "Velocity", "CFrame", "Tween" },
		default = "CFrame",
		callback = function(value)
			anti_void_method = value
		end,
	})

	anti_void:create_dropdown({
		name = "Position",
		items = { "Auto", "Custom" },
		default = "Auto",
		fire_initial = false,
		callback = function(value)
			position_mode = value
			if threshold_slider then
				threshold_slider:set_visible(value == "Custom")
			end
		end,
	})

	threshold_slider = anti_void:create_slider({
		name = "Threshold Y",
		min = -500,
		max = 500,
		default = -100,
		step = 1,
		format = "%.0f",
		fire_initial = false,
		callback = function(value)
			custom_y = value
		end,
	})
	threshold_slider:set_visible(false)

	anti_void:create_mini_toggle({
		name = "Visualize",
		default = false,
		callback = function(value)
			visualize = value
		end,
	})
end)
utility.wrapper("world/click_tp", function()
	local click_tp_mode = "CFrame"
	local mouse = players.LocalPlayer:GetMouse()

	local function teleport_to_mouse()
		local character, humanoid, root = utility.Entity.Get.Character()
		if not character then return end
		local ray = mouse.UnitRay
		local result = workspace:Raycast(ray.Origin, ray.Direction * 1000, utility.Entity.Get.Raycast(character, true))
		if not result then return end
		local target = result.Position + Vector3.new(0, utility.Entity.Get.HipHeight(humanoid, root), 0)
		local target_cframe = CFrame.new(target) * root.CFrame.Rotation
		if click_tp_mode == "Tween" then
			tween_service:Create(root, TweenInfo.new(0.25), { CFrame = target_cframe }):Play()
		else
			root.CFrame = target_cframe
		end
	end

	local click_tp = sections.World:create_toggle({
		name = "Click TP",
		auto_disable = true,
		callback = function(enabled)
			if enabled then
				teleport_to_mouse()
			end
		end,
	})

	click_tp:create_dropdown({
		name = "Mode",
		items = { "CFrame", "Tween" },
		default = "CFrame",
		callback = function(value)
			click_tp_mode = value
		end,
	})
end)
utility.wrapper("world/server", function()
	local function server_hop()
		local place_id = game.PlaceId
		local ok, response = pcall(function()
			return http_service:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. place_id .. "/servers/Public?sortOrder=Asc&limit=100"))
		end)
		if not ok or type(response) ~= "table" or type(response.data) ~= "table" then
			ui:notify("warning", "Server Hop", "Could not fetch servers", "Try again later", 3)
			return
		end
		for _, server in response.data do
			if server.id ~= game.JobId and server.playing < server.maxPlayers then
				local teleported = pcall(function()
					teleport_service:TeleportToPlaceInstance(place_id, server.id, players.LocalPlayer)
				end)
				if teleported then return end
			end
		end
		ui:notify("warning", "Server Hop", "No open server found", "Try again later", 3)
	end

	local server = sections.World:create_toggle({
		name = "Server",
		auto_disable = true,
	})

	local rejoin

	rejoin = server:create_mini_toggle({
		name = "Rejoin",
		default = false,
		callback = function(enabled)
			if not enabled then return end
			rejoin:set(false, true)
			local ok = pcall(function()
				teleport_service:Teleport(game.PlaceId, players.LocalPlayer)
			end)
			if not ok then
				ui:notify("warning", "Rejoin", "Teleport failed", "Try again later", 3)
			end
		end,
	})

	local server_hop_toggle

	server_hop_toggle = server:create_mini_toggle({
		name = "Server Hop",
		default = false,
		callback = function(enabled)
			if not enabled then return end
			server_hop_toggle:set(false, true)
			server_hop()
		end,
	})
end)

utility.wrapper("entity/debugger", function()
	local logs = {}
	local start_time = 0
	local air_start = nil
	local last_jump = nil
	local next_sample = 0
	local next_flush = 0
	local last_state = nil

	local function flush_file()
		if type(writefile) ~= "function" then return end
		if type(makefolder) == "function" then
			if type(isfolder) ~= "function" or not isfolder("catgirl") then
				pcall(makefolder, "catgirl")
			end
		end
		pcall(writefile, "catgirl/analysis.txt", table.concat(logs, "\n"))
	end

	sections.Entity:create_toggle({
		name = "Debugger",
		callback = function(enabled)
			if not enabled then
				utility.Misc.Events.Remove("Heartbeat", "EntityDebugger")
				if #logs > 0 then
					logs[#logs + 1] = string.format("[%.2fs] --- DEBUGGER STOPPED (%d samples) ---", os.clock() - start_time, #logs)
					flush_file()
				end
				return
			end
			table.clear(logs)
			start_time = os.clock()
			air_start = nil
			last_jump = nil
			next_sample = 0
			next_flush = 0
			last_state = nil
			logs[#logs + 1] = "=== Catgirl Client Movement Analysis ==="
			logs[#logs + 1] = string.format("PlaceId: %s | Gravity: %.2f", tostring(game.PlaceId), workspace.Gravity)
			logs[#logs + 1] = "t | Pos(X,Y,Z) | Vel(X,Y,Z) | HSpeed | MoveDir | Floor | State | AirTime | LastJump | WS | JP/JH | CFrame"
			flush_file()

			utility.Misc.Events.Add("Heartbeat", "EntityDebugger", nil, function()
				local now = os.clock()
				if now < next_sample then return end
				next_sample = now + 0.1

				local char, hum, hrp = utility.Entity.Get.Character()
				if not (char and hum and hrp) then return end

				local t = now - start_time
				local pos = hrp.Position
				local vel = hrp.AssemblyLinearVelocity
				local hspeed = Vector3.new(vel.X, 0, vel.Z).Magnitude
				local move = hum.MoveDirection
				local floor = hum.FloorMaterial
				local state = hum:GetState()

				if state == Enum.HumanoidStateType.Jumping and last_state ~= Enum.HumanoidStateType.Jumping then
					last_jump = t
				end
				last_state = state

				if floor == Enum.Material.Air then
					air_start = air_start or now
				else
					air_start = nil
				end
				local air_time = air_start and (now - air_start) or 0
				local jump_str = last_jump and string.format("%.2fs", last_jump) or "none"
				local jp_str = hum.UseJumpPower and string.format("JP=%.1f", hum.JumpPower) or string.format("JH=%.1f", hum.JumpHeight)

				logs[#logs + 1] = string.format(
					"[%.2fs] Pos(%.2f, %.2f, %.2f) | Vel(%.2f, %.2f, %.2f) | HSpd=%.2f | Move(%.2f, %.2f) | Floor=%s | State=%s | Air=%.2fs | LastJump=%s | WS=%.1f | %s | CF(%s)",
					t,
					pos.X, pos.Y, pos.Z,
					vel.X, vel.Y, vel.Z,
					hspeed,
					move.X, move.Z,
					floor.Name,
					state.Name,
					air_time,
					jump_str,
					hum.WalkSpeed,
					jp_str,
					tostring(hrp.CFrame)
				)

				if now >= next_flush then
					next_flush = now + 2
					flush_file()
				end
			end)
		end,
	})
end)

ui:notify("info", "Catgirl", "Loaded", "Press RightShift to toggle", 4)

return ui, sections
