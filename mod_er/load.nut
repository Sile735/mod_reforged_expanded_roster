// Vanilla Roster mod option (needs ::ER.Mod, so it is set up before the hooks that use it)
::include("mod_er/vanilla_roster.nut");

// Squirrel hooks
::include("mod_er/hooks/asset_manager.nut");
::include("mod_er/hooks/settings_screen.nut");

// UI: the character screen gets 36 formation slots (two rows of reserves) and a matching background
local function registerJS( _file )
{
	::Hooks.registerJS("ui/mods/er/" + _file);
}

local function registerCSS( _file )
{
	::Hooks.registerCSS("ui/mods/er/css/" + _file);
}

registerJS("character_screen_brothers_list_module.js");
registerCSS("character_screen.css");
registerCSS("character_screen_brothers_list_module.css");
registerCSS("character_screen_stats_module.css");
registerCSS("character_screen_skills_module.css");
