#include <YSI\y_hooks>

hook OnPlayerConnect(playerid)
{
	timeDoiDung[playerid] = 0;

	TD_Hunger[playerid][0] = CreatePlayerTextDraw(playerid, 621.000000, 109.000000, "HUD:radar_burgershot");
	PlayerTextDrawFont(playerid, TD_Hunger[playerid][0], 4);
	PlayerTextDrawLetterSize(playerid, TD_Hunger[playerid][0], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, TD_Hunger[playerid][0], 17.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, TD_Hunger[playerid][0], 1);
	PlayerTextDrawSetShadow(playerid, TD_Hunger[playerid][0], 0);
	PlayerTextDrawAlignment(playerid, TD_Hunger[playerid][0], 1);
	PlayerTextDrawColor(playerid, TD_Hunger[playerid][0], -1);
	PlayerTextDrawBackgroundColor(playerid, TD_Hunger[playerid][0], 255);
	PlayerTextDrawBoxColor(playerid, TD_Hunger[playerid][0], 50);
	PlayerTextDrawUseBox(playerid, TD_Hunger[playerid][0], 1);
	PlayerTextDrawSetProportional(playerid, TD_Hunger[playerid][0], 1);
	PlayerTextDrawSetSelectable(playerid, TD_Hunger[playerid][0], 0);

	TD_Hunger[playerid][1] = CreatePlayerTextDraw(playerid, 622.000000, 129.000000, "HUD:radar_datedrink");
	PlayerTextDrawFont(playerid, TD_Hunger[playerid][1], 4);
	PlayerTextDrawLetterSize(playerid, TD_Hunger[playerid][1], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, TD_Hunger[playerid][1], 17.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, TD_Hunger[playerid][1], 1);
	PlayerTextDrawSetShadow(playerid, TD_Hunger[playerid][1], 0);
	PlayerTextDrawAlignment(playerid, TD_Hunger[playerid][1], 1);
	PlayerTextDrawColor(playerid, TD_Hunger[playerid][1], -1);
	PlayerTextDrawBackgroundColor(playerid, TD_Hunger[playerid][1], 255);
	PlayerTextDrawBoxColor(playerid, TD_Hunger[playerid][1], 50);
	PlayerTextDrawUseBox(playerid, TD_Hunger[playerid][1], 1);
	PlayerTextDrawSetProportional(playerid, TD_Hunger[playerid][1], 1);
	PlayerTextDrawSetSelectable(playerid, TD_Hunger[playerid][1], 0);

	TD_Hunger[playerid][2] = CreatePlayerTextDraw(playerid, 621.000000, 147.000000, "HUD:radar_zero");
	PlayerTextDrawFont(playerid, TD_Hunger[playerid][2], 4);
	PlayerTextDrawLetterSize(playerid, TD_Hunger[playerid][2], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, TD_Hunger[playerid][2], 17.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, TD_Hunger[playerid][2], 1);
	PlayerTextDrawSetShadow(playerid, TD_Hunger[playerid][2], 0);
	PlayerTextDrawAlignment(playerid, TD_Hunger[playerid][2], 1);
	PlayerTextDrawColor(playerid, TD_Hunger[playerid][2], -1);
	PlayerTextDrawBackgroundColor(playerid, TD_Hunger[playerid][2], 255);
	PlayerTextDrawBoxColor(playerid, TD_Hunger[playerid][2], 50);
	PlayerTextDrawUseBox(playerid, TD_Hunger[playerid][2], 1);
	PlayerTextDrawSetProportional(playerid, TD_Hunger[playerid][2], 1);
	PlayerTextDrawSetSelectable(playerid, TD_Hunger[playerid][2], 0);

	PB_Hunger[playerid][0] = CreatePlayerProgressBar(playerid, 562.000000, 116.000000, 62.500000, 4.000000, -2686721, 100.000000);
	SetPlayerProgressBarValue(playerid, PB_Hunger[playerid][0], 50.000000);

	PB_Hunger[playerid][1] = CreatePlayerProgressBar(playerid, 562.000000, 134.000000, 62.000000, 4.000000, 9145343, 100.000000);
	SetPlayerProgressBarValue(playerid, PB_Hunger[playerid][1], 50.000000);

	PB_Hunger[playerid][2] = CreatePlayerProgressBar(playerid, 562.000000, 153.000000, 62.000000, 4.000000, -1962934017, 100.000000);
	SetPlayerProgressBarValue(playerid, PB_Hunger[playerid][2], 50.000000);
	return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys) {
	if(PRESSED(KEY_YES)) {
		for(new food; food < MAX_FOOD; food++) {
			if(IsPlayerInRangeOfPoint(playerid, 3, FoodInfo[food][food_posX], FoodInfo[food][food_posY], FoodInfo[food][food_posZ])) {
				showListFoodEdit(playerid);
				return 1;
			}
		}
	}
	if(PRESSED(KEY_YES)) {
		if(ActorPos(playerid, ActorJob[36])) return showListFoodEdit(playerid);
	}
	return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[]) {
	if(dialogid == FASTFOOD_EDIT_THUCAN && response == 1) {
		for(new i = 0; i < sizeof(ThucAnInfo); i++) {
			if(listitem == i) {
				buyFastFood(playerid, i);
				return 1;
			}
		}
	}
	return 1;
}