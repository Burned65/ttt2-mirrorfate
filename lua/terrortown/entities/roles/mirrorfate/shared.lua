if SERVER then
	AddCSLuaFile()
	resource.AddFile("materials/vgui/ttt/dynamic/roles/icon_mirf.vmt")
end

function ROLE:PreInitialize()
	self.color = Color(0, 100, 0, 255)

	self.abbr = "mirf"

	self.defaultTeam = TEAM_INNOCENT
	self.defaultEquipment = SPECIAL_EQUIPMENT

	self.score.killsMultiplier = 2
	self.score.teamKillsMultiplier = -8
	self.unknownTeam = true

	self.conVarData = {
		pct = 0.17,
		maximum = 1,
		minPlayers = 6,
		togglable = true
	}
end

function ROLE:Initialize()
	roles.SetBaseRole(self, ROLE_INNOCENT)
end

if SERVER then
	-- Mirror Fate doesnt deal or take any damage in relation to players
	hook.Add("PlayerTakeDamage", "MirrorFateNoDamage", function(ply, inflictor, killer, amount, dmginfo)
		if roles.MIRRORFATE.ShouldTakeNoDamage(ply, killer, ROLE_MIRRORFATE)
			or roles.MIRRORFATE.ShouldDealNoDamage(ply, killer, ROLE_MIRRORFATE)
		then
			dmginfo:ScaleDamage(0)
			dmginfo:SetDamage(0)
		end
	end)

	-- Check if the Mirror Fate can damage entities or be damaged by environmental effects
	hook.Add("EntityTakeDamage", "MirrorFateEntityNoDamage", function(ply, dmginfo)
		if roles.MIRRORFATE.ShouldDealNoEntityDamage(ply, dmginfo, ROLE_MIRRORFATE)
			or roles.MIRRORFATE.ShouldTakeEnvironmentalDamage(ply, dmginfo, ROLE_MIRRORFATE)
		then
			dmginfo:ScaleDamage(0)
			dmginfo:SetDamage(0)
		end
	end)

	-- Grab the weapons tables before the player loses them
	hook.Add("DoPlayerDeath", "MirrorFateItemGrab", function(victim, attacker, dmginfo)
		if victim:GetSubRole() == ROLE_MIRRORFATE and IsValid(attacker) and attacker:IsPlayer() then
			victim.weapons = roles.MIRRORFATE.GetPlayerWeapons(victim)
			attacker.weapons = roles.MIRRORFATE.GetPlayerWeapons(attacker)
		end
	end)

	hook.Add("PlayerDeath", "MirrorFateDeath", function(victim, infl, attacker)
		local showEffect = GetConVar("ttt2_mirrorfate_show_trigger_effect"):GetBool()
		if victim:GetSubRole() ~= ROLE_MIRRORFATE or not IsValid(attacker)
			or not attacker:IsPlayer() or victim == attacker or attacker:GetTeam() == TEAM_TRAITOR
		then return end

		local role, team = roles.MIRRORFATE.GetRespawnRole(victim, attacker)

		attacker:PrintMessage(HUD_PRINTCENTER, "You killed Mirror Fate!")

		-- Handle the Mirror fates new life as a new role
		if roles.MIRRORFATE.waitForDeath and health > 0 then
			hook.Add("PostPlayerDeath", "MirrorFateWaitForKillerDeath_" .. victim:SteamID64(), function(deadply)
				if not IsValid(attacker) or not IsValid(victim) then return end

				if deadply ~= attacker then return end

				roles.MIRRORFATE.Revive(victim, role, team)

				hook.Remove("PostPlayerDeath", "MirrorFateWaitForKillerDeath_" .. victim:SteamID64())
			end)
		else
			roles.MIRRORFATE.Revive(victim, role, team)
		end

		attacker:Kill()
		if showEffect then
			roles.JESTER.SpawnJesterConfetti(victim)
		end
	end)

	-- reset hooks at round end
	hook.Add("TTTEndRound", "MirrorFateEndRoundReset", function()
		local plys = player.GetAll()

		for i = 1, #plys do
			hook.Remove("PostPlayerDeath", "MirrorFateWaitForKillerDeath_" .. plys[i]:SteamID64())
		end
	end)
end
