#include <a_samp>
#include <YSI\y_hooks>

new PlayerBar:HungerEx[MAX_PLAYERS];
new PlayerBar:HungerEx2[MAX_PLAYERS];
new Text:TDE_Hunger[2];

task UpdateHungerEx[10000]()
{
	foreach(new i: Player)
	{
	    UpdatePlayerProgressBar(i,HungerEx[i]);
	    UpdatePlayerProgressBar(i,HungerEx2[i]);
	}
	return 1;
}

hook OnPlayerConnect(playerid)
{
    HungerEx[playerid] = CreatePlayerProgressBar(playerid, 480.00, 435.00, 55.5, 3.2, 0xDE781FFF,108);
    HungerEx2[playerid] = CreatePlayerProgressBar(playerid, 575.00, 435.00, 55.5, 3.2, 0x62b0f4FF,108);
    ShowPlayerProgressBar(playerid, HungerEx[playerid]);
    ShowPlayerProgressBar(playerid, HungerEx2[playerid]);
    
    TDE_Hunger[0] = TextDrawCreate(564.3, 429, "hud:radar_centre");
	TextDrawTextSize(TDE_Hunger[0], 8.000000, 12.000000);
	TextDrawAlignment(TDE_Hunger[0], 1);
	TextDrawColor(TDE_Hunger[0], -1);
	TextDrawSetShadow(TDE_Hunger[0], 0);
	TextDrawBackgroundColor(TDE_Hunger[0], 255);
	TextDrawFont(TDE_Hunger[0], 4);
	TextDrawSetProportional(TDE_Hunger[0], 0);

	TDE_Hunger[1] = TextDrawCreate(469, 429, "hud:radar_diner");
	TextDrawTextSize(TDE_Hunger[1], 8.000000, 12.000000);
	TextDrawAlignment(TDE_Hunger[1], 1);
	TextDrawColor(TDE_Hunger[1], -1);
	TextDrawSetShadow(TDE_Hunger[1], 0);
	TextDrawBackgroundColor(TDE_Hunger[1], 255);
	TextDrawFont(TDE_Hunger[1], 4);
	TextDrawSetProportional(TDE_Hunger[1], 0);
    
    TextDrawShowForPlayer(playerid,TDE_Hunger[0]);
	TextDrawShowForPlayer(playerid,TDE_Hunger[1]);
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    DestroyPlayerProgressBar(playerid, HungerEx[playerid]);
    DestroyPlayerProgressBar(playerid, HungerEx2[playerid]);
    return 1;
}
