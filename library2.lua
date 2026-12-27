local players = game:GetService("Players")
local user_input_service = game:GetService("UserInputService")
local run_service = game:GetService("RunService")
local http_service = game:GetService("HttpService")
local workspace_service = game:GetService("Workspace")
local gui_service = game:GetService("GuiService")
local text_service = game:GetService("TextService")

local ui_library = {}
ui_library.__index = ui_library

local section_methods = {}
section_methods.__index = section_methods

local module_methods = {}
module_methods.__index = module_methods

local control_methods = {}
control_methods.__index = control_methods

local font = {
	["A"] = {5, {{1,0,3,1},{0,1,1,6},{4,1,1,6},{1,3,3,1}}},
	["B"] = {5, {{0,0,4,1},{0,1,1,6},{4,1,1,2},{1,3,3,1},{4,4,1,2},{1,6,3,1}}},
	["C"] = {5, {{1,0,4,1},{0,1,1,5},{1,6,4,1}}},
	["D"] = {5, {{0,0,4,1},{0,1,1,6},{4,1,1,5},{1,6,3,1}}},
	["E"] = {5, {{0,0,5,1},{0,1,1,6},{1,3,3,1},{1,6,4,1}}},
	["F"] = {5, {{0,0,5,1},{0,1,1,6},{1,3,3,1}}},
	["G"] = {5, {{1,0,4,1},{0,1,1,5},{3,3,2,1},{4,4,1,2},{1,6,3,1}}},
	["H"] = {5, {{0,0,1,7},{4,0,1,7},{1,3,3,1}}},
	["I"] = {3, {{0,0,3,1},{1,1,1,6},{0,6,1,1},{2,6,1,1}}},
	["J"] = {5, {{2,0,3,1},{3,1,1,5},{0,5,1,1},{1,6,2,1}}},
	["K"] = {5, {{0,0,1,7},{4,0,1,1},{3,1,1,1},{2,2,1,1},{1,3,1,1},{2,4,1,1},{3,5,1,1},{4,6,1,1}}},
	["L"] = {5, {{0,0,1,7},{1,6,4,1}}},
	["M"] = {5, {{0,0,1,7},{4,0,1,7},{1,1,1,1},{3,1,1,1},{2,2,1,2}}},
	["N"] = {5, {{0,0,1,7},{4,0,1,7},{1,1,1,2},{2,3,1,1},{3,4,1,2}}},
	["O"] = {5, {{1,0,3,1},{0,1,1,5},{4,1,1,5},{1,6,3,1}}},
	["P"] = {5, {{0,0,4,1},{0,1,1,6},{4,1,1,2},{1,3,3,1}}},
	["Q"] = {5, {{1,0,3,1},{0,1,1,5},{4,1,1,4},{2,4,1,1},{3,5,1,1},{1,6,2,1},{4,6,1,1}}},
	["R"] = {5, {{0,0,4,1},{0,1,1,6},{4,1,1,2},{1,3,3,1},{2,4,1,1},{3,5,1,1},{4,6,1,1}}},
	["S"] = {5, {{1,0,4,1},{0,1,1,2},{1,3,3,1},{4,4,1,2},{0,6,4,1}}},
	["T"] = {5, {{0,0,5,1},{2,1,1,6}}},
	["U"] = {5, {{0,0,1,6},{4,0,1,6},{1,6,3,1}}},
	["V"] = {5, {{0,0,1,4},{4,0,1,4},{1,4,1,2},{3,4,1,2},{2,6,1,1}}},
	["W"] = {5, {{0,0,1,7},{4,0,1,7},{2,3,1,2},{1,5,1,1},{3,5,1,1}}},
	["X"] = {5, {{0,0,1,2},{4,0,1,2},{1,2,1,1},{3,2,1,1},{2,3,1,1},{1,4,1,1},{3,4,1,1},{0,5,1,2},{4,5,1,2}}},
	["Y"] = {5, {{0,0,1,2},{4,0,1,2},{1,2,1,1},{3,2,1,1},{2,3,1,4}}},
	["Z"] = {5, {{0,0,5,1},{4,1,1,1},{3,2,1,1},{2,3,1,1},{1,4,1,1},{0,5,1,1},{0,6,5,1}}},
	["a"] = {5, {{1,2,3,1},{4,3,1,4},{1,4,3,1},{0,5,1,1},{1,6,3,1}}},
	["b"] = {5, {{0,0,1,7},{1,2,3,1},{4,3,1,3},{1,6,3,1}}},
	["c"] = {5, {{1,2,4,1},{0,3,1,3},{1,6,4,1}}},
	["d"] = {5, {{4,0,1,7},{1,2,3,1},{0,3,1,3},{1,6,3,1}}},
	["e"] = {5, {{1,2,3,1},{0,3,1,3},{4,3,1,2},{1,4,3,1},{1,6,4,1}}},
	["f"] = {4, {{2,0,2,1},{1,1,1,6},{0,2,1,1},{2,2,2,1}}},
	["g"] = {5, {{1,2,4,1},{0,3,1,3},{4,3,1,5},{1,6,3,1},{1,8,3,1}}},
	["h"] = {5, {{0,0,1,7},{1,2,3,1},{4,3,1,4}}},
	["i"] = {3, {{1,0,1,1},{0,2,2,1},{1,3,1,4},{0,6,1,1},{2,6,1,1}}},
	["j"] = {3, {{2,0,1,1},{1,2,2,1},{2,3,1,5},{0,8,2,1}}},
	["k"] = {4, {{0,0,1,7},{3,2,1,1},{2,3,1,1},{1,4,1,1},{2,5,1,1},{3,6,1,1}}},
	["l"] = {3, {{0,0,2,1},{1,1,1,6},{2,6,1,1}}},
	["m"] = {5, {{0,2,2,1},{3,2,1,1},{0,3,1,4},{2,3,1,4},{4,3,1,4}}},
	["n"] = {5, {{0,2,4,1},{0,3,1,4},{4,3,1,4}}},
	["o"] = {5, {{1,2,3,1},{0,3,1,3},{4,3,1,3},{1,6,3,1}}},
	["p"] = {5, {{0,2,4,1},{0,3,1,6},{4,3,1,3},{1,6,3,1}}},
	["q"] = {5, {{1,2,4,1},{0,3,1,3},{4,3,1,6},{1,6,3,1}}},
	["r"] = {4, {{0,2,1,5},{2,2,2,1},{1,3,1,1}}},
	["s"] = {5, {{1,2,4,1},{0,3,1,1},{1,4,3,1},{4,5,1,1},{0,6,4,1}}},
	["t"] = {4, {{1,0,1,6},{0,2,1,1},{2,2,2,1},{2,6,2,1}}},
	["u"] = {5, {{0,2,1,4},{4,2,1,5},{1,6,3,1}}},
	["v"] = {5, {{0,2,1,3},{4,2,1,3},{1,5,1,1},{3,5,1,1},{2,6,1,1}}},
	["w"] = {5, {{0,2,1,4},{4,2,1,4},{2,3,1,3},{1,6,1,1},{3,6,1,1}}},
	["x"] = {5, {{0,2,1,1},{4,2,1,1},{1,3,1,1},{3,3,1,1},{2,4,1,1},{1,5,1,1},{3,5,1,1},{0,6,1,1},{4,6,1,1}}},
	["y"] = {5, {{0,2,1,4},{4,2,1,6},{1,6,3,1},{1,8,3,1}}},
	["z"] = {5, {{0,2,5,1},{3,3,1,1},{2,4,1,1},{1,5,1,1},{0,6,5,1}}},
	["0"] = {5, {{1,0,3,1},{0,1,1,5},{4,1,1,5},{3,2,1,1},{2,3,1,1},{1,4,1,1},{1,6,3,1}}},
	["1"] = {3, {{1,0,1,7},{0,1,1,1},{0,6,1,1},{2,6,1,1}}},
	["2"] = {5, {{1,0,3,1},{0,1,1,1},{4,1,1,2},{3,3,1,1},{2,4,1,1},{1,5,1,2},{0,6,1,1},{2,6,3,1}}},
	["3"] = {5, {{0,0,4,1},{4,1,1,2},{1,3,3,1},{4,4,1,2},{0,6,4,1}}},
	["4"] = {5, {{0,0,1,4},{3,0,1,7},{1,3,2,1},{4,3,1,1}}},
	["5"] = {5, {{0,0,5,1},{0,1,1,2},{1,2,3,1},{4,3,1,3},{0,5,1,1},{1,6,3,1}}},
	["6"] = {5, {{1,0,3,1},{0,1,1,5},{1,3,3,1},{4,4,1,2},{1,6,3,1}}},
	["7"] = {5, {{0,0,5,1},{4,1,1,1},{3,2,1,1},{2,3,1,1},{1,4,1,3}}},
	["8"] = {5, {{1,0,3,1},{0,1,1,2},{4,1,1,2},{1,3,3,1},{0,4,1,2},{4,4,1,2},{1,6,3,1}}},
	["9"] = {5, {{1,0,3,1},{0,1,1,2},{4,1,1,5},{1,3,3,1},{1,6,3,1}}},
	["+"] = {5, {{2,1,1,5},{0,3,5,1}}},
	["."] = {1, {{0,6,1,1}}},
	[","] = {2, {{0,6,1,1},{0,7,1,1}}},
	[":"] = {1, {{0,2,1,1},{0,6,1,1}}},
	[";"] = {2, {{0,2,1,1},{0,6,1,1},{0,7,1,1}}},
	["!"] = {1, {{0,0,1,4},{0,6,1,1}}},
	["?"] = {5, {{1,0,3,1},{0,1,1,1},{4,1,1,2},{2,3,1,1},{2,4,1,1},{2,6,1,1}}},
	["-"] = {4, {{0,3,4,1}}},
	["_"] = {5, {{0,7,5,1}}},
	["/"] = {5, {{4,0,1,2},{3,2,1,1},{2,3,1,1},{1,4,1,1},{0,5,1,2}}},
	["\\"] = {5, {{0,0,1,2},{1,2,1,1},{2,3,1,1},{3,4,1,1},{4,5,1,2}}},
	["%"] = {5, {{0,0,2,2},{4,0,1,2},{3,2,1,1},{2,3,1,1},{1,4,1,1},{0,5,1,2},{3,5,2,2}}},
	["("] = {3, {{2,0,1,1},{1,1,1,5},{2,6,1,1}}},
	[")"] = {3, {{0,0,1,1},{1,1,1,5},{0,6,1,1}}},
	["["] = {3, {{1,0,2,1},{1,1,1,5},{1,6,2,1}}},
	["]"] = {3, {{0,0,2,1},{1,1,1,5},{0,6,2,1}}},
	["="] = {5, {{0,2,5,1},{0,5,5,1}}},
	["#"] = {5, {{1,0,1,7},{3,0,1,7},{0,2,5,1},{0,5,5,1}}},
	[" "] = {3, {}},
}

local logo_shapes = {
	{46.7477,39.3161,8.5106,39.5137,"F6F7F9"},
	{55.2584,32.6292,35.2584,7.2948,"F6F7F9"},
	{90.5167,39.924,8.5106,8.5106,"F6F7F9"},
	{90.5167,69.7112,8.5106,8.5106,"F6F7F9"},
	{46.7477,78.8298,43.769,7.9027,"F6F7F9"},
	{25.4711,52.0821,9.7264,7.2948,"F6F7F9"},
	{30.3343,56.9453,8.5106,18.845,"F6F7F9"},
	{34.5897,72.7508,8.5106,9.7264,"F6F7F9"},
	{38.845,80.0456,8.5106,6.6869,"F6F7F9"},
	{47.9635,27.1581,7.2948,5.4711,"F6F7F9"},
	{51.6109,23.5106,10.3343,4.8632,"F6F7F9"},
	{60.7295,27.1581,4.8632,5.4711,"F6F7F9"},
	{78.9666,27.1581,4.8632,5.4711,"F6F7F9"},
	{82.614,23.5106,10.9422,4.8632,"F6F7F9"},
	{91.7325,27.1581,7.2948,5.4711,"F6F7F9"},
	{52.8267,54.5137,7.2948,7.2948,"C98793"},
	{85.0456,54.5137,7.2948,7.2948,"C98793"},
}

local default_theme = {
	panel = "2B343E",
	header = "252E38",
	edge = "3D4953",
	row = "2F3943",
	row_edge = "3B4651",
	row_on = "514850",
	on_edge = "F3C3CD",
	accent = "F7B6C2",
	accent_alt = "D9B8FF",
	text = "F6F7F9",
	muted = "BCC4CC",
	dark = "1C242C",
	off = "4D5863",
	knob = "FFF4F6",
	shadow = "101820",
}

local design_width = 1344
local design_height = 756
local pixel_scale = 2

local function round_px(value)
	return math.floor(value * pixel_scale + 0.5)
end

local function color(hex_value)
	return Color3.fromHex(hex_value)
end

local function set_position(object, x, y)
	object.Position = UDim2.fromOffset(round_px(x), round_px(y))
end

local function set_size(object, width, height)
	object.Size = UDim2.fromOffset(round_px(width), round_px(height))
end

local ui_font = Enum.Font.Code

local function text_size_px(cap)
	return math.max(round_px(cap * 1.15), 10)
end

local function text_width(value, cap)
	value = tostring(value or "")
	if #value == 0 then return 0 end
	local ok, bounds = pcall(function()
		return text_service:GetTextSize(value, text_size_px(cap), ui_font, Vector2.new(10000, 1000))
	end)
	if ok and bounds then
		return bounds.X / pixel_scale
	end
	return #value * cap * 0.58
end

local function fit_text(value, cap, maximum_width)
	value = tostring(value or "")
	if text_width(value, cap) <= maximum_width then return value end
	local clipped = value
	while #clipped > 0 and text_width(clipped .. "...", cap) > maximum_width do
		clipped = clipped:sub(1, -2)
	end
	return clipped .. "..."
end

local function merge_theme(custom_theme)
	local result = {}
	for key, value in pairs(default_theme) do
		result[key] = value
	end
	if type(custom_theme) == "table" then
		for key, value in pairs(custom_theme) do
			if result[key] and type(value) == "string" then
				local cleaned = value:gsub("#", "")
				if #cleaned == 6 and cleaned:match("^%x+$") then
					result[key] = string.upper(cleaned)
				end
			end
		end
	end
	return result
end

local function make_instance(ui, class_name, parent, x, y, width, height)
	ui.z_index += 1
	local instance = Instance.new(class_name)
	instance.BorderSizePixel = 0
	instance.BackgroundTransparency = 1
	instance.ZIndex = ui.z_index
	set_position(instance, x or 0, y or 0)
	set_size(instance, width or 0, height or 0)
	instance.Parent = parent
	return instance
end

local function make_box(ui, parent, x, y, width, height, hex_color, alpha, radius)
	local frame = make_instance(ui, "Frame", parent, x, y, width, height)
	frame.BackgroundColor3 = color(hex_color or ui.theme.panel)
	frame.BackgroundTransparency = 1 - (alpha == nil and 1 or alpha)
	if radius then
		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, round_px(radius))
		corner.Parent = frame
	end
	return frame
end

local function make_stroke(ui, object, hex_color, alpha, thickness)
	local outline = Instance.new("UIStroke")
	outline.Color = color(hex_color or ui.theme.edge)
	outline.Transparency = 1 - (alpha == nil and 1 or alpha)
	outline.Thickness = round_px(thickness or 1)
	outline.Parent = object
	return outline
end

local function make_button(ui, parent, x, y, width, height)
	local button = make_instance(ui, "TextButton", parent, x, y, width, height)
	button.Text = ""
	button.AutoButtonColor = false
	button.BackgroundTransparency = 1
	return button
end

local function draw_text(ui, parent, value, x, y, cap, hex_color, align, fixed_width)
	value = tostring(value or "")
	local natural_width = text_width(value, cap)
	local width = math.max(fixed_width or natural_width, 1)
	if align == "R" then
		x -= width
	end
	local label = make_instance(ui, "TextLabel", parent, x, y - 1, width, cap + 3)
	label.BackgroundTransparency = 1
	label.BorderSizePixel = 0
	label.Font = ui_font
	label.TextSize = text_size_px(cap)
	label.TextColor3 = color(hex_color or ui.theme.text)
	label.Text = value
	label.TextXAlignment = align == "R" and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
	label.TextYAlignment = Enum.TextYAlignment.Center
	label.TextTruncate = fixed_width and Enum.TextTruncate.AtEnd or Enum.TextTruncate.None
	label.RichText = false
	return label
end

local function make_motion(ui, initial_value, apply, stiffness, damping)
	local motion = {
		value = initial_value,
		target = initial_value,
		velocity = 0,
		apply = apply,
		stiffness = stiffness or 320,
		damping = damping or 28,
	}
	apply(initial_value, 0)
	return motion
end

local function move_motion(ui, motion, target)
	if ui.destroyed then return end
	motion.target = target
	ui.moving[motion] = true
end

local function connect(ui, signal, callback, owner)
	local connection = signal:Connect(callback)
	table.insert(ui.connections, {
		connection = connection,
		owner = owner,
	})
	return connection
end


local function call_callback(ui, callback, ...)
	if type(callback) ~= "function" or ui.destroyed then return end
	local arguments = table.pack(...)
	task.spawn(function()
		local success, message = pcall(callback, table.unpack(arguments, 1, arguments.n))
		if not success then
			warn("[catgirl_ui] callback error: " .. tostring(message))
		end
	end)
end

local function snap_value(value, minimum, maximum, step)
	value = math.clamp(tonumber(value) or minimum, minimum, maximum)
	if step and step > 0 then
		value = minimum + math.floor(((value - minimum) / step) + 0.5) * step
	end
	return math.clamp(value, minimum, maximum)
end

local function key_name(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then return "M1" end
	if input.UserInputType == Enum.UserInputType.MouseButton2 then return "M2" end
	if input.UserInputType == Enum.UserInputType.MouseButton3 then return "M3" end
	if input.UserInputType ~= Enum.UserInputType.Keyboard then return nil end

	local code = input.KeyCode.Name
	local special = {
		Zero = "0", One = "1", Two = "2", Three = "3", Four = "4",
		Five = "5", Six = "6", Seven = "7", Eight = "8", Nine = "9",
		LeftShift = "LSH", RightShift = "RSH",
		LeftControl = "LCTL", RightControl = "RCTL",
		LeftAlt = "LALT", RightAlt = "RALT",
		Space = "SPC", Tab = "TAB", CapsLock = "CAPS",
		Return = "ENTER", Backspace = "BACK", Delete = "DEL",
	}
	if special[code] then return special[code] end
	if code:match("^%u$") or code:match("^F%d+$") then return code end
	return nil
end

local function normalize_keybind(value)
	if type(value) ~= "string" or value == "" then return nil end
	local key = string.upper(value:gsub("%s+", ""))
	local aliases = {
		NONE = nil, EURO = nil,
		RIGHTSHIFT = "RSH", LEFTSHIFT = "LSH",
		RIGHTCONTROL = "RCTL", LEFTCONTROL = "LCTL",
		RIGHTALT = "RALT", LEFTALT = "LALT",
		SPACE = "SPC", CAPSLOCK = "CAPS", RETURN = "ENTER",
		BACKSPACE = "BACK", DELETE = "DEL",
		MOUSEBUTTON1 = "M1", MOUSEBUTTON2 = "M2", MOUSEBUTTON3 = "M3",
	}
	if aliases[key] ~= nil or key == "NONE" or key == "EURO" then
		return aliases[key]
	end
	return key
end

local function detect_file_io()
	local environment = _G
	if type(getgenv) == "function" then
		local success, result = pcall(getgenv)
		if success and type(result) == "table" then
			environment = result
		end
	end

	local function find_function(name)
		local candidate = rawget(environment, name)
		if type(candidate) == "function" then return candidate end
		local global_candidate = _G[name]
		if type(global_candidate) == "function" then return global_candidate end
		return nil
	end

	return {
		makefolder = find_function("makefolder"),
		isfolder = find_function("isfolder"),
		writefile = find_function("writefile"),
		isfile = find_function("isfile"),
		readfile = find_function("readfile"),
	}
end

local function safe_hex(color_value)
	if typeof(color_value) == "Color3" then
		return color_value:ToHex()
	end
	if type(color_value) == "string" then
		local cleaned = color_value:gsub("#", "")
		if #cleaned == 6 and cleaned:match("^%x+$") then
			return string.upper(cleaned)
		end
	end
	return "F7B6C2"
end

function ui_library.new(options)
	options = options or {}
	local self = setmetatable({}, ui_library)

	self.destroyed = false
	self.z_index = 1
	self.theme = merge_theme(options.theme)
	self.connections = {}
	self.threads = {}
	self.notifications = {}
	self.moving = {}
	self.panels = {}
	self.modules = {}
	self.module_order = {}
	self.array_items = {}
	self.binding = nil
	self.dragging = nil
	self.locked_scroll = nil
	self.panel_drag = nil
	self.clock = 0
	self.design_width = design_width
	self.design_height = design_height
	self.pixel_scale = pixel_scale
	self.config_folder = options.config_folder or "catgirl"
	self.config_name = options.config_name or (tostring(game.PlaceId) .. ".lua")
	self.config_path = self.config_folder .. "/" .. self.config_name
	self.config_io = type(options.config_io) == "table" and options.config_io or detect_file_io()
	self.auto_save_interval = tonumber(options.auto_save_interval) or 15
	self.save_delay = tonumber(options.save_delay) or 0.75
	self.save_thread = nil
	self.save_scheduled = nil
	self.toggle_key = options.toggle_key
	self.config = {version = 1, modules = {}}
	self.legacy_modules = nil

	local player = players.LocalPlayer
	assert(player, "catgirl_ui must be created from a LocalScript")
	local player_gui = options.parent or player:WaitForChild("PlayerGui")

	local screen_gui = Instance.new("ScreenGui")
	screen_gui.Name = options.name or "ScreenGui"
	screen_gui.IgnoreGuiInset = true
	screen_gui.ResetOnSpawn = false
	screen_gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	screen_gui.DisplayOrder = options.display_order or 20
	screen_gui.Parent = player_gui
	self.gui = screen_gui

	local root = Instance.new("Frame")
	root.Name = "root"
	root.Size = UDim2.fromOffset(round_px(design_width), round_px(design_height))
	root.AnchorPoint = Vector2.new(0.5, 0.5)
	root.Position = UDim2.fromScale(0.5, 0.5)
	root.BackgroundTransparency = 1
	root.Parent = screen_gui
	self.root = root
	self.clickgui_visible = true

	local clickgui = Instance.new("Frame")
	clickgui.Name = "clickgui"
	clickgui.Size = UDim2.fromScale(1, 1)
	clickgui.Position = UDim2.fromScale(0, 0)
	clickgui.BackgroundTransparency = 1
	clickgui.Parent = root
	self.clickgui = clickgui

	local ui_scale = Instance.new("UIScale")
	ui_scale.Parent = root
	self.ui_scale = ui_scale

	local function safe_top_y()
		local camera = workspace_service.CurrentCamera
		if not camera then return 12 end
		local viewport = camera.ViewportSize
		local scale = ui_scale.Scale * pixel_scale
		if scale <= 0 then return 12 end
		local root_height_px = design_height * scale
		local root_top_px = (viewport.Y - root_height_px) * 0.5
		local top_inset = gui_service:GetGuiInset().Y
		local min_screen_y = top_inset + 8
		local local_y = (min_screen_y - root_top_px) / scale
		return math.max(local_y, 8)
	end
	self.safe_top_y = safe_top_y

	local function fit_viewport()
		local camera = workspace_service.CurrentCamera
		if not camera then return end
		local viewport = camera.ViewportSize
		ui_scale.Scale = math.min(viewport.X / design_width, viewport.Y / design_height) / pixel_scale
		if self.logo then
			self.logo_base_y = safe_top_y()
			set_position(self.logo, 8, self.logo_base_y + math.sin(self.clock * 2) * 2)
		end
	end
	self.fit_viewport = fit_viewport

	local camera_connection
	local function bind_camera()
		if camera_connection then camera_connection:Disconnect() end
		local camera = workspace_service.CurrentCamera
		if camera then
			camera_connection = camera:GetPropertyChangedSignal("ViewportSize"):Connect(fit_viewport)
			table.insert(self.connections, {connection = camera_connection})
		end
		fit_viewport()
	end
	connect(self, workspace_service:GetPropertyChangedSignal("CurrentCamera"), bind_camera)
	bind_camera()

	self:_load_config()
	self:_build_logo()
	self:_build_array_list()
	self:_bind_input()
	self:_start_render()
	self:_start_auto_save()

	return self
end

function ui_library:_load_config()
	local io = self.config_io or {}
	if type(io.readfile) ~= "function" or type(io.isfile) ~= "function" then return end

	local success, exists = pcall(io.isfile, self.config_path)
	if not success or not exists then return end

	local read_success, raw_data = pcall(io.readfile, self.config_path)
	if not read_success or type(raw_data) ~= "string" or raw_data == "" then return end

	local decode_success, decoded = pcall(function()
		return http_service:JSONDecode(raw_data)
	end)
	if decode_success and type(decoded) == "table" and type(decoded.modules) == "table" then
		self.config = decoded
		self.config.version = tonumber(self.config.version) or 1
	elseif decode_success and type(decoded) == "table" and type(decoded.Modules) == "table" then
		self.legacy_modules = decoded.Modules
		self.config = {version = 1, modules = {}}
	else
		warn("[catgirl_ui] ignored invalid configuration file")
	end
end

function ui_library:_queue_save()
	if self.destroyed or not self.config_io or type(self.config_io.writefile) ~= "function" then return end
	if self.save_scheduled then
		pcall(task.cancel, self.save_scheduled)
		self.save_scheduled = nil
	end
	self.save_scheduled = task.delay(self.save_delay, function()
		self.save_scheduled = nil
		if not self.destroyed then self:save_config() end
	end)
end

function ui_library:save_config()
	if self.destroyed then return false end
	local io = self.config_io or {}
	if type(io.writefile) ~= "function" then return false end

	if type(io.makefolder) == "function" then
		local exists = false
		if type(io.isfolder) == "function" then
			local success, result = pcall(io.isfolder, self.config_folder)
			exists = success and result == true
		end
		if not exists then pcall(io.makefolder, self.config_folder) end
	end

	local encode_success, encoded = pcall(function()
		return http_service:JSONEncode(self.config)
	end)
	if not encode_success then
		warn("[catgirl_ui] could not encode configuration: " .. tostring(encoded))
		return false
	end

	local write_success, write_error = pcall(io.writefile, self.config_path, encoded)
	if not write_success then
		warn("[catgirl_ui] could not save configuration: " .. tostring(write_error))
		return false
	end
	return true
end

function ui_library:_start_auto_save()
	if self.auto_save_interval <= 0 or type(self.config_io.writefile) ~= "function" then return end
	local function schedule()
		if self.destroyed then return end
		self.save_thread = task.delay(self.auto_save_interval, function()
			self.save_thread = nil
			if self.destroyed then return end
			self:save_config()
			schedule()
		end)
	end
	schedule()
end

function ui_library:_build_logo()
	self.logo_base_y = self.safe_top_y and self.safe_top_y() or 12
	local logo = make_instance(self, "Frame", self.root, 8, self.logo_base_y, 120, 100)
	logo.Name = "logo"
	self.logo = logo
	for pass = 1, 2 do
		for _, rectangle in ipairs(logo_shapes) do
			local shift = pass == 1 and 2.5 or 0
			make_box(
				self,
				logo,
				rectangle[1] + shift,
				rectangle[2] + shift,
				rectangle[3],
				rectangle[4],
				pass == 1 and self.theme.shadow or rectangle[5],
				pass == 1 and 0.45 or 1
			)
		end
	end
end

function ui_library:_build_array_list()
	local array_list = make_instance(self, "Frame", self.root, 0, 0, design_width, design_height)
	array_list.Name = "array_list"
	self.array_list = array_list
end

function ui_library:_make_array_item(name)
	local width = text_width(name, 13)
	local item = {
		name = name,
		width = width + 22,
		x = 0,
		y = 715,
	}
	item.frame = make_instance(self, "Frame", self.array_list, design_width, 715, item.width, 27)
	item.trail = make_box(self, item.frame, 0, 3, 0, 21, self.theme.accent, 0, 4)
	item.body = make_box(self, item.frame, 0, 0, width + 15, 27, self.theme.panel, 0.96, 4)
	make_stroke(self, item.body, self.theme.shadow, 0.15, 2)
	item.bar = make_box(self, item.frame, width + 16, 0, 6, 27, self.theme.accent, 1, 2)
	draw_text(self, item.frame, name, 8, 7, 13)

	local function place()
		set_position(item.frame, item.x, item.y)
	end

	item.slide = make_motion(self, 1, function(value, speed)
		item.x = 1330 - item.width + value * (item.width + 24)
		place()
		local smear = math.min(math.abs(speed) * 9, 46)
		set_position(item.trail, speed < 0 and width + 10 or -smear, 3)
		set_size(item.trail, smear, 21)
		item.trail.BackgroundTransparency = 1 - math.min(smear / 90, 0.4)
		item.frame.Visible = value < 0.98
	end, 260, 24)
	item.rise = make_motion(self, 715, function(value)
		item.y = value
		place()
	end, 260, 26)
	return item
end

function ui_library:_refresh_array_list()
	local shown = {}
	for _, module in ipairs(self.module_order) do
		if module.enabled then
			table.insert(shown, module)
		end
	end
	table.sort(shown, function(a, b)
		local width_a = text_width(a.name, 13)
		local width_b = text_width(b.name, 13)
		if width_a == width_b then
			return a.name < b.name
		end
		return width_a < width_b
	end)

	local pitch = math.min(29.5, 736 / math.max(#shown, 1))
	for index, module in ipairs(shown) do
		local item = self.array_items[module.id]
		if not item then
			item = self:_make_array_item(module.name)
			self.array_items[module.id] = item
			item.rise.value = 715.5 - (#shown - index) * pitch
		end
		item.index = index
		move_motion(self, item.rise, 715.5 - (#shown - index) * pitch)
		move_motion(self, item.slide, 0)
	end

	for _, module in ipairs(self.module_order) do
		if not module.enabled then
			local item = self.array_items[module.id]
			if item then move_motion(self, item.slide, 1) end
		end
	end
end

function ui_library:_bind_input()
	connect(self, user_input_service.InputBegan, function(input)
		if self.destroyed then return end
		if self.toggle_key and input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode.Name == self.toggle_key then
			if not user_input_service:GetFocusedTextBox() then
				self:set_visible(not self.clickgui_visible)
			end
			return
		end
		if user_input_service:GetFocusedTextBox() then return end

		local key = key_name(input)
		if self.binding then
			local clear = input.KeyCode == Enum.KeyCode.Backspace or input.KeyCode == Enum.KeyCode.Delete
			if not key and not clear then return end
			local module = self.binding
			if clear then
				module:set_keybind(nil)
			else
				module:set_keybind(key)
			end
			self.binding = nil
			module:_redraw_key()
		elseif key then
			for _, module in ipairs(self.module_order) do
				if module.keybind == key then
					module:toggle()
				end
			end
		end
	end)

	connect(self, user_input_service.InputChanged, function(input)
		if self.destroyed then return end
		if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end

		if self.panel_drag then
			local drag = self.panel_drag
			local scale = self.ui_scale.Scale * pixel_scale
			if scale <= 0 then return end
			local panel = drag.panel
			panel.target_x = math.clamp(drag.x + (input.Position.X - drag.from.X) / scale, 0, design_width - panel.width)
			panel.target_y = math.clamp(drag.y + (input.Position.Y - drag.from.Y) / scale, 0, design_height - 60)
		elseif self.dragging then
			local position = self.dragging
			local drag_x = position.absolute_position.X
			local drag_y = position.absolute_position.Y
			local extent_x = math.max(position.absolute_size.X, 1)
			local extent_y = math.max(position.absolute_size.Y, 1)
			position.callback(
				math.clamp((input.Position.X - drag_x) / extent_x, 0, 1),
				math.clamp((input.Position.Y - drag_y) / extent_y, 0, 1)
			)
		end
	end)

	connect(self, user_input_service.InputEnded, function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
		self.dragging = nil
		self.panel_drag = nil
		if self.locked_scroll then
			self.locked_scroll.ScrollingEnabled = true
			self.locked_scroll = nil
		end
	end)
end

function ui_library:_start_render()
	connect(self, run_service.RenderStepped, function(delta_time)
		if self.destroyed then return end
		delta_time = math.min(delta_time, 1 / 30)
		self.clock += delta_time

		for motion in pairs(self.moving) do
			motion.velocity = (motion.velocity + (motion.target - motion.value) * motion.stiffness * delta_time)
				* math.exp(-motion.damping * delta_time)
			motion.value += motion.velocity * delta_time
			if math.abs(motion.target - motion.value) < 0.002 and math.abs(motion.velocity) < 0.02 then
				motion.value = motion.target
				motion.velocity = 0
				self.moving[motion] = nil
			end
			motion.apply(motion.value, motion.velocity)
		end

		if self.clickgui_visible then
		for _, panel in ipairs(self.panels) do
			local blend = 1 - math.exp(-16 * delta_time)
			local delta_x = (panel.target_x - panel.x) * blend
			local delta_y = (panel.target_y - panel.y) * blend
			panel.x += delta_x
			panel.y += delta_y
			set_position(panel.frame, panel.x, panel.y)
			local velocity_x = delta_x / math.max(delta_time, 1 / 240)
			local velocity_y = delta_y / math.max(delta_time, 1 / 240)
			local speed = math.sqrt(velocity_x * velocity_x + velocity_y * velocity_y)
			for index, ghost in ipairs(panel.ghosts) do
				ghost.Visible = speed > 25
				set_position(ghost, panel.x - velocity_x * 0.022 * index, panel.y - velocity_y * 0.022 * index)
				set_size(ghost, panel.width, panel.height)
				ghost.BackgroundTransparency = 1 - math.min(speed / 2200, 0.24) / index
			end
			if math.abs(delta_y) > 0.05 then
				panel:layout()
			end
		end
		end

		for _, item in pairs(self.array_items) do
			item.bar.BackgroundColor3 = color(self.theme.accent):Lerp(
				color(self.theme.accent_alt),
				0.5 + 0.5 * math.sin(self.clock * 3 - (item.index or 0) * 0.6)
			)
		end

		if self.logo then
			local base_y = self.logo_base_y or 12
			set_position(self.logo, 8, base_y + math.sin(self.clock * 2) * 2)
		end
		if self.binding then
			self.binding:_redraw_key()
		end
	end)
end

function ui_library:set_visible(visible)
	if self.destroyed then return end
	local is_visible = visible == true
	self.clickgui_visible = is_visible
	if self.clickgui then
		self.clickgui.Visible = is_visible
	end
	if not is_visible then
		self.panel_drag = nil
		self.dragging = nil
		if self.locked_scroll then
			self.locked_scroll.ScrollingEnabled = true
			self.locked_scroll = nil
		end
		if self.binding then
			local prev = self.binding
			self.binding = nil
			prev:_redraw_key()
		end
	end
end

function ui_library:toggle_visible()
	self:set_visible(not self.clickgui_visible)
end

function ui_library:create_section(title, options)
	options = options or {}
	local section_names = {[1] = "COMBAT", [2] = "MOVEMENT", [3] = "RENDER", [4] = "PLAYER", [5] = "MISC"}
	if type(title) == "number" then title = section_names[title] or ("SECTION " .. tostring(title)) end
	assert(type(title) == "string" and title ~= "", "section title must be a non-empty string or section index")
	local index = #self.panels + 1
	local column = (index - 1) % 4
	local row = math.floor((index - 1) / 4)
	local x = tonumber(options.x) or (155 + column * 234)
	local y = tonumber(options.y) or (168 - column * 20 + row * 140)
	local width = math.max(tonumber(options.width) or 218, 200)

	local panel = setmetatable({
		ui = self,
		title = title,
		id = options.id or (string.lower(title:gsub("%W+", "_")) .. "_" .. index),
		x = x,
		y = y,
		target_x = x,
		target_y = y,
		width = width,
		height = 100,
		modules = {},
		backs = {},
		ghosts = {},
	}, section_methods)

	for ghost_index = 3, 1, -1 do
		panel.ghosts[ghost_index] = make_box(self, self.clickgui, x, y, width, 100, self.theme.accent, 0, 10)
	end

	panel.frame = make_instance(self, "Frame", self.clickgui, x, y, width, 100)
	panel.frame.Name = "section_" .. panel.id
	for _, thickness in ipairs({7.5, 5, 2.5}) do
		local shade = make_box(self, panel.frame, 0, 3, width, 100, self.theme.shadow, 0, 8)
		make_stroke(self, shade, self.theme.shadow, 0.07, thickness)
		table.insert(panel.backs, shade)
	end
	local back = make_box(self, panel.frame, 0, 0, width, 100, self.theme.panel, 0.96, 8)
	make_stroke(self, back, self.theme.edge, 1, 1.5)
	table.insert(panel.backs, back)

	local header = make_box(self, panel.frame, 2, 1, width - 3, 42, self.theme.header, 1, 6)
	make_box(self, panel.frame, 0, 1, 6, 41, self.theme.accent, 1, 2)
	draw_text(self, header, title, 15, 13, 15)

	panel.scroll = make_instance(self, "ScrollingFrame", panel.frame, -4, 46, width + 8, 100)
	panel.scroll.Name = "content_scroll"
	panel.scroll.ScrollingDirection = Enum.ScrollingDirection.Y
	panel.scroll.CanvasSize = UDim2.fromOffset(0, 0)
	panel.scroll.ScrollBarThickness = round_px(3)
	panel.scroll.ScrollBarImageColor3 = color(self.theme.accent)
	panel.scroll.BackgroundTransparency = 1
	panel.scroll.BorderSizePixel = 0
	panel.scroll.Active = true
	panel.content = make_instance(self, "Frame", panel.scroll, 4, 0, width, 756)
	panel.content.BackgroundTransparency = 1

	local drag_area_button = make_button(self, panel.frame, 0, 0, width, 44)
	connect(self, drag_area_button.InputBegan, function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
		self.z_index += 1
		panel.frame.ZIndex = self.z_index
		self.panel_drag = {
			panel = panel,
			from = input.Position,
			x = panel.target_x,
			y = panel.target_y,
		}
	end, panel)

	table.insert(self.panels, panel)
	panel:layout()
	return panel
end

function section_methods:layout()
	local y = 6
	for _, module in ipairs(self.modules) do
		set_position(module.row, 10, y)
		y += 34
		local has_controls = #module.controls > 0
		local open = has_controls and math.max(module.open_motion.value, 0) or 0
		if module.drawer then
			set_position(module.drawer, 10, y + 5)
			set_size(module.drawer, self.width - 20, module.drawer_height * open)
			module.drawer.Visible = has_controls and open > 0.01
		end
		y += has_controls and ((module.drawer_height + 8) * open + 7.5) or 7.5
	end

	local room = math.max(design_height - (self.y + 50), 140)
	local view_height = math.min(y, room)
	set_size(self.scroll, self.width + 8, view_height)
	self.scroll.CanvasSize = UDim2.fromOffset(0, round_px(y))
	self.height = 50 + view_height
	set_size(self.frame, self.width, self.height)
	for _, background in ipairs(self.backs) do
		set_size(background, self.width, self.height)
	end
end

function section_methods:create_toggle(options)
	options = options or {}
	assert(type(options.name) == "string" and options.name ~= "", "module name is required")
	local ui = self.ui
	local module_id = tostring(options.id or (self.id .. "/" .. options.name))
	assert(not ui.modules[module_id], "duplicate module id: " .. module_id)

	local stored = ui.config.modules[module_id]
	if type(stored) ~= "table" and type(ui.legacy_modules) == "table" then
		local legacy = ui.legacy_modules[options.name]
		if type(legacy) == "table" then
			local migrated_controls = {}
			for name, value in pairs(type(legacy.Sliders) == "table" and legacy.Sliders or {}) do
				migrated_controls[name] = value
			end
			for name, value in pairs(type(legacy.Dropdowns) == "table" and legacy.Dropdowns or {}) do
				migrated_controls[name] = value
			end
			for name, value in pairs(type(legacy.MiniToggles) == "table" and legacy.MiniToggles or {}) do
				migrated_controls[name] = value
			end
			stored = {
				enabled = legacy.Enabled,
				keybind = legacy.Keybind,
				controls = migrated_controls,
			}
		end
	end
	if type(stored) ~= "table" then
		stored = {controls = {}}
	end
	ui.config.modules[module_id] = stored
	if type(stored.controls) ~= "table" then stored.controls = {} end

	local module = setmetatable({
		ui = ui,
		section = self,
		id = module_id,
		name = options.name,
		enabled = stored.enabled == nil and options.enabled == true or stored.enabled == true,
		keybind = stored.keybind ~= nil and stored.keybind or options.keybind,
		auto_disable = options.auto_disable == true and true or tonumber(options.auto_disable) or false,
		callback = options.callback or function() end,
		controls = {},
		stored = stored,
		drawer = nil,
		drawer_height = 0,
		open_motion = nil,
		auto_disable_thread = nil,
	}, module_methods)

	module.keybind = normalize_keybind(module.keybind)
	if stored.enabled == nil and not module.auto_disable then
		stored.enabled = module.enabled
	end

	local row = make_box(ui, self.content, 10, 0, self.width - 20, 34, ui.theme.row, 1, 5)
	module.row = row
	make_stroke(ui, row, ui.theme.row_edge, 1, 1)
	local glow = make_box(ui, row, 0, 0, self.width - 20, 34, ui.theme.row_on, 0, 5)
	local glow_edge = make_stroke(ui, glow, ui.theme.on_edge, 0, 1.6)
	module.glow = glow
	local row_button = make_button(ui, row, 0, 0, self.width - 20, 34)
	connect(ui, row_button.Activated, function() module:toggle() end, module)

	local label_cap = 12
	local label = draw_text(ui, row, module.name, 8, 10, label_cap, ui.theme.text, "L", 100)
	module.label = label
	local plus = make_box(ui, row, 120, 10.5, 13, 13, ui.theme.row, 1, 3)
	make_stroke(ui, plus, "8B959F", 0.75, 0.85)
	local bar_t = 0.85
	local plus_h = make_box(ui, plus, (13 - 6) * 0.5, (13 - bar_t) * 0.5, 6, bar_t, ui.theme.text)
	local plus_vertical = make_box(ui, plus, (13 - bar_t) * 0.5, (13 - 6) * 0.5, bar_t, 6, ui.theme.text)
	plus_h.BorderSizePixel = 0
	plus_vertical.BorderSizePixel = 0
	module.plus_vertical = plus_vertical

	local track = make_box(ui, row, self.width - 62, 7.5, 36, 19, ui.theme.off, 1, 5)
	local track_edge = make_stroke(ui, track, ui.theme.accent, 0, 2.5)
	local knob = make_box(ui, track, 2, 2, 15, 15, ui.theme.knob, 1, 3)
	module.switch_motion = make_motion(ui, module.enabled and 1 or 0, function(value, speed)
		local t = math.clamp(value, 0, 1)
		local smear = math.min(math.abs(speed) * 1.6, 12)
		set_position(knob, math.clamp(2 + 17 * value - smear / 2, 1, 35 - 15 - smear), 2)
		set_size(knob, 15 + smear, 15)
		track.BackgroundColor3 = color(ui.theme.off):Lerp(color(ui.theme.accent), t)
		track_edge.Transparency = 1 - 0.18 * t
		glow.BackgroundTransparency = 1 - t
		glow_edge.Transparency = 1 - t
	end, 300, 22)

	local key_box = make_box(ui, row, self.width - 104, 8.5, 38, 17, ui.theme.row, 1, 3)
	make_stroke(ui, key_box, "8B959F", 0.75, 1)
	module.key_box = key_box
	module.key_button = make_button(ui, row, self.width - 104, 7.5, 38, 19)
	module.key_text = nil
	module.key_x = self.width - 104
	module.bump_motion = make_motion(ui, 0, function(value)
		set_position(key_box, module.key_x, 8.5 - value * 3)
	end, 420, 16)

	function module:_layout_row()
		local key_w = key_box.Size.X.Offset / pixel_scale
		local key_left = self.section.width - 66 - key_w
		local has_controls = #module.controls > 0
		local reserve = has_controls and 25 or 6
		local max_label_w = math.max(key_left - 8 - reserve, 36)
		local desired_w = text_width(module.name, label_cap)
		local label_w = math.min(desired_w, max_label_w)
		set_size(module.label, math.max(label_w, 1), label_cap + 3)
		if module.plus then
			module.plus.Visible = has_controls
			set_position(module.plus, 8 + label_w + 6, 10.5)
		end
		if module.plus_button then
			module.plus_button.Visible = has_controls
			set_position(module.plus_button, 8 + label_w + 4, 7.5)
		end
	end

	function module:_redraw_key()
		local current = ui.binding == module and string.rep(".", 1 + math.floor((os.clock() * 4) % 3)) or module.keybind or "NONE"
		if current == module.shown_key then return end
		module.shown_key = current
		local width = math.max(text_width(current, 9) + 8, 24)
		set_size(key_box, width, 17)
		module.key_x = self.section.width - 66 - width
		set_position(key_box, module.key_x, 8.5)
		set_size(module.key_button, width, 19)
		set_position(module.key_button, self.section.width - 66 - width, 7.5)
		if module.key_text then module.key_text:Destroy() end
		module.key_text = draw_text(ui, key_box, current, (width - text_width(current, 9)) / 2, 4, 9, ui.theme.muted)
		if module._layout_row then module:_layout_row() end
	end
	module:_redraw_key()

	module.open_motion = make_motion(ui, 0, function(value)
		local alpha = math.clamp(value, 0, 1)
		set_size(plus_vertical, 0.85, 6 * (1 - alpha))
		set_position(plus_vertical, (13 - 0.85) * 0.5, (13 - 6) * 0.5 + 3 * alpha)
		plus.BackgroundColor3 = color(ui.theme.row):Lerp(color(ui.theme.row_on), alpha)
		if module.drawer then self:layout() end
	end, 260, 25)

	local plus_button = make_button(ui, row, 120, 6, 18, 19)
	module.plus = plus
	module.plus_button = plus_button
	module:_layout_row()
	connect(ui, plus_button.Activated, function()
		if #module.controls == 0 then return end
		module:set_open(module.open_motion.target < 0.5)
	end, module)
	connect(ui, module.key_button.Activated, function()
		local previous = ui.binding
		ui.binding = module
		if previous then previous:_redraw_key() end
		module:_redraw_key()
		module.bump_motion.velocity = 9
		move_motion(ui, module.bump_motion, 0)
	end, module)

	ui.modules[module_id] = module
	table.insert(ui.module_order, module)
	table.insert(self.modules, module)
	self:layout()

	if module.enabled then
		module:_apply_enabled_visual()
		call_callback(ui, module.callback, true)
		module:_schedule_auto_disable()
	end
	return module
end

function module_methods:_apply_enabled_visual()
	move_motion(self.ui, self.switch_motion, self.enabled and 1 or 0)
	self.ui:_refresh_array_list()
end

function module_methods:set_enabled(enabled, silent)
	if self.ui.destroyed then return end
	enabled = enabled == true
	if self.enabled == enabled then return end
	self.enabled = enabled
	if not self.auto_disable then
		self.stored.enabled = enabled
	end
	self:_apply_enabled_visual()
	self.ui:_queue_save()
	if not silent then
		call_callback(self.ui, self.callback, enabled)
	end

	self:_schedule_auto_disable()
end

function module_methods:_schedule_auto_disable()
	if self.auto_disable_thread then
		pcall(task.cancel, self.auto_disable_thread)
		self.auto_disable_thread = nil
	end
	if self.enabled and self.auto_disable then
		local delay_time = type(self.auto_disable) == "number" and self.auto_disable or 1
		self.auto_disable_thread = task.delay(math.max(delay_time, 0.05), function()
			self.auto_disable_thread = nil
			if not self.ui.destroyed then self:set_enabled(false) end
		end)
	end
end

function module_methods:toggle()
	self:set_enabled(not self.enabled)
end

function module_methods:get_enabled()
	return self.enabled
end

function module_methods:set_keybind(key)
	if self.ui.destroyed then return end
	self.keybind = normalize_keybind(key)
	self.stored.keybind = self.keybind or "NONE"
	self:_redraw_key()
	self.ui:_queue_save()
end

function module_methods:set_open(open)
	if self.ui.destroyed then return end
	if #self.controls == 0 then
		move_motion(self.ui, self.open_motion, 0)
		return
	end
	if open and not self.drawer then
		self:_build_drawer()
	end
	move_motion(self.ui, self.open_motion, open and 1 or 0)
end


function module_methods:_reflow_drawer()
	if not self.drawer then return end
	local y = 12
	local control_gap = 8
	for index, control in ipairs(self.controls) do
		if control.frame then
			set_position(control.frame, 7, y)
			set_size(control.frame, self.section.width - 36, control:get_height())
		end
		y += control:get_height()
		if index < #self.controls then
			y += control_gap
		end
	end
	self.drawer_height = y + 12
	set_size(self.drawer, self.section.width - 20, self.drawer_height)
	set_size(self.drawer_body, self.section.width - 22, self.drawer_height - 2)
	self.section:layout()
end

function module_methods:_build_drawer()
	if self.drawer then return end
	local ui = self.ui
	self.drawer_owner = {}
	self.drawer = make_instance(ui, "Frame", self.section.content, 10, 0, self.section.width - 20, 0)
	self.drawer.Name = "drawer_" .. self.id:gsub("%W", "_")
	self.drawer.ClipsDescendants = true
	local body = make_box(ui, self.drawer, 1, 1, self.section.width - 22, 10, "222B34", 1, 6)
	self.drawer_body = body
	make_stroke(ui, body, ui.theme.accent, 0.8, 1)

	for _, control in ipairs(self.controls) do
		control:_build(body, self.drawer_owner)
	end
	self:_reflow_drawer()
end

function module_methods:_add_control(kind, options)
	options = options or {}
	assert(type(options.name) == "string" and options.name ~= "", "control name is required")
	local control_id = tostring(options.id or options.name)
	for _, existing in ipairs(self.controls) do
		assert(existing.id ~= control_id, "duplicate control id: " .. control_id)
	end

	local stored = self.stored.controls[control_id]
	local default_value = options.default
	if stored ~= nil then default_value = stored end

	local control = setmetatable({
		ui = self.ui,
		module = self,
		id = control_id,
		name = options.name,
		kind = kind,
		callback = options.callback or function() end,
		fire_initial = options.fire_initial ~= false,
		options = options,
		stored = self.stored.controls,
		frame = nil,
	}, control_methods)

	if kind == "slider" then
		control.minimum = tonumber(options.min) or 0
		control.maximum = tonumber(options.max) or 100
		assert(control.maximum > control.minimum, "slider max must be greater than min")
		control.step = tonumber(options.step)
		control.format = type(options.format) == "string" and options.format or "%.1f"
		control.value = snap_value(default_value == nil and control.minimum or default_value, control.minimum, control.maximum, control.step)
	elseif kind == "mini_toggle" then
		control.value = default_value == true
	elseif kind == "dropdown" then
		control.items = options.items or options.list or {}
		assert(type(control.items) == "table", "dropdown items must be a table")
		control.value = default_value
		if control.value ~= nil then
			local candidate = tostring(control.value)
			local found = false
			for _, item in ipairs(control.items) do
				if tostring(item) == candidate then found = true break end
			end
			control.value = found and candidate or control.items[1]
		else
			control.value = control.items[1]
		end
		if control.value ~= nil then control.value = tostring(control.value) end
	elseif kind == "textbox" then
		control.value = tostring(default_value == nil and "" or default_value)
	elseif kind == "color_picker" then
		control.value = safe_hex(default_value or options.default_color or self.ui.theme.accent)
	end

	table.insert(self.controls, control)
	if self._layout_row then self:_layout_row() end
	self.stored.controls[control_id] = control:_serialize()
	if self.drawer then
		control:_build(self.drawer_body, self.drawer_owner)
		self:_reflow_drawer()
	end
	self.ui:_queue_save()

	if control.fire_initial then
		call_callback(self.ui, control.callback, control:get())
	end
	return control
end

function module_methods:create_slider(options)
	return self:_add_control("slider", options)
end

function module_methods:create_mini_toggle(options)
	return self:_add_control("mini_toggle", options)
end

module_methods.create_checkbox = module_methods.create_mini_toggle

function module_methods:create_dropdown(options)
	return self:_add_control("dropdown", options)
end

function module_methods:create_textbox(options)
	return self:_add_control("textbox", options)
end

function module_methods:create_color_picker(options)
	return self:_add_control("color_picker", options)
end

function control_methods:get()
	if self.kind == "color_picker" then
		return Color3.fromHex(self.value)
	end
	return self.value
end

function control_methods:_serialize()
	if self.kind == "color_picker" then return self.value end
	return self.value
end

function control_methods:set(value, silent)
	if self.ui.destroyed then return end
	if self.kind == "slider" then
		value = snap_value(value, self.minimum, self.maximum, self.step)
	elseif self.kind == "mini_toggle" then
		value = value == true
	elseif self.kind == "dropdown" then
		value = tostring(value)
		local found = false
		for _, item in ipairs(self.items) do
			if tostring(item) == value then found = true break end
		end
		if not found then return end
	elseif self.kind == "textbox" then
		value = tostring(value or "")
		local max_length = tonumber(self.options.max_length)
		if max_length and max_length >= 0 then value = string.sub(value, 1, max_length) end
	elseif self.kind == "color_picker" then
		value = safe_hex(value)
	end

	if self.value == value then return end
	self.value = value
	self.stored[self.id] = self:_serialize()
	self:_update_visual()
	self.ui:_queue_save()
	if not silent then call_callback(self.ui, self.callback, self:get()) end
end

function control_methods:get_height()
	if self.kind == "slider" then return 32 end
	if self.kind == "mini_toggle" then return 22 end
	if self.kind == "dropdown" then
		return 24 + (self.open and (#self.items * 19 + 2) or 0)
	end
	if self.kind == "textbox" then return 24 end
	if self.kind == "color_picker" then return 82 end
	return 24
end


function control_methods:_build(parent, owner)
	local ui = self.ui
	local frame = make_instance(ui, "Frame", parent, 7, 0, self.module.section.width - 36, self:get_height())
	frame.BackgroundTransparency = 1
	self.frame = frame

	if self.kind == "slider" then
		self:_build_slider(frame, owner)
	elseif self.kind == "mini_toggle" then
		self:_build_mini_toggle(frame, owner)
	elseif self.kind == "dropdown" then
		self:_build_dropdown(frame, owner)
	elseif self.kind == "textbox" then
		self:_build_textbox(frame, owner)
	elseif self.kind == "color_picker" then
		self:_build_color_picker(frame, owner)
	end
end

function control_methods:_build_slider(frame, owner)
	local ui = self.ui
	local frame_w = self.module.section.width - 36
	local inner_x = 8
	local inner_w = frame_w - 16
	local right_x = frame_w - 8
	draw_text(ui, frame, self.name, inner_x, 0, 10)
	local value_holder
	local track = make_box(ui, frame, inner_x, 19, inner_w, 5, ui.theme.dark, 1, 2)
	local fill = make_box(ui, track, 0, 0, 0, 5, ui.theme.accent, 1, 2)
	local knob = make_box(ui, frame, inner_x, 15, 10, 14, ui.theme.knob, 1, 3)
	make_stroke(ui, knob, ui.theme.accent, 0.35, 1.5)
	self.fill = fill
	self.knob = knob
	self.value_holder = value_holder

	local function format_value(value)
		local number = value
		if self.format:find("%%d") then number = math.floor(number + 0.5) end
		local success, formatted = pcall(string.format, self.format, number)
		return success and formatted or tostring(number)
	end

	self._update_slider_visual = function()
		local alpha = (self.value - self.minimum) / (self.maximum - self.minimum)
		set_size(fill, inner_w * alpha, 5)
		set_position(knob, math.clamp(inner_x + inner_w * alpha - 5, inner_x, right_x - 10), 15)
		local formatted = format_value(self.value)
		if formatted ~= self.last_formatted then
			self.last_formatted = formatted
			if self.value_holder then self.value_holder:Destroy() end
			self.value_holder = draw_text(ui, frame, formatted, right_x, 0, 10, ui.theme.text, "R")
		end
	end

	self._update_slider_visual()
	local drag_button = make_button(ui, frame, inner_x, 10, inner_w, 18)
	connect(ui, drag_button.InputBegan, function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
		local absolute_position = drag_button.AbsolutePosition
		local absolute_size = drag_button.AbsoluteSize
		local function update(x)
			local alpha = math.clamp((x - absolute_position.X) / math.max(absolute_size.X, 1), 0, 1)
			self:set(self.minimum + alpha * (self.maximum - self.minimum))
		end
		ui.dragging = {
			absolute_position = absolute_position,
			absolute_size = absolute_size,
			callback = function(x) self:set(self.minimum + x * (self.maximum - self.minimum)) end,
		}
		ui.locked_scroll = self.module.section.scroll
		ui.locked_scroll.ScrollingEnabled = false
		update(input.Position.X)
	end, owner)
end

function control_methods:_build_mini_toggle(frame, owner)
	local ui = self.ui
	local frame_w = self.module.section.width - 36
	local inner_x = 8
	local inner_w = frame_w - 16
	local box_x = frame_w - 8 - 14
	draw_text(ui, frame, self.name, inner_x, 5, 10)
	local checkbox = make_box(ui, frame, box_x, 2, 14, 14, ui.theme.dark, 1, 3)
	make_stroke(ui, checkbox, "8B959F", 0.75, 0.85)
	local dot = make_box(ui, checkbox, 7, 7, 0, 0, ui.theme.accent, 1, 2)
	local check_motion = make_motion(ui, self.value and 1 or 0, function(value)
		local diameter = math.max(value, 0) * 8
		set_position(dot, 7 - diameter / 2, 7 - diameter / 2)
		set_size(dot, diameter, diameter)
		set_position(checkbox, box_x, 2 - math.sin(math.clamp(value, 0, 1) * math.pi) * 2)
	end, 380, 18)
	self.check_motion = check_motion
	self._update_visual = function()
		move_motion(ui, check_motion, self.value and 1 or 0)
	end
	local click = make_button(ui, frame, inner_x, 0, inner_w, 20)
	connect(ui, click.Activated, function() self:set(not self.value) end, owner)
end

function control_methods:_build_dropdown(frame, owner)
	local ui = self.ui
	local frame_w = self.module.section.width - 36
	local inner_x = 8
	local box_w = math.min(96, frame_w - 76)
	local box_x = frame_w - 8 - box_w
	local bar_t = 0.85
	local icon_cx = box_w - 9
	local icon_cy = 9
	draw_text(ui, frame, self.name, inner_x, 5, 10)
	local dropdown = make_box(ui, frame, box_x, 2, box_w, 18, ui.theme.dark, 1, 3)
	make_stroke(ui, dropdown, "8B959F", 0.75, 0.85)
	make_box(ui, dropdown, icon_cx - 3, icon_cy - bar_t * 0.5, 6, bar_t, ui.theme.text)
	local arrow = make_box(ui, dropdown, icon_cx - bar_t * 0.5, icon_cy - 3, bar_t, 6, ui.theme.text)
	self.dropdown_label = nil
	self.dropdown_list = make_instance(ui, "Frame", frame, box_x, 23, box_w, 0)
	self.dropdown_list.ClipsDescendants = true
	self.dropdown_list.BackgroundTransparency = 1
	self.dropdown_marks = {}

	local function update_label()
		if self.dropdown_label then self.dropdown_label:Destroy() end
		local shown = fit_text(tostring(self.value or "Select"), 10, box_w - 22)
		self.dropdown_label = draw_text(ui, dropdown, shown, 6, 4, 10, ui.theme.text)
	end
	update_label()

	for index, item in ipairs(self.items) do
		local row = make_box(ui, self.dropdown_list, 0, (index - 1) * 19, box_w, 19, ui.theme.dark, 1)
		draw_text(ui, row, fit_text(tostring(item), 10, box_w - 12), 6, 4, 10, ui.theme.text)
		local item_button = make_button(ui, row, 0, 0, box_w, 19)
		self.dropdown_marks[index] = row
		connect(ui, item_button.Activated, function()
			self:set(tostring(item))
			self.open = false
			self:_update_dropdown()
			self.module:_reflow_drawer()
		end, owner)
	end

	local unfold = make_motion(ui, self.open and 1 or 0, function(value)
		local alpha = math.max(value, 0)
		set_size(self.dropdown_list, box_w, (#self.items * 19) * alpha)
		self.dropdown_list.Visible = alpha > 0.01
		set_size(arrow, bar_t, 6 * math.max(1 - alpha, 0))
		set_position(arrow, icon_cx - bar_t * 0.5, icon_cy - 3 * math.max(1 - alpha, 0))
	end, 340, 27)
	self.dropdown_motion = unfold

	self._update_dropdown = function()
		update_label()
		for index, row in ipairs(self.dropdown_marks) do
			row.BackgroundColor3 = color(tostring(self.items[index]) == tostring(self.value) and ui.theme.row_on or ui.theme.dark)
		end
		move_motion(ui, unfold, self.open and 1 or 0)
	end

	local click = make_button(ui, frame, box_x, 2, box_w, 18)
	connect(ui, click.Activated, function()
		self.open = not self.open
		self:_update_dropdown()
		self.module:_reflow_drawer()
	end, owner)
	self:_update_dropdown()
end

function control_methods:_build_textbox(frame, owner)
	local ui = self.ui
	local frame_w = self.module.section.width - 36
	local inner_x = 8
	local box_w = math.min(96, frame_w - 76)
	local box_x = frame_w - 8 - box_w
	draw_text(ui, frame, self.name, inner_x, 6, 10)
	local field = make_box(ui, frame, box_x, 2, box_w, 20, ui.theme.dark, 1, 3)
	local edge = make_stroke(ui, field, "8B959F", 0.75, 0.85)
	field.ClipsDescendants = true
	local input = make_instance(ui, "TextBox", field, 6, 0, box_w - 12, 20)
	input.BackgroundTransparency = 1
	input.ClearTextOnFocus = false
	input.ClipsDescendants = true
	input.Font = ui_font
	input.TextSize = text_size_px(9.5)
	input.TextTruncate = Enum.TextTruncate.AtEnd
	input.TextColor3 = color(ui.theme.text)
	input.PlaceholderColor3 = color(ui.theme.muted)
	input.PlaceholderText = self.options.placeholder or "Type..."
	input.Text = self.value
	input.TextXAlignment = Enum.TextXAlignment.Left
	input.TextYAlignment = Enum.TextYAlignment.Center
	self.input = input

	local focus_motion = make_motion(ui, 0, function(value)
		edge.Color = color(ui.theme.muted):Lerp(color(ui.theme.accent), math.clamp(value, 0, 1))
		edge.Thickness = round_px(1 + math.max(value, 0) * 0.8)
	end)
	connect(ui, input.Focused, function() move_motion(ui, focus_motion, 1) end, owner)
	connect(ui, input.FocusLost, function()
		move_motion(ui, focus_motion, 0)
		self:set(input.Text)
	end, owner)
end

function control_methods:_build_color_picker(frame, owner)
	local ui = self.ui
	local frame_w = self.module.section.width - 36
	local inner_x = 8
	local inner_w = frame_w - 16
	local right_x = frame_w - 8
	local hue, saturation, value = Color3.fromHex(self.value):ToHSV()
	draw_text(ui, frame, self.name, inner_x, 0, 10)
	local swatch = make_box(ui, frame, right_x - 24, 0, 24, 10, self.value, 1, 2)
	self.swatch = swatch

	local square_y = 16
	local square = make_box(ui, frame, inner_x, square_y, inner_w, 46, "FFFFFF", 1, 2)
	local function gradient(target, color_sequence, transparency_sequence, rotation)
		local gradient_object = Instance.new("UIGradient")
		if color_sequence then gradient_object.Color = color_sequence end
		if transparency_sequence then gradient_object.Transparency = transparency_sequence end
		gradient_object.Rotation = rotation or 0
		gradient_object.Parent = target
		return gradient_object
	end
	local white_layer = make_box(ui, frame, inner_x, square_y, inner_w, 46, "FFFFFF", 1, 2)
	gradient(white_layer, nil, NumberSequence.new(0, 1))
	local black_layer = make_box(ui, frame, inner_x, square_y, inner_w, 46, "000000", 1, 2)
	gradient(black_layer, nil, NumberSequence.new(1, 0), 90)

	local hue_bar = make_box(ui, frame, inner_x, square_y + 52, inner_w, 8, "FFFFFF", 1, 2)
	local hue_points = {}
	for index = 0, 6 do
		table.insert(hue_points, ColorSequenceKeypoint.new(index / 6, Color3.fromHSV(index / 6, 1, 1)))
	end
	gradient(hue_bar, ColorSequence.new(hue_points))

	local ring = make_box(ui, frame, 0, 0, 7, 7, "FFFFFF", 0, 4)
	make_stroke(ui, ring, "FFFFFF", 1, 1)
	local marker = make_box(ui, frame, 0, square_y + 50, 4, 12, "FFFFFF", 1, 1)
	make_stroke(ui, marker, ui.theme.shadow, 0.8, 0.85)

	local function draw_color()
		local base = Color3.fromHSV(hue, 1, 1)
		square.BackgroundColor3 = base
		local selected = Color3.fromHSV(hue, saturation, value)
		swatch.BackgroundColor3 = selected
		set_position(
			ring,
			inner_x + math.clamp(inner_w * saturation - 3.5, 0, inner_w - 7),
			square_y + math.clamp(46 * (1 - value) - 3.5, 0, 46 - 7)
		)
		set_position(marker, inner_x + math.clamp(inner_w * hue - 2, 0, inner_w - 4), square_y + 50)
		self.value = selected:ToHex()
		self.stored[self.id] = self.value
	end

	self._update_visual = function()
		hue, saturation, value = Color3.fromHex(self.value):ToHSV()
		draw_color()
	end

	local saturation_button = make_button(ui, frame, inner_x, square_y, inner_w, 46)
	connect(ui, saturation_button.InputBegan, function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
		local p, s = saturation_button.AbsolutePosition, saturation_button.AbsoluteSize
		local function update(fx, fy)
			saturation, value = fx, 1 - fy
			draw_color()
			self.ui:_queue_save()
			call_callback(ui, self.callback, Color3.fromHSV(hue, saturation, value))
		end
		ui.dragging = {absolute_position = p, absolute_size = s, callback = update}
		ui.locked_scroll = self.module.section.scroll
		ui.locked_scroll.ScrollingEnabled = false
		update(
			math.clamp((input.Position.X - p.X) / math.max(s.X, 1), 0, 1),
			math.clamp((input.Position.Y - p.Y) / math.max(s.Y, 1), 0, 1)
		)
	end, owner)

	local hue_button = make_button(ui, frame, inner_x, square_y + 50, inner_w, 12)
	connect(ui, hue_button.InputBegan, function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
		local p, s = hue_button.AbsolutePosition, hue_button.AbsoluteSize
		local function update(fx)
			hue = fx
			draw_color()
			self.ui:_queue_save()
			call_callback(ui, self.callback, Color3.fromHSV(hue, saturation, value))
		end
		ui.dragging = {absolute_position = p, absolute_size = s, callback = update}
		ui.locked_scroll = self.module.section.scroll
		ui.locked_scroll.ScrollingEnabled = false
		update(math.clamp((input.Position.X - p.X) / math.max(s.X, 1), 0, 1))
	end, owner)
	draw_color()
end

function control_methods:_update_visual()
	if self.kind == "slider" and self._update_slider_visual then
		self._update_slider_visual()
	elseif self.kind == "mini_toggle" and self.check_motion then
		move_motion(self.ui, self.check_motion, self.value and 1 or 0)
	elseif self.kind == "dropdown" and self._update_dropdown then
		self:_update_dropdown()
	elseif self.kind == "textbox" and self.input then
		self.input.Text = self.value
	elseif self.kind == "color_picker" and self.swatch then
		if self._update_visual then self._update_visual() end
	end
end

function ui_library:_layout_notifications()
	for index, notification in ipairs(self.notifications) do
		notification.y = 22 + (index - 1) * 66
		notification.motion.apply(notification.motion.value, notification.motion.velocity)
	end
end

function ui_library:notify(title, description, duration)
	if self.destroyed then return end
	title = tostring(title or "Notification")
	description = tostring(description or ""):gsub("%s+", " ")
	local width, height = 212, 56
	local frame = make_box(self, self.root, design_width + 20, 22, width, height, self.theme.panel, 0.98, 6)
	make_stroke(self, frame, self.theme.edge, 1, 1.2)
	title = fit_text(title, 11, width - 20)
	description = fit_text(description, 9, width - 20)
	draw_text(self, frame, title, 10, 8, 11, self.theme.accent)
	draw_text(self, frame, description, 10, 31, 9, self.theme.muted)

	local notification = {frame = frame, y = 22}
	notification.motion = make_motion(self, 0, function(value)
		local x = design_width - width + (1 - value) * (width + 22)
		set_position(frame, x, notification.y)
	end, 340, 28)
	table.insert(self.notifications, notification)
	self:_layout_notifications()
	move_motion(self, notification.motion, 1)

	local close_thread
	close_thread = task.delay(math.max(tonumber(duration) or 3, 0.1), function()
		for index, thread in ipairs(self.threads) do
			if thread == close_thread then table.remove(self.threads, index) break end
		end
		if self.destroyed then return end
		move_motion(self, notification.motion, 0)
		local cleanup_thread
		cleanup_thread = task.delay(0.45, function()
			for index, thread in ipairs(self.threads) do
				if thread == cleanup_thread then table.remove(self.threads, index) break end
			end
			if frame and frame.Parent then frame:Destroy() end
			for index, item in ipairs(self.notifications) do
				if item == notification then
					table.remove(self.notifications, index)
					break
				end
			end
			if not self.destroyed then self:_layout_notifications() end
		end)
		table.insert(self.threads, cleanup_thread)
	end)
	table.insert(self.threads, close_thread)
	return frame
end

function ui_library:destroy()
	if self.destroyed then return end

	for _, module in ipairs(self.module_order) do
		if module.enabled then
			module:set_enabled(false)
		end
		if module.auto_disable_thread then
			pcall(task.cancel, module.auto_disable_thread)
			module.auto_disable_thread = nil
		end
	end
	self:save_config()

	self.destroyed = true
	self.binding = nil
	self.dragging = nil
	self.panel_drag = nil
	if self.save_scheduled then pcall(task.cancel, self.save_scheduled) end
	if self.save_thread then pcall(task.cancel, self.save_thread) end
	for _, thread in ipairs(self.threads) do pcall(task.cancel, thread) end
	table.clear(self.threads)
	for _, entry in ipairs(self.connections) do
		if entry.connection.Connected then
			entry.connection:Disconnect()
		end
	end
	table.clear(self.connections)
	table.clear(self.moving)
	if self.gui and self.gui.Parent then
		self.gui:Destroy()
	end
end


return ui_library
