#include <YSI\y_hooks>

	//-------------------------------------------------------------------
	//					Project create by #nDP 						   //
	//					Fb.com/nguyenduyphuong.com  			       //
	//					Copyright by nDP" 							   //
	//-------------------------------------------------------------------

//____________________________________________________________________________//

//#define 				SOLUONGRAC				10

/*
enum E_TRASH_PLAYER {
	trashPlayer_Amount,
	trashPlayer_Status,

	trashPlayer_Item[SOLUONGRAC],
	trashPlayer_ItemAmount[SOLUONGRAC],
};
new pTrashInfo[MAX_PLAYERS][E_TRASH_PLAYER];

//new Text3D:txtCarTrash[MAX_PLAYERS];
new myCarTrash[MAX_PLAYERS];
new timeLayRac[MAX_PLAYERS];
*/

hook OnPlayerConnect(playerid) {
	deleteTrash(playerid);
	return 1;
}

hook OnPlayerDisconnect(playerid, reason) {
	if(PlayerInfo[playerid][pJob] == 23 || PlayerInfo[playerid][pJob2] == 23) deleteTrash(playerid);
	return 1;
}

CMD:layrac(playerid, params[])
{
	if(PlayerInfo[playerid][pJob] == 23 || PlayerInfo[playerid][pJob2] == 23)
	{
		if(IsAPointTrash(playerid) != -1 && pTrashInfo[playerid][trashPlayer_Status] == INVALID_PLAYER_ID)
		{
			layracne(playerid);
			return 1;
		}
		else SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} Ban khong dung o noi lay rac!");
	}
	else SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} Ban chua nhan cong viec nay!");
	return 1;
}


CMD:duarac(playerid, params[]) {
	if(PlayerInfo[playerid][pJob] == 23 || PlayerInfo[playerid][pJob2] == 23) {
		if(pTrashInfo[playerid][trashPlayer_Status] == 1) {
		
			duaraclenxe(playerid);
			return 1;
		}else SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} Ban hien tai chua lay mot bich rac nao tren tay het!");
	}
	else SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} Ban chua nhan cong viec nay!");
	return 1;
}

// --------------------------------------------------------------

stock layracne(playerid)
{
	if(timeLayRac[playerid] > gettime())
	{
	    if(timeLayRac[playerid] > gettime() + 7) {
            timeLayRac[playerid] = 0;
		}
		
		new string[1280];
		format(string, sizeof(string), "{ff0000}[!]{FFFFFF} Ban vui long doi sau {ff0000}%d giay{FFFFFF} de tiep tuc lay rac.", (timeLayRac[playerid] - gettime()));
		SendClientMessageEx(playerid, -1, string);
		return 1;
	}

	if(PlayerInfo[playerid][pJob] != 23 && PlayerInfo[playerid][pJob2] != 23) {
		SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} Ban chua nhan cong viec nay.");
		return 1;
	}

	if(IsAPointTrash(playerid) == -1) {
		SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} Ban khong o gan mot thung rac nao de lay rac het.");
		return 1;
	}

	if(GetPlayerVirtualWorld(playerid) != 0 || GetPlayerInterior(playerid) != 0) {
		SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} Ban hien tai dang o the gioi ao, khong the thuc hien cong viec.");
		return 1;
	}

	if(IsPlayerInAnyVehicle(playerid) == 1)
	{
        SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} Ban can phai xuong xe de lay rac.");
        return 1;
    }

    if(myCarTrash[playerid] == INVALID_VEHICLE_ID) {
		SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} Ban can phai thue mot phuong tien cong viec, truoc khi thuc hien nhiem vu cua ban.");
		return 1;
	}

    if(pTrashInfo[playerid][trashPlayer_Status] != INVALID_PLAYER_ID) {
    	SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} Ban dang cam mot bich rac tren tay roi, vui long bo no len phuong tien cua ban truoc khi tiep tuc.");
    	return 1;
    }

    new i = IsAPointTrash(playerid);
	if(TrashInfo[i][trash_soluong] == 0) {
		SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} Hien tai thung rac nay khong co rac gi de lay het.");
		return 1;
	}

	TrashInfo[i][trash_soluong] -= 1;
	pTrashInfo[playerid][trashPlayer_Status] = 1;

	ApplyAnimation(playerid, "CARRY", "liftup105", 4.1, 0, 0, 0, 0, 0);
	SetPlayerAttachedObject(playerid, 4, 1264, 6, 0.222, 0.024, 0.128, 1.90, -90.0, 0.0, 0.5,0.5, 0.5);

	timeLayRac[playerid] = gettime() + 5;

	new string[1280];
	format(string, sizeof(string), "Ban da lay mot bich rac tu thung rac #%d thanh cong, hay dua no len phuong tien cua ban.", i);
	SendClientMessage(playerid, COLOR_LIGHTGREEN, string);

	updateLabelTrash();
	return 1;
}


stock duaraclenxe(playerid) {
	if(PlayerInfo[playerid][pJob] != 23 && PlayerInfo[playerid][pJob2] != 23) {
		SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} Ban chua nhan cong viec nay.");
		return 1;
	}

	if(GetPlayerVirtualWorld(playerid) != 0 || GetPlayerInterior(playerid) != 0) {
		SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} Ban hien tai dang o the gioi ao, khong the thuc hien cong viec.");
		return 1;
	}

	if(IsPlayerInAnyVehicle(playerid) == 1)
	{
        SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} Ban can phai xuong xe de dua rac len phuong tien.");
        return 1;
    }

    if(pTrashInfo[playerid][trashPlayer_Status] != 1) {
    	SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} Ban chua lay mot bich rac nao het.");
    	return 1;
    }

    if(myCarTrash[playerid] == INVALID_VEHICLE_ID) {
		SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} Ban can phai thue mot phuong tien cong viec, truoc khi thuc hien nhiem vu cua ban.");
		return 1;
	}

  	if(IsPlayerInRangeOfVehicle(playerid, myCarTrash[playerid], 5.0)) 
  	{
  		ApplyAnimation(playerid, "GRENADE", "WEAPON_throwu", 4.1, 0, 0, 0, 0, 0);
  		if(IsPlayerAttachedObjectSlotUsed(playerid, 4)) RemovePlayerAttachedObject(playerid, 4);

  		pTrashInfo[playerid][trashPlayer_Amount] += 1;
  		pTrashInfo[playerid][trashPlayer_Status] = INVALID_PLAYER_ID;


  		new string[1280];
		format(string, sizeof(string), "Ban da thanh cong chat mot bich rac len phuong tien thanh cong so luong hien tai %d / %d.", pTrashInfo[playerid][trashPlayer_Amount], SOLUONGRAC);
		SendClientMessage(playerid, COLOR_YELLOW2, string);
  		return 1;
  	}
  	else {
  		SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} Ban khong o gan phuong tien xe rac cua ban.");
  	}
	return 1;
}
// --------------------------------------------------------------

// callbacks

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys) {
	if(PRESSED(KEY_YES)) 
	{
		if(PlayerInfo[playerid][pJob] == 23 || PlayerInfo[playerid][pJob2] == 23)
		{
			if(IsPlayerInRangeOfPoint(playerid, 5.0, -62.8632,-1122.0789,1.2217)) {
			
			layxerac(playerid);
				return 1;
			}
		}

		if(PlayerInfo[playerid][pJob] == 23 || PlayerInfo[playerid][pJob2] == 23) {
			if(IsAPointTrash(playerid) != -1 && pTrashInfo[playerid][trashPlayer_Status] == INVALID_PLAYER_ID) {
				
				layracne(playerid);
				return 1;
			}
		}

		if(PlayerInfo[playerid][pJob] == 23 || PlayerInfo[playerid][pJob2] == 23) {
			if(pTrashInfo[playerid][trashPlayer_Status] == 1) {
				
				duaraclenxe(playerid);
				return 1;
			}
		}

		if(PlayerInfo[playerid][pJob] == 23 || PlayerInfo[playerid][pJob2] == 23) {
			if(IsPlayerInRangeOfPoint(playerid, 5.0, -44.3488,-1149.5458,1.0781)) {

				new vehicleid = GetPlayerVehicleID(playerid);
				if(myCarTrash[playerid] != vehicleid) {
					SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} Ban can phai o tren phuong tien xe cho rac cua ban de tien hanh xu ly rac.");
					return 1;
				}

				if(GetPlayerVirtualWorld(playerid) != 0 || GetPlayerInterior(playerid) != 0) {
					SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} Ban hien tai dang o the gioi ao, khong the thuc hien cong viec.");
					return 1;
				}

				if(IsPlayerInAnyVehicle(playerid) == 0)
				{
			        SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} Ban can phai o tren xe de rac, de tien hanh xu ly rac.");
			        return 1;
			    }

			    if(pTrashInfo[playerid][trashPlayer_Amount] == 0) {
			    	SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} So luong rac tren xe cua ban hien tai khong co de xu ly.");
			    	return 1;
			    }

			    if(GetPVarInt(playerid, "DangXuLyRac") == 1) {
			    	SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} Ban hien dang trong qua trinh xu ly rac roi, vui long doi het thoi gian xu ly.");
			    	return 1;
			    }
			    SetPVarInt(playerid, "DangXuLyRac", 1);

			    SetVehicleEngine(vehicleid, playerid);
			    SendClientMessage(playerid, COLOR_GREEN, "Ban da xu ly rac thanh cong.");
			    PlayerInfo[playerid][pCash] += 1000;
			    PlayerInfo[playerid][pBac] += 1;
			    PlayerInfo[playerid][pSat] += 2;
				LoaderStarting(playerid, LOADING_TIMER_TRASH, "doi het thoi gian hay di chuyen", 0.5, random(6));
	        	SendClientMessage(playerid, COLOR_GREEN, "Ban da duoc 1k sad 1 Bac 2 Sat Buff Job X2.");
		        return 1;
		       }
             }
		   }
		return 1;
}
stock deleteTrash(playerid) {
	pTrashInfo[playerid][trashPlayer_Amount] = 0;
	pTrashInfo[playerid][trashPlayer_Status] = INVALID_PLAYER_ID;

	DeletePVar(playerid, "DangXuLyRac");

	for(new i = 0; i < SOLUONGRAC; i++) {
		pTrashInfo[playerid][trashPlayer_Item][i] = 0;
		pTrashInfo[playerid][trashPlayer_ItemAmount][i] = 0;
	}
	return 1;
}

stock xulyTrash(playerid) {

	SetVehicleEngine(GetPlayerVehicleID(playerid), playerid);
	TogglePlayerControllable(playerid, 1);

	cmd_me(playerid, "vua xu ly thanh cong mot xe rac.");

	new messaaa[1280];
	format(messaaa, sizeof(messaaa), "{2ECC71}[>]{ffffff} Ban vua thanh cong xu ly duoc %d rac tren phuong tien thanh cong.", pTrashInfo[playerid][trashPlayer_Amount]);
	SendClientMessage(playerid, -1, messaaa);

	new soluong = pTrashInfo[playerid][trashPlayer_Amount];

	new money = 0;
	new sat = 0;
	new bac = 0;
	new vatlieu = 0;
	new vang = 0;

	// RANDOM PHẦN THƯỞNG TỪNG BỊCH RÁC
	for(new i = 0; i < soluong; i++) randomTrash(playerid, i);

	new string[5000];
	for(new j = 0; j < soluong; j++) {
		if(pTrashInfo[playerid][trashPlayer_Item][j] == 1) money += pTrashInfo[playerid][trashPlayer_ItemAmount][j];
		else if(pTrashInfo[playerid][trashPlayer_Item][j] == 2) sat += pTrashInfo[playerid][trashPlayer_ItemAmount][j];
		else if(pTrashInfo[playerid][trashPlayer_Item][j] == 3) bac += pTrashInfo[playerid][trashPlayer_ItemAmount][j];
		else if(pTrashInfo[playerid][trashPlayer_Item][j] == 4) vatlieu += pTrashInfo[playerid][trashPlayer_ItemAmount][j];
		else if(pTrashInfo[playerid][trashPlayer_Item][j] == 5) vang += pTrashInfo[playerid][trashPlayer_ItemAmount][j];

		format(string, sizeof(string), "{ffffff}%s> Ban vua nhan duoc %s (%s) tu bich rac #%d\n------------------------------------------\n", string, number_format(pTrashInfo[playerid][trashPlayer_ItemAmount][j]), nameTrashItem(pTrashInfo[playerid][trashPlayer_Item][j]), j+1);
	}

	new string_hello[5000];
	format(string_hello, sizeof(string_hello), "%s\n\nTong ket ban nhan duoc la : %s$ , %d sat, %d bac, %s vat lieu, %d vang", string, number_format(money), sat, bac, number_format(vatlieu), vang);
	ShowPlayerDialog(playerid, DIALOG_XULY_RAC, DIALOG_STYLE_MSGBOX, "Danh sach xu ly rac thai", string_hello, "Dong y", "Huy bo");
 	
	new string_log[5000];
	format(string_log, sizeof(string_log), "%s - Tong ket ban nhan duoc la : %s$ , %d sat, %d bac, %s vat lieu, %d vang", GetPlayerNameEx(playerid), number_format(money), sat, bac, number_format(vatlieu), vang);
 	Log("logs/MyTrash.log", string_log);
 	return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[]) {
	if(dialogid == DIALOG_XULY_RAC) {
		if(response == 1) {
			new soluong = pTrashInfo[playerid][trashPlayer_Amount];
			for(new i = 0; i < soluong; i++) {
				if(pTrashInfo[playerid][trashPlayer_Item][i] == 1) {

						PlayerInfo[playerid][pCash] += pTrashInfo[playerid][trashPlayer_ItemAmount][i] * 2;
						PlayerInfo[playerid][pCash] += pTrashInfo[playerid][trashPlayer_ItemAmount][i];
				}
				if(pTrashInfo[playerid][trashPlayer_Item][i] == 2) PlayerInfo[playerid][pSat] += pTrashInfo[playerid][trashPlayer_ItemAmount][i];
				if(pTrashInfo[playerid][trashPlayer_Item][i] == 3) PlayerInfo[playerid][pBac] += pTrashInfo[playerid][trashPlayer_ItemAmount][i];
				if(pTrashInfo[playerid][trashPlayer_Item][i] == 4) PlayerInfo[playerid][pMats] += pTrashInfo[playerid][trashPlayer_ItemAmount][i];
				if(pTrashInfo[playerid][trashPlayer_Item][i] == 5) PlayerInfo[playerid][pVang] += pTrashInfo[playerid][trashPlayer_ItemAmount][i];
			}
			SendClientMessage(playerid, COLOR_YELLOW2, "Ban da hoan thanh viec xu ly rac, bay gio ban co the tiep tuc cong viec.");
			deleteTrash(playerid);
			return 1;
		}
		else {
			deleteTrash(playerid);
			return 1;
		}
	}
	return 1;
}

stock nameTrashItem(id) {
	new name[128];
	if(id == 1) name = "Tien";
	if(id == 2) name = "Sat";
	if(id == 3) name = "Bac";
	if(id == 4) name = "Vat lieu";
	if(id == 5) name = "Vang";
	return name;
}

stock randomTrash(playerid, i) {
	new rand = random(100);
	if(rand >= 0 && rand <= 70) { // Tiền
		new money = 1500 + random(3000);
		pTrashInfo[playerid][trashPlayer_Item][i] = 1;
		pTrashInfo[playerid][trashPlayer_ItemAmount][i] = money;
	}
	else if(rand >= 71 && rand <= 87) { // Sắt
		pTrashInfo[playerid][trashPlayer_Item][i] = 2;
		pTrashInfo[playerid][trashPlayer_ItemAmount][i] = 1;
	}
	else if(rand >= 88 && rand <= 94) { // Bạc
		pTrashInfo[playerid][trashPlayer_Item][i] = 3;
		pTrashInfo[playerid][trashPlayer_ItemAmount][i] = 1;
	}
	else if(rand >= 95 && rand <= 98) { // Vật liệu
		new vatlieu = 200 + random(100);
		pTrashInfo[playerid][trashPlayer_Item][i] = 4;
		pTrashInfo[playerid][trashPlayer_ItemAmount][i] = vatlieu;
	}
	else if(rand >= 99 && rand <= 100) { // Vàng
		if(playerNewbie(playerid) == 1) {
			pTrashInfo[playerid][trashPlayer_Item][i] = 5;
			pTrashInfo[playerid][trashPlayer_ItemAmount][i] = 1;
		}
		else {
			new randcc = random(100);
			if(randcc >= 0 && randcc <= 70) {
				new money = 1500 + random(3000);
				pTrashInfo[playerid][trashPlayer_Item][i] = 1;
				pTrashInfo[playerid][trashPlayer_ItemAmount][i] = money;
			}
			else if(randcc >= 71 && randcc <= 100) {
				pTrashInfo[playerid][trashPlayer_Item][i] = 5;
				pTrashInfo[playerid][trashPlayer_ItemAmount][i] = 1;
			}
		}
	}
	return 1;
}
