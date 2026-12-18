getgenv().MH = getgenv().MH or {}
local MH = getgenv().MH

if MH.Unload then
	pcall(MH.Unload)
end

MH.Gen = (MH.Gen or 0) + 1
MH.V = {}
MH.C = {}
MH.R = {}
MH.St = {}
MH.Toggles = {}

local V, C, R, St = MH.V, MH.C, MH.R, MH.St

local LocalizationService = game:GetService("LocalizationService")
local TeleportService = game:GetService("TeleportService")
local VirtualUser = game:GetService("VirtualUser")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Players = game:GetService("Players")

if not game:IsLoaded() then
	game.Loaded:Wait()
end

local LP = Players.LocalPlayer
while not LP do
	task.wait()
	LP = Players.LocalPlayer
end

local Config = {
	AllowedGameId = 1268927906,
	AllowedPlaceIds = { 3623096087 },
	Folder = "MysteryHub",
	Accent = "A33DD6",
	DefaultMenuKey = "LeftControl",
	UiUrl = "https://raw.githubusercontent.com/CxxntxDxPrxxbxs/WhatsApp-My-BB/refs/heads/main/Mxsclx%20Lxgxns/UI.lua",
	LoaderUrl = "https://raw.githubusercontent.com/Mystery-Center/Mystery-Loader/refs/heads/main/Renewed.lua",
	AutoSaveInterval = 5,
}

local Strings = {
	en = {
		home = "Home",
		home_overview = "Game details",
		welcome = "Thanks for running our script! It is built for Muscle Legends and includes OP options, features and tools to improve your gameplay. Enjoy everything it offers and may Mystery Hub stay your best choice.",
		loaded = "Hub loaded",
		loaded_d = "Language: English",
		error = "Error",

		sec_farming = "Farming",
		sec_misc = "Miscellaneous",
		sec_player = "Player",
		sec_library = "Library",

		tab_farm = "Farm",
		tab_packs = "Packs",
		tab_extras = "Extras",
		tab_snacks = "Snacks",
		tab_crystals = "Crystals",
		tab_data = "Data",
		tab_stats = "Stats",
		tab_killer = "Killer",
		tab_teleport = "Teleport",
		tab_settings = "Settings",

		tab_farm_d = "Automatic options",
		tab_packs_d = "Payment options",
		tab_extras_d = "Additional utilities",
		tab_snacks_d = "Eating and gifting",
		tab_crystals_d = "Auto buy shop",
		tab_data_d = "Session gains",
		tab_stats_d = "Live & spy",
		tab_killer_d = "PvP tools",
		tab_teleport_d = "Arrive faster",
		tab_settings_d = "Language & configs",

		set_language_section = "Language",
		set_language_desc = "Auto detects your account",
		set_language = "Language",
		set_lang_auto = "Auto",

		set_transparency = "Transparency",

		set_configuration = "Configuration",
		set_autosave = "Auto Save",
		set_autosave_desc = "Saves the current config every 5 seconds",
		set_select_config = "Select config",
		set_new_config = "New config name",
		set_new_config_ph = "My config",
		set_create_config = "Create config",
		set_create_desc = "Creates and saves a new config with the typed name",
		set_save_config = "Save config",
		set_load_config = "Load config",
		set_delete_config = "Delete config",
		set_refresh = "Refresh list",
		set_config_title = "Config",
		set_type_name = "Type a valid name first.",
		set_select_first = "Select a config first.",
		set_created = "Created: %s",
		set_saved = "Saved: %s",
		set_loaded = "Loaded: %s",
		set_deleted = "Deleted: %s",
		set_cant_save = "Could not save.",
		set_cant_load = "Could not load.",
		set_no_fs = "Your executor doesn't support the file system.",

		set_hub_section = "Hub",
		set_notifications = "Notifications",
		set_notifications_desc = "Show or hide the hub's pop-up notifications",
		set_fpscap = "FPS cap",
		set_fpscap_desc = "Limits your FPS (1 to 999)",
		set_fpscap_unsup = "Your executor doesn't support setfpscap.",
		set_autoload = "Load config on start",
		set_autoload_desc = "Loads the selected config automatically when the hub starts",
		set_requeue = "Auto execute on server change",
		set_requeue_desc = "Runs the hub again after a server hop or rejoin",
		set_requeue_unsup = "Your executor doesn't support queue_on_teleport.",
		set_requeue_nourl = "Set Config.LoaderUrl first.",
		set_panic = "Turn off all toggles",
		set_panic_desc = "Turns off every active feature at once",
		set_panic_done = "All toggles turned off.",
		set_danger = "Danger zone",
		set_unload = "Unload hub",
		set_unload_desc = "Turns off every loop, restores changes and closes the window",
	},

	es = {
		home = "Inicio",
		home_overview = "Detalles del juego",
		welcome = "¡Gracias por ejecutar nuestro script! Este script está diseñado para el juego Muscle Legends e incluye diferentes opciones OP, funciones y herramientas que te ayudarán a mejorar tu experiencia de juego. Esperamos que disfrutes de todas sus características y que Mystery Hub siga siendo tu mejor opción.",
		loaded = "Hub cargado",
		loaded_d = "Idioma: Español",
		error = "Error",

		sec_farming = "Farmeo",
		sec_misc = "Misceláneo",
		sec_player = "Jugador",
		sec_library = "Biblioteca",

		tab_farm = "Farmeo",
		tab_packs = "Paquetes",
		tab_extras = "Extras",
		tab_snacks = "Snacks",
		tab_crystals = "Cristales",
		tab_data = "Datos",
		tab_stats = "Estadísticas",
		tab_killer = "Killer",
		tab_teleport = "Teletransporte",
		tab_settings = "Ajustes",

		tab_farm_d = "Opciones automáticas",
		tab_packs_d = "Opciones de pago",
		tab_extras_d = "Utilidades adicionales",
		tab_snacks_d = "Comida y regalos",
		tab_crystals_d = "Tienda de compra automática",
		tab_data_d = "Ganancias de la sesión",
		tab_stats_d = "En vivo y espía",
		tab_killer_d = "Herramientas PvP",
		tab_teleport_d = "Llegar más rápido",
		tab_settings_d = "Idioma y configs",

		set_language_section = "Idioma",
		set_language_desc = "Detecta tu cuenta",
		set_language = "Idioma",
		set_lang_auto = "Automático",

		set_transparency = "Transparencia",

		set_configuration = "Configuración",
		set_autosave = "Autoguardado",
		set_autosave_desc = "Guarda la config actual cada 5 segundos",
		set_select_config = "Seleccionar config",
		set_new_config = "Nombre de la nueva config",
		set_new_config_ph = "Mi config",
		set_create_config = "Crear config",
		set_create_desc = "Crea y guarda una nueva config con el nombre escrito",
		set_save_config = "Guardar config",
		set_load_config = "Cargar config",
		set_delete_config = "Eliminar config",
		set_refresh = "Actualizar lista",
		set_config_title = "Config",
		set_type_name = "Escribe un nombre válido primero.",
		set_select_first = "Selecciona una config primero.",
		set_created = "Creada: %s",
		set_saved = "Guardada: %s",
		set_loaded = "Cargada: %s",
		set_deleted = "Eliminada: %s",
		set_cant_save = "No se pudo guardar.",
		set_cant_load = "No se pudo cargar.",
		set_no_fs = "Tu executor no soporta el sistema de archivos.",

		set_hub_section = "Hub",
		set_notifications = "Notificaciones",
		set_notifications_desc = "Muestra u oculta las notificaciones emergentes del hub",
		set_fpscap = "Límite de FPS",
		set_fpscap_desc = "Limita tus FPS (de 1 a 999)",
		set_fpscap_unsup = "Tu executor no soporta setfpscap.",
		set_autoload = "Cargar config al iniciar",
		set_autoload_desc = "Carga la config seleccionada automáticamente al iniciar el hub",
		set_requeue = "Auto ejecutar al cambiar de servidor",
		set_requeue_desc = "Vuelve a ejecutar el hub después de un server hop o rejoin",
		set_requeue_unsup = "Tu executor no soporta queue_on_teleport.",
		set_requeue_nourl = "Primero define Config.LoaderUrl.",
		set_panic = "Apagar todos los toggles",
		set_panic_desc = "Apaga todas las funciones activas de un solo golpe",
		set_panic_done = "Todos los toggles apagados.",
		set_danger = "Zona peligrosa",
		set_unload = "Descargar hub",
		set_unload_desc = "Apaga todos los loops, restaura los cambios y cierra la ventana",
	},
}

local HasFS = (isfile and readfile and writefile and makefolder and isfolder) and true or false

local function ensureFolder()
	if HasFS and not isfolder(Config.Folder) then
		pcall(makefolder, Config.Folder)
	end
end

local function readFile(name)
	if not HasFS then
		return nil
	end
	local path = Config.Folder .. "/" .. name
	local ok, data = pcall(function()
		return isfile(path) and readfile(path) or nil
	end)
	return ok and data or nil
end

local function writeFile(name, data)
	if not HasFS then
		return false
	end
	ensureFolder()
	return (pcall(writefile, Config.Folder .. "/" .. name, data))
end

local function detectLanguage()
	local saved = readFile("Language.txt")
	if saved then
		saved = saved:gsub("%s", "")
		if saved == "en" or saved == "es" then
			return saved
		end
	end

	local codes = {}
	pcall(function()
		table.insert(codes, LocalizationService.RobloxLocaleId)
	end)
	pcall(function()
		table.insert(codes, LP.LocaleId)
	end)

	for _, code in ipairs(codes) do
		local prefix = string.lower(tostring(code)):sub(1, 2)
		if prefix == "es" or prefix == "en" then
			return prefix
		end
	end
	return "en"
end

local Language = detectLanguage()

local function L(key, ...)
	local text = (Strings[Language] and Strings[Language][key]) or Strings.en[key] or key
	if select("#", ...) > 0 then
		local ok, out = pcall(string.format, text, ...)
		return ok and out or text
	end
	return text
end

local H = {}

function H.Notify(title, text, icon)
	if V.NotifyOff or not R.App then
		return
	end
	pcall(function()
		R.App.Library:Notification({
			Title = title,
			Description = text,
			Duration = 3,
			Icon = icon or "bell",
		})
	end)
end

function H.Disconnect(name)
	local conn = C[name]
	if conn then
		pcall(function()
			conn:Disconnect()
		end)
		C[name] = nil
	end
end

function H.DisconnectAll()
	for name in pairs(C) do
		H.Disconnect(name)
	end
end

function H.Toggle(section, opts, keepOnPanic)
	local toggle = section:Toggle(opts)
	if toggle and not keepOnPanic then
		table.insert(MH.Toggles, toggle)
	end
	return toggle
end

function H.CleanName(name)
	name = tostring(name or ""):gsub("[^%w_%- ]", ""):gsub("^%s+", ""):gsub("%s+$", "")
	return name
end

function H.LoadUI()
	local raw = game:HttpGet(Config.UiUrl)

	local from = "local page=folder:Page({Name=spec.Name,Icon=spec.Icon or Config.TabIcon,Columns=2})"
	local to = "local page=folder:Page({Name=spec.Name,Icon=spec.Icon or Config.TabIcon,SubTitle=spec.SubTitle,Columns=2})"
	local first, last = string.find(raw, from, 1, true)
	if first then
		raw = raw:sub(1, first - 1) .. to .. raw:sub(last + 1)
	end
	return loadstring(raw)()
end

local Tabs = {}

do
	Tabs.Farm = function(page, window, library) end
end

do
	Tabs.Packs = function(page, window, library) end
end

do
	Tabs.Extras = function(page, window, library) end
end

do
	Tabs.Snacks = function(page, window, library) end
end

do
	Tabs.Crystals = function(page, window, library) end
end

do
	Tabs.Data = function(page, window, library) end
end

do
	Tabs.Stats = function(page, window, library) end
end

do
	Tabs.Killer = function(page, window, library) end
end

do
	Tabs.Teleport = function(page, window, library) end
end

do
	local function configsFolder(library)
		return library.Folders and library.Folders.Configs
	end

	local function configPath(library, name)
		local folder = configsFolder(library)
		if not folder or not name or name == "" then
			return nil
		end
		return folder .. "/" .. name .. ".json"
	end

	local function autoloadPath(library)
		local folder = configsFolder(library)
		return folder and (folder .. "/autoload.txt") or nil
	end

	local function languageCode(value)
		if value == "English" then
			return "en"
		elseif value == "Español" then
			return "es"
		end
		return "auto"
	end

	local function languageDefault()
		local saved = readFile("Language.txt")
		saved = saved and saved:gsub("%s", "")
		if saved == "en" then
			return "English"
		elseif saved == "es" then
			return "Español"
		end
		return L("set_lang_auto")
	end

	Tabs.Settings = function(page, window, library)
		local selected
		local list
		local newName
		local autoloadToggle

		local function refresh()
			pcall(function()
				window:RefreshConfigsList(list)
			end)
		end

		local function requireFS()
			if not HasFS or not writefile then
				H.Notify(L("tab_settings"), L("set_no_fs"), "alert-circle")
				return false
			end
			return true
		end

		local function ensureConfigFolder()
			local folder = configsFolder(library)
			if folder and isfolder and makefolder and not isfolder(folder) then
				pcall(makefolder, folder)
			end
		end

		local function currentAutoload()
			local path = autoloadPath(library)
			if not HasFS or not path or not isfile(path) then
				return nil
			end
			local ok, data = pcall(readfile, path)
			if not ok or not data then
				return nil
			end
			data = data:gsub("%s", "")
			data = data:gsub("%.json$", "")
			return data ~= "" and data or nil
		end

		local function saveConfig(name, silent)
			local path = configPath(library, name)
			if not path then
				return false
			end
			ensureConfigFolder()
			local ok = pcall(function()
				writefile(path, library:GetConfig())
			end)
			if not silent then
				if ok then
					H.Notify(L("set_config_title"), L("set_saved", name), "check")
				else
					H.Notify(L("tab_settings"), L("set_cant_save"), "alert-circle")
				end
			end
			return ok
		end

		local lang = page:Section({
			Name = L("set_language_section"),
			Description = L("set_language_desc"),
			Icon = "globe",
			Side = 1,
		})
		lang:Dropdown({
			Name = L("set_language"),
			Flag = "Settings_Language",
			Items = { L("set_lang_auto"), "English", "Español" },
			Default = languageDefault(),
			Size = 140,
			Callback = function(value)
				if not St.Ready then
					return
				end
				local code = languageCode(value)
				writeFile("Language.txt", code == "auto" and "" or code)
				if detectLanguage() ~= Language then
					task.defer(function()
						task.wait(0.15)
						MH.Relaunch()
					end)
				end
			end,
		})

		local hub = page:Section({
			Name = L("set_hub_section"),
			Description = L("set_hub_desc"),
			Icon = "sliders-horizontal",
			Side = 1,
		})
		hub:Toggle({
			Name = L("set_notifications"),
			Description = L("set_notifications_desc"),
			Flag = "Settings_Notifications",
			Default = true,
			Callback = function(on)
				V.NotifyOff = not on
			end,
		})
		hub:Slider({
			Name = L("set_transparency"),
			Flag = "Settings_Transparency",
			Min = 0,
			Max = 0.8,
			Default = 0.16,
			Decimals = 0.01,
			Callback = function(value)
				if not St.Ready then
					return
				end
				pcall(function()
					window:SetTransparency(value)
				end)
			end,
		})
		hub:Toggle({
			Name = L("set_antiafk"),
			Description = L("set_antiafk_desc"),
			Flag = "Settings_AntiAfk",
			Default = false,
			Callback = function(on)
				H.Disconnect("AntiAfk")
				if not on then
					return
				end
				C.AntiAfk = LP.Idled:Connect(function()
					pcall(function()
						VirtualUser:CaptureController()
						VirtualUser:ClickButton2(Vector2.new())
					end)
				end)
			end,
		})
		hub:Toggle({
			Name = L("set_keybindlist"),
			Description = L("set_keybindlist_desc"),
			Flag = "Settings_KeybindList",
			Default = true,
			Callback = function(on)
				pcall(function()
					if R.App and R.App.KeybindList then
						R.App.KeybindList:SetVisibility(on)
					end
				end)
			end,
		})
		hub:Textbox({
			Name = L("set_fpscap"),
			Description = L("set_fpscap_desc"),
			Flag = "Settings_FpsCap",
			Placeholder = "60",
			Numeric = true,
			Finished = true,
			Callback = function(value)
				local n = tonumber(value)
				if not n then
					return
				end
				if not setfpscap then
					H.Notify(L("tab_settings"), L("set_fpscap_unsup"), "alert-circle")
					return
				end
				pcall(setfpscap, math.clamp(math.floor(n), 1, 999))
			end,
		})
		hub:Toggle({
			Name = L("set_requeue"),
			Description = L("set_requeue_desc"),
			Flag = "Settings_Requeue",
			Default = false,
			Callback = function(on)
				if not on or not St.Ready then
					return
				end
				if not queue_on_teleport then
					H.Notify(L("tab_settings"), L("set_requeue_unsup"), "alert-circle")
					return
				end
				if not Config.LoaderUrl or Config.LoaderUrl == "" then
					H.Notify(L("tab_settings"), L("set_requeue_nourl"), "alert-circle")
					return
				end
				pcall(queue_on_teleport, ('loadstring(game:HttpGet("%s"))()'):format(Config.LoaderUrl))
			end,
		})
		hub:Button({
			Name = L("set_rejoin"),
			Description = L("set_rejoin_desc"),
			Icon = "refresh-cw",
			Callback = function()
				pcall(function()
					if #Players:GetPlayers() <= 1 then
						TeleportService:Teleport(game.PlaceId, LP)
					else
						TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LP)
					end
				end)
			end,
		})
		hub:Button({
			Name = L("set_panic"),
			Description = L("set_panic_desc"),
			Icon = "power-off",
			Callback = function()
				for _, toggle in ipairs(MH.Toggles) do
					pcall(function()
						toggle:Set(false)
					end)
				end
				H.Notify(L("tab_settings"), L("set_panic_done"), "check")
			end,
		})

		local cfg = page:Section({
			Name = L("set_configuration"),
			Description = L("set_config_desc"),
			Icon = "save",
			Side = 2,
		})

		list = cfg:Listbox({
			Name = L("set_select_config"),
			Items = {},
			Size = 120,
			Callback = function(value)
				selected = value and tostring(value):gsub("%.json$", "") or nil
				-- si el autoload está activo, sigue a la config seleccionada
				if St.Ready and HasFS and selected and autoloadToggle and autoloadToggle:Get() then
					local path = autoloadPath(library)
					if path then
						pcall(writefile, path, selected .. ".json")
					end
				end
			end,
		})
		window.ConfigsList = list

		newName = cfg:Textbox({
			Name = L("set_new_config"),
			Placeholder = L("set_new_config_ph"),
		})

		cfg:Button({
			Name = L("set_create_config"),
			Description = L("set_create_desc"),
			Icon = "plus",
			Callback = function()
				if not requireFS() then
					return
				end
				local name = H.CleanName(newName:Get())
				if name == "" then
					H.Notify(L("tab_settings"), L("set_type_name"), "alert-circle")
					return
				end
				if saveConfig(name, true) then
					selected = name
					refresh()
					pcall(function()
						list:Set(name .. ".json")
					end)
					pcall(function()
						newName:Set("")
					end)
					H.Notify(L("set_config_title"), L("set_created", name), "check")
				else
					H.Notify(L("tab_settings"), L("set_cant_save"), "alert-circle")
				end
			end,
		})
		cfg:Button({
			Name = L("set_save_config"),
			Icon = "save",
			Callback = function()
				if not requireFS() then
					return
				end
				if not selected then
					H.Notify(L("tab_settings"), L("set_select_first"), "alert-circle")
					return
				end
				saveConfig(selected)
			end,
		})
		cfg:Button({
			Name = L("set_load_config"),
			Icon = "download",
			Callback = function()
				if not requireFS() then
					return
				end
				if not selected then
					H.Notify(L("tab_settings"), L("set_select_first"), "alert-circle")
					return
				end
				local path = configPath(library, selected)
				local ok = path
					and isfile(path)
					and pcall(function()
						library:LoadConfig(readfile(path))
					end)
				if ok then
					H.Notify(L("set_config_title"), L("set_loaded", selected), "check")
				else
					H.Notify(L("tab_settings"), L("set_cant_load"), "alert-circle")
				end
			end,
		})
		cfg:Button({
			Name = L("set_delete_config"),
			Icon = "trash-2",
			Callback = function()
				if not requireFS() then
					return
				end
				if not selected then
					H.Notify(L("tab_settings"), L("set_select_first"), "alert-circle")
					return
				end
				local path = configPath(library, selected)
				if path and isfile(path) and delfile then
					pcall(delfile, path)
					if currentAutoload() == selected then
						pcall(function()
							autoloadToggle:Set(false)
						end)
					end
					H.Notify(L("set_config_title"), L("set_deleted", selected), "check")
					selected = nil
				end
				refresh()
			end,
		})
		cfg:Button({
			Name = L("set_refresh"),
			Icon = "refresh-cw",
			Callback = refresh,
		})

		cfg:Toggle({
			Name = L("set_autosave"),
			Description = L("set_autosave_desc"),
			Flag = "Settings_AutoSave",
			Default = false,
			Callback = function(on)
				V.AutoSave = on
				if not on then
					return
				end
				local gen = MH.Gen
				task.spawn(function()
					while MH.Gen == gen and V.AutoSave do
						task.wait(Config.AutoSaveInterval)
						if MH.Gen ~= gen or not V.AutoSave then
							break
						end
						if selected and HasFS then
							saveConfig(selected, true)
						end
					end
				end)
			end,
		})

		autoloadToggle = cfg:Toggle({
			Name = L("set_autoload"),
			Description = L("set_autoload_desc"),
			Flag = "Settings_Autoload",
			Default = false,
			Callback = function(on)
				if not St.Ready or not HasFS then
					return
				end
				local path = autoloadPath(library)
				if not path then
					return
				end
				if on then
					if not selected then
						H.Notify(L("tab_settings"), L("set_select_first"), "alert-circle")
						task.defer(function()
							pcall(function()
								autoloadToggle:Set(false)
							end)
						end)
						return
					end
					ensureConfigFolder()
					pcall(writefile, path, selected .. ".json")
				elseif isfile(path) and delfile then
					pcall(delfile, path)
				end
			end,
		})

		cfg:Divider({ Title = L("set_danger") })
		cfg:Button({
			Name = L("set_unload"),
			Description = L("set_unload_desc"),
			Icon = "power",
			Callback = function()
				MH.Unload()
			end,
		})

		refresh()

		local auto = currentAutoload()
		if auto then
			selected = auto
			pcall(function()
				list:Set(auto .. ".json")
			end)
			pcall(function()
				autoloadToggle:Set(true)
			end)
		end
	end
end

local function supportedGame()
	if game.GameId == Config.AllowedGameId then
		return true
	end
	return table.find(Config.AllowedPlaceIds, game.PlaceId) ~= nil
end

function MH.Unload()
	MH.Gen = MH.Gen + 1
	V.AutoSave = false
	H.DisconnectAll()
	for _, toggle in ipairs(MH.Toggles) do
		pcall(function()
			toggle:Set(false)
		end)
	end
	table.clear(MH.Toggles)
	if R.App and R.App.Library then
		pcall(function()
			R.App.Library:Unload()
		end)
	end
	R.App = nil
	St.Ready = false
	MH.Unload = nil
end

function MH.Relaunch()
	MH.Unload()
	task.wait(0.1)
	if Config.LoaderUrl and Config.LoaderUrl ~= "" then
		loadstring(game:HttpGet(Config.LoaderUrl))()
	end
end

local function launch()
	if not supportedGame() then
		warn("[Mystery Hub] Game not supported.")
		return
	end

	local UI = H.LoadUI()

	R.App = UI.Mount({
		Name = "Mystery Hub",
		Home = L("home"),
		Overview = L("home_overview"),
		Welcome = L("welcome"),
		Accent = Config.Accent,
		Search = true,
		Compact = false,
		FastPageSwitch = true,
		SessionBar = true,
		Snow = true,
		KeybindList = true,
		OpenKey = Config.DefaultMenuKey,
		Folder = Config.Folder,
		MobileScale = 1.12,

		Folders = {
			{ Name = L("sec_farming"), Open = true, Tabs = {
				{ Name = L("tab_farm"), Icon = "flame", SubTitle = L("tab_farm_d"), Build = Tabs.Farm },
				{ Name = L("tab_packs"), Icon = "package", SubTitle = L("tab_packs_d"), Build = Tabs.Packs },
			} },
			{ Name = L("sec_misc"), Open = true, Tabs = {
				{ Name = L("tab_extras"), Icon = "wand-sparkles", SubTitle = L("tab_extras_d"), Build = Tabs.Extras },
				{ Name = L("tab_snacks"), Icon = "cookie", SubTitle = L("tab_snacks_d"), Build = Tabs.Snacks },
				{ Name = L("tab_crystals"), Icon = "hexagon", SubTitle = L("tab_crystals_d"), Build = Tabs.Crystals },
				{ Name = L("tab_data"), Icon = "database", SubTitle = L("tab_data_d"), Build = Tabs.Data },
			} },
			{ Name = L("sec_player"), Open = true, Tabs = {
				{ Name = L("tab_stats"), Icon = "activity", SubTitle = L("tab_stats_d"), Build = Tabs.Stats },
				{ Name = L("tab_killer"), Icon = "skull", SubTitle = L("tab_killer_d"), Build = Tabs.Killer },
				{ Name = L("tab_teleport"), Icon = "navigation", SubTitle = L("tab_teleport_d"), Build = Tabs.Teleport },
			} },
			{ Name = L("sec_library"), Open = true, Tabs = {
				{ Name = L("tab_settings"), Icon = "sliders-horizontal", SubTitle = L("tab_settings_d"), Build = Tabs.Settings },
			} },
		},

		Discord = {
			Name = "Mystery Hub",
			Invite = "https://discord.gg/D7rAgGshrB",
			CardImage = "https://raw.githubusercontent.com/Young0xHUB/isabella/main/mystery.png",
			SecondName = "Young0x Hub",
			SecondInvite = "https://discord.gg/young0xhub",
			SecondImage = "https://raw.githubusercontent.com/Young0xHUB/isabella/main/Screenshot_365.png",
		},
	})

	St.Ready = true
	H.Notify(L("loaded"), L("loaded_d"), "check")

	task.delay(1, function()
		if R.App and R.App.Library then
			pcall(function()
				R.App.Library:LoadAutoloadConfig()
			end)
		end
	end)
end

local ok, err = pcall(launch)
if not ok then
	warn("[Mystery Hub] " .. tostring(err))
end
