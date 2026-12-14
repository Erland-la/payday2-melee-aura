-- Kill Aura: Mod Options menu + localization

if not KillAura then
	dofile(ModPath .. "lua/core.lua")
end

Hooks:Add("LocalizationManagerPostInit", "KillAura_Localization", function(loc)
	loc:add_localized_strings({
		killaura_menu_title = "Kill Aura",
		killaura_menu_desc = "Your melee attacks hit every enemy around you.",

		killaura_enabled_title = "Enabled",
		killaura_enabled_desc = "Turn the aura on or off.",

		killaura_circle_title = "Show range circle",
		killaura_circle_desc = "Draw a ring around you showing the aura radius.",

		killaura_radius_title = "Radius (metres)",
		killaura_radius_desc = "Every enemy inside this radius is hit when you use a melee attack.",

		killaura_instant_title = "Instant kill",
		killaura_instant_desc = "Off: aura hits use your melee weapon's damage. On: aura hits kill instantly.",

		killaura_solo_title = "Solo only",
		killaura_solo_desc = "Aura only works in offline / single player. Turn off to use it online (unfair to other players in public lobbies).",

		killaura_keybind_title = "Kill Aura: toggle",
		killaura_keybind_desc = "Turn the Kill Aura on or off."
	})
end)

Hooks:Add("MenuManagerSetupCustomMenus", "KillAura_Setup", function(menu_manager, nodes)
	MenuHelper:NewMenu("killaura_menu")
end)

Hooks:Add("MenuManagerPopulateCustomMenus", "KillAura_Populate", function(menu_manager, nodes)
	local s = KillAura.settings

	MenuCallbackHandler.killaura_enabled = function(self, item)
		s.enabled = (item:value() == "on")
		KillAura:save()
	end
	MenuCallbackHandler.killaura_circle = function(self, item)
		s.show_circle = (item:value() == "on")
		KillAura:save()
	end
	MenuCallbackHandler.killaura_radius = function(self, item)
		s.radius = item:value()
		KillAura:save()
	end
	MenuCallbackHandler.killaura_instant = function(self, item)
		s.instant_kill = (item:value() == "on")
		KillAura:save()
	end
	MenuCallbackHandler.killaura_solo = function(self, item)
		s.solo_only = (item:value() == "on")
		KillAura:save()
	end

	MenuHelper:AddToggle({
		id = "killaura_enabled", title = "killaura_enabled_title", desc = "killaura_enabled_desc",
		callback = "killaura_enabled", value = s.enabled, menu_id = "killaura_menu", priority = 100
	})
	MenuHelper:AddToggle({
		id = "killaura_circle", title = "killaura_circle_title", desc = "killaura_circle_desc",
		callback = "killaura_circle", value = s.show_circle, menu_id = "killaura_menu", priority = 90
	})
	MenuHelper:AddSlider({
		id = "killaura_radius", title = "killaura_radius_title", desc = "killaura_radius_desc",
		callback = "killaura_radius", value = s.radius, min = 1, max = 100, step = 1,
		show_value = true, menu_id = "killaura_menu", priority = 80
	})
	MenuHelper:AddToggle({
		id = "killaura_instant", title = "killaura_instant_title", desc = "killaura_instant_desc",
		callback = "killaura_instant", value = s.instant_kill, menu_id = "killaura_menu", priority = 70
	})
	MenuHelper:AddToggle({
		id = "killaura_solo", title = "killaura_solo_title", desc = "killaura_solo_desc",
		callback = "killaura_solo", value = s.solo_only, menu_id = "killaura_menu", priority = 60
	})
end)

Hooks:Add("MenuManagerBuildCustomMenus", "KillAura_Build", function(menu_manager, nodes)
	nodes.killaura_menu = MenuHelper:BuildMenu("killaura_menu")
	MenuHelper:AddMenuItem(nodes.blt_options, "killaura_menu", "killaura_menu_title", "killaura_menu_desc")
end)
