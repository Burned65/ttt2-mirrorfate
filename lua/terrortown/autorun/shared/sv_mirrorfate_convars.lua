CreateConVar("ttt2_mirrorfate_player_damage", "1", {FCVAR_NOTIFY, FCVAR_ARCHIVE})
CreateConVar("ttt2_mirrorfate_entity_damage", "1", {FCVAR_NOTIFY, FCVAR_ARCHIVE})
CreateConVar("ttt2_mirrorfate_environmental_damage", "1", {FCVAR_NOTIFY, FCVAR_ARCHIVE})
CreateConVar("ttt2_mirrorfate_show_trigger_effect", "1", {FCVAR_NOTIFY, FCVAR_ARCHIVE})
CreateConVar("ttt2_mirrorfate_respawn_health", "100", {FCVAR_NOTIFY, FCVAR_ARCHIVE})
CreateConVar("ttt2_mirrorfate_respawn_delay", "0", {FCVAR_NOTIFY, FCVAR_ARCHIVE})

hook.Add("TTTUlxDynamicRCVars", "ttt2_ulx_dynamic_mirrorfate_convars", function(tbl)
	tbl[ROLE_MIRRORFATE] = tbl[ROLE_MIRRORFATE] or {}

	table.insert(tbl[ROLE_MIRRORFATE], {
		cvar = "ttt2_mirrorfate_player_damage",
		checkbox = true,
		desc = "Can the Mirror Fate damage players? (Def. 1)"
	})

	table.insert(tbl[ROLE_MIRRORFATE], {
		cvar = "ttt2_mirrorfate_entity_damage",
		checkbox = true,
		desc = "Can the Mirror Fate damage entities? (Def. 1)"
	})

	table.insert(tbl[ROLE_MIRRORFATE], {
		cvar = "ttt2_mirrorfate_environmental_damage",
		checkbox = true,
		desc = "Can explode, burn, crush, fall, drown? (Def. 1)"
	})

	table.insert(tbl[ROLE_MIRRORFATE], {
		cvar = "ttt2_mirrorfate_show_trigger_effect",
		checkbox = true,
		desc = "Shows the Jester effect if somebody tries to kille the Mirror Fate (Def. 1)"
	})

	table.insert(tbl[ROLE_MIRRORFATE], {
		cvar = "ttt2_mirrorfate_respawn_health",
		slider = true,
		min = 0,
		max = 100,
		decimal = 0,
		desc = "Health Mirror Fate resurrects into role with (Def. 100)"
	})

	table.insert(tbl[ROLE_MIRRORFATE], {
		cvar = "ttt2_mirrorfate_respawn_delay",
		slider = true,
		min = 0,
		max = 60,
		decimal = 0,
		desc = "The respawn delay in seconds (Def. 0)"
	})
end)
