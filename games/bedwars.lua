local ui, sections = ...
if not ui or not sections then return end
local players = game:GetService("Players")
local user_input_service = game:GetService("UserInputService")
local base_url = "https://raw.githubusercontent.com/yuki-lua/catgirl-rbx/refs/heads/main"
local utility = loadstring(game:HttpGet(base_url .. "/libraries/universal.lua", true))()
local bedwars = loadstring(game:HttpGet(base_url .. "/libraries/bedwars.lua", true))()
local local_player = players.LocalPlayer
local mouse = local_player:GetMouse()

ui:clean("module", { "Anti Bot", "Aim Assist", "Auto Clicker", "Trigger Bot", "Prevention", "Server", "Phase" })

utility.wrapper("combat/anti_bot", function()
	local ab_enabled = false

	ui.is_bot = function(model)
		if not model then return true end
		if players:GetPlayerFromCharacter(model) then return false end
		if ab_enabled then return true end
		return not (
			model:GetAttribute("EntityUUID") ~= nil
			and model:GetAttribute("SpawnId") ~= nil
			and model:GetAttribute("Health") ~= nil
		)
	end

	sections.Combat:create_toggle({
		name = "Anti Bot",
		callback = function(enabled)
			ab_enabled = enabled
		end,
	})
end)

local function fire_signal(signal)
	if firesignal then
		firesignal(signal)
		return
	end
	if getconnections then
		for _, connection in pairs(getconnections(signal)) do
			connection:Fire()
		end
	end
end

utility.wrapper("combat/aim_assist", function()
	local aim_distance = 22
	local strength = 0.12
	local prediction = 0.03
	local tool_check = true
	local team_check = false
	local require_mouse = true
	local fov = 120
	local target_mode = "Angle"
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
				local player = players.LocalPlayer
				if not utility.Entity.IsAlive(player) then return end
				if utility.Entity.GetPerspective() == "Third" then return end
				if bedwars.GetUI() then return end
				if require_mouse and not user_input_service:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then return end
				if os.clock() >= next_search then
					next_search = os.clock() + 0.05
					aim_target = utility.Entity.Get.Distance(aim_distance, target_mode, false, team_check, true, fov)
				end
				local entity = aim_target
				if entity and entity ~= player.Character and entity.Parent and utility.Entity.IsAlive(entity) and not (ui.is_bot and ui.is_bot(entity)) then
					if tool_check then
						local sword = bedwars.GetController("SwordController")
						local hand_item = sword and sword:getHandItem()
						if not (hand_item and hand_item.tool) then return end
					end
					local primary = entity.PrimaryPart
					if primary then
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

	aim_assist:create_mini_toggle({
		name = "Team Check",
		default = false,
		callback = function(value)
			team_check = value
		end,
	})

	aim_assist:create_mini_toggle({
		name = "Require Mouse",
		default = true,
		callback = function(value)
			require_mouse = value
		end,
	})

	aim_assist:create_dropdown({
		name = "Target Mode",
		items = { "Angle", "Closest", "Lowest" },
		default = "Angle",
		callback = function(value)
			target_mode = value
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

	aim_assist:create_slider({
		name = "FOV",
		min = 10,
		max = 360,
		default = 120,
		step = 1,
		format = "%.0f",
		callback = function(value)
			fov = value
		end,
	})
end)

utility.wrapper("combat/auto_clicker", function()
	local max_cps = 12
	local min_cps = 8
	local randomize = true
	local mode = "Both"
	local next_click = 0

	local function get_tool()
		if mode ~= "Blocks" then
			local sword = bedwars.GetController("SwordController")
			local hand_item = sword and sword:getHandItem()
			if hand_item and hand_item.tool then
				return "Melee", hand_item.tool
			end
		end
		if mode ~= "Sword" then
			local inventory_util = bedwars.GetModule("inventory-util")
			local inventory = inventory_util and inventory_util.getInventory(local_player)
			local hand = inventory and inventory.hand
			if hand and hand.itemType then
				return "Block", hand
			end
		end
	end

	local auto_clicker = sections.Combat:create_toggle({
		name = "Auto Clicker",
		callback = function(enabled)
			if not enabled then
				utility.Misc.Events.Remove("Heartbeat", "AutoClicker")
				return
			end
			utility.Misc.Events.Add("Heartbeat", "AutoClicker", nil, function()
				if not utility.Entity.IsAlive(local_player) then return end
				if bedwars.GetUI() then return end
				if os.clock() < next_click then return end
				if not user_input_service:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then return end
				local cps = max_cps
				if randomize then
					local low, high = math.min(min_cps, max_cps), math.max(min_cps, max_cps)
					cps = math.random(low, high)
				end
				if not cps or cps <= 0 then return end
				next_click = os.clock() + (1 / cps)
				local kind, tool = get_tool()
				if kind == "Melee" then
					bedwars.GetController("SwordController"):swingSwordAtMouse()
				elseif kind == "Block" then
					local block_placer = bedwars.GetController("BlockPlacementController"):getBlockPlacer()
					if not block_placer then return end
					local selector = block_placer.clientManager:getBlockSelector()
					if not selector then return end
					local block_selector = bedwars.GetModule("block-selector")
					if not block_selector then return end
					local mouse_info = selector:getMouseInfo(block_selector.BlockSelectorMode.PLACE)
					if mouse_info then
						block_placer:placeBlock(mouse_info.placementPosition, mouse_info)
					end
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

	auto_clicker:create_dropdown({
		name = "Mode",
		items = { "Both", "Sword", "Blocks" },
		default = "Both",
		callback = function(value)
			mode = value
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

utility.wrapper("combat/aura", function()
	local direction = 360
	local range = 24
	local target_mode = "Angle"
	local target_part = "Primary"
	local start_rotate = 24
	local start_swing = 22
	local swing_delay = 0.05
	local start_attack = 18
	local attack_delay = 0.05
	local synced = false
	local silent = false
	local team_check = false
	local hitreg_check = true
	local hitreg_delay = 0.2555
	local next_swing = 0
	local last_attack = 0
	local attack_remote = nil

	local target_hud = ui:create_target_hud({ visible = false })
	local last_hud_target = nil
	local auto_block = false
	local anim_swinging = false
	local anim_progress = 0

	local viz_mode = "None"
	local viz_folder = nil
	local viz_built_mode = nil
	local viz_base_color = Color3.fromRGB(242, 166, 184)
	if ui.theme and ui.theme.accent then
		if typeof(ui.theme.accent) == "Color3" then
			viz_base_color = ui.theme.accent
		elseif type(ui.theme.accent) == "string" then
			local ok, c = pcall(Color3.fromHex, ui.theme.accent)
			if ok then viz_base_color = c end
		end
	end
	local viz_ghosts = {}
	local viz_ring = {}
	local viz_square = nil

	local function destroy_viz()
		if viz_folder then
			viz_folder:Destroy()
			viz_folder = nil
		end
		table.clear(viz_ghosts)
		table.clear(viz_ring)
		viz_square = nil
		viz_built_mode = nil
	end

	local function get_viz_color()
		local accent = viz_base_color
		if ui.theme and ui.theme.accent then
			if typeof(ui.theme.accent) == "Color3" then
				accent = ui.theme.accent
			elseif type(ui.theme.accent) == "string" then
				local ok, c = pcall(Color3.fromHex, ui.theme.accent)
				if ok then accent = c end
			end
		end
		return accent
	end

	local function ensure_viz()
		if viz_mode == "None" then
			destroy_viz()
			return false
		end
		if viz_built_mode == viz_mode and viz_folder then
			return true
		end
		destroy_viz()
		viz_built_mode = viz_mode
		viz_folder = Instance.new("Folder")
		viz_folder.Name = "AuraViz"
		viz_folder.Parent = workspace

		if viz_mode == "Ghosts" then
			for i = 1, 3 do
				local orb = Instance.new("Part")
				orb.Size = Vector3.new(0.28, 0.28, 0.28)
				orb.Shape = Enum.PartType.Ball
				orb.Material = Enum.Material.Neon
				orb.Color = viz_base_color
				orb.Anchored = true
				orb.CanCollide = false
				orb.CanQuery = false
				orb.CanTouch = false
				orb.CastShadow = false
				orb.Parent = viz_folder

				local a0 = Instance.new("Attachment", orb)
				a0.Position = Vector3.new(0, 0.14, 0)
				local a1 = Instance.new("Attachment", orb)
				a1.Position = Vector3.new(0, -0.14, 0)

				local trail = Instance.new("Trail")
				trail.Attachment0 = a0
				trail.Attachment1 = a1
				trail.Lifetime = 0.45
				trail.Color = ColorSequence.new(viz_base_color)
				trail.Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0.15),
					NumberSequenceKeypoint.new(1, 1),
				})
				trail.LightEmission = 1
				trail.FaceCamera = true
				trail.Parent = orb

				viz_ghosts[i] = { orb = orb, trail = trail }
			end
		elseif viz_mode == "Circle" then
			local segs = 16
			for i = 1, segs do
				local p = Instance.new("Part")
				p.Size = Vector3.new(0.12, 0.08, 0.85)
				p.Material = Enum.Material.Neon
				p.Color = viz_base_color
				p.Anchored = true
				p.CanCollide = false
				p.CanQuery = false
				p.CanTouch = false
				p.CastShadow = false
				p.Parent = viz_folder
				viz_ring[i] = p
			end
		elseif viz_mode == "Square" then
			local anchor = Instance.new("Part")
			anchor.Size = Vector3.new(0.1, 0.1, 0.1)
			anchor.Transparency = 1
			anchor.Anchored = true
			anchor.CanCollide = false
			anchor.CanQuery = false
			anchor.CanTouch = false
			anchor.Parent = viz_folder

			local bb = Instance.new("BillboardGui")
			bb.Size = UDim2.fromOffset(92, 92)
			bb.AlwaysOnTop = true
			bb.Adornee = anchor
			bb.Parent = anchor

			local box = Instance.new("Frame")
			box.AnchorPoint = Vector2.new(0.5, 0.5)
			box.Position = UDim2.fromScale(0.5, 0.5)
			box.Size = UDim2.fromOffset(64, 64)
			box.BackgroundTransparency = 1
			box.Parent = bb

			local stroke = Instance.new("UIStroke")
			stroke.Color = viz_base_color
			stroke.Thickness = 2
			stroke.Parent = box

			viz_square = { anchor = anchor, box = box, stroke = stroke }
		end
		return true
	end

	local function update_viz(entity, root)
		if not ensure_viz() then return end
		local color = get_viz_color(entity)
		local t = os.clock()
		local center = root.Position

		if viz_mode == "Ghosts" then
			local radius = 2.4
			for i, g in ipairs(viz_ghosts) do
				local phase = (i - 1) * (math.pi * 2 / #viz_ghosts)
				local angle = t * 4 + phase
				local y = math.sin(t * 3 + phase) * 1.1
				g.orb.Position = center + Vector3.new(math.cos(angle) * radius, y, math.sin(angle) * radius)
				g.orb.Color = color
				g.trail.Color = ColorSequence.new(color)
			end
		elseif viz_mode == "Circle" then
			local radius = 2.2
			local segs = #viz_ring
			local sweep = math.sin(t * 2.5) * 2.2
			local y = center.Y + sweep
			local step = (math.pi * 2) / segs
			for i, p in ipairs(viz_ring) do
				local a = (i - 1) * step
				local next_a = a + step
				local p1 = Vector3.new(center.X + math.cos(a) * radius, y, center.Z + math.sin(a) * radius)
				local p2 = Vector3.new(center.X + math.cos(next_a) * radius, y, center.Z + math.sin(next_a) * radius)
				local len = (p2 - p1).Magnitude
				p.Size = Vector3.new(0.1, 0.08, len + 0.05)
				p.CFrame = CFrame.lookAt((p1 + p2) * 0.5, p2)
				p.Color = color
			end
		elseif viz_mode == "Square" and viz_square then
			viz_square.anchor.Position = center
			viz_square.box.Rotation = (t * 90) % 360
			viz_square.stroke.Color = color
		end
	end

	local function clear_hud()
		if last_hud_target then
			last_hud_target = nil
			target_hud:set_target(nil)
			target_hud:set_visible(false)
		end
		destroy_viz()
	end

	local aura = sections.Combat:create_toggle({
		name = "Aura",
		callback = function(enabled)
			if not enabled then
				utility.Misc.Events.Remove("Heartbeat", "Aura")
				next_swing = 0
				last_attack = 0
				clear_hud()
				return
			end
			utility.Misc.Events.Add("Heartbeat", "Aura", nil, function()
				local player = players.LocalPlayer
				local character, humanoid, root = utility.Entity.Get.Character(player)
				if not character then
					clear_hud()
					return
				end
				if bedwars.GetUI() then
					clear_hud()
					return
				end
				local sword = bedwars.GetController("SwordController")
				local hand_item = sword and sword:getHandItem()
				local tool = hand_item and hand_item.tool
				if not tool then
					clear_hud()
					return
				end
				local entity = utility.Entity.Get.Distance(range, target_mode, false, team_check, true, direction)
				if not entity or entity == character or not entity.Parent or not utility.Entity.IsAlive(entity) or (ui.is_bot and ui.is_bot(entity)) then
					clear_hud()
					return
				end
				local entity_root = entity.PrimaryPart
				if target_part == "Head" then
					entity_root = entity:FindFirstChild("Head") or entity_root
				end
				if not entity_root then
					clear_hud()
					return
				end
				if entity ~= last_hud_target then
					last_hud_target = entity
					local target_player = players:GetPlayerFromCharacter(entity)
					if target_player then
						target_hud:set_target(target_player)
					else
						local hum = entity:FindFirstChildOfClass("Humanoid")
						target_hud:set_data(entity.Name, hum and hum.Health or 0, hum and hum.MaxHealth or 100)
					end
					target_hud:set_visible(true)
				end
				update_viz(entity, entity_root)
				local distance = utility.Entity.GetMagnitude(entity_root.Position, root.Position)
				local now = os.clock()
				if distance <= start_rotate then
					local entity_position = Vector3.new(entity_root.Position.X, root.Position.Y, entity_root.Position.Z)
					local look_cframe = CFrame.lookAt(root.Position, entity_position)
					if utility.Entity.GetPerspective() == "First" and not silent then
						local camera = workspace.CurrentCamera
						camera.CFrame = CFrame.new(camera.CFrame.Position, entity_root.Position)
					end
					root.CFrame = CFrame.new(root.Position) * look_cframe.Rotation
				end
				if distance <= start_swing and now >= next_swing then
					next_swing = now + (synced and attack_delay or swing_delay)
					sword:swingSwordAtMouse()
				end
				if distance <= start_attack then
					if attack_remote == nil then
						attack_remote = bedwars.GetRemote("SwordHit")
					end
					if not attack_remote then return end
					local server_now = workspace:GetServerTimeNow()
					if server_now - last_attack < 0.111 then return end
					if hitreg_check then
						local last_hit = entity:GetAttribute("LastSwordHitTime")
						if type(last_hit) == "number" and server_now - last_hit <= hitreg_delay then return end
					end
					local self_position = root.Position
					local target_position = entity_root.Position
					local look_vector = CFrame.lookAt(self_position, target_position).LookVector
					local attack_position = self_position + look_vector * math.max((target_position - self_position).Magnitude - 14.399, 0)
					last_attack = server_now
					if auto_block then
						anim_swinging = true
						anim_progress = 0
						local meta = sword and sword.getHandItem and sword:getHandItem()
						if sword and sword.playSwordEffect and meta then
							pcall(function() sword:playSwordEffect(meta, false) end)
						elseif sword and sword.swingSwordAtMouse then
							pcall(function() sword:swingSwordAtMouse() end)
						end
					end
					attack_remote:SendToServer({
						weapon = tool,
						chargedAttack = { chargeRatio = 0 },
						entityInstance = entity,
						validate = {
							raycast = {
								cameraPosition = { value = attack_position },
								cursorDirection = { value = look_vector },
							},
							targetPosition = { value = target_position },
							selfPosition = { value = attack_position },
						},
					})
				end
			end)
		end,
	})

	aura:create_mini_toggle({
		name = "Synchronize",
		default = false,
		callback = function(value)
			synced = value
		end,
	})

	aura:create_mini_toggle({
		name = "Silent",
		default = false,
		callback = function(value)
			silent = value
		end,
	})

	local anim_mode = "Slash"
	local anim_joint = nil
	local anim_orig_c0 = nil
	local anim_dropdown = nil
	local anim_tween = nil
	local anim_running = false
	local tween_service = game:GetService("TweenService")

	local anim_styles = {
		Slash = {
			{ CFrame = CFrame.new(-0.35, -0.25, -0.2) * CFrame.Angles(math.rad(-35), math.rad(28), math.rad(-42)), Time = 0.08 },
			{ CFrame = CFrame.new(0.15, -0.1, -0.05) * CFrame.Angles(math.rad(10), math.rad(-15), math.rad(12)), Time = 0.09 },
		},
		Fan = {
			{ CFrame = CFrame.new(-0.2, 0.1, -0.15) * CFrame.Angles(math.rad(-20), math.rad(-35), math.rad(18)), Time = 0.08 },
			{ CFrame = CFrame.new(0.1, -0.1, -0.1) * CFrame.Angles(math.rad(-15), math.rad(35), math.rad(-12)), Time = 0.08 },
		},
		Tilt = {
			{ CFrame = CFrame.new(-0.15, -0.35, -0.25) * CFrame.Angles(math.rad(-50), math.rad(12), math.rad(-65)), Time = 0.09 },
			{ CFrame = CFrame.new(-0.1, -0.2, -0.18) * CFrame.Angles(math.rad(-35), math.rad(5), math.rad(-45)), Time = 0.09 },
		},
		Spin = {
			{ CFrame = CFrame.new(0, -0.12, -0.18) * CFrame.Angles(math.rad(-180), math.rad(15), math.rad(-12)), Time = 0.09 },
			{ CFrame = CFrame.new(0, -0.12, -0.18) * CFrame.Angles(math.rad(-360), math.rad(0), math.rad(0)), Time = 0.09 },
		},
		Exhibition = {
			{ CFrame = CFrame.new(-0.4, -0.2, -0.2) * CFrame.Angles(math.rad(-55), math.rad(35), math.rad(-25)), Time = 0.07 },
			{ CFrame = CFrame.new(-0.2, -0.3, -0.1) * CFrame.Angles(math.rad(-25), math.rad(-10), math.rad(-50)), Time = 0.08 },
		},
		Smooth = {
			{ CFrame = CFrame.new(-0.25, -0.18, -0.12) * CFrame.Angles(math.rad(-28), math.rad(18), math.rad(-28)), Time = 0.1 },
			{ CFrame = CFrame.new(0.05, -0.05, -0.02) * CFrame.Angles(math.rad(-5), math.rad(-8), math.rad(5)), Time = 0.1 },
		},
		Stab = {
			{ CFrame = CFrame.new(0, -0.08, 0.25) * CFrame.Angles(math.rad(-10), math.rad(0), math.rad(-8)), Time = 0.06 },
			{ CFrame = CFrame.new(0, -0.05, -0.65) * CFrame.Angles(math.rad(-20), math.rad(0), math.rad(-5)), Time = 0.08 },
		},
		Old = {
			{ CFrame = CFrame.new(-0.5, -0.15, -0.1) * CFrame.Angles(math.rad(-65), math.rad(10), math.rad(-55)), Time = 0.08 },
			{ CFrame = CFrame.new(-0.15, -0.35, -0.15) * CFrame.Angles(math.rad(-30), math.rad(-20), math.rad(-25)), Time = 0.09 },
		},
		Swang = {
			{ CFrame = CFrame.new(-0.3, -0.22, -0.18) * CFrame.Angles(math.rad(-40), math.rad(40), math.rad(-35)), Time = 0.08 },
			{ CFrame = CFrame.new(0.2, -0.28, -0.15) * CFrame.Angles(math.rad(-18), math.rad(-42), math.rad(25)), Time = 0.08 },
		},
		Random = {
			{ CFrame = CFrame.Angles(math.rad(120), math.rad(45), math.rad(210)), Time = 0.1 },
		},
	}

	local function get_anim_joint()
		if anim_joint and anim_joint.Parent then return anim_joint end
		local cam = workspace.CurrentCamera
		if not cam then return nil end
		local vm = cam:FindFirstChild("Viewmodel")
		if not vm then
			for _, child in ipairs(cam:GetChildren()) do
				if child:IsA("Model") and child.Name:lower():find("viewmodel") then
					vm = child
					break
				end
			end
		end
		if not vm then return nil end
		local right = vm:FindFirstChild("RightHand") or vm:FindFirstChild("Right Arm")
		local joint = right and (right:FindFirstChild("RightWrist") or right:FindFirstChildOfClass("Motor6D") or right:FindFirstChildOfClass("Weld"))
		if not joint then
			local hrp = vm:FindFirstChild("HumanoidRootPart")
			joint = hrp and (hrp:FindFirstChildOfClass("Motor6D") or hrp:FindFirstChildOfClass("Weld"))
		end
		if joint then
			anim_joint = joint
			anim_orig_c0 = joint.C0
		end
		return joint
	end

	local function set_vm_hook(active)
		if not (debug and debug.setupvalue) then return end
		local sword = bedwars.GetController("SwordController")
		local scythe = bedwars.GetController("ScytheController")
		local real_vm = bedwars.GetController("ViewmodelController")
		if active then
			local fake = {
				Controllers = {
					ViewmodelController = {
						isVisible = function() return not anim_swinging end,
						playAnimation = function(...)
							if not anim_swinging and real_vm then
								real_vm:playAnimation(select(2, ...))
							end
						end,
					},
				},
			}
			if sword and sword.playSwordEffect then
				pcall(debug.setupvalue, sword.playSwordEffect, 6, fake)
			end
			if scythe and scythe.playLocalAnimation then
				pcall(debug.setupvalue, scythe.playLocalAnimation, 3, fake)
			end
		else
			if bedwars.Knit then
				if sword and sword.playSwordEffect then
					pcall(debug.setupvalue, sword.playSwordEffect, 6, bedwars.Knit)
				end
				if scythe and scythe.playLocalAnimation then
					pcall(debug.setupvalue, scythe.playLocalAnimation, 3, bedwars.Knit)
				end
			end
		end
	end

	local function restore_anim_joint()
		if anim_tween then
			pcall(function() anim_tween:Cancel() end)
			anim_tween = nil
		end
		if anim_joint and anim_joint.Parent and anim_orig_c0 then
			anim_tween = tween_service:Create(anim_joint, TweenInfo.new(0.25, Enum.EasingStyle.Exponential), { C0 = anim_orig_c0 })
			anim_tween:Play()
		end
		anim_swinging = false
		anim_progress = 0
	end

	aura:create_mini_toggle({
		name = "Auto Block",
		default = false,
		callback = function(value)
			auto_block = value
			if anim_dropdown then
				anim_dropdown:set_visible(value)
			end
			if not value then
				anim_running = false
				set_vm_hook(false)
				restore_anim_joint()
				return
			end
			anim_running = true
			set_vm_hook(true)
			task.spawn(function()
				local started = false
				while anim_running do
					if anim_swinging then
						local joint = get_anim_joint()
						if joint and anim_orig_c0 then
							local first = not started
							started = true
							local frames = anim_styles[anim_mode] or anim_styles.Slash
							for _, v in ipairs(frames) do
								if not anim_running or not anim_swinging then break end
								anim_tween = tween_service:Create(
									joint,
									TweenInfo.new(first and 0.08 or v.Time, Enum.EasingStyle.Linear),
									{ C0 = anim_orig_c0 * v.CFrame }
								)
								anim_tween:Play()
								anim_tween.Completed:Wait()
								first = false
							end
							anim_swinging = false
						else
							anim_swinging = false
						end
					elseif started then
						started = false
						restore_anim_joint()
					end
					task.wait(0.016)
				end
			end)
		end,
	})

	anim_dropdown = aura:create_dropdown({
		name = "Animations",
		items = { "Slash", "Fan", "Tilt", "Spin", "Exhibition", "Smooth", "Stab", "Old", "Swang", "Random" },
		default = "Slash",
		callback = function(value)
			anim_mode = value
		end,
	})
	anim_dropdown:set_visible(auto_block)

	aura:create_mini_toggle({
		name = "Hitreg Check",
		default = true,
		callback = function(value)
			hitreg_check = value
		end,
	})

	aura:create_dropdown({
		name = "Visualizer",
		items = { "None", "Ghosts", "Circle", "Square" },
		default = "None",
		callback = function(value)
			viz_mode = value
			if value == "None" then
				destroy_viz()
			end
		end,
	})

	aura:create_mini_toggle({
		name = "Team Check",
		default = false,
		callback = function(value)
			team_check = value
		end,
	})

	aura:create_dropdown({
		name = "Target Mode",
		items = { "Angle", "Closest", "Lowest" },
		default = "Angle",
		callback = function(value)
			target_mode = value
		end,
	})

	aura:create_dropdown({
		name = "Target Part",
		items = { "Primary", "Head" },
		default = "Primary",
		callback = function(value)
			target_part = value
		end,
	})

	aura:create_slider({
		name = "Range",
		min = 1,
		max = 30,
		default = 24,
		step = 1,
		format = "%.0f",
		callback = function(value)
			range = value
		end,
	})

	aura:create_slider({
		name = "Direction",
		min = 0,
		max = 360,
		default = 360,
		step = 1,
		format = "%.0f",
		callback = function(value)
			direction = value
		end,
	})

	aura:create_slider({
		name = "Start Rotate",
		min = 0,
		max = 24,
		default = 24,
		step = 1,
		format = "%.0f",
		callback = function(value)
			start_rotate = value
		end,
	})

	aura:create_slider({
		name = "Start Swing",
		min = 0,
		max = 24,
		default = 22,
		step = 1,
		format = "%.0f",
		callback = function(value)
			start_swing = value
		end,
	})

	aura:create_slider({
		name = "Swing Delay",
		min = 0,
		max = 50,
		default = 5,
		step = 1,
		format = "%.0f",
		callback = function(value)
			swing_delay = value / 100
		end,
	})

	aura:create_slider({
		name = "Start Attack",
		min = 0,
		max = 24,
		default = 18,
		step = 1,
		format = "%.0f",
		callback = function(value)
			start_attack = value
		end,
	})

	aura:create_slider({
		name = "Attack Delay",
		min = 0,
		max = 50,
		default = 5,
		step = 1,
		format = "%.0f",
		callback = function(value)
			attack_delay = value / 100
		end,
	})

	aura:create_slider({
		name = "Hitreg Cooldown",
		min = 0,
		max = 50,
		default = 26,
		step = 1,
		format = "%.0f",
		callback = function(value)
			hitreg_delay = value / 100
		end,
	})
end)

utility.wrapper("combat/trigger_bot", function()
	local distance = 14
	local delay = 0.26
	local team_check = false
	local fov = 120
	local target_mode = "Angle"
	local next_search = 0
	local next_swing = 0

	local trigger_bot = sections.Combat:create_toggle({
		name = "Trigger Bot",
		callback = function(enabled)
			if not enabled then
				utility.Misc.Events.Remove("Stepped", "TriggerBot")
				next_swing = 0
				return
			end
			utility.Misc.Events.Add("Stepped", "TriggerBot", nil, function()
				if not utility.Entity.IsAlive(local_player) then return end
				if bedwars.GetUI() then return end
				local now = os.clock()
				if now < next_search then return end
				next_search = now + 0.05
				local entity = utility.Entity.Get.Distance(distance, target_mode, false, team_check, true, fov)
				if not entity or (ui.is_bot and ui.is_bot(entity)) then return end
				local target = mouse.Target
				if not target or not target:IsDescendantOf(entity) then return end
				if now < next_swing then return end
				local sword = bedwars.GetController("SwordController")
				if not sword or not sword:getHandItem() then return end
				next_swing = now + delay
				sword:swingSwordAtMouse()
			end)
		end,
	})

	trigger_bot:create_mini_toggle({
		name = "Team Check",
		default = false,
		callback = function(value)
			team_check = value
		end,
	})

	trigger_bot:create_dropdown({
		name = "Target Mode",
		items = { "Angle", "Closest", "Lowest" },
		default = "Angle",
		callback = function(value)
			target_mode = value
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
			distance = value
		end,
	})

	trigger_bot:create_slider({
		name = "Delay",
		min = 0,
		max = 50,
		default = 26,
		step = 1,
		format = "%.0f",
		callback = function(value)
			delay = value / 100
		end,
	})

	trigger_bot:create_slider({
		name = "FOV",
		min = 10,
		max = 360,
		default = 120,
		step = 1,
		format = "%.0f",
		callback = function(value)
			fov = value
		end,
	})
end)

utility.wrapper("combat/velocity", function()
	local horizontal = 100
	local vertical = 100
	local active = false
	local knockback = bedwars.GetModule("knockback-util")
	local constants = knockback and knockback.KnockbackConstants
	if not constants then return end
	local original_x = constants.kbDirectionStrength
	local original_y = constants.kbUpwardStrength

	local function apply()
		constants.kbDirectionStrength = original_x * (horizontal / 100)
		constants.kbUpwardStrength = original_y * (vertical / 100)
	end

	local velocity = sections.Combat:create_toggle({
		name = "Velocity",
		callback = function(enabled)
			active = enabled
			if not enabled then
				constants.kbDirectionStrength = original_x
				constants.kbUpwardStrength = original_y
				return
			end
			apply()
		end,
	})

	velocity:create_slider({
		name = "Horizontal",
		min = 0,
		max = 100,
		default = 100,
		step = 1,
		format = "%.0f",
		callback = function(value)
			horizontal = value
			if active then apply() end
		end,
	})

	velocity:create_slider({
		name = "Vertical",
		min = 0,
		max = 100,
		default = 100,
		step = 1,
		format = "%.0f",
		callback = function(value)
			vertical = value
			if active then apply() end
		end,
	})
end)

utility.wrapper("world/stealer", function()
	local next_click = 0
	local next_delay = 0.02
	local next_crate = 0
	local path = { "2", "1", "3", "2", "4", "1" }
	local inv_ns, set_observed, get_item, chest_display

	local function get_container(chest_app)
		local node = chest_app
		for _, name in ipairs(path) do
			node = node:FindFirstChild(name)
			if not node then return nil end
		end
		return node
	end

	local function loot_folder(folder_value)
		local chest = folder_value and folder_value.Value
		if not chest then return end
		local items = chest:GetChildren()
		if #items <= 1 then return end
		if not inv_ns then
			local ok, client = pcall(function()
				return require(game:GetService("ReplicatedStorage").TS.remotes).default.Client
			end)
			if ok and client then
				inv_ns = client:GetNamespace("Inventory")
				if inv_ns then
					set_observed = inv_ns:Get("SetObservedChest")
					get_item = inv_ns:Get("ChestGetItem")
				end
			end
		end
		if not (set_observed and get_item) then return end
		pcall(function() set_observed:SendToServer(chest) end)
		for _, v in ipairs(items) do
			if v:IsA("Accessory") then
				task.spawn(function()
					pcall(function()
						get_item:CallServer(chest, v)
					end)
				end)
			end
		end
		pcall(function() set_observed:SendToServer(nil) end)
	end

	local stealer = sections.World:create_toggle({
		name = "Stealer",
		callback = function(enabled)
			if not enabled then
				utility.Misc.Events.Remove("Stepped", "Stealer")
				return
			end
			utility.Misc.Events.Add("Stepped", "Stealer", nil, function()
				if not utility.Entity.IsAlive(local_player) then return end
				local now = os.clock()
				if now >= next_crate then
					next_crate = now + math.max(next_delay, 0.2)
					chest_display = chest_display or bedwars.GetController("ChestItemDisplayController")
					if chest_display and chest_display.getTeamCrate then
						local ok, crate = pcall(function() return chest_display:getTeamCrate() end)
						if ok and crate then
							loot_folder(crate:FindFirstChild("ChestFolderValue"))
						end
					end
				end
				if now < next_click then return end
				local chest_app = local_player.PlayerGui:FindFirstChild("ChestApp")
				if not chest_app then return end
				local container = get_container(chest_app)
				if not container then return end
				for _, v in container:GetDescendants() do
					if v:IsA("Frame") and v.Name == "TooltipInterest" and v.Parent:IsA("ImageButton") then
						fire_signal(v.Parent.MouseButton1Click)
					end
				end
				next_click = now + next_delay
			end)
		end,
	})

	stealer:create_slider({
		name = "Delay",
		min = 0,
		max = 50,
		default = 2,
		step = 1,
		format = "%.0f",
		callback = function(value)
			next_delay = value / 100
		end,
	})
end)

utility.wrapper("entity/sprint", function()
	local sprint_controller = bedwars.GetController("SprintController")
	if not sprint_controller then return end
	local original_stop = sprint_controller.stopSprinting

	local sprint = sections.Entity:create_toggle({
		name = "Sprint",
		callback = function(enabled)
			if not enabled then
				utility.Misc.Events.Remove("Stepped", "Sprint")
				if original_stop then
					sprint_controller.stopSprinting = original_stop
				end
				sprint_controller:stopSprinting()
				return
			end
			if original_stop then
				sprint_controller.stopSprinting = function(self, ...)
					local result = original_stop(self, ...)
					local character = local_player.Character
					if character and character.PrimaryPart and not bedwars.GetUI() then
						self:startSprinting()
					end
					return result
				end
			end
			sprint_controller:startSprinting()
			utility.Misc.Events.Add("Stepped", "Sprint", nil, function()
				local character = local_player.Character
				if not character or not character.PrimaryPart then return end
				if bedwars.GetUI() then return end
				if not sprint_controller.sprinting then
					sprint_controller:startSprinting()
				end
			end)
		end,
	})
end)

utility.wrapper("entity/no_slow", function()
	local sprint_controller = bedwars.GetController("SprintController")
	if not sprint_controller then return end
	local modifier = sprint_controller:getMovementStatusModifier()
	if not modifier then return end
	local original_add = modifier.addModifier
	local hooked = false

	local no_slow = sections.Entity:create_toggle({
		name = "No Slow",
		callback = function(enabled)
			if not enabled then
				if hooked then
					modifier.addModifier = original_add
					hooked = false
				end
				return
			end
			if not hooked then
				hooked = true
				modifier.addModifier = function(self, data, callback)
					if type(data) == "table" and data.moveSpeedMultiplier then
						data.moveSpeedMultiplier = math.max(data.moveSpeedMultiplier, 1)
					end
					return original_add(self, data, callback)
				end
			end
			local slow_modifiers = {}
			for data in pairs(modifier.modifiers) do
				if type(data) == "table" and data.moveSpeedMultiplier and data.moveSpeedMultiplier < 1 then
					table.insert(slow_modifiers, data)
				end
			end
			for _, data in ipairs(slow_modifiers) do
				modifier:removeModifier(data)
			end
		end,
	})
end)

utility.wrapper("world/scaffold", function()
	local delay = 0.03
	local expand = 1
	local nextPlace = 0
	local lastPos = Vector3.zero
	local placeCtrl, engine, store, itemMeta, clientStore

	local adjacent = {}
	for x = -1, 1 do
		for y = -1, 1 do
			for z = -1, 1 do
				if not (x == 0 and y == 0 and z == 0) then
					adjacent[#adjacent + 1] = Vector3.new(x, y, z)
				end
			end
		end
	end

	local function roundPos(pos)
		return Vector3.new(
			math.floor(pos.X / 3 + 0.5) * 3,
			math.floor(pos.Y / 3 + 0.5) * 3,
			math.floor(pos.Z / 3 + 0.5) * 3
		)
	end

	local function isBlockType(itemType)
		if type(itemType) ~= "string" then return false end
		if itemMeta then
			local meta = itemMeta[itemType]
			if meta then return meta.block ~= nil end
		end
		if engine and engine.getBlock then
			local ok, b = pcall(function() return engine:getBlock(itemType) end)
			if ok and b then return true end
		end
		return itemType:find("wool") ~= nil
	end

	local function getInvState()
		if not clientStore then
			local ok, mod = pcall(function()
				return require(local_player.PlayerScripts.TS.ui.store)
			end)
			clientStore = ok and mod and mod.ClientStore or false
		end
		if not clientStore or not clientStore.getState then return nil end
		local ok, state = pcall(function() return clientStore:getState() end)
		return ok and state and state.Inventory and state.Inventory.observedInventory and state.Inventory.observedInventory.inventory or nil
	end

	local function getBlockItem()
		local inv = getInvState()
		local hand = inv and inv.hand
		if hand and isBlockType(hand.itemType) then
			return hand
		end
		local items = inv and inv.items
		if not items then return nil end
		local fallback = nil
		for _, item in ipairs(items) do
			if item and isBlockType(item.itemType) then
				if item.itemType:find("wool") then
					return item
				end
				fallback = fallback or item
			end
		end
		return fallback
	end

	local function getPlacer()
		placeCtrl = placeCtrl or bedwars.GetController("BlockPlacementController")
		local placer = placeCtrl and placeCtrl:getBlockPlacer()
		if not placer then return nil end

		if not engine then
			local mod = bedwars.GetModule("block-engine.out")
			engine = mod and mod.BlockEngine
			store = engine and engine:getStore()
		end
		if itemMeta == nil then
			local metaMod = bedwars.GetModule("item-meta")
			if metaMod and metaMod.getItemMeta and debug and debug.getupvalue then
				local ok, tbl = pcall(debug.getupvalue, metaMod.getItemMeta, 1)
				itemMeta = (ok and type(tbl) == "table") and tbl or false
			else
				itemMeta = false
			end
		end
		if not engine or not store then return nil end

		return placer
	end

	local function hasAdjacent(cell)
		for _, offset in ipairs(adjacent) do
			if store:getBlockAt(cell + offset) then
				return true
			end
		end
		return false
	end

	local scaffold = sections.World:create_toggle({
		name = "Scaffold",
		callback = function(on)
			if not on then
				utility.Misc.Events.Remove("Heartbeat", "Scaffold")
				nextPlace = 0
				lastPos = Vector3.zero
				return
			end

			utility.Misc.Events.Add("Heartbeat", "Scaffold", nil, function()
				local char, hum, hrp = utility.Entity.Get.Character(local_player)
				if not (char and hum and hrp) or bedwars.GetUI() then return end

				local now = os.clock()
				if now < nextPlace then return end

				local placer = getPlacer()
				if not placer then return end

				local item = getBlockItem()
				if not item or not item.itemType then return end

				nextPlace = now + delay

				local move = Vector3.new(hum.MoveDirection.X, 0, hum.MoveDirection.Z)
				local hip = hrp.Size.Y / 2 + hum.HipHeight + 1.5
				local isDiagonal = move.Magnitude > 0.05
					and math.abs(math.round(math.deg(math.atan2(-move.X, -move.Z)) / 45) * 45) % 90 == 45

				for i = expand, 1, -1 do
					local worldPos = roundPos(hrp.Position - Vector3.new(0, hip, 0) + move * (i * 3))
					if isDiagonal then
						local dt = lastPos - worldPos
						if ((dt.X == 0 and dt.Z ~= 0) or (dt.X ~= 0 and dt.Z == 0))
							and ((lastPos - hrp.Position) * Vector3.new(1, 0, 1)).Magnitude < 2.5 then
							worldPos = lastPos
						end
					end

					local cell = engine:getBlockPosition(worldPos)
					if not store:getBlockAt(cell) and hasAdjacent(cell) then
						placer.blockType = item.itemType
						pcall(function()
							placer:placeBlock(cell)
						end)
					end
					lastPos = worldPos
				end
			end)
		end,
	})

	scaffold:create_slider({
		name = "Expand",
		min = 1,
		max = 6,
		default = 1,
		step = 1,
		format = "%.0f",
		callback = function(v) expand = v end,
	})

	scaffold:create_slider({
		name = "Delay",
		min = 0,
		max = 20,
		default = 5,
		step = 1,
		format = "%.0f",
		callback = function(v) delay = v / 100 end,
	})
end)
utility.wrapper("world/breaker", function()
	local range = 20
	local break_delay = 0.25
	local next_break = 0
	local next_scan = 0
	local beds = {}
	local block_engine = nil
	local damage_remote = nil
	local store = nil

	local function scan_beds()
		table.clear(beds)
		for _, block in ipairs(store:getAllBlocks()) do
			if block and block.Parent then
				local n = block.Name
				if n == "bed" or n == "og_bed" or n == "inflatable_bed" then
					if block:GetAttribute("PlacedByUserId") ~= local_player.UserId then
						beds[#beds + 1] = block
					end
				end
			end
		end
	end

	local breaker = sections.World:create_toggle({
		name = "Breaker",
		callback = function(enabled)
			if not enabled then
				utility.Misc.Events.Remove("Heartbeat", "Breaker")
				next_break = 0
				next_scan = 0
				table.clear(beds)
				return
			end
			utility.Misc.Events.Add("Heartbeat", "Breaker", nil, function()
				local character, humanoid, root = utility.Entity.Get.Character(local_player)
				if not character or not humanoid or not root then return end
				if bedwars.GetUI() then return end
				local now = os.clock()
				if now < next_break then return end
				if not block_engine then
					local block_engine_module = bedwars.GetModule("block-engine.out")
					block_engine = block_engine_module and block_engine_module.BlockEngine
					local remotes_wrapper = block_engine_module and block_engine_module.BlockEngineRemotes
					local remotes_client = remotes_wrapper and remotes_wrapper.Client
					if block_engine and remotes_client then
						damage_remote = remotes_client:Get("DamageBlock")
						store = block_engine:getStore()
					end
				end
				if not block_engine or not store or not damage_remote then return end
				if now >= next_scan then
					next_scan = now + 0.5
					scan_beds()
				end
				local best_block, best_cell, best_distance = nil, nil, range
				for _, block in ipairs(beds) do
					if block and block.Parent then
						local distance = utility.Entity.GetMagnitude(block.Position, root.Position)
						if distance <= best_distance then
							local cell = block_engine:getBlockPosition(block.Position)
							if block_engine:isBlockBreakable({ blockPosition = cell }, local_player) then
								best_block, best_cell, best_distance = block, cell, distance
							end
						end
					end
				end
				if not best_block then return end
				next_break = now + break_delay
				local hit_position = best_block.Position
				local hit_normal = root.Position - hit_position
				hit_normal = hit_normal.Magnitude > 0.01 and hit_normal.Unit or Vector3.yAxis
				local ok, promise = pcall(function()
					return damage_remote:CallServerAsync({
						blockRef = { blockPosition = best_cell },
						hitPosition = hit_position,
						hitNormal = hit_normal,
					})
				end)
				if ok and promise and promise.catch then
					promise:catch(function() end)
				end
			end)
		end,
	})

	breaker:create_slider({
		name = "Range",
		min = 1,
		max = 30,
		default = 20,
		step = 1,
		format = "%.0f",
		callback = function(value)
			range = value
		end,
	})

	breaker:create_slider({
		name = "Delay",
		min = 0,
		max = 30,
		default = 25,
		step = 1,
		format = "%.0f",
		callback = function(value)
			break_delay = value / 100
		end,
	})
end)
