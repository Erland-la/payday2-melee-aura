-- Kill Aura: when the player performs a melee attack, every enemy within the radius is hit too.
-- Wraps PlayerStandard:_do_melee_damage (the moment a swing deals damage) and records the
-- vanilla target via _calc_melee_hit_ray so it is not hit twice.

if not PlayerStandard or PlayerStandard._killaura_installed then
	return
end

if not KillAura then
	dofile(ModPath .. "lua/core.lua")
end

local orig_do_melee_damage = PlayerStandard._do_melee_damage
local orig_calc_melee_hit_ray = PlayerStandard._calc_melee_hit_ray

if type(orig_do_melee_damage) ~= "function" then
	log("[KillAura] PlayerStandard:_do_melee_damage not found - mod inactive")
	return
end

PlayerStandard._killaura_installed = true

local INSTANT_KILL_DAMAGE = 100000
local error_logged = false

local function log_error_once(where, err)
	if not error_logged then
		error_logged = true
		log("[KillAura] " .. where .. " error: " .. tostring(err))
	end
end

-- Damage of the current swing (same value the vanilla hit would use)
local function get_damage(std, t, s)
	if s.instant_kill then
		return INSTANT_KILL_DAMAGE, 0
	end

	local ok, damage, effect = pcall(function()
		local lerp = 1
		if std._get_melee_charge_lerp_value then
			lerp = std:_get_melee_charge_lerp_value(t)
		end
		local d, e = managers.blackmarket:equipped_melee_weapon_damage_info(lerp)
		d = d * managers.player:get_melee_dmg_multiplier()
		return d, e
	end)

	if ok and type(damage) == "number" then
		return damage, type(effect) == "number" and effect or 0
	end

	return 100, 0
end

local function hit_enemy(player, unit, damage, effect)
	local cd = unit:character_damage()
	if not cd or not cd.damage_melee or cd:dead() then
		return
	end

	local from = player:position() + Vector3(0, 0, 150)
	local to
	local mv = unit:movement()
	if mv and mv.m_head_pos then
		to = mv:m_head_pos()
	else
		to = unit:position() + Vector3(0, 0, 120)
	end

	local dir = to - from
	mvector3.normalize(dir)

	cd:damage_melee({
		variant = "melee",
		damage = damage,
		damage_effect = effect,
		attacker_unit = player,
		name_id = managers.blackmarket:equipped_melee_weapon(),
		charge_lerp_value = 1,
		shield_knock = false,
		col_ray = {
			unit = unit,
			position = to,
			ray = dir,
			body = unit:body("body") or unit:body(0)
		}
	})
end

local function aura_hit(std, main_unit, damage, effect)
	local player = std._unit
	if not alive(player) then
		return
	end

	local radius = KillAura.settings.radius * 100 -- metres -> cm
	local r2 = radius * radius
	local ppos = player:position()
	local main_key = alive(main_unit) and main_unit:key() or nil
	local gstate = managers.groupai and managers.groupai:state()

	for _, data in pairs(managers.enemy:all_enemies()) do
		local unit = data.unit
		if alive(unit) and unit:key() ~= main_key and mvector3.distance_sq(ppos, unit:position()) <= r2 then
			local converted = gstate and gstate:is_enemy_converted_to_criminal(unit)
			if not converted then
				local ok, err = pcall(hit_enemy, player, unit, damage, effect)
				if not ok then
					log_error_once("hit", err)
				end
			end
		end
	end
end

-- remember who the vanilla swing hit, so the aura skips that unit
if type(orig_calc_melee_hit_ray) == "function" then
	function PlayerStandard:_calc_melee_hit_ray(...)
		local ray = orig_calc_melee_hit_ray(self, ...)
		if self._ka_in_swing and ray then
			self._ka_main_unit = ray.unit
		end
		return ray
	end
end

function PlayerStandard:_do_melee_damage(t, bayonet_melee, melee_hit_ray, ...)
	if not KillAura:is_allowed() then
		return orig_do_melee_damage(self, t, bayonet_melee, melee_hit_ray, ...)
	end

	local damage, effect = get_damage(self, t, KillAura.settings)

	self._ka_in_swing = true
	self._ka_main_unit = melee_hit_ray and melee_hit_ray.unit or nil

	local ok, r1, r2, r3, r4 = pcall(orig_do_melee_damage, self, t, bayonet_melee, melee_hit_ray, ...)

	self._ka_in_swing = nil
	local main_unit = self._ka_main_unit
	self._ka_main_unit = nil

	local aok, aerr = pcall(aura_hit, self, main_unit, damage, effect)
	if not aok then
		log_error_once("aura", aerr)
	end

	if not ok then
		error(r1, 0)
	end

	return r1, r2, r3, r4
end

log("[KillAura] melee aura loaded")
