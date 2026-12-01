// Refresh the Vanilla Roster lock every time the mod options open (the functions are added by MSU).
// The lock state is also stored in saves, so the main menu clears it again.
::ER.HookMod.hook("scripts/states/world_state", function(q) {
	q.main_menu_module_onModOptionsPressed = @(__original) { function main_menu_module_onModOptionsPressed()
	{
		::ER.VanillaRoster.updateLock(true);
		__original();
	}}.main_menu_module_onModOptionsPressed;

	// After MSU has read the settings stored in the save
	q.onDeserialize = @(__original) { function onDeserialize( _in )
	{
		__original(_in);
		::ER.VanillaRoster.checkLoadedSave();
	}}.onDeserialize;
});

::ER.HookMod.hook("scripts/states/main_menu_state", function(q) {
	q.main_menu_module_onModOptionsPressed = @(__original) { function main_menu_module_onModOptionsPressed()
	{
		::ER.VanillaRoster.updateLock(false);
		__original();
	}}.main_menu_module_onModOptionsPressed;

	// Starting a new campaign shows the mod options first
	q.campaign_menu_module_onStartPressed = @(__original) { function campaign_menu_module_onStartPressed( _settings )
	{
		::ER.VanillaRoster.updateLock(false);
		__original(_settings);
	}}.campaign_menu_module_onStartPressed;
});
