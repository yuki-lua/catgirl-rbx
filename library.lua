local players = game:GetService("Players")
local user_input_service = game:GetService("UserInputService")
local run_service = game:GetService("RunService")
local http_service = game:GetService("HttpService")
local workspace_service = game:GetService("Workspace")
local gui_service = game:GetService("GuiService")
local text_service = game:GetService("TextService")
local lighting_service = game:GetService("Lighting")

local ui_library = {}
ui_library.__index = ui_library

local section_methods = {}
section_methods.__index = section_methods

local module_methods = {}
module_methods.__index = module_methods

local control_methods = {}
control_methods.__index = control_methods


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

local function cat_base(body_col, ear_col, eye_col, extras)
	local shapes = {
		-- C-shaped cat body
		{46.7477,39.3161,8.5106,39.5137,body_col},
		{55.2584,32.6292,35.2584,7.2948,body_col},
		{90.5167,39.924,8.5106,8.5106,body_col},
		{90.5167,69.7112,8.5106,8.5106,body_col},
		{46.7477,78.8298,43.769,7.9027,body_col},
		-- tail
		{25.4711,52.0821,9.7264,7.2948,body_col},
		{30.3343,56.9453,8.5106,18.845,body_col},
		{34.5897,72.7508,8.5106,9.7264,body_col},
		{38.845,80.0456,8.5106,6.6869,body_col},
		-- ears
		{47.9635,27.1581,7.2948,5.4711,ear_col},
		{51.6109,23.5106,10.3343,4.8632,ear_col},
		{60.7295,27.1581,4.8632,5.4711,ear_col},
		{78.9666,27.1581,4.8632,5.4711,ear_col},
		{82.614,23.5106,10.9422,4.8632,ear_col},
		{91.7325,27.1581,7.2948,5.4711,ear_col},
		-- blush eyes
		{52.8267,54.5137,7.2948,7.2948,eye_col},
		{85.0456,54.5137,7.2948,7.2948,eye_col},
	}
	if extras then
		for _, r in ipairs(extras) do
			table.insert(shapes, r)
		end
	end
	return shapes
end

local logo_themes = {
	Normal = cat_base("F6F7F9", "F6F7F9", "E6A1AF"),
	Christmas = cat_base("F6F7F9", "F6F7F9", "E6A1AF", {
		-- santa hat brim & tilted red cap
		{47,20,52,6.5,"FFFFFF"},
		{53,13,36,7,"D9434F"},
		{59,7,24,6,"D9434F"},
		{67,3,11,4,"D9434F"},
		{79,9,9,6,"D9434F"},
		{85,13,9,9,"FFFFFF"},
		-- cozy scarf accent on tail base
		{46,74,44,4.5,"D9434F"},
		{60,74,8,4.5,"FFFFFF"},
		{76,74,8,4.5,"5BD986"},
	}),
	Halloween = cat_base("2E233A", "3E2F4F", "FF8C2A", {
		-- witch hat brim & pointed crown
		{41,22,63,5,"1A1422"},
		{53,16,38,6,"FF8C2A"},
		{56,9,28,7,"231A2E"},
		{62,3,16,6,"231A2E"},
		{69,-1,8,4,"231A2E"},
	}),
	Crown = cat_base("F6F7F9", "F6F7F9", "E6A1AF", {
		-- golden pixel crown between ears
		{61,21,23,6,"F5C45E"},
		{61,15,5,6,"F5C45E"},
		{70,12,5,9,"F5C45E"},
		{79,15,5,6,"F5C45E"},
		-- crown jewels
		{62.5,22.5,3,3,"E0485C"},
		{71,19,3,3,"38BDF8"},
		{80,22.5,3,3,"E0485C"},
	}),
	Halo = cat_base("F6F7F9", "F6F7F9", "E6A1AF", {
		-- floating golden angel halo
		{56,8,34,4,"FFE07A"},
		{51,11,5,4,"FFE07A"},
		{90,11,5,4,"FFE07A"},
		{56,14,34,3.5,"F5C45E"},
	}),
	Devil = cat_base("241B24", "241B24", "FF4D6D", {
		-- curved crimson horns
		{49,21,6,7,"E0485C"},
		{46,15,6,6,"E0485C"},
		{43,10,5,5,"B82D42"},
		{90,21,6,7,"E0485C"},
		{93,15,6,6,"E0485C"},
		{97,10,5,5,"B82D42"},
	}),
	Headphones = cat_base("F6F7F9", "F6F7F9", "E6A1AF", {
		-- headband arc
		{48,18,50,4,"B8A4F8"},
		{44,21,5,26,"B8A4F8"},
		{97,21,5,26,"B8A4F8"},
		-- earcups
		{39,42,8,20,"F2A6B8"},
		{41,45,4,14,"2A2633"},
		{98,42,8,20,"F2A6B8"},
		{100,45,4,14,"2A2633"},
	}),
	Sunglasses = cat_base("F6F7F9", "F6F7F9", "E6A1AF", {
		-- cool pixel sunglasses
		{46,51,55,4,"14141A"},
		{49,54,18,10,"14141A"},
		{78,54,18,10,"14141A"},
		{67,55,11,3.5,"14141A"},
		-- glass shine
		{51,56,4,3,"FFFFFF"},
		{55,59,3,3,"FFFFFF"},
		{80,56,4,3,"FFFFFF"},
		{84,59,3,3,"FFFFFF"},
	}),
}

local default_theme = {
	panel = "16161A",
	header = "111115",
	edge = "2A2A32",
	row = "1C1C22",
	row_edge = "272730",
	row_on = "261E24",
	on_edge = "E899AE",
	accent = "F2A6B8",
	accent_alt = "B8A4F8",
	text = "F2F2F7",
	muted = "9898A6",
	dark = "0F0F13",
	off = "34343E",
	knob = "FFFFFF",
	shadow = "000000",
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

local font_options = {
	Gotham = Enum.Font.Gotham,
	GothamMedium = Enum.Font.GothamMedium,
	GothamSemibold = Enum.Font.GothamSemibold,
	GothamBold = Enum.Font.GothamBold,
	SourceSans = Enum.Font.SourceSans,
	SourceSansSemibold = Enum.Font.SourceSansSemibold,
	SourceSansBold = Enum.Font.SourceSansBold,
	Roboto = Enum.Font.Roboto,
	RobotoMono = Enum.Font.RobotoMono,
	Ubuntu = Enum.Font.Ubuntu,
	Nunito = Enum.Font.Nunito,
	Code = Enum.Font.Code,
	FredokaOne = Enum.Font.FredokaOne,
	Oswald = Enum.Font.Oswald,
	Merriweather = Enum.Font.Merriweather,
	Jura = Enum.Font.Jura,
	Michroma = Enum.Font.Michroma,
	SciFi = Enum.Font.SciFi,
	IndieFlower = Enum.Font.IndieFlower,
	PermanentMarker = Enum.Font.PermanentMarker,
	Creepster = Enum.Font.Creepster,
}
local font_list = {
	"GothamMedium", "GothamSemibold", "GothamBold", "Gotham",
	"SourceSansSemibold", "SourceSansBold", "SourceSans",
	"Roboto", "RobotoMono", "Ubuntu", "Nunito", "Code",
	"FredokaOne", "Oswald", "Merriweather", "Jura", "Michroma",
	"SciFi", "IndieFlower", "PermanentMarker", "Creepster",
}
local ui_font = Enum.Font.GothamMedium
local hud_font = Enum.Font.GothamMedium

local theme_presets = {
	Default = {
		panel = "131317", header = "0F0F13", edge = "26262E",
		row = "1A1A20", row_edge = "24242D", row_on = "251D23",
		on_edge = "E89CB1", accent = "EE9EB5", accent_alt = "A9A4F5",
		text = "F0F0F5", muted = "9494A3", dark = "0D0D11",
		off = "30303A", knob = "FFFFFF", shadow = "000000",
	},
	Midnight = {
		panel = "0F141C", header = "0B0F16", edge = "202A38",
		row = "161D28", row_edge = "243041", row_on = "19273B",
		on_edge = "7CB7F8", accent = "7CB7F8", accent_alt = "9FA8F8",
		text = "EDF2F8", muted = "8F9EB3", dark = "0A0E14",
		off = "2B3748", knob = "FFFFFF", shadow = "000000",
	},
	Catppuccin = {
		panel = "1E1E2E", header = "181825", edge = "313244",
		row = "252538", row_edge = "36384C", row_on = "342942",
		on_edge = "CBA6F7", accent = "CBA6F7", accent_alt = "F5C2E7",
		text = "CDD6F4", muted = "9BA3BD", dark = "11111B",
		off = "45475A", knob = "F5E0DC", shadow = "090910",
	},
	Matcha = {
		panel = "131815", header = "0F1311", edge = "24302A",
		row = "1A211D", row_edge = "293730", row_on = "1F2E26",
		on_edge = "8CC5A3", accent = "8CC5A3", accent_alt = "B5DEC5",
		text = "ECF3EE", muted = "91A397", dark = "0C100E",
		off = "2F3D35", knob = "FFFFFF", shadow = "000000",
	},
	Amber = {
		panel = "161311", header = "110E0D", edge = "2C2521",
		row = "1E1A17", row_edge = "332B26", row_on = "2E231B",
		on_edge = "E5B073", accent = "E5B073", accent_alt = "EBA38A",
		text = "F5F0EB", muted = "A89C92", dark = "0D0B0A",
		off = "3A312B", knob = "FFFFFF", shadow = "000000",
	},
	Monochrome = {
		panel = "111113", header = "0C0C0E", edge = "26262B",
		row = "18181B", row_edge = "27272A", row_on = "26262B",
		on_edge = "D4D4D8", accent = "E4E4E7", accent_alt = "A1A1AA",
		text = "FAFAFA", muted = "8B8B94", dark = "09090B",
		off = "323238", knob = "FFFFFF", shadow = "000000",
	},
	Nord = {
		panel = "242933", header = "1E222A", edge = "3B4252",
		row = "2E3440", row_edge = "434C5E", row_on = "31404E",
		on_edge = "88C0D0", accent = "88C0D0", accent_alt = "81A1C1",
		text = "ECEFF4", muted = "AEB8C7", dark = "1B1F27",
		off = "434C5E", knob = "ECEFF4", shadow = "12151B",
	},
	Cherry = {
		panel = "161114", header = "110D0F", edge = "2E2128",
		row = "1E171B", row_edge = "36272F", row_on = "331E26",
		on_edge = "F08A9E", accent = "F08A9E", accent_alt = "F6B8C4",
		text = "F7EEF2", muted = "AB949E", dark = "0E0A0C",
		off = "3D2C34", knob = "FFFFFF", shadow = "000000",
	},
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
	return #value * cap * 0.52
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

local function find_theme_key(ui, hex_color)
	if not ui or not ui.theme or not hex_color then return nil end
	local upper = string.upper(tostring(hex_color))
	for key, val in pairs(ui.theme) do
		if string.upper(val) == upper then return key end
	end
	return nil
end

local function bind_theme(ui, obj, prop, hex_color, explicit_key)
	if not ui or not ui.theme_bindings then return end
	local key = explicit_key or find_theme_key(ui, hex_color)
	if key then
		table.insert(ui.theme_bindings, {obj = obj, prop = prop, key = key})
	end
end

local function make_box(ui, parent, x, y, width, height, hex_color, alpha, radius)
	local frame = make_instance(ui, "Frame", parent, x, y, width, height)
	local resolved = hex_color or ui.theme.panel
	frame.BackgroundColor3 = color(resolved)
	frame.BackgroundTransparency = 1 - (alpha == nil and 1 or alpha)
	bind_theme(ui, frame, "BackgroundColor3", resolved)
	if radius then
		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, round_px(radius))
		corner.Parent = frame
	end
	return frame
end

local function make_stroke(ui, object, hex_color, alpha, thickness)
	local outline = Instance.new("UIStroke")
	local resolved = hex_color or ui.theme.edge
	outline.Color = color(resolved)
	outline.Transparency = 1 - (alpha == nil and 1 or alpha)
	outline.Thickness = round_px(thickness or 1)
	outline.Parent = object
	bind_theme(ui, outline, "Color", resolved)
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
	if ui and ui.text_objects then
		local is_hud = ui._building_hud_text == true
		label.Font = is_hud and hud_font or ui_font
		table.insert(ui.text_objects, {obj = label, group = is_hud and "hud" or "gui"})
	end
	bind_theme(ui, label, "TextColor3", hex_color or ui.theme.text)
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
		listfiles = find_function("listfiles"),
		delfile = find_function("delfile"),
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

local function get_guard_env()
	if type(getgenv) == "function" then
		local ok, result = pcall(getgenv)
		if ok and type(result) == "table" then
			return result
		end
	end
	return _G
end

function ui_library.new(options)
	options = options or {}
	local guard_env = get_guard_env()
	local guard_key = "__catgirl_ui_instance_" .. tostring(options.name or "ScreenGui")
	if guard_env[guard_key] and not guard_env[guard_key].destroyed then
		warn("[catgirl_ui] already running! Uninject first before running again.")
		return nil
	end
	local self = setmetatable({}, ui_library)
	self._guard_env = guard_env
	self._guard_key = guard_key
	guard_env[guard_key] = self

	self.destroyed = false
	self.z_index = 1
	self.theme = merge_theme(options.theme)
	self.theme_bindings = {}
	self.text_objects = {}
	self.gui_font_name = "GothamMedium"
	self.hud_font_name = "GothamMedium"
	self.theme_name = "Default"
	self.scale_mode = "Auto"
	self.custom_scale = 1
	self.hud_enabled = true
	self.watermark_visible = true
	self.watermark_theme = "Normal"
	self.array_visible = true
	self.array_align = "Left"
	self.array_color_mode = "Default"
	self.array_case = "Default"
	self.array_sort = "Longest"
	self.show_suffix = true
	self.suffix_mode = "Simple"
	self.suffix_separator = " - "
	self.target_hud_enabled = true
	self.target_name_mode = "Display"
	self.target_huds = {}
	self._building_hud_text = false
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
	self.hud_drag = nil
	self.clock = 0
	self.design_width = design_width
	self.design_height = design_height
	self.pixel_scale = pixel_scale
	self.config_folder = options.config_folder or "catgirl"
	self.game_folder = self.config_folder .. "/" .. tostring(game.PlaceId)
	self.config_name = options.config_name or "Default"
	self.config_path = self.game_folder .. "/" .. self.config_name .. ".json"
	self.auto_save_enabled = true
	self.blur_enabled = true
	self.blur_strength = tonumber(options.blur_strength) or 10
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
	self.clickgui_visible = false

	local clickgui = Instance.new("Frame")
	clickgui.Name = "clickgui"
	clickgui.Size = UDim2.fromScale(1, 1)
	clickgui.Position = UDim2.fromScale(0, 0)
	clickgui.BackgroundTransparency = 1
	clickgui.Parent = root
	clickgui.Visible = false
	self.clickgui = clickgui

	local blur = Instance.new("BlurEffect")
	blur.Name = "CatgirlUIBlur"
	blur.Size = (self.blur_enabled and self.clickgui_visible) and self.blur_strength or 0
	blur.Enabled = self.blur_enabled and self.clickgui_visible
	blur.Parent = lighting_service
	self.blur_effect = blur

	local ui_scale = Instance.new("UIScale")
	ui_scale.Parent = root
	self.ui_scale = ui_scale

	local function root_metrics()
		local camera = workspace_service.CurrentCamera
		if not camera then return nil end
		local viewport = camera.ViewportSize
		local scale = ui_scale.Scale * pixel_scale
		if scale <= 0 then return nil end
		local root_left_px = (viewport.X - design_width * scale) * 0.5
		local root_top_px = (viewport.Y - design_height * scale) * 0.5
		return viewport, scale, root_left_px, root_top_px
	end

	local function safe_top_y()
		local _, scale, _, root_top_px = root_metrics()
		if not scale then return 12 end
		local min_screen_y = gui_service:GetGuiInset().Y + 8
		return math.max((min_screen_y - root_top_px) / scale, 8)
	end
	self.safe_top_y = safe_top_y

	local function safe_left_x()
		local _, scale, root_left_px = root_metrics()
		if not scale then return 0 end
		return (10 - root_left_px) / scale
	end
	self.safe_left_x = safe_left_x

	local function safe_right_x()
		local viewport, scale, root_left_px = root_metrics()
		if not scale then return design_width - 4 end
		return (viewport.X - 4 - root_left_px) / scale
	end
	self.safe_right_x = safe_right_x

	local function fit_viewport()
		local camera = workspace_service.CurrentCamera
		if not camera then return end
		local viewport = camera.ViewportSize
		local auto_factor = 1
		local factor = (self.scale_mode == "Custom") and math.clamp(tonumber(self.custom_scale) or 1, 0.5, 1.4) or auto_factor
		ui_scale.Scale = (math.min(viewport.X / design_width, viewport.Y / design_height) / pixel_scale) * factor
		self.logo_base_x = safe_left_x()
		self.logo_base_y = safe_top_y()
		self.array_right_x = safe_right_x()
		if self.logo then
			set_position(self.logo, self.logo_base_x, self.logo_base_y + math.sin(self.clock * 2) * 2)
		end
		for _, item in pairs(self.array_items) do
			if item.slide then
				item.slide.apply(item.slide.value, item.slide.velocity)
			end
		end
		if #self.notifications > 0 then
			self:_layout_notifications()
		end
	end
	self.fit_viewport = fit_viewport

	local camera_connection
	local function bind_camera()
		if camera_connection then camera_connection:Disconnect() end
		local camera = workspace_service.CurrentCamera
		if camera then
			camera_connection = camera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
				fit_viewport()
				task.defer(fit_viewport)
			end)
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
	if options.builtin_settings ~= false then
		self:_build_builtin_settings()
	end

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
	if self.destroyed or not self.auto_save_enabled or not self.config_io or type(self.config_io.writefile) ~= "function" then return end
	if self.save_scheduled then
		pcall(task.cancel, self.save_scheduled)
		self.save_scheduled = nil
	end
	self.save_scheduled = task.delay(self.save_delay, function()
		self.save_scheduled = nil
		if not self.destroyed then
			self:save_config()
			if self.auto_save_enabled and type(self.save_named_config) == "function" then
				pcall(self.save_named_config, self, "Default", true)
			end
		end
	end)
end

function ui_library:save_config()
	if self.destroyed then return false end
	local io = self.config_io or {}
	if type(io.writefile) ~= "function" then return false end

	if type(io.makefolder) == "function" then
		local function ensure_dir(dir)
			local exists = false
			if type(io.isfolder) == "function" then
				local ok, res = pcall(io.isfolder, dir)
				exists = ok and res == true
			end
			if not exists then pcall(io.makefolder, dir) end
		end
		ensure_dir(self.config_folder)
		ensure_dir(self.game_folder)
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
			if self.auto_save_enabled then
				self:save_named_config("Default", true)
			end
			schedule()
		end)
	end
	schedule()
end

function ui_library:_build_logo()
	self.logo_base_x = self.safe_left_x and self.safe_left_x() or 0
	self.logo_base_y = self.safe_top_y and self.safe_top_y() or 12
	local logo = make_instance(self, "Frame", self.root, self.logo_base_x, self.logo_base_y, 120, 100)
	logo.Name = "logo"
	logo.Visible = self.watermark_visible ~= false
	self.logo = logo
	self:_render_logo()
end

function ui_library:_render_logo()
	if not self.logo then return end
	self.logo:ClearAllChildren()
	local shapes = logo_themes[self.watermark_theme] or logo_shapes
	for pass = 1, 2 do
		for _, rectangle in ipairs(shapes) do
			local shift = pass == 1 and 2.5 or 0
			make_box(
				self,
				self.logo,
				rectangle[1] + shift,
				rectangle[2] + shift,
				rectangle[3],
				rectangle[4],
				pass == 1 and self.theme.shadow or rectangle[5],
				pass == 1 and 0.45 or 1
			)
		end
	end
	self.logo.Visible = (self.hud_enabled ~= false) and (self.watermark_visible ~= false)
end

function ui_library:_build_array_list()
	local array_list = make_instance(self, "Frame", self.root, 0, 0, design_width, design_height)
	array_list.Name = "array_list"
	self.array_list = array_list
end

function ui_library:_format_array_case(str)
	str = tostring(str or "")
	if self.array_case == "Lowercase" then return string.lower(str) end
	if self.array_case == "Uppercase" then return string.upper(str) end
	return str
end

function ui_library:_format_suffix_part(control)
	if control.kind == "slider" then
		local num = tonumber(control.value) or 0
		local fmt = control.format or "%.1f"
		if fmt:find("%%d") then num = math.floor(num + 0.5) end
		local ok, out = pcall(string.format, fmt, num)
		return ok and out or tostring(num)
	elseif control.kind == "dropdown" then
		return control.value and tostring(control.value) or nil
	elseif control.kind == "textbox" then
		local v = tostring(control.value or "")
		if #v > 0 and #v <= 14 then return v end
		return nil
	elseif control.kind == "mini_toggle" then
		if control.value == true then return control.name end
		return nil
	end
	return nil
end

function ui_library:_module_display_text(module)
	local base = self:_format_array_case(module.name)
	if not self.show_suffix or module.builtin then
		return base, ""
	end
	local parts = {}
	for _, control in ipairs(module.controls) do
		local val = self:_format_suffix_part(control)
		if val and #val > 0 then
			table.insert(parts, val)
		end
	end
	if #parts == 0 then
		return base, ""
	end
	local sep = self.suffix_separator or " - "
	local suffix_text
	if self.suffix_mode == "Advance" then
		if sep == " [] " then
			suffix_text = " [" .. table.concat(parts, " - ") .. "]"
		elseif sep == " () " then
			suffix_text = " (" .. table.concat(parts, " - ") .. ")"
		else
			suffix_text = sep .. table.concat(parts, sep)
		end
	else
		local pick_index = ((module.suffix_pick or 1) - 1) % #parts + 1
		local picked = parts[pick_index]
		if sep == " [] " then
			suffix_text = " [" .. picked .. "]"
		elseif sep == " () " then
			suffix_text = " (" .. picked .. ")"
		else
			suffix_text = sep .. picked
		end
	end
	return base, self:_format_array_case(suffix_text)
end

function ui_library:_make_array_item(name)
	local width = text_width(name, 13)
	local body_w = width + 22
	local item = {
		name = name,
		suffix = "",
		text_w = width,
		width = body_w,
		x = 0,
		y = 715,
	}
	item.frame = make_instance(self, "Frame", self.array_list, design_width, 715, body_w, 27)
	item.trail = make_box(self, item.frame, 0, 3, 0, 21, self.theme.accent, 0, 4)
	item.body = make_box(self, item.frame, 0, 0, body_w, 27, self.theme.panel, 0.96, 4)
	make_stroke(self, item.body, self.theme.shadow, 0.18, 1.5)
	item.bar = make_box(self, item.body, body_w - 6, 4, 3.5, 19, self.theme.accent, 1, 2)
	item.bar.ZIndex = item.body.ZIndex + 2
	self._building_hud_text = true
	item.label = draw_text(self, item.body, name, 8, 7, 13, self.theme.text)
	item.suffix_label = draw_text(self, item.body, "", 8 + width, 7, 13, self.theme.muted)
	self._building_hud_text = false

	local function place()
		set_position(item.frame, item.x, item.y)
	end

	item.slide = make_motion(self, 1, function(value, speed)
		local right_edge = self.array_right_x or (design_width - 4)
		item.x = right_edge - item.width + value * (item.width + 24)
		place()
		local smear = math.min(math.abs(speed) * 9, 46)
		set_position(item.trail, speed < 0 and item.width - 8 or -smear, 3)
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

function ui_library:_update_array_item_text(item, base, suffix)
	local full = base .. suffix
	local full_w = text_width(full, 13)
	local body_w = full_w + 22
	local align = self.array_align or "Right"
	item.name = base
	item.suffix = suffix
	item.text_w = full_w
	item.width = body_w
	item.label.RichText = true
	if #suffix > 0 then
		item.label.Text = base .. '<font color="#' .. self.theme.muted .. '">' .. suffix .. '</font>'
	else
		item.label.Text = base
	end
	item.label.TextXAlignment = align == "Left" and Enum.TextXAlignment.Left or (align == "Center" and Enum.TextXAlignment.Center or Enum.TextXAlignment.Right)
	set_position(item.label, 8, 6)
	set_size(item.label, math.max(body_w - 18, 1), 16)
	item.suffix_label.Visible = false
	set_size(item.frame, body_w, 27)
	set_size(item.body, body_w, 27)
	item.bar.Visible = true
	set_position(item.bar, body_w - 6.5, 4)
	if item.slide then
		item.slide.apply(item.slide.value, item.slide.velocity)
	end
end

function ui_library:_refresh_array_list()
	if self.array_list then
		self.array_list.Visible = (self.hud_enabled ~= false) and (self.array_visible ~= false)
	end
	local shown = {}
	for _, module in ipairs(self.module_order) do
		if module.enabled and not module.builtin then
			local base, suffix = self:_module_display_text(module)
			table.insert(shown, {module = module, base = base, suffix = suffix, full = base .. suffix})
		end
	end
	table.sort(shown, function(a, b)
		if self.array_sort == "Alphabet" then
			return string.lower(a.base) > string.lower(b.base)
		end
		local wa = text_width(a.full, 13)
		local wb = text_width(b.full, 13)
		if wa == wb then return string.lower(a.base) < string.lower(b.base) end
		if self.array_sort == "Shortest" then
			return wa > wb
		end
		return wa < wb
	end)

	local pitch = math.min(29.5, 736 / math.max(#shown, 1))
	for index, entry in ipairs(shown) do
		local module = entry.module
		local item = self.array_items[module.id]
		if not item then
			item = self:_make_array_item(entry.base)
			self.array_items[module.id] = item
			item.rise.value = 715.5 - (#shown - index) * pitch
		end
		self:_update_array_item_text(item, entry.base, entry.suffix)
		item.index = index
		move_motion(self, item.rise, 715.5 - (#shown - index) * pitch)
		move_motion(self, item.slide, 0)
	end

	for _, module in ipairs(self.module_order) do
		if not module.enabled or module.builtin then
			local item = self.array_items[module.id]
			if item then move_motion(self, item.slide, 1) end
		end
	end
end

function ui_library:_bind_input()
	connect(self, user_input_service.InputBegan, function(input, game_processed)
		if self.destroyed then return end
		if not self.binding and (game_processed or user_input_service:GetFocusedTextBox()) then return end
		if not self.binding then
			local pressed = key_name(input)
			local gui_key = (self.clickgui_mod and self.clickgui_mod.keybind) or normalize_keybind(self.toggle_key) or "RSH"
			if pressed and pressed == gui_key then
				self:set_visible(not self.clickgui_visible)
				return
			end
		end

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
				if module ~= self.clickgui_mod and module.keybind == key then
					module:toggle()
				end
			end
		end
	end)

	connect(self, user_input_service.InputChanged, function(input)
		if self.destroyed then return end
		if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end

		if self.hud_drag then
			local drag = self.hud_drag
			local scale = self.ui_scale.Scale * pixel_scale
			if scale <= 0 then return end
			local min_x = self.logo_base_x or 0
			local max_x = (self.array_right_x or design_width) - drag.width
			local max_y = design_height - drag.height
			local nx = math.clamp(drag.x + (input.Position.X - drag.from.X) / scale, math.min(min_x, 0), math.max(max_x, drag.x))
			local ny = math.clamp(drag.y + (input.Position.Y - drag.from.Y) / scale, 0, math.max(max_y, drag.y))
			drag.x_out = nx
			drag.y_out = ny
			drag.apply(nx, ny)
		elseif self.panel_drag then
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
		self.hud_drag = nil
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
			if self.array_color_mode == "Static" then
				item.bar.BackgroundColor3 = color(self.theme.accent)
			else
				item.bar.BackgroundColor3 = color(self.theme.accent):Lerp(
					color(self.theme.accent_alt),
					0.5 + 0.5 * math.sin(self.clock * 3 - (item.index or 0) * 0.6)
				)
			end
		end

		if self.logo then
			local base_x = self.logo_base_x or 0
			local base_y = self.logo_base_y or 12
			set_position(self.logo, base_x, base_y + math.sin(self.clock * 2) * 2)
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
	if self.blur_effect then
		local show_blur = is_visible and (self.blur_enabled ~= false)
		self.blur_effect.Enabled = show_blur
		self.blur_effect.Size = show_blur and (self.blur_strength or 10) or 0
	end
	if self.clickgui_mod and self.clickgui_mod.enabled ~= is_visible then
		self._syncing_clickgui = true
		self.clickgui_mod:set_enabled(is_visible, true)
		self._syncing_clickgui = false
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
	local section_names = {[1] = "Combat", [2] = "Movement", [3] = "Render", [4] = "Player", [5] = "Misc"}
	if type(title) == "number" then title = section_names[title] or ("Section " .. tostring(title)) end
	assert(type(title) == "string" and title ~= "", "section title must be a non-empty string or section index")
	local index = 1
	for _, existing in ipairs(self.panels) do
		if existing.id ~= "_builtin_client" then index += 1 end
	end
	local wave_y = {128, 200, 118, 198, 128}
	local column = (index - 1) % 4
	local row = math.floor((index - 1) / 4)
	local x = tonumber(options.x) or (43 + column * 254)
	local y = tonumber(options.y) or ((wave_y[column + 1] or 128) + row * 180)
	local width = math.max(tonumber(options.width) or 242, 220)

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
	panel.header = header
	make_box(self, header, 6, 9, 4, 24, self.theme.accent, 1, 2)
	draw_text(self, header, title, 16, 13, 15)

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
	panel.drag_area_button = drag_area_button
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
	local row_h = 34
	local y = 6
	for _, module in ipairs(self.modules) do
		set_position(module.row, 10, y)
		y += row_h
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
		builtin = options.builtin == true,
		suffix_pick = 1,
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
	module.glow = glow
	module.row_button = row_button
	connect(ui, row_button.Activated, function() module:toggle() end, module)
	connect(ui, row_button.MouseButton2Click, function()
		if #module.controls == 0 then return end
		module:set_open(module.open_motion.target < 0.5)
	end, module)
	
	local label_cap = 11.5
	local label = draw_text(ui, row, module.name, 8, 10, label_cap, ui.theme.text, "L", 100)
	module.label = label
	local plus = make_box(ui, row, 120, 10.5, 13, 13, ui.theme.row, 1, 3)
	make_stroke(ui, plus, "8B959F", 0.75, 0.85)
	local plus_glyph = make_instance(ui, "TextLabel", plus, 0, 0, 13, 13)
	plus_glyph.BackgroundTransparency = 1
	plus_glyph.Font = ui_font
	plus_glyph.TextSize = text_size_px(10)
	plus_glyph.TextColor3 = color(ui.theme.text)
	plus_glyph.Text = "+"
	plus_glyph.TextXAlignment = Enum.TextXAlignment.Center
	plus_glyph.TextYAlignment = Enum.TextYAlignment.Center
	module.plus_glyph = plus_glyph

	local track = make_box(ui, row, self.width - 62, 7.5, 36, 19, ui.theme.off, 1, 5)
	module.track = track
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
		local row_h = 34
		local row_w = self.section.width - 20
		set_size(module.row, row_w, row_h)
		if module.glow then set_size(module.glow, row_w, row_h) end
		if module.row_button then set_size(module.row_button, row_w, row_h) end
		if module.track then set_position(module.track, self.section.width - 62, (row_h - 19) * 0.5) end
		local key_w = key_box.Size.X.Offset / pixel_scale
		local key_left = self.section.width - 74 - key_w
		module.key_x = key_left
		set_position(key_box, key_left, (row_h - 17) * 0.5)
		set_position(module.key_button, key_left, (row_h - 19) * 0.5)
		local has_controls = #module.controls > 0
		local reserve = has_controls and 25 or 6
		local max_label_w = math.max(key_left - 8 - reserve, 36)
		local desired_w = text_width(module.name, label_cap)
		local label_w = math.min(desired_w, max_label_w)
		set_position(module.label, 8, (row_h - (label_cap + 3)) * 0.5)
		set_size(module.label, math.max(label_w, 1), label_cap + 3)
		if module.plus then
			module.plus.Visible = has_controls
			set_position(module.plus, 8 + label_w + 6, (row_h - 13) * 0.5)
		end
		if module.plus_button then
			module.plus_button.Visible = has_controls
			set_position(module.plus_button, 8 + label_w + 4, (row_h - 19) * 0.5)
		end
	end

	function module:_redraw_key()
		local current = ui.binding == module and string.rep(".", 1 + math.floor((os.clock() * 4) % 3)) or module.keybind or "-"
		if current == module.shown_key then return end
		module.shown_key = current
		local width = math.max(text_width(current, 9) + 8, 22)
		set_size(key_box, width, 17)
		module.key_x = self.section.width - 74 - width
		set_position(key_box, module.key_x, 8.5)
		set_size(module.key_button, width, 19)
		set_position(module.key_button, self.section.width - 74 - width, 7.5)
		if module.key_text then module.key_text:Destroy() end
		module.key_text = draw_text(ui, key_box, current, (width - text_width(current, 9)) / 2, 4, 9, ui.theme.muted)
		if module._layout_row then module:_layout_row() end
	end
	module:_redraw_key()

	module.open_motion = make_motion(ui, 0, function(value)
		local alpha = math.clamp(value, 0, 1)
		plus_glyph.Text = alpha >= 0.5 and "-" or "+"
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
	if enabled and #self.controls > 0 then
		self.suffix_pick = math.random(1, #self.controls)
	end
	if not self.auto_disable then
		self.stored.enabled = enabled
	end
	self:_apply_enabled_visual()
	self.ui:_queue_save()
	if not silent then
		if not self.builtin and self.ui.hud_enabled ~= false then
			if enabled then
				self.ui:notify("enable", "Toggle", self.name .. " enabled", "Module activated", 1.6)
			else
				self.ui:notify("disable", "Toggle", self.name .. " disabled", "Module deactivated", 1.6)
			end
		end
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
	local visible_controls = {}
	for _, control in ipairs(self.controls) do
		if control.visible ~= false then
			table.insert(visible_controls, control)
		elseif control.frame then
			control.frame.Visible = false
		end
	end
	for index, control in ipairs(visible_controls) do
		if control.frame then
			control.frame.Visible = true
			set_position(control.frame, 7, y)
			set_size(control.frame, self.section.width - 36, control:get_height())
		end
		y += control:get_height()
		if index < #visible_controls then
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
	local body = make_box(ui, self.drawer, 1, 1, self.section.width - 22, 10, ui.theme.row, 1, 6)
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

	if control.fire_initial or stored ~= nil then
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
	if self.module and self.module.enabled then
		self.ui:_refresh_array_list()
	end
	self.ui:_queue_save()
	if not silent then call_callback(self.ui, self.callback, self:get()) end
end

function control_methods:set_visible(visible)
	self.visible = visible == true
	if self.frame then
		self.frame.Visible = self.visible
	end
	if self.module and self.module._reflow_drawer then
		self.module:_reflow_drawer()
	end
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
	frame.Visible = self.visible ~= false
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
	draw_text(ui, frame, self.name, inner_x, 0, 11)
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
			self.value_holder = draw_text(ui, frame, formatted, right_x, 0, 11, ui.theme.text, "R")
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
	draw_text(ui, frame, self.name, inner_x, 4, 11)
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
	draw_text(ui, frame, self.name, inner_x, 4, 11)
	local dropdown = make_box(ui, frame, box_x, 2, box_w, 18, ui.theme.dark, 1, 3)
	make_stroke(ui, dropdown, "8B959F", 0.75, 0.85)
	local arrow_glyph = make_instance(ui, "TextLabel", dropdown, box_w - 16, 0, 14, 18)
	arrow_glyph.BackgroundTransparency = 1
	arrow_glyph.Font = ui_font
	arrow_glyph.TextSize = text_size_px(10)
	arrow_glyph.TextColor3 = color(ui.theme.text)
	arrow_glyph.Text = "+"
	arrow_glyph.TextXAlignment = Enum.TextXAlignment.Center
	arrow_glyph.TextYAlignment = Enum.TextYAlignment.Center
	self.dropdown_label = nil
	self.dropdown_list = make_instance(ui, "Frame", frame, box_x, 23, box_w, 0)
	self.dropdown_list.ClipsDescendants = true
	self.dropdown_list.BackgroundTransparency = 1
	self.dropdown_marks = {}

	local function update_label()
		if self.dropdown_label then self.dropdown_label:Destroy() end
		local shown = fit_text(tostring(self.value or "Select"), 11, box_w - 22)
		self.dropdown_label = draw_text(ui, dropdown, shown, 6, 3, 11, ui.theme.text)
	end
	update_label()

	local function rebuild_items()
		for _, old_row in ipairs(self.dropdown_marks) do
			if old_row and old_row.Parent then old_row:Destroy() end
		end
		self.dropdown_marks = {}
		for index, item in ipairs(self.items) do
			local row = make_box(ui, self.dropdown_list, 0, (index - 1) * 19, box_w, 19, ui.theme.dark, 1)
			draw_text(ui, row, fit_text(tostring(item), 11, box_w - 12), 6, 3, 11, ui.theme.text)
			local item_button = make_button(ui, row, 0, 0, box_w, 19)
			self.dropdown_marks[index] = row
			connect(ui, item_button.Activated, function()
				self:set(tostring(item))
				self.open = false
				self:_update_dropdown()
				self.module:_reflow_drawer()
			end, owner)
		end
	end
	rebuild_items()

	self._set_items = function(this, new_items, selected_value)
		this.items = new_items or {}
		if selected_value ~= nil then
			this.value = selected_value
		elseif not table.find(this.items, this.value) then
			this.value = this.items[1]
		end
		rebuild_items()
		if this._update_dropdown then this:_update_dropdown() end
		if this.module and this.module._reflow_drawer then this.module:_reflow_drawer() end
	end

	local unfold = make_motion(ui, self.open and 1 or 0, function(value)
		local alpha = math.max(value, 0)
		set_size(self.dropdown_list, box_w, (#self.items * 19) * alpha)
		self.dropdown_list.Visible = alpha > 0.01
		arrow_glyph.Text = alpha >= 0.5 and "-" or "+"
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
	draw_text(ui, frame, self.name, inner_x, 5, 11)
	local field = make_box(ui, frame, box_x, 2, box_w, 20, "0B0B0F", 1, 3)
	local edge = make_stroke(ui, field, ui.theme.on_edge, 0.55, 1.15)
	field.ClipsDescendants = true
	local input = make_instance(ui, "TextBox", field, 6, 0, box_w - 12, 20)
	input.BackgroundTransparency = 1
	input.ClearTextOnFocus = false
	input.ClipsDescendants = true
	input.Font = ui_font
	input.TextSize = text_size_px(10.5)
	input.TextTruncate = Enum.TextTruncate.AtEnd
	input.TextColor3 = color(ui.theme.text)
	input.PlaceholderColor3 = color(ui.theme.muted)
	input.PlaceholderText = self.options.placeholder or "Type..."
	input.Text = self.value
	input.TextXAlignment = Enum.TextXAlignment.Left
	input.TextYAlignment = Enum.TextYAlignment.Center
	self.input = input

	local focus_motion = make_motion(ui, 0, function(value)
		local t = math.clamp(value, 0, 1)
		edge.Color = color(ui.theme.on_edge):Lerp(color(ui.theme.accent), t)
		edge.Transparency = 0.45 - t * 0.35
		edge.Thickness = round_px(1.15 + math.max(value, 0) * 0.55)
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
	draw_text(ui, frame, self.name, inner_x, 0, 11)
	local swatch = make_box(ui, frame, right_x - 24, 1, 24, 10, self.value, 1, 2)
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

local notification_icons = {
	enable = {9, 7, {{8,0,1,2},{7,1,1,2},{6,2,1,2},{0,3,1,2},{5,3,1,2},{1,4,1,2},{4,4,1,2},{2,5,2,2}}},
	disable = {7, 6, {{0,0,2,1},{5,0,2,1},{1,1,2,1},{4,1,2,1},{2,2,3,2},{1,4,2,1},{4,4,2,1},{0,5,2,1},{5,5,2,1}}},
	warning = {13, 9, {{6,0,1,2},{5,1,1,8},{7,1,1,8},{4,2,1,7},{8,2,1,7},{3,4,1,5},{9,4,1,5},{2,6,1,3},{6,6,1,1},{10,6,1,3},{1,8,1,1},{6,8,1,1},{11,8,1,1}}},
	info = {2, 7, {{0,0,2,2},{0,3,2,4}}},
}

function ui_library:_layout_notifications()
	local top_y = self.logo_base_y and math.max(self.logo_base_y, 20) or 20
	for index, notification in ipairs(self.notifications) do
		notification.y = top_y + (index - 1) * 58
		notification.motion.apply(notification.motion.value, notification.motion.velocity)
	end
end

function ui_library:_dismiss_notification(notification)
	if notification.closing then return end
	notification.closing = true
	move_motion(self, notification.motion, 0)
	local cleanup_thread
	cleanup_thread = task.delay(0.45, function()
		for index, thread in ipairs(self.threads) do
			if thread == cleanup_thread then table.remove(self.threads, index) break end
		end
		if notification.frame and notification.frame.Parent then
			notification.frame:Destroy()
		end
		for index, item in ipairs(self.notifications) do
			if item == notification then
				table.remove(self.notifications, index)
				break
			end
		end
		if not self.destroyed then self:_layout_notifications() end
	end)
	table.insert(self.threads, cleanup_thread)
end

-- Supports both:
--   ui:notify("enable"|"disable"|"warning"|"info", tag, message, detail, duration)
--   ui:notify(title, description, duration)  (legacy fallback)
function ui_library:notify(arg1, arg2, arg3, arg4, arg5)
	if self.destroyed or self.hud_enabled == false then return end
	local styles = {
		enable = {color = self.theme.accent, tag = self.theme.accent, px = 1.45, glyph = self.theme.panel, badge = 4},
		disable = {color = self.theme.accent, tag = self.theme.accent, px = 1.65, glyph = self.theme.panel, badge = 4},
		warning = {color = "F27A88", tag = "F27A88", px = 1.55, glyph = "F27A88"},
		info = {color = "3B6FD4", tag = "8FB0F0", px = 1.75, glyph = "FFFFFF", badge = 10},
	}

	local kind, tag, message, detail, duration
	if type(arg1) == "table" then
		kind = styles[arg1.kind] and arg1.kind or "info"
		tag = arg1.tag and tostring(arg1.tag) or nil
		message = tostring(arg1.message or arg1.title or "")
		detail = arg1.detail or arg1.description
		duration = tonumber(arg1.duration)
	elseif type(arg1) == "string" and styles[arg1] then
		kind = arg1
		tag = arg2 and tostring(arg2) or nil
		message = tostring(arg3 or "")
		detail = arg4
		duration = tonumber(arg5)
	else
		kind = "info"
		tag = nil
		message = tostring(arg1 or "Notification")
		detail = arg2
		duration = tonumber(arg3)
	end

	local style = styles[kind] or styles.info
	detail = detail ~= nil and tostring(detail):gsub("%s+", " ") or nil
	local width, height = 276, 50
	local right_edge = self.array_right_x or (design_width - 4)
	local frame = make_box(self, self.root, right_edge + 24, 20, width, height, self.theme.panel, 0.96, 6)
	make_stroke(self, frame, self.theme.edge, 1, 1)
	make_box(self, frame, 4, 4, 4, 42, style.color, 1, 2)

	if style.badge then
		make_box(self, frame, 16, 15.5, 19, 19, style.color, 1, style.badge)
	end
	local icon = notification_icons[kind] or notification_icons.info
	local icon_w, icon_h, rects = icon[1], icon[2], icon[3]
	local ix = 25.5 - icon_w * style.px * 0.5
	local iy = 25 - icon_h * style.px * 0.5
	for _, r in ipairs(rects) do
		make_box(self, frame, ix + r[1] * style.px, iy + r[2] * style.px, r[3] * style.px, r[4] * style.px, style.glyph, 1, 0)
	end

	local text_x = 44
	local max_text_w = width - text_x - 10
	local title_y = detail and #detail > 0 and 10 or 18
	self._building_hud_text = true
	if tag and #tag > 0 then
		local head = "[" .. tag .. "]"
		local head_w = text_width(head, 11.5)
		draw_text(self, frame, head, text_x, title_y, 11.5, style.tag)
		local msg_x = text_x + head_w + 5
		local msg_fit = fit_text(message, 11.5, math.max(max_text_w - head_w - 5, 20))
		draw_text(self, frame, msg_fit, msg_x, title_y, 11.5, self.theme.text)
	else
		draw_text(self, frame, fit_text(message, 11.5, max_text_w), text_x, title_y, 11.5, self.theme.text)
	end
	if detail and #detail > 0 then
		draw_text(self, frame, fit_text(detail, 9.5, max_text_w), text_x, 29, 9.5, self.theme.muted)
	end
	self._building_hud_text = false

	local notification = {frame = frame, y = 20, closing = false}
	notification.motion = make_motion(self, 0, function(value)
		local edge = self.array_right_x or (design_width - 4)
		local x = edge - width + (1 - value) * (width + 24)
		set_position(frame, x, notification.y)
	end, 320, 28)
	table.insert(self.notifications, notification)
	if #self.notifications > 5 then
		self:_dismiss_notification(self.notifications[1])
	end
	self:_layout_notifications()
	move_motion(self, notification.motion, 1)

	local close_thread
	close_thread = task.delay(math.max(duration or 3.5, 0.1), function()
		for index, thread in ipairs(self.threads) do
			if thread == close_thread then table.remove(self.threads, index) break end
		end
		if self.destroyed then return end
		self:_dismiss_notification(notification)
	end)
	table.insert(self.threads, close_thread)
	return frame
end

function ui_library:create_target_hud(options)
	options = options or {}
	local width, height = 246, 68
	local start_x = tonumber(options.x) or 18
	local start_y = tonumber(options.y) or (design_height - height - 22)

	local hud = {
		ui = self,
		x = start_x,
		y = start_y,
		width = width,
		height = height,
		visible = options.visible == true,
		target = nil,
		thumb_cache = {},
		char_conn = nil,
		hp_conn = nil,
		request_id = 0,
	}

	local frame = make_instance(self, "Frame", self.root, start_x, start_y, width, height)
	frame.Name = "target_hud"
	frame.Visible = hud.visible
	hud.frame = frame

	local shade = make_box(self, frame, 0, 2, width, height, self.theme.shadow, 0, 8)
	make_stroke(self, shade, self.theme.shadow, 0.16, 4)

	local card = make_box(self, frame, 0, 0, width, height, self.theme.panel, 0.96, 8)
	make_stroke(self, card, self.theme.edge, 1, 1)

	local avatar = make_instance(self, "ImageLabel", card, 11, 11, 46, 46)
	avatar.BackgroundColor3 = color(self.theme.row)
	avatar.BackgroundTransparency = 0
	avatar.BorderSizePixel = 0
	avatar.ScaleType = Enum.ScaleType.Crop
	avatar.Image = ""
	local avatar_corner = Instance.new("UICorner")
	avatar_corner.CornerRadius = UDim.new(0, round_px(6))
	avatar_corner.Parent = avatar
	make_stroke(self, avatar, self.theme.row_edge, 1, 1)
	hud.avatar = avatar

	local bar_x, bar_y, bar_w, bar_h = 68, 36, width - 80, 20
	self._building_hud_text = true
	local name_label = draw_text(self, card, "Target", bar_x, 12, 13, self.theme.text, "L", bar_w)
	self._building_hud_text = false
	hud.name_label = name_label

	local track = make_box(self, card, bar_x, bar_y, bar_w, bar_h, self.theme.dark, 1, 4)
	track.ClipsDescendants = true
	make_stroke(self, track, self.theme.row_edge, 1, 1)

	local fill = make_box(self, track, 0, 0, 0, bar_h, self.theme.accent, 1, 4)
	local hp_shadow = make_instance(self, "TextLabel", track, 1, 1, bar_w, bar_h)
	hp_shadow.BackgroundTransparency = 1
	hp_shadow.Font = hud_font
	table.insert(self.text_objects, {obj = hp_shadow, group = "hud"})
	hp_shadow.TextSize = text_size_px(9.5)
	hp_shadow.TextColor3 = color("2A1B22")
	hp_shadow.Text = "0 / 0 HP"
	hp_shadow.TextXAlignment = Enum.TextXAlignment.Center
	hp_shadow.TextYAlignment = Enum.TextYAlignment.Center
	hp_shadow.ZIndex = fill.ZIndex + 1

	local hp_label = make_instance(self, "TextLabel", track, 0, 0, bar_w, bar_h)
	hp_label.BackgroundTransparency = 1
	hp_label.Font = hud_font
	table.insert(self.text_objects, {obj = hp_label, group = "hud"})
	hp_label.TextSize = text_size_px(9.5)
	hp_label.TextColor3 = color(self.theme.text)
	hp_label.Text = "0 / 0 HP"
	hp_label.TextXAlignment = Enum.TextXAlignment.Center
	hp_label.TextYAlignment = Enum.TextYAlignment.Center
	hp_label.ZIndex = hp_shadow.ZIndex + 1

	hud.hp_motion = make_motion(self, 0, function(value)
		local ratio = math.clamp(value, 0, 1)
		set_size(fill, bar_w * ratio, bar_h)
		fill.Visible = ratio > 0.005
	end, 260, 26)

	local drag_btn = make_button(self, card, 0, 0, width, height)
	drag_btn.ZIndex = hp_label.ZIndex + 2
	connect(self, drag_btn.InputBegan, function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
		self.hud_drag = {
			from = input.Position,
			x = hud.x,
			y = hud.y,
			width = hud.width,
			height = hud.height,
			apply = function(nx, ny)
				hud.x = nx
				hud.y = ny
				set_position(frame, nx, ny)
			end,
		}
	end)

	local function clear_target_conns()
		if hud.hp_conn then
			hud.hp_conn:Disconnect()
			hud.hp_conn = nil
		end
		if hud.max_hp_conn then
			hud.max_hp_conn:Disconnect()
			hud.max_hp_conn = nil
		end
		if hud.char_conn then
			hud.char_conn:Disconnect()
			hud.char_conn = nil
		end
	end

	function hud:set_visible(visible)
		if self.ui.destroyed then return end
		self.visible = visible == true
		frame.Visible = self.visible and (self.ui.hud_enabled ~= false) and (self.ui.target_hud_enabled ~= false)
	end

	function hud:set_data(name, health, max_health, image)
		if self.ui.destroyed then return end
		health = tonumber(health) or 0
		max_health = math.max(tonumber(max_health) or 100, 1)
		name_label.Text = tostring(name or "Unknown")
		local hp_text = string.format("%g / %g HP", math.floor(health * 10 + 0.5) / 10, math.floor(max_health + 0.5))
		hp_label.Text = hp_text
		hp_shadow.Text = hp_text
		move_motion(self.ui, self.hp_motion, math.clamp(health / max_health, 0, 1))
		if image ~= nil then
			avatar.Image = tostring(image)
		end
	end

	function hud:set_target(player)
		if self.ui.destroyed then return end
		clear_target_conns()
		self.request_id += 1
		local req = self.request_id
		self.target = player

		if typeof(player) ~= "Instance" or not player:IsA("Player") then
			self:set_visible(false)
			return
		end

		self:set_visible(true)
		local display = (self.ui.target_name_mode == "Full") and player.Name or ((player.DisplayName and #player.DisplayName > 0) and player.DisplayName or player.Name)

		local function attach_humanoid(char, humanoid)
			if not humanoid or hud.target ~= player or player.Character ~= char or self.ui.destroyed then return end
			if hud.hp_conn then
				hud.hp_conn:Disconnect()
				hud.hp_conn = nil
			end
			if hud.max_hp_conn then
				hud.max_hp_conn:Disconnect()
				hud.max_hp_conn = nil
			end
			local function sync_hp()
				if hud.target ~= player or player.Character ~= char or self.ui.destroyed then return end
				hud:set_data(display, humanoid.Health, humanoid.MaxHealth)
			end
			sync_hp()
			hud.hp_conn = humanoid.HealthChanged:Connect(sync_hp)
			hud.max_hp_conn = humanoid:GetPropertyChangedSignal("MaxHealth"):Connect(sync_hp)
			table.insert(self.ui.connections, {connection = hud.hp_conn})
			table.insert(self.ui.connections, {connection = hud.max_hp_conn})
		end

		local function bind_character(char)
			if hud.hp_conn then
				hud.hp_conn:Disconnect()
				hud.hp_conn = nil
			end
			if hud.max_hp_conn then
				hud.max_hp_conn:Disconnect()
				hud.max_hp_conn = nil
			end
			if not char then
				hud:set_data(display, 0, 100)
				return
			end
			local humanoid = char:FindFirstChildOfClass("Humanoid")
			if humanoid then
				attach_humanoid(char, humanoid)
			else
				hud:set_data(display, 0, 100)
				task.spawn(function()
					local found = char:WaitForChild("Humanoid", 5)
					if found and found:IsA("Humanoid") then
						attach_humanoid(char, found)
					end
				end)
			end
		end

		bind_character(player.Character)
		hud.char_conn = player.CharacterAdded:Connect(bind_character)
		table.insert(self.ui.connections, {connection = hud.char_conn})

		local user_id = player.UserId
		if hud.thumb_cache[user_id] then
			avatar.Image = hud.thumb_cache[user_id]
		else
			avatar.Image = ""
			task.spawn(function()
				local ok, content = pcall(function()
					return players:GetUserThumbnailAsync(user_id, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
				end)
				if ok and content and not self.ui.destroyed then
					hud.thumb_cache[user_id] = content
					if hud.request_id == req then
						avatar.Image = content
					end
				end
			end)
		end
	end

	function hud:destroy()
		clear_target_conns()
		if frame and frame.Parent then
			frame:Destroy()
		end
	end

	table.insert(self.target_huds, hud)
	function hud:refresh_name()
		if self.target and typeof(self.target) == "Instance" and self.target:IsA("Player") then
			local display = (self.ui.target_name_mode == "Full") and self.target.Name or ((self.target.DisplayName and #self.target.DisplayName > 0) and self.target.DisplayName or self.target.Name)
			name_label.Text = display
		end
	end
	return hud
end

function ui_library:set_font(font_name, group)
	if self.destroyed then return end
	local chosen = font_options[font_name]
	if not chosen then return end
	group = group or "gui"
	if group == "hud" then
		self.hud_font_name = font_name
		hud_font = chosen
	else
		self.gui_font_name = font_name
		ui_font = chosen
	end
	for _, entry in ipairs(self.text_objects) do
		local obj = type(entry) == "table" and entry.obj or entry
		local egroup = type(entry) == "table" and entry.group or "gui"
		if egroup == group and obj and obj.Parent then
			obj.Font = chosen
		end
	end
	if group == "gui" then
		for _, module in ipairs(self.module_order) do
			if module._layout_row then module:_layout_row() end
		end
	else
		self:_refresh_array_list()
	end
end

function ui_library:set_theme_color(key, value)
	if self.destroyed or not self.theme[key] then return end
	local hex_val = safe_hex(value)
	self.theme[key] = hex_val
	local c = color(hex_val)
	for _, entry in ipairs(self.theme_bindings) do
		if entry.key == key and entry.obj and entry.obj.Parent then
			entry.obj[entry.prop] = c
		end
	end
	if key == "shadow" then
		self:_render_logo()
	end
end

function ui_library:apply_theme_preset(name)
	local preset = theme_presets[name]
	if not preset then return end
	self.theme_name = name
	for key, hex_val in pairs(preset) do
		if self.theme[key] then
			self:set_theme_color(key, hex_val)
		end
	end
end

function ui_library:_apply_hud_visibility()
	local master = self.hud_enabled ~= false
	if self.logo then
		self.logo.Visible = master and (self.watermark_visible ~= false)
	end
	if self.array_list then
		self.array_list.Visible = master and (self.array_visible ~= false)
	end
	for _, hud in ipairs(self.target_huds) do
		hud:set_visible(hud.visible)
	end
	for _, notif in ipairs(self.notifications) do
		if notif.frame and notif.frame.Parent then
			notif.frame.Visible = master
		end
	end
end

function ui_library:_build_builtin_settings()
	local client_sec = self:create_section("Client", {
		id = "_builtin_client",
		x = 1059,
		y = 128,
	})

	local clickgui_mod = client_sec:create_toggle({
		id = "_builtin_clickgui",
		name = "ClickGUI",
		builtin = true,
		keybind = normalize_keybind(self.toggle_key) or "RSH",
		enabled = self.clickgui_visible ~= false,
		callback = function(on)
			if self._syncing_clickgui then return end
			self:set_visible(on)
		end,
	})
	self.clickgui_mod = clickgui_mod

	clickgui_mod:create_mini_toggle({
		id = "_builtin_ui_blur",
		name = "UI Blur",
		default = true,
		fire_initial = true,
		callback = function(on)
			self.blur_enabled = on
			if self.blur_effect then
				local show_blur = on and self.clickgui_visible
				self.blur_effect.Enabled = show_blur
				self.blur_effect.Size = show_blur and (self.blur_strength or 10) or 0
			end
		end,
	})

	clickgui_mod:create_dropdown({
		id = "_builtin_gui_font",
		name = "GUI Font",
		items = font_list,
		default = self.gui_font_name,
		fire_initial = true,
		callback = function(val) self:set_font(val, "gui") end,
	})

	local scale_slider
	local function refresh_scale_controls(mode)
		if scale_slider then scale_slider:set_visible(mode == "Custom") end
	end
	clickgui_mod:create_dropdown({
		id = "_builtin_scale_mode",
		name = "Scale",
		items = {"Auto", "Custom"},
		default = self.scale_mode,
		fire_initial = true,
		callback = function(val)
			self.scale_mode = val
			refresh_scale_controls(val)
			if self.fit_viewport then self.fit_viewport() end
		end,
	})
	scale_slider = clickgui_mod:create_slider({
		id = "_builtin_scale_value",
		name = "UI Scale",
		min = 0.5,
		max = 1.4,
		default = self.custom_scale,
		step = 0.02,
		format = "%.2f",
		fire_initial = true,
		callback = function(val)
			self.custom_scale = val
			if self.scale_mode == "Custom" and self.fit_viewport then
				self.fit_viewport()
			end
		end,
	})

	local custom_color_controls = {}
	local reset_control
	local function refresh_theme_controls_visibility(mode)
		local show_custom = (mode == "Custom")
		if reset_control then reset_control:set_visible(show_custom) end
		for _, ctrl in ipairs(custom_color_controls) do
			ctrl:set_visible(show_custom)
		end
	end

	clickgui_mod:create_dropdown({
		id = "_builtin_theme_preset",
		name = "Theme",
		items = {"Default", "Midnight", "Catppuccin", "Matcha", "Amber", "Monochrome", "Nord", "Cherry", "Custom"},
		default = self.theme_name,
		fire_initial = true,
		callback = function(val)
			self.theme_name = val
			if val ~= "Custom" then
				self:apply_theme_preset(val)
			end
			refresh_theme_controls_visibility(val)
		end,
	})

	local color_defs = {
		{id = "_builtin_accent", name = "Accent", key = "accent"},
		{id = "_builtin_accent_alt", name = "Accent Alt", key = "accent_alt"},
		{id = "_builtin_text_color", name = "Text Color", key = "text"},
		{id = "_builtin_panel_color", name = "Panel Color", key = "panel"},
		{id = "_builtin_header_color", name = "Header Color", key = "header"},
		{id = "_builtin_row_color", name = "Row Color", key = "row"},
		{id = "_builtin_edge_color", name = "Edge Color", key = "edge"},
	}

	reset_control = clickgui_mod:create_mini_toggle({
		id = "_builtin_reset_theme",
		name = "Reset",
		default = false,
		fire_initial = false,
		callback = function(on)
			if not on then return end
			self:apply_theme_preset("Default")
			for _, pair in ipairs(custom_color_controls) do
				local key = pair._theme_key
				if key and theme_presets.Default[key] then
					pair:set(theme_presets.Default[key], true)
				end
			end
			task.delay(0.12, function()
				if not self.destroyed then reset_control:set(false, true) end
			end)
		end,
	})

	for _, def in ipairs(color_defs) do
		local picker = clickgui_mod:create_color_picker({
			id = def.id,
			name = def.name,
			default = self.theme[def.key],
			fire_initial = false,
			callback = function(val)
				if self.theme_name == "Custom" then
					self:set_theme_color(def.key, val)
				end
			end,
		})
		picker._theme_key = def.key
		table.insert(custom_color_controls, picker)
	end

	refresh_scale_controls(self.scale_mode)
	refresh_theme_controls_visibility(self.theme_name)

	local hud_mod = client_sec:create_toggle({
		id = "_builtin_hud",
		name = "HUD",
		builtin = true,
		enabled = true,
		callback = function(on)
			self.hud_enabled = on
			self:_apply_hud_visibility()
		end,
	})
	self.hud_enabled = hud_mod.enabled

	hud_mod:create_dropdown({
		id = "_builtin_hud_font",
		name = "HUD Font",
		items = font_list,
		default = self.hud_font_name,
		fire_initial = true,
		callback = function(val) self:set_font(val, "hud") end,
	})
	hud_mod:create_mini_toggle({
		id = "_builtin_watermark",
		name = "Watermark",
		default = true,
		fire_initial = true,
		callback = function(on)
			self.watermark_visible = on
			self:_apply_hud_visibility()
		end,
	})
	hud_mod:create_dropdown({
		id = "_builtin_watermark_theme",
		name = "Logo Theme",
		items = {"Normal", "Christmas", "Halloween", "Crown", "Halo", "Devil", "Headphones", "Sunglasses"},
		default = "Normal",
		fire_initial = true,
		callback = function(val)
			self.watermark_theme = val
			self:_render_logo()
		end,
	})
	hud_mod:create_mini_toggle({
		id = "_builtin_array_visible",
		name = "ArrayList",
		default = true,
		fire_initial = true,
		callback = function(on)
			self.array_visible = on
			self:_apply_hud_visibility()
		end,
	})
	hud_mod:create_dropdown({
		id = "_builtin_array_color",
		name = "Array Color",
		items = {"Default", "Static"},
		default = self.array_color_mode,
		fire_initial = true,
		callback = function(val)
			self.array_color_mode = val
		end,
	})
	hud_mod:create_dropdown({
		id = "_builtin_array_case",
		name = "Array Case",
		items = {"Default", "Lowercase", "Uppercase"},
		default = "Default",
		fire_initial = true,
		callback = function(val)
			self.array_case = val
			self:_refresh_array_list()
		end,
	})
	hud_mod:create_dropdown({
		id = "_builtin_array_sort",
		name = "Array Sort",
		items = {"Longest", "Shortest", "Alphabet"},
		default = "Longest",
		fire_initial = true,
		callback = function(val)
			self.array_sort = val
			self:_refresh_array_list()
		end,
	})
	hud_mod:create_mini_toggle({
		id = "_builtin_show_suffix",
		name = "Show Suffix",
		default = true,
		fire_initial = true,
		callback = function(on)
			self.show_suffix = on
			self:_refresh_array_list()
		end,
	})
	hud_mod:create_dropdown({
		id = "_builtin_suffix_mode",
		name = "Suffix Mode",
		items = {"Simple", "Advance"},
		default = "Simple",
		fire_initial = true,
		callback = function(val)
			self.suffix_mode = val
			self:_refresh_array_list()
		end,
	})
	hud_mod:create_dropdown({
		id = "_builtin_suffix_sep",
		name = "Separator",
		items = {" - ", " | ", " , ", " : ", " • ", " [] ", " () "},
		default = " - ",
		fire_initial = true,
		callback = function(val)
			self.suffix_separator = val
			self:_refresh_array_list()
		end,
	})
	hud_mod:create_mini_toggle({
		id = "_builtin_target_hud",
		name = "TargetHUD",
		default = true,
		fire_initial = true,
		callback = function(on)
			self.target_hud_enabled = on
			self:_apply_hud_visibility()
		end,
	})
	hud_mod:create_dropdown({
		id = "_builtin_target_name",
		name = "Naming",
		items = {"Display", "Full"},
		default = "Display",
		fire_initial = true,
		callback = function(val)
			self.target_name_mode = val
			for _, hud in ipairs(self.target_huds) do
				if hud.refresh_name then hud:refresh_name() end
			end
		end,
	})

	local manager_mod = client_sec:create_toggle({
		id = "_builtin_manager",
		name = "Manager",
		builtin = true,
		auto_disable = true,
		enabled = false,
		callback = function() end,
	})

	local function clean_cfg_name(raw)
		local s = tostring(raw or ""):gsub("[\\/:*?\"<>|]", ""):gsub("^%s+", ""):gsub("%s+$", "")
		if s == "" then return nil end
		return s
	end

	function self:list_configs()
		local io = self.config_io or {}
		local names = {}
		local has_default = false
		if type(io.listfiles) == "function" and type(io.isfolder) == "function" then
			local ok_dir, exists = pcall(io.isfolder, self.game_folder)
			if ok_dir and exists then
				local ok_list, files = pcall(io.listfiles, self.game_folder)
				if ok_list and type(files) == "table" then
					for _, file_path in ipairs(files) do
						local base = tostring(file_path):match("([^/\\]+)%.json$")
						if base then
							if base == "Default" then
								has_default = true
							else
								table.insert(names, base)
							end
						end
					end
				end
			end
		end
		table.sort(names)
		if has_default or #names == 0 then
			table.insert(names, 1, "Default")
		end
		return names
	end

	function self:save_named_config(name, quiet)
		name = clean_cfg_name(name) or "Default"
		local io = self.config_io or {}
		local target_path = self.game_folder .. "/" .. name .. ".json"
		local existed = false
		if type(io.isfile) == "function" then
			local ok_ex, res = pcall(io.isfile, target_path)
			existed = ok_ex and res == true
		end
		local old_name, old_path = self.config_name, self.config_path
		self.config_name = name
		self.config_path = target_path
		local ok = self:save_config()
		self.config_name, self.config_path = old_name, old_path
		if ok and not quiet then
			local verb = existed and "Updated " or "Created "
			self:notify("info", "Config", verb .. name, "Place " .. tostring(game.PlaceId), 2.2)
		end
		return ok, existed
	end

	function self:load_named_config(name)
		name = clean_cfg_name(name)
		if not name then return false end
		local io = self.config_io or {}
		if type(io.readfile) ~= "function" or type(io.isfile) ~= "function" then return false end
		local target_path = self.game_folder .. "/" .. name .. ".json"
		local ok_ex, exists = pcall(io.isfile, target_path)
		if not ok_ex or not exists then
			self:notify("warning", "Config", "Missing " .. name, "Config not found", 2.2)
			return false
		end
		local ok_r, raw = pcall(io.readfile, target_path)
		if not ok_r or type(raw) ~= "string" or raw == "" then return false end
		local ok_d, decoded = pcall(function() return http_service:JSONDecode(raw) end)
		if not ok_d or type(decoded) ~= "table" or type(decoded.modules) ~= "table" then
			self:notify("warning", "Config", "Invalid " .. name, "Could not decode JSON", 2.2)
			return false
		end
		self.config = decoded
		for module_id, mod_data in pairs(decoded.modules) do
			local mod = self.modules[module_id]
			if mod and type(mod_data) == "table" and not mod.builtin then
				if mod_data.keybind ~= nil then mod:set_keybind(mod_data.keybind) end
				if type(mod_data.controls) == "table" then
					for _, ctrl in ipairs(mod.controls) do
						if mod_data.controls[ctrl.id] ~= nil then
							ctrl:set(mod_data.controls[ctrl.id], false)
						end
					end
				end
				if mod_data.enabled ~= nil then mod:set_enabled(mod_data.enabled == true, false) end
			end
		end
		self:_refresh_array_list()
		self:notify("info", "Config", "Loaded " .. name, "Settings applied", 2.2)
		return true
	end

	function self:delete_named_config(name)
		name = clean_cfg_name(name)
		if not name then return false end
		if name == "Default" then
			self:notify("warning", "Config", "Protected", "Default is managed by Auto Save", 2.2)
			return false
		end
		local io = self.config_io or {}
		if type(io.delfile) ~= "function" then return false end
		local target_path = self.game_folder .. "/" .. name .. ".json"
		local ok = pcall(io.delfile, target_path)
		if ok then
			self:notify("warning", "Config", "Deleted " .. name, "Removed from folder", 2.2)
		end
		return ok
	end

	-- Automatically create Default config on load if it does not exist yet
	do
		local io = self.config_io or {}
		local default_path = self.game_folder .. "/Default.json"
		local has_default_file = false
		if type(io.isfile) == "function" then
			local ok_ex, res = pcall(io.isfile, default_path)
			has_default_file = ok_ex and res == true
		end
		if not has_default_file then
			self:save_named_config("Default", true)
		end
	end

	local initial_list = self:list_configs()
	local selected_cfg = initial_list[1] or "Default"
	local cfg_name_input = ""
	local cfg_dropdown

	local function refresh_cfg_dropdown(prefer_name)
		local list = self:list_configs()
		local pick = (prefer_name and table.find(list, prefer_name)) and prefer_name or (table.find(list, selected_cfg) and selected_cfg or list[1] or "Default")
		selected_cfg = pick
		if cfg_dropdown and cfg_dropdown._set_items then
			cfg_dropdown:_set_items(list, pick)
		elseif cfg_dropdown then
			cfg_dropdown.items = list
			cfg_dropdown.value = pick
			if cfg_dropdown._update_dropdown then cfg_dropdown:_update_dropdown() end
		end
	end

	manager_mod:create_textbox({
		id = "_builtin_cfg_name",
		name = "Name",
		placeholder = "Config name...",
		default = "",
		fire_initial = false,
		callback = function(val) cfg_name_input = tostring(val or "") end,
	})
	cfg_dropdown = manager_mod:create_dropdown({
		id = "_builtin_cfg_list",
		name = "Configs",
		items = initial_list,
		default = selected_cfg,
		fire_initial = false,
		callback = function(val) selected_cfg = val end,
	})
	local create_btn
	create_btn = manager_mod:create_mini_toggle({
		id = "_builtin_cfg_create",
		name = "Create",
		default = false,
		fire_initial = false,
		callback = function(on)
			if not on then return end
			local target = clean_cfg_name(cfg_name_input) or selected_cfg or "Default"
			self:save_named_config(target, false)
			refresh_cfg_dropdown(target)
			task.delay(0.12, function() if not self.destroyed then create_btn:set(false, true) end end)
		end,
	})
	local load_btn
	load_btn = manager_mod:create_mini_toggle({
		id = "_builtin_cfg_load",
		name = "Load",
		default = false,
		fire_initial = false,
		callback = function(on)
			if not on then return end
			if selected_cfg then
				self:load_named_config(selected_cfg)
			end
			task.delay(0.12, function() if not self.destroyed then load_btn:set(false, true) end end)
		end,
	})
	local delete_btn
	delete_btn = manager_mod:create_mini_toggle({
		id = "_builtin_cfg_delete",
		name = "Delete",
		default = false,
		fire_initial = false,
		callback = function(on)
			if not on then return end
			if selected_cfg then
				self:delete_named_config(selected_cfg)
				refresh_cfg_dropdown()
			end
			task.delay(0.12, function() if not self.destroyed then delete_btn:set(false, true) end end)
		end,
	})
	manager_mod:create_mini_toggle({
		id = "_builtin_cfg_autosave",
		name = "Auto Save",
		default = true,
		fire_initial = true,
		callback = function(on)
			self.auto_save_enabled = on
		end,
	})

	local detach_mod = client_sec:create_toggle({
		id = "_builtin_detach",
		name = "Detach",
		builtin = true,
		auto_disable = true,
		enabled = false,
		callback = function(on)
			if on then self:destroy() end
		end,
	})
	detach_mod.stored.enabled = false

	-- Create default centered TargetHUD targeting LocalPlayer automatically
	local default_hud = self:create_target_hud({visible = true})
	self.target_hud = default_hud
	default_hud:set_target(players.LocalPlayer)
	self:_apply_hud_visibility()
end

function ui_library:_find_module(target)
	if not target then return nil end
	if type(target) == "table" and target.id and self.modules[target.id] == target then
		return target
	end
	if type(target) ~= "string" then return nil end
	if self.modules[target] then
		return self.modules[target]
	end
	local needle = string.lower(target)
	for _, module in ipairs(self.module_order) do
		if string.lower(tostring(module.name or "")) == needle or string.lower(tostring(module.id or "")) == needle then
			return module
		end
	end
	return nil
end

function ui_library:remove(target, silent)
	if self.destroyed then return false end
	local module = self:_find_module(target)
	if not module or module.builtin then return false end

	if module.enabled then
		module:set_enabled(false, true)
	end
	if module.auto_disable_thread then
		pcall(task.cancel, module.auto_disable_thread)
		module.auto_disable_thread = nil
	end
	if self.binding == module then
		self.binding = nil
	end

	local dead_owners = {[module] = true}
	for _, ctrl in ipairs(module.controls or {}) do
		dead_owners[ctrl] = true
	end
	for i = #self.connections, 1, -1 do
		local entry = self.connections[i]
		if entry and entry.owner and dead_owners[entry.owner] then
			if entry.connection and entry.connection.Connected then
				entry.connection:Disconnect()
			end
			table.remove(self.connections, i)
		end
	end

	local array_item = self.array_items[module.id]
	if array_item then
		if array_item.frame and array_item.frame.Parent then
			array_item.frame:Destroy()
		end
		self.array_items[module.id] = nil
	end

	if module.drawer and module.drawer.Parent then
		module.drawer:Destroy()
		module.drawer = nil
	end
	if module.row and module.row.Parent then
		module.row:Destroy()
		module.row = nil
	end

	self.modules[module.id] = nil
	for i = #self.module_order, 1, -1 do
		if self.module_order[i] == module then
			table.remove(self.module_order, i)
			break
		end
	end

	local sec = module.section
	if sec and type(sec.modules) == "table" then
		for i = #sec.modules, 1, -1 do
			if sec.modules[i] == module then
				table.remove(sec.modules, i)
				break
			end
		end
		if not silent and sec.layout then
			sec:layout()
		end
	end

	if not silent then
		self:_refresh_array_list()
	end
	return true
end

function ui_library:clean(kind, target)
	if self.destroyed then return 0 end
	if target == nil then
		target = kind
		kind = "module"
	end
	kind = string.lower(tostring(kind or "module"))
	local removed = 0

	if kind == "section" or kind == "sections" or kind == "tab" or kind == "tabs" or kind == "category" then
		if type(target) == "table" and not target.modules then
			for _, item in ipairs(target) do
				removed += self:clean_section(item)
			end
		else
			removed = self:clean_section(target)
		end
		return removed
	end

	if type(target) == "table" and not target.id then
		local touched = {}
		for _, name in ipairs(target) do
			local mod = self:_find_module(name)
			if mod and not mod.builtin then
				if mod.section then touched[mod.section] = true end
				if self:remove(mod, true) then
					removed += 1
				end
			end
		end
		for sec in pairs(touched) do
			if sec.layout then sec:layout() end
		end
		if removed > 0 then
			self:_refresh_array_list()
		end
	else
		if self:remove(target, false) then
			removed = 1
		end
	end
	return removed
end

function ui_library:clean_section(section_or_title)
	if self.destroyed or not section_or_title then return 0 end
	local target_sec = nil
	if type(section_or_title) == "table" and section_or_title.modules then
		target_sec = section_or_title
	elseif type(section_or_title) == "string" then
		local needle = string.lower(section_or_title)
		for _, panel in ipairs(self.panels or {}) do
			if panel.id ~= "_builtin_client" and (string.lower(tostring(panel.title or "")) == needle or string.lower(tostring(panel.id or "")) == needle) then
				target_sec = panel
				break
			end
		end
	end
	if not target_sec then return 0 end
	local to_remove = {}
	for _, mod in ipairs(target_sec.modules or {}) do
		if not mod.builtin then
			table.insert(to_remove, mod)
		end
	end
	local removed = 0
	for _, mod in ipairs(to_remove) do
		if self:remove(mod, true) then
			removed += 1
		end
	end
	if target_sec.layout then target_sec:layout() end
	if removed > 0 then self:_refresh_array_list() end
	return removed
end

function ui_library:destroy()
	if self.destroyed then return end

	for _, module in ipairs(self.module_order) do
		if module.enabled and not module.builtin then
			module:set_enabled(false)
		end
		if module.auto_disable_thread then
			pcall(task.cancel, module.auto_disable_thread)
			module.auto_disable_thread = nil
		end
	end
	self:save_config()

	self.destroyed = true
	if self._guard_env and self._guard_key and self._guard_env[self._guard_key] == self then
		self._guard_env[self._guard_key] = nil
	end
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
	if self.blur_effect and self.blur_effect.Parent then
		self.blur_effect:Destroy()
	end
	if self.gui and self.gui.Parent then
		self.gui:Destroy()
	end
end


return ui_library
