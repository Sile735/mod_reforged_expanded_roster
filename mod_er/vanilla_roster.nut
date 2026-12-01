// "Vanilla Roster" mod option: back to the base game's limits, 20 men with at most 9 in reserve.
// Both reserve rows stay usable, so the 9 reserves can sit anywhere in the 18 reserve slots.
// Origins that set their own roster limit (Lone Wolf 12, Manhunters 25, ...) keep it either way.
//
// The option can only be turned on while the company already fits these limits: the settings screen locks
// (grays out) the checkbox otherwise, and loading a save that breaks them turns the option off for that save.

::ER.VanillaRoster <- {
	SettingID = "VanillaRoster",
	RosterMax = 20,		// vanilla roster limit
	ReserveMax = 9		// vanilla reserve slots
};

local setting = ::ER.Mod.ModSettings.addPage("General").addBooleanSetting(::ER.VanillaRoster.SettingID, false, "Vanilla Roster");
setting.setDescription("Limits your company to " + ::ER.VanillaRoster.RosterMax + " men, with no more than " + ::ER.VanillaRoster.ReserveMax + " of them in reserve, as in the base game. Origins with their own limit keep it. Both reserve rows stay open for sorting.\n\nCan only be turned on while your company fits these limits.");

::ER.VanillaRoster.getSetting <- function()
{
	return ::ER.Mod.ModSettings.getSetting(this.SettingID);
}

::ER.VanillaRoster.isActive <- function()
{
	return this.getSetting().getValue() == true;
}

// The roster limit the company would have with the option on: the vanilla 20 replaces this mod's 30,
// a limit set by the origin stays as it is
::ER.VanillaRoster.getRosterMax <- function()
{
	local max = ::World.Assets.m.BrothersMax;
	return max == ::ER.RosterMax ? this.RosterMax : max;
}

// Most brothers allowed in reserve right now
::ER.VanillaRoster.getReserveMax <- function()
{
	return this.isActive() ? this.ReserveMax : ::ER.FormationSlots - ::ER.FirstReserveSlot;
}

::ER.VanillaRoster.countReserves <- function()
{
	local ret = 0;
	foreach (bro in ::World.getPlayerRoster().getAll())
	{
		local slot = bro.getPlaceInFormation();
		if (slot >= ::ER.FirstReserveSlot && slot != 255)	// 255 = not in formation
			ret++;
	}
	return ret;
}

// Why the current company breaks the vanilla limits, or null if it fits them
::ER.VanillaRoster.getProblem <- function()
{
	local lines = [];

	local men = ::World.getPlayerRoster().getSize();
	local rosterMax = this.getRosterMax();
	if (men > rosterMax)
		lines.push("Your company has " + men + " men, the limit is " + rosterMax + ".");

	local reserves = this.countReserves();
	if (reserves > this.ReserveMax)
		lines.push("You have " + reserves + " men in reserve, the limit is " + this.ReserveMax + ".");

	if (lines.len() == 0)
		return null;

	local ret = lines[0];
	for (local i = 1; i < lines.len(); i++)
		ret += "\n" + lines[i];
	return ret;
}

// Called right before the settings screen opens. On the world map the checkbox is locked while it is off
// and the company breaks the limits; turning it off is always allowed. Without a campaign there is nothing to check.
::ER.VanillaRoster.updateLock <- function( _inCampaign )
{
	local setting = this.getSetting();
	setting.unlock();
	if (!_inCampaign || setting.getValue())
		return;

	local problem = this.getProblem();
	if (problem != null)
		setting.lock(problem);
}

// Called after a save is loaded: a company that breaks the limits turns the option off for this save
::ER.VanillaRoster.checkLoadedSave <- function()
{
	local setting = this.getSetting();
	setting.unlock();
	if (!setting.getValue())
		return;

	local problem = this.getProblem();
	if (problem == null)
		return;

	setting.set(false, true, false);	// this save only, the global default stays as it is
	::logWarning("Expanded Roster: turned off Vanilla Roster for this save. " + problem);
}
