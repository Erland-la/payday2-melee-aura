-- Kill Aura: shared state, settings load/save

KillAura = KillAura or {}

KillAura.save_path = SavePath .. "KillAura.json"

KillAura.defaults = {
	enabled = true,
	show_circle = true,
	radius = 10,       -- metres
	instant_kill = false,
	solo_only = true   -- always locked to true
}

KillAura.settings = KillAura.settings or {}

function KillAura:load()
	for k, v in pairs(self.defaults) do
		self.settings[k] = v
	end

	local f = io.open(self.save_path, "r")
	if f then
		local ok, data = pcall(json.decode, f:read("*all"))
		f:close()
		if ok and type(data) == "table" then
			for k, v in pairs(data) do
				-- Nigdy nie nadpisuj solo_only z pliku zapisu
				if k ~= "solo_only" and self.defaults[k] ~= nil and type(v) == type(self.defaults[k]) then
					self.settings[k] = v
				end
			end
		end
	end

	self.settings.solo_only = true
end

function KillAura:save()
	self.settings.solo_only = true
	local f = io.open(self.save_path, "w")
	if f then
		f:write(json.encode(self.settings))
		f:close()
	end
end

function KillAura:is_allowed()
	local s = self.settings
	if not s.enabled then
		return false
	end
	if not (Global.game_settings and Global.game_settings.single_player) then
		return false
	end
	return true
end

function KillAura:toggle()
	local s = self.settings
	s.enabled = not s.enabled
	s.solo_only = true
	self:save()

	local text = "Kill Aura: " .. (s.enabled and "ON" or "OFF")
	if s.enabled and not (Global.game_settings and Global.game_settings.single_player) then
		text = text .. " (solo only - inactive outside single player)"
	end
	pcall(function()
		managers.hud:show_hint({ text = text })
	end)
end

if not KillAura._loaded then
	KillAura._loaded = true
	KillAura:load()
end