#include <a_samp>
#include <YSI\y_hooks>

new PlayerText:NamePlayer[MAX_PLAYERS][2];

hook OnPlayerSpawn(playerid) {
    PlayerTextDrawShow(playerid, NamePlayer[playerid][0]);
	PlayerTextDrawShow(playerid, NamePlayer[playerid][1]);

	new playernametext[1280];
	format(playernametext, sizeof(playernametext), "%s", GetPlayerNameEx(playerid));
	PlayerTextDrawSetString(playerid, NamePlayer[playerid][1], playernametext);
	PlayerTextDrawShow(playerid, NamePlayer[playerid][1]);
	return 1;
}

hook OnPlayerConnect(playerid)
{
	NamePlayer[playerid][0] = CreatePlayerTextDraw(playerid, 40.000000, 418.000000, "_");
	PlayerTextDrawFont(playerid, NamePlayer[playerid][0], 1);
	PlayerTextDrawLetterSize(playerid, NamePlayer[playerid][0], 0.100000, 3.000000);
	PlayerTextDrawTextSize(playerid, NamePlayer[playerid][0], 298.500000, 75.000000);
	PlayerTextDrawSetOutline(playerid, NamePlayer[playerid][0], 1);
	PlayerTextDrawSetShadow(playerid, NamePlayer[playerid][0], 0);
	PlayerTextDrawAlignment(playerid, NamePlayer[playerid][0], 2);
	PlayerTextDrawColor(playerid, NamePlayer[playerid][0], -1);
	PlayerTextDrawBackgroundColor(playerid, NamePlayer[playerid][0], 255);
	PlayerTextDrawBoxColor(playerid, NamePlayer[playerid][0], 135);
	PlayerTextDrawSetProportional(playerid, NamePlayer[playerid][0], 1);
	PlayerTextDrawSetSelectable(playerid, NamePlayer[playerid][0], 0);

	NamePlayer[playerid][1] = CreatePlayerTextDraw(playerid, 10.000000, 420.000000, "Phi Hung");
	PlayerTextDrawFont(playerid, NamePlayer[playerid][1], 2);
	PlayerTextDrawLetterSize(playerid, NamePlayer[playerid][1], 0.200000, 2.000000);
	PlayerTextDrawTextSize(playerid, NamePlayer[playerid][1], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, NamePlayer[playerid][1], 1);
	PlayerTextDrawSetShadow(playerid, NamePlayer[playerid][1], 0);
	PlayerTextDrawAlignment(playerid, NamePlayer[playerid][1], 1);
	PlayerTextDrawColor(playerid, NamePlayer[playerid][1], -1);
	PlayerTextDrawBackgroundColor(playerid, NamePlayer[playerid][1], 255);
	PlayerTextDrawBoxColor(playerid, NamePlayer[playerid][1], 50);
	PlayerTextDrawSetProportional(playerid, NamePlayer[playerid][1], 1);
	PlayerTextDrawSetSelectable(playerid, NamePlayer[playerid][1], 0);

	return 1;
}
