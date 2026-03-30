#include <YSI\y_hooks>

	//-------------------------------------------------------------------
	//					Project create by #nDP 						   //
	//					Fb.com/nguyenduyphuong.com  			       //
	//					Copyright by nDP" 							   //
	//-------------------------------------------------------------------

//____________________________________________________________________________//

#define    				MAX_TRASH				500

enum E_TRASH 
{
	trash_soluong, // SỐ LƯỢNG RÁC HIỆN CÓ

	Float: trash_posX,
	Float: trash_posY,
	Float: trash_posZ,

	trashObject,
	Text3D:trashLabel,
};
new TrashInfo[MAX_TRASH][E_TRASH];

stock saveTrash()
{
	new
		szFileStr[1024],
		File: fHandle = fopen("myTrash.cfg", io_write);

	for(new iIndex; iIndex < MAX_TRASH; iIndex++)
	{
		format(szFileStr, sizeof(szFileStr), "%d|%f|%f|%f\r\n",
		TrashInfo[iIndex][trash_soluong],
		TrashInfo[iIndex][trash_posX],
		TrashInfo[iIndex][trash_posY],
		TrashInfo[iIndex][trash_posZ]);
		fwrite(fHandle, szFileStr);
	}
 	return fclose(fHandle);
}


hook OnGameModeInit() {
	loadTrash();
	loadJobTrash();
	return 1;
}
stock loadTrash()
{
    if(!fexist("myTrash.cfg")) return 1;

	new string[128],
		szFileStr[128],
  		File: iFileHandle = fopen("myTrash.cfg", io_read),
  		iIndex;

	while(iIndex < MAX_TRASH && fread(iFileHandle, szFileStr))
	{
		sscanf(szFileStr, "p<|>dfff",
		TrashInfo[iIndex][trash_soluong],
		TrashInfo[iIndex][trash_posX],
		TrashInfo[iIndex][trash_posY],
		TrashInfo[iIndex][trash_posZ]);

  		format(string, sizeof(string), "{99d6ff}Thung rac (%d){FFFFFF}\nSo rac hien co : {ff0000}%s rac{FFFFFF}\nSu dung {ffff66}(/layrac - /duarac){FFFFFF} de lay rac.", iIndex, number_format(TrashInfo[iIndex][trash_soluong]));

        if(TrashInfo[iIndex][trash_posX] != 0.0)
  		{
   			TrashInfo[iIndex][trashObject] = CreateDynamicPickup(1339, 23, TrashInfo[iIndex][trash_posX], TrashInfo[iIndex][trash_posY], TrashInfo[iIndex][trash_posZ] - 0.35);
   			TrashInfo[iIndex][trashLabel] = CreateDynamic3DTextLabel(string, -1, TrashInfo[iIndex][trash_posX], TrashInfo[iIndex][trash_posY], TrashInfo[iIndex][trash_posZ], 30.0);
  		}
  		++iIndex;
	}
 	return fclose(iFileHandle);
}

// functions 
stock IsAPointTrash(playerid) {
	new slot = -1;
	for(new i = 0; i < MAX_TRASH; i++) {
		if(TrashInfo[i][trash_posX] != 0.0) {
			if(IsPlayerInRangeOfPoint(playerid, 3.0, TrashInfo[i][trash_posX], TrashInfo[i][trash_posY], TrashInfo[i][trash_posZ])) {
				slot = i;
				break;
			}
		}
	}
	return slot;
}

stock updateLabelTrash() {
	new string[1280];
	for(new i = 0; i < MAX_TRASH; i++) {
		if(TrashInfo[i][trash_posX] != 0.0) {
			format(string, sizeof(string), "{99d6ff}Thung rac (%d){FFFFFF}\nSo rac hien co : {ff0000}%s rac{FFFFFF}\nSu dung {ffff66}(Y){FFFFFF} de lay rac.", i, number_format(TrashInfo[i][trash_soluong]));
			UpdateDynamic3DTextLabelText(TrashInfo[i][trashLabel], -1, string);
		}
	}
	return 1;
}

stock updateLabelTrashID(i) {
	new string[1280];
	format(string, sizeof(string), "{99d6ff}Thung rac (%d){FFFFFF}\nSo rac hien co : {ff0000}%s rac{FFFFFF}\nSu dung {ffff66}(/layrac - /duarac){FFFFFF} de lay rac.", i, number_format(TrashInfo[i][trash_soluong]));
	UpdateDynamic3DTextLabelText(TrashInfo[i][trashLabel], -1, string);
	return 1;
}

stock loadJobTrash() {
	CreateDynamic3DTextLabel("{99d6ff}Khu vuc xu ly rac thai{FFFFFF}\nSu dung {ffff66}(Y){FFFFFF} de bat dau xu ly rac tren xe.", -1, -44.3488,-1149.5458,1.0781, 50.0);
	
	CreateDynamic3DTextLabel("{2ECC71}{LAY PHUONG TIEN CONG VIEC}{FFFFFF}\nSu dung {ffff66}(Y){FFFFFF} de thue phuong tien cong viec.", -1, -62.8632,-1122.0789,1.2217 + 0.5, 50.0);
	CreateDynamicPickup(1081, 23, -62.8632,-1122.0789,1.2217);

	for(new i = 0; i < MAX_TRASH; i++) {
		if(TrashInfo[i][trash_posX] != 0.0) {
			TrashInfo[i][trash_soluong] = random(10);
			updateLabelTrashID(i);
		}
	}
	return 1;
}

CMD:rstrash(playerid) {
	if(PlayerInfo[playerid][pAdmin] < 2) return 1;

	for(new i = 0; i < MAX_TRASH; i++) {
		TrashInfo[i][trash_soluong] = random(10);
	}

	updateLabelTrash();
	saveTrash();
	return 1;
}

CMD:rsxerac(playerid, params[])
{
	if (PlayerInfo[playerid][pAdmin] >= 2)
	{
		for(new i = 0; i < sizeof(TrashVehicles); i++)
		{
			if(!IsVehicleOccupied(TrashVehicles[i]))
			{
				SetVehicleVirtualWorld(TrashVehicles[i], 3);
				SetVehicleToRespawn(TrashVehicles[i]);
			}
		}
		SendClientMessageEx(playerid, COLOR_GREY, "You have respawned all unoccupied Trucker Vehicles.");
	}
	return 1;
}

stock RsXeTrash() {
	for(new i = 0; i < sizeof(TrashVehicles); i++)
	{
		SetVehicleVirtualWorld(TrashVehicles[i], 3);
		SetVehicleToRespawn(TrashVehicles[i]);
	}
	return 1;
}

CMD:edittrash(playerid, params[]) {
	if(PlayerInfo[playerid][pAdmin] < 1338) return 1;

	new string[1280], choice[32], id;
	if(sscanf(params, "s[32]d", choice, id))
	{
		SendClientMessage(playerid, -1, "USAGE: /edittrash [tao/xoa/xoaall] [id trash]");
		SendClientMessage(playerid, -1, "USAGE: /dstrash de kiem tra cac thung rac hien co trong may chu.");
		return 1;
	}

	if(strcmp(choice, "tao", true) == 0) {
		if(TrashInfo[id][trash_posX] != 0.0) {
	        SendClientMessage( playerid, -1, "{ff0000}[!]{FFFFFF} #ID nay da ton tai truoc do roi.");
			return 1;
		}

		new Float:Pos[3];
		GetPlayerPos(playerid, Pos[0], Pos[1], Pos[2]);

		new soluong = random(10);
		TrashInfo[id][trash_soluong] = soluong;

		TrashInfo[id][trash_posX] = Pos[0];
		TrashInfo[id][trash_posY] = Pos[1];
		TrashInfo[id][trash_posZ] = Pos[2];

		TrashInfo[id][trashObject] = CreateDynamicPickup(1339, 23, TrashInfo[id][trash_posX], TrashInfo[id][trash_posY], TrashInfo[id][trash_posZ] - 0.35);
		
		format(string, sizeof(string), "{99d6ff}Thung rac (%d){FFFFFF}\nSo rac hien co : {ff0000}%s rac{FFFFFF}\nSu dung {ffff66}(/layrac - /duarac){FFFFFF} de lay rac.", id, number_format(TrashInfo[id][trash_soluong]));
		TrashInfo[id][trashLabel] = CreateDynamic3DTextLabel(string, -1, TrashInfo[id][trash_posX], TrashInfo[id][trash_posY], TrashInfo[id][trash_posZ], 30.0);
		SendClientMessage(playerid, -1, "Ban da tao ra mot thung rac thanh cong.");
		
		saveTrash();
		return 1;
	}
	else if(strcmp(choice, "xoa", true) == 0) {
		if(TrashInfo[id][trash_posX] == 0.0) {
	        SendClientMessage( playerid, -1, "{ff0000}[!]{FFFFFF} #ID cay go nay hien tai chua duoc tao ra trong may chu.");
			return 1;
		}

		DestroyDynamicObject(TrashInfo[id][trashObject]);
		DestroyDynamic3DTextLabel(TrashInfo[id][trashLabel]);

		TrashInfo[id][trash_soluong] = 0;

		TrashInfo[id][trash_posX] = 0;
		TrashInfo[id][trash_posY] = 0;
		TrashInfo[id][trash_posZ] = 0;

		SendClientMessage(playerid, -1, "Ban da xoa thanh cong 1 thung rac.");
		saveTrash();
		return 1;
	}
	else if(strcmp(choice, "xoaall", true) == 0) {
		for(new i = 0; i < MAX_TRASH; i++) {
			DestroyDynamicObject(TrashInfo[id][trashObject]);
			DestroyDynamic3DTextLabel(TrashInfo[id][trashLabel]);

			TrashInfo[i][trash_posX] = 0;
			TrashInfo[i][trash_posY] = 0;
			TrashInfo[i][trash_posZ] = 0;

			TrashInfo[i][trash_soluong] = 0;
		}

		SendClientMessage(playerid, -1, "Ban da xoa toan bo thung rac thanh cong.");
		saveTrash();
		return 1;
	}

	return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys) {
  if(PRESSED(KEY_YES))
    {
      if(IsPlayerInRangeOfPoint(playerid, 2.0, -71.08, -1140.36, 1.07)) return congviec_donrac(playerid);
    }
    return 1;
}

stock congviec_donrac(playerid) {
	ShowPlayerDialog(playerid, DIALOG_MAIN_TRASH, DIALOG_STYLE_LIST, "Tro giup cong viec", "> Nghi viec(bao tri hay /nghiviec)\n> {ff0000}Xin viec{FFFFFF}", "Dong y", "Huy bo");
	return 1;
}
hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
	if(dialogid == DIALOG_MAIN_TRASH && response == 1) {
		if(listitem == 0)  {

		}
		if(listitem == 1) {
			if(PlayerInfo[playerid][pDonateRank] == 0) {
				if(PlayerInfo[playerid][pJob] == 0) {
					PlayerInfo[playerid][pJob] = 23;
					SetPlayerSkin(playerid, 260);
					PlayerInfo[playerid][pModel] = 260;
					new name[1280];
    				format(name, sizeof(name), "[{ff0000}!{ffffff}} Ban da nhan cong viec {99cc00}%s{ffffff} thanh cong", GetJobName(PlayerInfo[playerid][pJob]));
    				SendClientMessage(playerid, COLOR_WHITE, name);
    				return 1;
				}else {
					new name[1280];
    				format(name, sizeof(name), "Ban hien dang lam cong viec {99cc00}%s{AFAFAF} nen khong the xin them cong viec nay duoc ((/nghiviec))", GetJobName(PlayerInfo[playerid][pJob]));
    				SendClientMessage(playerid, COLOR_GREY, name);
    				return 1;
				}
			}else {
				if(PlayerInfo[playerid][pJob] == 0) {
					PlayerInfo[playerid][pJob] = 23;
					SetPlayerSkin(playerid, 260);
					PlayerInfo[playerid][pModel] = 260;
					new name[1280];
    				format(name, sizeof(name), "[{ff0000}!{ffffff}] Ban da nhan cong viec {99cc00}%s (2){ffffff} thanh cong", GetJobName(PlayerInfo[playerid][pJob]));
    				SendClientMessage(playerid, COLOR_WHITE, name);
    				return 1;
				}else if(PlayerInfo[playerid][pJob2] == 0){
					PlayerInfo[playerid][pJob2] = 23;
					SetPlayerSkin(playerid, 260);
					PlayerInfo[playerid][pModel] = 260;
					new name[1280];
    				format(name, sizeof(name), "[{ff0000}!{ffffff}] Ban da nhan cong viec {99cc00}%s (2){ffffff} thanh cong", GetJobName(PlayerInfo[playerid][pJob2]));
    				SendClientMessage(playerid, COLOR_WHITE, name);
    				return 1;
				}else {
					SendClientMessage(playerid, COLOR_GREY, "Ban da nhan cong viec truoc do roi - Ban khong the nhan viec them nua");
					return 1;
				}
			}
		}
		if(listitem == 2) {
			ShowNghiViec(playerid);
		}
	}
	return 1;
}

task updateTrash[300000]() {
	for(new i = 0; i < MAX_TRASH; i++) {
		if(TrashInfo[i][trash_soluong] < 11) {
			TrashInfo[i][trash_soluong] += 1;
			updateLabelTrashID(i);
		}
	}
}
