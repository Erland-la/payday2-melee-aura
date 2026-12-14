-- Kill Aura: draws the range ring around the player (visual only, no damage here)

if not GameSetup or GameSetup._killaura_ring_installed then
	return
end
GameSetup._killaura_ring_installed = true

if not KillAura then
	dofile(ModPath .. "lua/core.lua")
end

-- several stacked rings form a "wall" that stays visible from any angle and over uneven ground
local RING_HEIGHTS = { 5, 50, 100 }
local error_logged = false

local v1 = Vector3()
local v2 = Vector3()

local function draw_ring(center, radius)
	local segs = math.clamp(math.floor(radius / 25), 32, 128)
	local brush = Draw:brush(Color.red:with_alpha(0.9))

	for _, h in ipairs(RING_HEIGHTS) do
		local pa = 0
		mvector3.set_static(v1, center.x + radius, center.y, center.z + h)
		for i = 1, segs do
			local a = (i / segs) * math.pi * 2
			mvector3.set_static(v2, center.x + math.cos(a) * radius, center.y + math.sin(a) * radius, center.z + h)
			brush:line(v1, v2)
			mvector3.set(v1, v2)
		end
	end
end

local orig_update = GameSetup.update

function GameSetup:update(t, dt, ...)
	local ret = orig_update(self, t, dt, ...)

	local ok, err = pcall(function()
		local s = KillAura.settings
		if not s.show_circle or not KillAura:is_allowed() then
			return
		end

		local player = managers.player and managers.player:player_unit()
		if alive(player) then
			draw_ring(player:position(), s.radius * 100)
		end
	end)

	if not ok and not error_logged then
		error_logged = true
		log("[KillAura] ring error: " .. tostring(err))
	end

	return ret
end

log("[KillAura] ring loaded")
