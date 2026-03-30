#include <YSI\y_hooks>

CMD:taofood(playerid, params[]) {
	if(PlayerInfo[playerid][pAdmin] < 1338) return 1;
	if(getFoodID() == -1) {
		SendClientMessage(playerid, COLOR_GREY, "So luong quay ban thuc an cua Server da dat toi da - Hay thu lai sau");	
		return 1;
	}
	new Float:Pos[4];
	GetPlayerPos(playerid, Pos[0], Pos[1], Pos[2]);
	GetPlayerFacingAngle(playerid, Pos[3]);

	new slot = getFoodID();

	FoodInfo[slot][food_posX] = Pos[0];
	FoodInfo[slot][food_posY] = Pos[1];
	FoodInfo[slot][food_posZ] = Pos[2];
	FoodInfo[slot][food_rotZ] = Pos[3];

	FoodInfo[slot][foodObject] = CreateDynamicObject(1340, FoodInfo[slot][food_posX], FoodInfo[slot][food_posY], FoodInfo[slot][food_posZ], 0.0, 0.0, FoodInfo[slot][food_rotZ], .worldid = 0, .streamdistance = 120.0);
	
	new string[1280];
	format(string, sizeof(string), "- FAST FOOD (%d) -\nSu dung {ffd11a}Y{FFFFFF} de xem.", slot);
	FoodInfo[slot][foodLabel] = CreateDynamic3DTextLabel(string, -1, FoodInfo[slot][food_posX], FoodInfo[slot][food_posY], FoodInfo[slot][food_posZ] + 0.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, 0, 0, -1, 30.0);
	
	SendClientMessage(playerid, -1, "Tao cua hang FAST FOOD thanh cong.");
	saveFood();
	return 1;
}

CMD:editfood(playerid, params[]) {
	if(PlayerInfo[playerid][pAdmin] < 1338) return 1;

	new foodID, Float:rz;
	if(sscanf(params, "df", foodID, rz)) return SendClientMessageEx(playerid, COLOR_GREY, "SU DUNG: /editfood [ID] [RotZ]");

	if(FoodInfo[foodID][food_posX] == 0) {
		SendClientMessage(playerid, COLOR_GREY, "ID quay ban thuc an khong hop le");	
		return 1;
	}

	if(foodID > MAX_FOOD) {
		SendClientMessage(playerid, COLOR_GREY, "ID quay ban thuc an khong hop le");	
		return 1;
	}

	DestroyDynamicObject(FoodInfo[foodID][foodObject]);
	DestroyDynamic3DTextLabel(FoodInfo[foodID][foodLabel]);

	FoodInfo[foodID][food_rotZ] = rz;

	FoodInfo[foodID][foodObject] = CreateDynamicObject(1340, FoodInfo[foodID][food_posX], FoodInfo[foodID][food_posY], FoodInfo[foodID][food_posZ], 0.0, 0.0, FoodInfo[foodID][food_rotZ], .worldid = 0, .streamdistance = 120.0);
	
	new string[1280];
	format(string, sizeof(string), "{ffffff}QUAY BAN THUC AN (%d)\nNhan {ffff00}Y{FFFFFF} de mua thuc an", foodID);
	FoodInfo[foodID][foodLabel] = CreateDynamic3DTextLabel(string, -1, FoodInfo[foodID][food_posX], FoodInfo[foodID][food_posY], FoodInfo[foodID][food_posZ] + 0.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, 0, 0, -1, 30.0);
	
	SendClientMessage(playerid, COLOR_GREY, "[{ff0000}!{ffffff}] Ban da chinh sua quay ban thuc an thanh cong");
	saveFood();
	return 1;
}

CMD:namngu(playerid, params[]) {
	return cmd_dingu(playerid, params);
}
CMD:dingu(playerid, params[]) {
	for(new i = 0; i <  sizeof(HouseInfo); i++) {
        if (IsPlayerInRangeOfPoint(playerid, 200.0, HouseInfo[i][hInteriorX], HouseInfo[i][hInteriorY], HouseInfo[i][hInteriorZ]) && PlayerInfo[playerid][pVW] == HouseInfo[i][hIntVW]) {
            if(PlayerInfo[playerid][pDoiBung] < 100) {
				SetPVarInt(playerid, "mySleepTime", 100);
				SetTimerEx("mySleep", 1000, 0, "d", playerid);
				SendClientMessage(playerid, COLOR_LIGHTBLUE, "* Ban dang di ngu (( Su dung /ngungngu neu muon ngung ngu ))");
            	return 1;
            }
            SendClientMessage(playerid, COLOR_GREY, "Ban khong buon ngu nen khong the di ngu");
            return 1;
        }
    }

    SendClientMessage(playerid, COLOR_GREY, "Ban can phai o trong nha moi co the ngu");
	return 1;
}

CMD:ngungngu(playerid, params[]) {
    DeletePVar(playerid, "mySleepTime");
    DeletePVar(playerid, "mySleep");
    
    RemovePlayerAttachedObject(playerid, 0);
    TogglePlayerControllable(playerid, 1);
	ClearAnimations(playerid);

	SendClientMessage(playerid, COLOR_YELLOW2, "Ban da ngung di ngu va thuc day");
	return 1;
}

forward mySleep(playerid);
public mySleep(playerid)
{
    SetPVarInt(playerid, "mySleepTime", GetPVarInt(playerid, "mySleepTime")-1);

    new string[1280];
    format(string, sizeof(string), "~n~~n~~n~~n~~n~~n~~n~~n~~n~~g~SLEEPING", GetPVarInt(playerid, "mySleepTime"));
    GameTextForPlayer(playerid, string, 1100, 3);
    ApplyAnimation(playerid, "CRACK", "crckdeth2", 3.0,1,1,0,0,0);

    PlayerInfo[playerid][pBuonNgu] += 1;

    SetPlayerProgressBarColor(playerid, PB_Hunger[playerid][2], COLOR_RED);
	SetPlayerProgressBarValue(playerid, PB_Hunger[playerid][2], PlayerInfo[playerid][pBuonNgu]);
	ShowPlayerProgressBar(playerid, PB_Hunger[playerid][2]);

    if(GetPVarInt(playerid, "mySleepTime") > 0) SetTimerEx("mySleep", 1000, 0, "d", playerid);

    if(PlayerInfo[playerid][pBuonNgu] == 100) {
    	DeletePVar(playerid, "mySleepTime");
        DeletePVar(playerid, "mySleep");
        
        RemovePlayerAttachedObject(playerid, 0);
        TogglePlayerControllable(playerid, 1);
    	ClearAnimations(playerid);

    	SendClientMessage(playerid, COLOR_YELLOW2, "Ban da thuc day sau mot giac ngu va co the ban cam thay that sang khoai");
    	return 1;
    }

    if(GetPVarInt(playerid, "mySleepTime") <= 0)
    {
        DeletePVar(playerid, "mySleepTime");
        DeletePVar(playerid, "mySleep");
        
        RemovePlayerAttachedObject(playerid, 0);
        TogglePlayerControllable(playerid, 1);
    	ClearAnimations(playerid);

    	SendClientMessage(playerid, COLOR_YELLOW2, "Ban da thuc day sau mot giac ngu va co the ban cam thay that sang khoai");
    	return 1;
	}
	return 1;
}