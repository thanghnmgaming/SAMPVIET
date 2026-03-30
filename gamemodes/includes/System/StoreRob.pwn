#include <YSI\y_hooks>

new robMarketLock = 0;
new robMarket_Status = 0;
new robMarket_Player = INVALID_PLAYER_ID;
new robMarket_Money = 0;

new myRobMarket[MAX_PLAYERS] = INVALID_PLAYER_ID;
new myRobTimer[MAX_PLAYERS];
new myRobCash[MAX_PLAYERS] = 0;

CMD:resetcuopcuahang(playerid) {
	if(PlayerInfo[playerid][pAdmin] < 99999) return 1;

	resetRobMarket(playerid);
	SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban Reset cuop cua hang thanh cong");
	return 1;
}

CMD:lockcuopcuahang(playerid, params[]) {
	if(PlayerInfo[playerid][pAdmin] < 99999) return 1;
	
	if(robMarketLock == 0) {
        robMarketLock = 1;
        new string[1280];
        format(string, sizeof(string), "Admin %s da khoa chuc nang cuop cua hang", GetPlayerNameEx(playerid));
        SendClientMessageToAll(COLOR_LIGHTRED, string);
	}else {

		robMarketLock = 0;

		new string[1280];
        format(string, sizeof(string), "Admin %s da mo chuc nang cuop cua hang", GetPlayerNameEx(playerid));
        SendClientMessageToAll(COLOR_LIGHTRED, string);
	}
	return 1;
	
}

forward resetRobMarket(playerid);
public resetRobMarket(playerid)
{
	robMarket_Status = 0;
	robMarket_Player = INVALID_PLAYER_ID;
	robMarket_Money = 0;

	foreach(new i : Player) {
		if(myRobMarket[i] != INVALID_PLAYER_ID) {
			myRobMarket[i] = INVALID_PLAYER_ID;
			myRobCash[i] = 0;
		}
	}
	return 1;
}

CMD:cuopcuahang(playerid, params[]) {

	if(robMarketLock == 1) {
		SendClientMessage(playerid, COLOR_GREY, "Hien tai chuc nang nay dang bi khoa - Hay thu lai sau");
		return 1;
	}

	if(!IsPlayerInRangeOfPoint(playerid, 1.0, 1920.4928,-1767.5066,13.5828)) {
		SendClientMessage(playerid, COLOR_GREY, "Ban khong o gan ket sat cua cua hang de co the cuop");
		return 1;
	}

	if(GetPlayerVirtualWorld(playerid) != 0) {
		SendClientMessage(playerid, COLOR_GREY, "Ban khong the cuop cua hang khi dang o trong the gioi ao");
		return 1;
	}

	if(PlayerInfo[playerid][pKhoaBeKetSat] == 0) {
		SendClientMessage(playerid, COLOR_GREY, "Ban khong co khoa be ket sat de co the be ket sat va cuop");
		return 1;
	}

	if(IsACop(playerid) || IsAMedic(playerid)) {
		SendClientMessage(playerid, COLOR_GREY, "Ban hien dang la nhan vien chinh phu nen khong the cuop cua hang");
		return 1;
	}

	if(robMarket_Status != 0) {
		SendClientMessage(playerid, COLOR_GREY, "Cua hang nay da bi cuop truoc do roi - Hay thu lai sau");
		return 1;
	}

	if(robMarket_Player == playerid && myRobMarket[playerid] != INVALID_PLAYER_ID) {
		SendClientMessage(playerid, COLOR_GREY, "Ban hien da la nguoi lanh dao vu cuop cua hang - Ban khong the cuop tiep tuc");
		return 1;
	}

	if(robMarket_Player != INVALID_PLAYER_ID) {
		SendClientMessage(playerid, COLOR_GREY, "Ket sat nay dang co nguoi be khoa roi");
		return 1;
	}
	
	new weap2 = GetPlayerWeapon(playerid);
	if(weap2 >= 24 && weap2 != 36) {
		robMarket_Player = playerid;
		myRobMarket[playerid] = playerid;

		PlayerInfo[playerid][pKhoaBeKetSat] -= 1;

		new stringcc[1280];
		format(stringcc, sizeof(stringcc), "[CAMERA AN NINH] Ket sat cua hang tien loi tai Idlewood dang bi cac doi tuong la mat dot nhap");
		SendGroupMessage(1, DEPTRADIO, stringcc);

		TogglePlayerControllable(playerid, 0);
		ApplyAnimation(playerid,"BD_FIRE", "wash_up", 4.0, 1,0,0,0,0,1);
		SetPlayerArmedWeapon(playerid, 0);
		LoaderStarting(playerid, LOADING_TIMER_ROBMARKET, "BE KHOA KET SAT", 0.5, random(6));
		return 1;
	}
	SendClientMessage(playerid, COLOR_GREY, "Ban can phai co vu khi moi co the cuop cua hang");
	return 1;
}

CMD:giaotien(playerid, params[]) {
	if(!IsPlayerInRangeOfPoint(playerid, 3.0, 321.0232,-45.1880,1.5701)) {
		SendClientMessage(playerid, COLOR_GREY, "Ban khong o vi tri giao tien de co the giao tien");
		return 1;
	}

	if(robMarket_Player == INVALID_PLAYER_ID && myRobMarket[playerid] == INVALID_PLAYER_ID) {
		SendClientMessage(playerid, COLOR_GREY, "Ban khong phai la nguoi thuc hien vu cuop nen khong the giao tien");
		return 1;
	}

	new string[1280];
	cmd_me(playerid, "da lay trong tay ra mo so tien va giao.");

	PlayerInfo[playerid][pCash] += myRobCash[playerid];

	PlayerInfo[playerid][pWantedLevel] = 3;
	SetPlayerWantedLevel(playerid, 3);

	format(string, sizeof(string), "{33ccff}* Ban da cuop cua hang thanh cong va nhan duoc {00ff00}%s$ tien{33ccff} ban tu vu cuop", number_format(myRobCash[playerid]));
	SendClientMessage(playerid, COLOR_LIGHTBLUE, string);

	SendClientMessageToAll(COLOR_GREEN, "[CITY NEWS] Mot vu cuop cua hang da thanh cong va cua hang da mat di mot so tien kha lon");

	robMarket_Status = 1;
	SetTimer("resetRobMarket", 7200000, 0);
	robMarketDelete(playerid);
	return 1;
}

CMD:gomtien(playerid, params[]) {

	if(!IsPlayerInRangeOfPoint(playerid, 3.0, 1920.4928,-1767.5066,13.5828)) {
		SendClientMessage(playerid, COLOR_GREY, "Ban khong o trong ket sat cua hang de co the gom tien");
		return 1;
	}

	if(robMarket_Player == INVALID_PLAYER_ID && myRobMarket[playerid] == INVALID_PLAYER_ID) {
		SendClientMessage(playerid, COLOR_GREY, "Ban khong phai la nguoi thuc hien vu cuop de co the cuop tien");
		return 1;
	}

	if(myRobTimer[playerid] > gettime()) {
		SendClientMessage(playerid, COLOR_LIGHTBLUE, "* Ban hien dang gom tien tu trong ket sat vui long cho truoc khi gom tien tiep tuc");
		return 1;
	}

	if(robMarket_Money > 5) {
		myRobTimer[playerid] = gettime() + 3;

		new string[1280];
		cmd_me(playerid, "tho tay vao ket sat va lay di mot so tien");

		new money = random(robMarket_Money);
		robMarket_Money -= money;
		myRobCash[playerid] += money;

		ApplyAnimation(playerid, "COP_AMBIENT", "Copbrowse_loop" , 4.0,0,0,0,0,0,1);

		format(string, sizeof(string), "[{ff0000}!{ffffff}] Ban da lay duoc $%s tu ket sat cua hang so tien trong ket sat hien con lai la $%s", number_format(money), number_format(robMarket_Money));
		SendClientMessage(playerid, COLOR_WHITE, string);
		return 1;
	}
	SendClientMessage(playerid, COLOR_GREY, "Ket sat cua cua hang nay da het tien");
	return 1;
}

stock robMarketID(playerid) {
	if(myRobMarket[playerid] != INVALID_PLAYER_ID) return 1;
	return 0;
}


hook OnPlayerDeath(playerid, killerid, reason) {
	if(myRobMarket[playerid] != INVALID_PLAYER_ID) {
		SendClientMessage(playerid, COLOR_LIGHTRED, "Ban da cuop cua hang that bai vi ban da chet trong khi dang cuop cua hang");
		robMarket_Player = INVALID_PLAYER_ID;
		robMarket_Money = 0;
		
		myRobMarket[playerid] = INVALID_PLAYER_ID;
		myRobCash[playerid] = 0;
		return 1;
	}
	return 1;
}

/*hook OnPlayerDisconnect(playerid, reason) {
	if(myRobMarket[playerid] != INVALID_PLAYER_ID) {
		robMarket_Player = INVALID_PLAYER_ID;
		robMarket_Money = 0;
		return 1;
	}
	return 1;
}*/

hook OnPlayerConnect(playerid) {
	myRobMarket[playerid] = INVALID_PLAYER_ID;
	myRobCash[playerid] = 0;
	return 1;
}

stock robMarket_Start(playerid) {
	RemovePlayerAttachedObject(playerid, 0);
	SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

	TogglePlayerControllable(playerid, 1);
    ClearAnimations(playerid);

    robMarket_Money = 40000 + random(20000);
    SendClientMessage(playerid, COLOR_LIGHTBLUE, "* Ban da pha khoa ket sat cua hang thanh cong hay /gomtien de lay tien va bo chay that nhanh truoc khi canh sat den");
	
	SetPlayerCheckpoint(playerid, 321.0232,-45.1880,1.5701, 3.0);

	new string[1280];
	format(string, sizeof(string), "[{ff0000}!{ffffff}] Vi tri giao tien da duoc hien thi tren ban do hay den do va giao tien ( Cham do tren Radar )");
	SendClientMessageEx(playerid, COLOR_WHITE, string);

	PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
    CP[playerid] = 252000;
	return 1;
}

stock robMarketDelete(playerid) {
	RemovePlayerAttachedObject(playerid, 0);
	SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

	robMarket_Player = INVALID_PLAYER_ID;
	robMarket_Money = 0;

	myRobMarket[playerid] = INVALID_PLAYER_ID;
	myRobCash[playerid] = 0;

	TogglePlayerControllable(playerid, 1);
    ClearAnimations(playerid);
	return 1;
}
