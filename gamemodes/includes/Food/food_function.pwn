#include <YSI\y_hooks>

stock showHunger(playerid) {
	PlayerTextDrawShow(playerid, TD_Hunger[playerid][0]);
	PlayerTextDrawShow(playerid, TD_Hunger[playerid][1]);
	PlayerTextDrawShow(playerid, TD_Hunger[playerid][2]);

	ShowPlayerProgressBar(playerid, PB_Hunger[playerid][0]);
	ShowPlayerProgressBar(playerid, PB_Hunger[playerid][1]);
	ShowPlayerProgressBar(playerid, PB_Hunger[playerid][2]);

	timeUpdateHunger[playerid] = SetTimerEx("updateHunger", 1000, 1, "d", playerid);
	return 1;
}

CMD:foodtest(playerid, params[])
{
	if(PlayerInfo[playerid][pAdmin] >= 4)
	{
		for(new i = 0; i < 60; i++) {
			updateHunger(playerid);
		}
	} else SendClientMessageEx(playerid, COLOR_GREY, "Ban khong duoc phep su dung lenh nay");
	return 1;
}

forward updateHunger(playerid);
public updateHunger(playerid) 
{
	if(GetPVarInt(playerid, "IsInArena") == -1 && GetPVarInt( playerid, "EventToken" ) == 0 && PlayerInfo[playerid][pJailTime] == 0) {
		timeDoiDung[playerid] += 1;
		if(timeDoiDung[playerid] >= 60) {
			timeDoiDung[playerid] = 0;
			new rand = random(100);
			if(rand >= 0 && rand <= 50) {
				if(PlayerInfo[playerid][pDoiBung] > 0) {
					new randFood = 2 + random(3);
					PlayerInfo[playerid][pDoiBung] -= randFood;
				}
				else {
					new Float:health;
					GetPlayerHealth(playerid, health);
					SetPlayerHealth(playerid, health - 5.0);
					SendClientMessage(playerid, COLOR_LIGHTRED, "* Ban da mat mot it mau do qua doi bung");
				}
			}
			else if(rand >= 51 && rand <= 80) {
				if(PlayerInfo[playerid][pKhatNuoc] > 0)  {
					new randWater = 2 + random(3);
					PlayerInfo[playerid][pKhatNuoc] -= randWater;
					SendClientMessageEx(playerid, COLOR_LIGHTRED, "Ban da mat mot it nuoc do khat nuoc");
				}
				else {
					new Float:health;
					GetPlayerHealth(playerid, health);
					SetPlayerHealth(playerid, health - 5.0);
					SendClientMessage(playerid, COLOR_LIGHTRED, "* Ban da bi mat mot it mau do qua khat nuoc");
				}
			}
			else {
				if(PlayerInfo[playerid][pBuonNgu] > 0) {
					new randSleep = 2 + random(3);
					PlayerInfo[playerid][pBuonNgu] -= randSleep;
				}
				else {
					new Float:health;
					GetPlayerHealth(playerid, health);
					SetPlayerHealth(playerid, health - 10.0);
					SendClientMessage(playerid, COLOR_LIGHTRED, "* Ban hien dang khong tinh tao va bi mat mot it mau do buon ngu");
				}
			}
		}

		SetPlayerProgressBarColor(playerid, PB_Hunger[playerid][0], COLOR_YELLOW);
		SetPlayerProgressBarValue(playerid, PB_Hunger[playerid][0], PlayerInfo[playerid][pDoiBung]);
		ShowPlayerProgressBar(playerid, PB_Hunger[playerid][0]);

		SetPlayerProgressBarColor(playerid, PB_Hunger[playerid][1], COLOR_GREEN);
		SetPlayerProgressBarValue(playerid, PB_Hunger[playerid][1], PlayerInfo[playerid][pKhatNuoc]);
		ShowPlayerProgressBar(playerid, PB_Hunger[playerid][1]);

		SetPlayerProgressBarColor(playerid, PB_Hunger[playerid][2], COLOR_RED);
		SetPlayerProgressBarValue(playerid, PB_Hunger[playerid][2], PlayerInfo[playerid][pBuonNgu]);
		ShowPlayerProgressBar(playerid, PB_Hunger[playerid][2]);
	}
	return 1;
}

stock getFoodID() {
	new slot = -1;
	for(new i = 0; i < MAX_FOOD; i++) {
		if(FoodInfo[i][food_posX] == 0) {
			slot = i;
			break;
		}
	}
	return slot;
}

stock showListFoodEdit(playerid) 
{
	new string[25000];
	for(new i = 0; i < sizeof(ThucAnInfo); i++) 
	{
		format(string, sizeof(string), "%s%d\t%s\t$%s\t{ff0000}+%d%%\n", string, i+1, ThucAnInfo[i][food_tenthucan], number_format(ThucAnInfo[i][food_giatien]), ThucAnInfo[i][food_hoiphuc]);
	}

	if(isnull(string)) {
		SendClientMessage(playerid, COLOR_GREY, "Hien tai chua co do an nao duoc ban o day - Hay quay lai sau");
		return 1;
	}

	new str_main[25000];
	format(str_main, sizeof(str_main), "STT\tThuc An\tGia Tien\tHoi Phuc\n%s", string);
	ShowPlayerDialog(playerid, FASTFOOD_EDIT_THUCAN, DIALOG_STYLE_TABLIST_HEADERS, "MUA THUC AN", str_main, "Mua", "Huy Bo");
	return 1;
}

stock buyFastFood(playerid, i) {
	if(PlayerInfo[playerid][pCash] < ThucAnInfo[i][food_giatien]) {
		SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de mua thuc pham hoac do uong nay");
		return 1;
	}

	if(PlayerInfo[playerid][pDoiBung] > 100) {
		SendClientMessage(playerid, COLOR_GREY, "Ban khong doi bung de co the mua thuc an");
		return 1;
	}

	PlayerInfo[playerid][pCash] -= ThucAnInfo[i][food_giatien];

	if(ThucAnInfo[i][food_loai] == 1) {
		PlayerInfo[playerid][pDoiBung] += ThucAnInfo[i][food_hoiphuc];
		ApplyAnimation(playerid, "FOOD", "EAT_Burger", 4.1, 1, 1, 1, 1, 1, 1);
	}else {
		PlayerInfo[playerid][pKhatNuoc] += ThucAnInfo[i][food_hoiphuc];
		ApplyAnimation(playerid, "PED", "dnk_stndF_loop", 4.0, 1, 1, 1, 1, 1, 1);
	}

	if(PlayerInfo[playerid][pDoiBung] > 100) PlayerInfo[playerid][pDoiBung] = 100;

	SetPlayerProgressBarColor(playerid, PB_Hunger[playerid][0], COLOR_YELLOW);
	SetPlayerProgressBarValue(playerid, PB_Hunger[playerid][0], PlayerInfo[playerid][pDoiBung]);
	ShowPlayerProgressBar(playerid, PB_Hunger[playerid][0]);

	SetPlayerProgressBarColor(playerid, PB_Hunger[playerid][1], COLOR_GREEN);
	SetPlayerProgressBarValue(playerid, PB_Hunger[playerid][1], PlayerInfo[playerid][pKhatNuoc]);
	ShowPlayerProgressBar(playerid, PB_Hunger[playerid][1]);

	new string[1280];
	format(string, sizeof(string), "[{ff0000}!{ffffff}] Ban da mua %s voi gia $%s thanh cong", ThucAnInfo[i][food_tenthucan], number_format(ThucAnInfo[i][food_giatien]));
	SendClientMessage(playerid, COLOR_WHITE, string);
	return 1;
}