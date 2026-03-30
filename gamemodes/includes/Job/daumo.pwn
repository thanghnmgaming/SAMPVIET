
#include <ysi\y_hooks>

#define SZ: sizeof 
#define FRtime:!%1(%2) forward %1(%2); public %1(%2)
enum oil_info {
	o_health,
	o_respawn, 
	Text3D:o_name,
	// 
	o_occupyid, // Nguoi chiem
}

new const Float: Pst_Oil[][] = {
{1948.8038,-225.5847,-0.6074,350.2309}, // khaithac
{1981.8104,-199.2857,-0.5515,164.9448}, // khaithac
{1963.5189,-181.0633,-0.5992,191.8072}, // khaithac
{1937.2681,-202.9441,-0.5371,250.5268}, // khaithac
{1928.9890,-227.3005,-0.5033,354.9718}, // khaithac
{1959.6964,-204.2411,-0.6047,175.0760}, // khaithac
{1972.9435,-229.2396,-0.5415,78.6723} // khaithac
};

/*new const Float: Pst_Oil[][] = {
{-473.6861,908.3481,-0.5819,162.6815}, // khaithac
{-475.0937,894.7534,-0.3128,176.0504}, // khaithac
{-476.1559,879.3674,-0.3463,176.0504}, // khaithac
{-477.4353,860.8344,-0.2739,176.0504}, // khaithac
{-499.6327,857.5405,-0.1764,89.9874}, // khaithac
{-500.6198,869.1844,-0.2409,354.9421}, // khaithac
{-499.1261,886.0612,-0.2029,354.9421} // khaithac
};*/

new OilInfo[SZ: Pst_Oil][oil_info];

hook OnGameModeInit() { 
	//printf("Te: %d", SZ(Pst_Oil));
	for(new i = 0 ; i < SZ: Pst_Oil; i ++) {
		// Create
		OilInfo[i][o_name] = CreateDynamic3DTextLabel("...", -1, Pst_Oil[i][0],Pst_Oil[i][1],Pst_Oil[i][2]+2, 12);
		CreateDynamicObject(3474, Pst_Oil[i][0],Pst_Oil[i][1],Pst_Oil[i][2]-3.5,0,0,0);
		//
		OilInfo[i][o_health] = 100;
		OilInfo[i][o_occupyid] = INVALID_PLAYER_ID;
		UpdateOilInfo(i);
	}
	CreateActor(16, 2021.2793,-275.0968,6.4933,34.4694); 
	CreateDynamic3DTextLabel("[SAMPVIET]\n{FFFFFF}Nguoi thu mua dau tho\n Y De Ban", -1, 2021.2793,-275.0968,6.4933+0.5, 8);//muadau
	CreateActor(2, 1144.1027,-1521.1631,15.7969,30.4056); 
	CreateDynamic3DTextLabel("[Tayler'S]\n{FFFFFF}Ban phai co mot chiec xe dap co the giao bao\n /laybao De giao nhe", -1, 1144.1027,-1521.1631,15.7969+0.5, 8);//giao bao
	CreateActor(260, -71.2005,-1140.8527,1.0781,346.7548); 
	CreateDynamic3DTextLabel("[Nhan Vien Moi Truong]\n{FFFFFF}Hay nhan\n Y De xin viec nhe", -1, -71.2005,-1140.8527,1.0781+0.5, 8); //don rac
	CreateActor(72, 317.0228,-656.3838,6.7173,349.2216);
	CreateDynamic3DTextLabel("[Tho Moc]\n{FFFFFF}Hay den\n /thuexego De thue xe lam viec nhe", -1, 317.0228,-656.3838,6.7173+0.5, 8);//thomoc
	CreateActor(29, 2101.3486,-1923.2161,13.5469,277.3711);
	CreateDynamic3DTextLabel("[Delwyn'N]\n{FFFFFF}Hay can than COPS\n /layvl De giao vat lieu", -1,  2101.3486,-1923.2161,13.5469+0.5, 8); //giaovl
	CreateActor(18, 2941.0403,-2051.7153,3.5480,88.5491);
	CreateDynamic3DTextLabel("[Danh Ca]\n{FFFFFF}Hay nhan\n Y De xin viec nhe", -1,  2941.0403,-2051.7153,3.5480+0.5, 8); //danh ca
	//CreateDynamic3DTextLabel("[SAMPVIET]\n{FFFFFF}Nguoi thu mua dau tho\n Y De Ban", -1, -23.2168,-57.3346,1003.5469+0.5, 8);//muadau
	return 1;
}

hook OnPlayerConnect(playerid) {
	SetPVarInt(playerid, "OccupyID", -1);
	return 1;
}

hook OnPlayerDisconnect(playerid, reason) {
	if(GetPVarInt(playerid, "OccupyID") != -1) {
		new i = GetPVarInt(playerid, "OccupyID");
		KillTimer(GetPVarInt(playerid, "PlayerOccupy"));
		SetPVarInt(playerid, "OccupyID", -1);
		OilInfo[i][o_respawn] = gettime() + 10;
		OilInfo[i][o_occupyid] = INVALID_PLAYER_ID;		
		UpdateOilInfo(i);
	}
	return 1;
}

hook OnPlayerDeath(playerid) {
	if(GetPVarInt(playerid, "OccupyID") != -1) {
		new i = GetPVarInt(playerid, "OccupyID");
		OilInfo[i][o_respawn] = gettime() + 10;
		OilInfo[i][o_occupyid] = INVALID_PLAYER_ID;		
		KillTimer(GetPVarInt(playerid, "PlayerOccupy"));
		SetPVarInt(playerid, "OccupyID", -1);
		UpdateOilInfo(i);
	}	
	return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys) {
	if(newkeys == KEY_YES) {
		if(IsPlayerInRangeOfPoint(playerid, 2,2021.2793,-275.0968,6.4933)) {
			ShowPlayerDialog(playerid, 1114, DIALOG_STYLE_INPUT, "Sell", "Gia 1 lit dau hien tai la 5.500VND\nNhap so luong ban muon ban.", "Ban", "Huy");
		}
	}
	return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[]) {
	if(dialogid == 1114) {
		if(response) {
			if(strval(inputtext)) {
				listitem = GetPVarInt(playerid, "Listitem_");
				new amount = strval(inputtext);
				if(amount > 0 && PlayerInfo[playerid][pDau] >= amount) {
					new string[128];
					PlayerInfo[playerid][pCash]+= amount*5500;
					GiveDau(playerid, -amount);

					format(string, 128, "Ban da ban %d 1 lit dau voi gia %dVND",amount , amount*5500); // 7k5 1 lit dầu
					SendClientMessage(playerid, -1, string);
				}
				else SendClientMessage(playerid, -1, "So luong khong hop le..");
			}
		}
	}
	return 1;
}

UpdateOilInfo(i) {
	new string[128];
	format(string, 128, "Khu dau tho (/khaithacdau)\nTrang thai: %d%%\nSo huu: %s", OilInfo[i][o_health], GetoNameEx(OilInfo[i][o_occupyid]));
	UpdateDynamic3DTextLabelText(OilInfo[i][o_name], -1, string);
}

SetOilRespawn(i, s) {
	OilInfo[i][o_health] = 100;
	OilInfo[i][o_respawn] = gettime() + s;
	OilInfo[i][o_occupyid] = INVALID_PLAYER_ID;
}

stock GetoNameEx(i) {
	new name[32];
	if(i == INVALID_PLAYER_ID) name = "None";
	else GetPlayerName(i, name, 32);
	return name;
}

stock CheckRangeOil(playerid) {
	for(new i = 0; i < SZ: Pst_Oil; i ++) {
		if(IsPlayerInRangeOfPoint(playerid, 6, Pst_Oil[i][0],Pst_Oil[i][1],Pst_Oil[i][2])) {
			return i;
		}
	}
	return -1;
}

FRtime:!StartOccupy(playerid, i) {
	new ran = 1+random(15);
	if(IsPlayerInRangeOfPoint(playerid, 10, Pst_Oil[i][0],Pst_Oil[i][1],Pst_Oil[i][2])) {
		if(OilInfo[i][o_health] - ran > 0) {
			OilInfo[i][o_health] -= ran; 
		}
		else { // <
			SetOilRespawn(i, 90); // 90 giay khai thac 
			KillTimer(GetPVarInt(playerid, "PlayerOccupy"));
			printf("PVariable :%d", GetPVarInt(playerid, "PlayerOccupy"));

			new str[128], rand = 1 + random(1); // 1 dầu
			GiveDau(playerid, rand);
			format(str, 128, "Ban nhan duoc %d lit dau", rand);
			SendClientMessage(playerid, -1, str);
			SetPVarInt(playerid, "OccupyID", -1); 
		}
	}
	else {
		OilInfo[i][o_respawn] = gettime() + 60; // 60 giay moi co the khai thac tiep
		OilInfo[i][o_occupyid] = INVALID_PLAYER_ID;
		KillTimer(GetPVarInt(playerid, "PlayerOccupy"));
		SetPVarInt(playerid, "OccupyID", -1); 
		SendClientMessage(playerid, -1, "Ban da di qua xa khu vuc khai thac");
	}
	UpdateOilInfo(i);
	return 1;
}

CMD:khaithacdau(playerid) 
{
	if(GetPVarInt(playerid, "OccupyID") != -1) return 1;
	new i = CheckRangeOil(playerid);
	if(PlayerInfo[playerid][pDau] < 20) {
	}
	else SendClientMessage(playerid, -1, "Ban da khai thac du so luong vui long di ban");
	if(i == -1) {
		SendClientMessage(playerid, -1, "Ban khong the khai thac o day.");
	}
	else {
		new str[128];
		if(OilInfo[i][o_occupyid] != INVALID_PLAYER_ID) {
			format(str, 128, "Dang duoc khai thac boi %s", GetoNameEx(OilInfo[i][o_occupyid]));
			SendClientMessage(playerid, -1, str);
		}
		else {
			if(OilInfo[i][o_respawn] > gettime()) {
				format(str, 128, "Con %ds nua de co the khai thac o day ...", OilInfo[i][o_respawn] - gettime());
				SendClientMessage(playerid, -1, str);
			}
			else {
				OilInfo[i][o_occupyid] = playerid;
				SetPVarInt(playerid, "OccupyID", i);
				SendClientMessage(playerid, -1, "Ban dang chiem khu nay. Vui long khong roi khoi day 10.0m");
				SetPVarInt(playerid, "PlayerOccupy", SetTimerEx("StartOccupy", 5000, true, "dd", playerid, i));
				//printf("PVariable :%d", GetPVarInt(playerid, "PlayerOccupy"));
				UpdateOilInfo(i);
			}
		}
	}
	return 1;
}
CMD:vitribandau(playerid, params[]) {
	if(CheckPointCheck(playerid)) {
		SendClientMessageEx(playerid, -1, "[/xoamuctieu] truoc khi tim vi tri moi");
	}
	else {
		PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
		SetPlayerCheckpoint(playerid, 2021.2793,-275.0968,6.4933, 3.0);
		CP[playerid] = 252006;
	}
	return 1;
}


forward GiveDau(playerid,value);
public GiveDau(playerid,value){
	new query[128];
	PlayerInfo[playerid][pDau] += value;
	format(query, sizeof(query), "UPDATE accounts SET `Dau` =%d WHERE `id` = %d", PlayerInfo[playerid][pDau], GetPlayerSQLId(playerid));
	mysql_function_query(MainPipeline, query, false, "OnQueryFinish", "ii", SENDDATA_THREAD, playerid);
	return 1;
}
