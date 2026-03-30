#include <YSI\y_hooks>

#define 			JOB_Trucker  			(5144)
#define             DIALOG_CONGVIEC_TRUCKER                 (5145)
#define             DIALOG_LAYHANG_TRUCKER                  (5146)
#define             DIALOG_HANGHOPPHAP                      (5147)
#define             DIALOG_HANGBATHOPPHAP                	(5148)
#define             DIALOG_SLOTXEMHANG                		(5149)
#define             DIALOG_XEMHANG                          (5150)

new JobTruckerID = 20;

enum TruckerLoad{
	HangHoa[5],
};
new PlayerTruck[MAX_PLAYERS][TruckerLoad];

new LoaiHang[MAX_PLAYERS];

new SlotGiaoHang[MAX_PLAYERS];
new TienTrucker[MAX_PLAYERS];

new VatLieuTrucker[MAX_PLAYERS];
new BanVeTrucker[MAX_PLAYERS];
new PotVatLieu[MAX_PLAYERS];
new CrackVatLieu[MAX_PLAYERS];
new PlayerWeapon[MAX_PLAYERS];
new KyNangTrucker[MAX_PLAYERS];

new Float:GiaoTrucker[][3] = {
	// Thực Phẩm và Đồ Uống
	{1935.3024,-1772.9469,13.3828},           // 210$ (24k)
	{1827.8136,-1864.0632,13.4054},           // 170$ (29k)
	{1510.8707,-1516.8954,13.5489},           // 230$ (34k)

	// Quần Áo
	{1133.9720,-1372.9421,13.9844},           // 250$ (32k)
	{2247.4978,-1663.0846,15.4690}           // 190$  (28k)

};

new Float:GiaoTruckerr[][3] = {

	// Vật Liệu :
	{2710.8567,853.2084,10.2748},            // 900% + 75 Materials (52k + 570 Materials)
	{2368.0806,2756.6121,10.8203},          // 1150$ + 115 Materials

	// Ma Túy
	{2032.5205,2148.1062,10.8203},                 // 1210$ + 3 Pot + 1 Crack (57k + 6 Pot + 4 Crack)
	{-1818.8760,-168.9883,9.3984},                // 1700$ + 2 Pot 

	// Vũ Khí :
	{-520.5071,-505.1591,24.6223},                  // 1100$ + Blueprint (55k)
	{1679.2855,2358.7085,10.8203}                   // 1350$ + 3 Blueprint (62k)
};

CMD:layhang(playerid, params[]){
	new vehicleid = GetPlayerVehicleID(playerid);
	if(IsATruckerCar(vehicleid) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER) {
        if(PlayerInfo[playerid][pJob] == JobTruckerID || PlayerInfo[playerid][pJob2] == JobTruckerID){
		    if(IsPlayerInRangeOfPoint(playerid, 3.0, 2526.4036,-2074.2893,13.5569)) {
		        //----------
		        ShowPlayerDialog(playerid,DIALOG_LAYHANG_TRUCKER,DIALOG_STYLE_LIST,"LAY HANG","Hang Hop Phap\nHang Bat Hop Phap","Chon","Thoat");
				//----------
		    }else {
		        PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 2526.4036,-2074.2893,13.5569, 3.0);
	            CP[playerid] = 252000;
	            SendClientMessageEx(playerid, COLOR_WHITE, "{ffffff}[{ff0000}!{ffffff}] Dia diem lay hang da duoc danh dau tren ban hay den do va lay hang");
	            return 1;
		    }
		}else SendClientMessageEx(playerid, COLOR_GREY, "Ban chua nhan cong viec nay nay nen khong the lay hang");
    }
	return 1;
}

CMD:xemhang(playerid, params[]){
    ShowXemHang(playerid, playerid);
	return 1;
}

stock ShowXemHang(playerid, giveplayerid) {
    new str[2460], str1[1280], str2[1280], str3[1280], str4[1280], str5[1280], name[1280];

	new loaihang_1[1280], loaihang_2[1280], loaihang_3[1280], loaihang_4[1280], loaihang_5[1280];
	if(PlayerTruck[playerid][HangHoa][0] == 0)
		loaihang_1 = "Chua Co Gi Het";
	else
	    format(loaihang_1, sizeof(loaihang_1), "%s {ff6633}(Giao Ngay)", TenLoaiHangTrucker(PlayerTruck[playerid][HangHoa][0]));

    if(PlayerTruck[playerid][HangHoa][1] == 0)
		loaihang_2 = "Chua Co Gi Het";
	else
	    format(loaihang_2, sizeof(loaihang_2), "%s {ff6633}(Giao Ngay)", TenLoaiHangTrucker(PlayerTruck[playerid][HangHoa][1]));

    if(PlayerTruck[playerid][HangHoa][2] == 0)
		loaihang_3 = "Chua Co Gi Het";
	else
	    format(loaihang_3, sizeof(loaihang_3), "%s {ff6633}(Giao Ngay)", TenLoaiHangTrucker(PlayerTruck[playerid][HangHoa][2]));

    if(PlayerTruck[playerid][HangHoa][3] == 0)
		loaihang_4 = "Chua Co Gi Het";
	else
	    format(loaihang_4, sizeof(loaihang_4), "%s {ff6633}(Giao Ngay)", TenLoaiHangTrucker(PlayerTruck[playerid][HangHoa][3]));

    if(PlayerTruck[playerid][HangHoa][4] == 0)
		loaihang_5 = "Chua Co Gi Het";
	else
	    format(loaihang_5, sizeof(loaihang_5), "%s {ff6633}(Giao Ngay)", TenLoaiHangTrucker(PlayerTruck[playerid][HangHoa][4]));

    format(str1, sizeof(str), "1. %s", loaihang_1);
    format(str2, sizeof(str), "2. %s", loaihang_2);
    format(str3, sizeof(str), "3. %s", loaihang_3);
    format(str4, sizeof(str), "4. %s", loaihang_4);
    format(str5, sizeof(str), "5. %s", loaihang_5);
    format(str, sizeof(str), "%s\n%s\n%s\n%s\n%s", str1,str2,str3,str4,str5);
    format(name, sizeof(name), "HANG HOA CUA %s", GetPlayerNameEx(playerid));
	ShowPlayerDialog(giveplayerid, DIALOG_XEMHANG, DIALOG_STYLE_LIST, name, str, "Dong Y", "Thoat");
	return 1;
}

CMD:resetxetruck(playerid, params[])
{
	if (PlayerInfo[playerid][pAdmin] >= 4)
	{
		for(new i = 0; i < sizeof(TruckerVehicles); i++)
		{
			if(!IsVehicleOccupied(TruckerVehicles[i]))
			{
				SetVehicleVirtualWorld(TruckerVehicles[i], 0);
				LinkVehicleToInterior(TruckerVehicles[i], 0);
				SetVehicleToRespawn(TruckerVehicles[i]);
			}
		}
		SendClientMessageEx(playerid, COLOR_WHITE, "{ffffff}[{ff0000}!{ffffff}] Ban da Reset toan bo phuong tien Trucker thanh cong");
	}
	return 1;
}

stock TruckerLoading() {

	TruckerVehicles[0] = AddStaticVehicleEx(456, 2508.5798, -2103.4917, 13.5373, 269.9360, 30, 44, 600);
	TruckerVehicles[1] = AddStaticVehicleEx(456, 2508.4456, -2108.3313, 13.5374, 269.0919, 84, 69, 600);
	TruckerVehicles[2] = AddStaticVehicleEx(456, 2508.3982, -2113.5100, 13.5372, 268.0926, 109, 25, 600);
	TruckerVehicles[3] = AddStaticVehicleEx(456, 2508.3398, -2118.3867, 13.5376, 268.0750, 109, 32, 600);
	TruckerVehicles[4] = AddStaticVehicleEx(456, 2508.3262, -2125.7141, 13.5373, 268.2363, 112, 32, 600);
	TruckerVehicles[5] = AddStaticVehicleEx(456, 2508.3691, -2135.0205, 13.5379, 268.5633, 10, 32, 600);
	TruckerVehicles[6] = AddStaticVehicleEx(456, 2496.5845, -2134.8328, 13.5435, 88.0516, 30, 44, 600);
	TruckerVehicles[7] = AddStaticVehicleEx(456, 2496.5303, -2129.5212, 13.5374, 90.3713, 32, 52, 600);
	TruckerVehicles[8] = AddStaticVehicleEx(456, 2496.5950, -2123.5818, 13.5374, 88.6576, 84, 66, 600);
	TruckerVehicles[9] = AddStaticVehicleEx(456, 2496.6580, -2117.7957, 13.5383, 89.7164, 84, 69, 600);
	TruckerVehicles[10] = AddStaticVehicleEx(456, 2496.5591, -2111.6890, 13.5384, 90.6581, 109, 25, 600);
	TruckerVehicles[11] = AddStaticVehicleEx(456, 2480.8101, -2134.4143, 13.5400, 270.3955, 109, 32, 600);
	TruckerVehicles[12] = AddStaticVehicleEx(456, 2480.9084, -2128.3069, 13.5434, 268.7772, 112, 32, 600);
	TruckerVehicles[13] = AddStaticVehicleEx(456, 2481.0596, -2119.4167, 13.5373, 269.0019, 10, 32, 600);
	TruckerVehicles[14] = AddStaticVehicleEx(414, 2497.4951, -2106.8501, 13.5468, 89.1444, 10, 32, 600);
	TruckerVehicles[15] = AddStaticVehicleEx(414, 2480.3137, -2114.7346, 13.5468, 269.6261, 10, 32, 600);
	TruckerVehicles[16] = AddStaticVehicleEx(414, 2480.2229, -2108.3025, 13.5468, 269.6262, 10, 32, 600);

	CreateDynamic3DTextLabel("{ffffff}Khu Vuc Lay Hang\nSu dung {ffff00}/layhang{ffffff} de lay hang", COLOR_WHITE, 2526.4036,-2074.2893,13.5569+0.5, 30.0);
	CreateDynamicPickup(1271, 23, 2526.4036, -2074.2893, 13.5569, -1);
	return 1;
}

stock ShowJOB_Trucker(playerid) {
	new name[1280];
    format(name, sizeof(name), "{ffff00}=>{FFFFFF} Tro Giup Cong Viec\n{ffff00}=>{FFFFFF} Xin Viec\n{ffff00}=>{FFFFFF} Nghi Viec");
	ShowPlayerDialog(playerid, JOB_Trucker, DIALOG_STYLE_LIST, "TRUCKER JOB", name, "Dong Y", "Huy Bo");
	return 1;
}


hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys, vehicleid) {
	if(PRESSED(KEY_YES)){
		if(ActorPos(playerid, ActorJob[8])) return ShowJOB_Trucker(playerid);
	}
	return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[]) {
	if(dialogid == JOB_Trucker && response == 1) {
		if(listitem == 0) {
			return  1;
		}
		if(listitem == 1) {
			if(PlayerInfo[playerid][pDonateRank] == 0) {
				if(PlayerInfo[playerid][pJob] == 0) {
					PlayerInfo[playerid][pJob] = JobTruckerID;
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
					PlayerInfo[playerid][pJob] = JobTruckerID;
					new name[1280];
    				format(name, sizeof(name), "[{ff0000}!{ffffff}] Ban da nhan cong viec {99cc00}%s (2){ffffff} thanh cong", GetJobName(PlayerInfo[playerid][pJob]));
    				SendClientMessage(playerid, COLOR_WHITE, name);
    				return 1;
				}else if(PlayerInfo[playerid][pJob2] == 0){
					PlayerInfo[playerid][pJob2] = JobTruckerID;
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

	if(dialogid == DIALOG_LAYHANG_TRUCKER && response == 1){
        if(listitem == 0){ // HANG HOP PHAP
            ShowPlayerDialog(playerid, DIALOG_HANGHOPPHAP, DIALOG_STYLE_LIST, "LAY HANG","{00F70C}Thuc pham va Do Uong\n{00F70C}Quan Ao\n{00F70C}Trai Cay", "Lay Hang", "Thoat");
    		return 1;
        }
        if(listitem == 1){ // HANG BAT HOP PHAP
        	ShowPlayerDialog(playerid, DIALOG_HANGBATHOPPHAP, DIALOG_STYLE_LIST, "LAY HANG","{ff0000}Vat Lieu\n{ff0000}Ma Tuy\n{ff0000}Vu Khi", "Lay Hang", "Thoat");
    		return 1;
        }
	}
	
	if(dialogid == DIALOG_HANGHOPPHAP && response == 1){
        if(listitem == 0){ // HANG HOP PHAP
            //LoaiHang[playerid] = 1; // Thuc pham va Do uong
            //ChonSlotHang(playerid);
            PlayerTruck[playerid][HangHoa][0] = 1;
            RandomGiaoHang(playerid);
            SlotGiaoHang[playerid] = 0;
            return 1;
        }
        if(listitem == 1){ // HANG HOP PHAP
            //LoaiHang[playerid] = 2; // Quan Ao
            //ChonSlotHang(playerid);
            PlayerTruck[playerid][HangHoa][0] = 2;
            RandomGiaoHang(playerid);
            SlotGiaoHang[playerid] = 0;
            return 1;
        }
        if(listitem == 2){ // HANG HOP PHAP
            //LoaiHang[playerid] = 3; // Trai Cay
            //ChonSlotHang(playerid);
            PlayerTruck[playerid][HangHoa][0] = 3;
            RandomGiaoHang(playerid);
            SlotGiaoHang[playerid] = 0;
            return 1;
        }
	}
	
	if(dialogid == DIALOG_HANGBATHOPPHAP && response == 1){
        if(listitem == 0){ // HANG HOP PHAP
            //LoaiHang[playerid] = 4; // Vat Lieu
            //ChonSlotHang(playerid);
            PlayerTruck[playerid][HangHoa][0] = 4;
            RandomGiaoHangNguyHiem(playerid);
            SlotGiaoHang[playerid] = 0;
            return 1;
        }
        if(listitem == 1){ // HANG HOP PHAP
            //LoaiHang[playerid] = 5; // Ma tuy
            //ChonSlotHang(playerid);
            PlayerTruck[playerid][HangHoa][0] = 5;
            RandomGiaoHangNguyHiem(playerid);
            SlotGiaoHang[playerid] = 0;
            return 1;
        }
        if(listitem == 2){ // HANG HOP PHAP
            //LoaiHang[playerid] = 6; // Vu Khi
            //ChonSlotHang(playerid);
            PlayerTruck[playerid][HangHoa][0] = 6;
            RandomGiaoHangNguyHiem(playerid);
            SlotGiaoHang[playerid] = 0;
            return 1;
        }
	}

	if(dialogid == DIALOG_SLOTXEMHANG && response == 1){
	    if(PlayerTruck[playerid][HangHoa][listitem] == 0){
	        PlayerTruck[playerid][HangHoa][listitem] = LoaiHang[playerid];

	        new thongbao[1280];
	        format(thongbao, sizeof(thongbao), "Ban da chat thanh cong thung hang (%s - SLOT: %d) vao phuong tien cua ban ((/xemhang))", TenLoaiHangTrucker(PlayerTruck[playerid][HangHoa][listitem]), listitem);
			SendClientMessageEx(playerid, COLOR_GREEN, thongbao);

			LoaiHang[playerid] = 0;
			return 1;

	    }else {
	        new thongbao[1280];
	        format(thongbao, sizeof(thongbao), "SLOT %d: Hien dang co %s ban khong the chat them hang o Slot nay", listitem, TenLoaiHangTrucker(PlayerTruck[playerid][HangHoa][listitem]));
			SendClientMessageEx(playerid, COLOR_GREEN, thongbao);
			LoaiHang[playerid] = 0;
			return 1;
	    }
	}
	
	if(dialogid == DIALOG_XEMHANG && response == 1){
        if(PlayerTruck[playerid][HangHoa][listitem] != 0){
            if(PlayerTruck[playerid][HangHoa][listitem] >= 1 && PlayerTruck[playerid][HangHoa][listitem] <= 3){
                RandomGiaoHang(playerid);
                SlotGiaoHang[playerid] = listitem;
            }
            else if(PlayerTruck[playerid][HangHoa][listitem] >= 4 && PlayerTruck[playerid][HangHoa][listitem] <= 6){
                RandomGiaoHangNguyHiem(playerid);
                SlotGiaoHang[playerid] = listitem;
            }
        }
    }
	return 1;
}

stock DeleteTrucker(playerid) {
	if(SlotGiaoHang[playerid] != -1) {
		DeletePVar(playerid, "GiaoTruckerNee");
	    DeletePVar(playerid, "FloatGiaoTruckerr");

	    PlayerTruck[playerid][HangHoa][SlotGiaoHang[playerid]] = 0;
	    SlotGiaoHang[playerid] = -1;
	    return 1;
	}
	return 1;
}

hook OnPlayerEnterCheckpoint(playerid){
    if(GetPVarInt(playerid, "GiaoTruckerNe") == 1){
    	new vehicleid = GetPlayerVehicleID(playerid);
	    if(IsPlayerInRangeOfPoint(playerid, 4, GiaoTrucker[GetPVarInt(playerid, "FloatGiaoTrucker")][0], GiaoTrucker[GetPVarInt(playerid, "FloatGiaoTrucker")][1], GiaoTrucker[GetPVarInt(playerid, "FloatGiaoTrucker")][2])){
	    	if(!IsATruckerCar(vehicleid)) {
				SendClientMessageEx(playerid, COLOR_GREY, "Ban khong o tren phuong tien Trucker de co the tra xe va nhan tien thuong");
				return 1;
			}
			if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER) {
			    SendClientMessageEx(playerid, COLOR_GREY, "Ban khong o tren phuong tien Trucker de co the tra xe va nhan tien thuong");
				return 1;
			}

			new string[1280];
            new skilllevel = PlayerInfo[playerid][pTruckSkill];
            new money;
            
			if(skilllevel >= 0 && skilllevel <= 50) money = 14800;
			else if(skilllevel >= 50 && skilllevel <= 100) money = 15100;
			else if(skilllevel >= 101 && skilllevel <= 150) money = 15200;
			else if(skilllevel >= 151 && skilllevel <= 200) money = 15300;
			else if(skilllevel >= 201 && skilllevel <= 300) money = 16400;
			else if(skilllevel >= 301) money = 20000;

			if(PlayerInfo[playerid][pDonateRank] == 0) TienTrucker[playerid] += money;
	    	else if(PlayerInfo[playerid][pDonateRank] == 1) TienTrucker[playerid] += money + 0;
	    	else if(PlayerInfo[playerid][pDonateRank] == 2) TienTrucker[playerid] += money + 0;
	    	else if(PlayerInfo[playerid][pDonateRank] == 3) TienTrucker[playerid] += money + 0;
	    	else if(PlayerInfo[playerid][pDonateRank] == 4) TienTrucker[playerid] += money + 0;
	    	else if(PlayerInfo[playerid][pDonateRank] == 5) TienTrucker[playerid] += money + 0;

		    format(string, sizeof(string), "{ffffff}[{ff0000}!{ffffff}] Ban da giao thanh cong hang hoa %s (Phan Thuong: VND%s) den vi tri duoc chi dinh", TenLoaiHangTrucker(PlayerTruck[playerid][HangHoa][SlotGiaoHang[playerid]]), number_format(TienTrucker[playerid]));
		    SendClientMessageEx(playerid, COLOR_WHITE, string);
		    
		    KyNangTrucker[playerid] += 1;

		    DeletePVar(playerid, "GiaoTruckerNe");
		    DeletePVar(playerid, "FloatGiaoTrucker");
		    DisablePlayerCheckpoint(playerid);

		    PlayerTruck[playerid][HangHoa][SlotGiaoHang[playerid]] = 0;
		    SlotGiaoHang[playerid] = -1;

			if(PlayerTruck[playerid][HangHoa][0] == 0 && PlayerTruck[playerid][HangHoa][1] == 0 && PlayerTruck[playerid][HangHoa][2] == 0 && PlayerTruck[playerid][HangHoa][3] == 0 && PlayerTruck[playerid][HangHoa][4] == 0){
                if(!IsATruckerCar(vehicleid)) {
					SendClientMessageEx(playerid, COLOR_GREY, "Ban khong o tren phuong tien Trucker de co the tra xe va nhan tien thuong");
					return 1;
				}
				if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER) {
				    SendClientMessageEx(playerid, COLOR_GREY, "Ban khong o tren phuong tien Trucker de co the tra xe va nhan tien thuong");
					return 1;
				}
				SetPVarInt(playerid, "TraXeChoTao", 1);
				SetPlayerCheckpoint(playerid, 2482.2764,-2089.6123,13.5469, 4);
				SendClientMessageEx(playerid, COLOR_GREY, "Ban da giao het toan bo so hang hoa da nhan truoc do hay quay lai ben cang de tra xe va nhan tien thuong");
		    }
		}
	}

	if(GetPVarInt(playerid, "GiaoTruckerNee") == 1){
		new vehicleid = GetPlayerVehicleID(playerid);
	    if(IsPlayerInRangeOfPoint(playerid, 4, GiaoTruckerr[GetPVarInt(playerid, "FloatGiaoTruckerr")][0], GiaoTruckerr[GetPVarInt(playerid, "FloatGiaoTruckerr")][1], GiaoTruckerr[GetPVarInt(playerid, "FloatGiaoTruckerr")][2])){
            if(!IsATruckerCar(vehicleid)) {
				SendClientMessageEx(playerid, COLOR_GREY, "Ban khong o tren phuong tien Trucker de co the tra xe va nhan tien thuong");
				return 1;
			}
			
			if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER) {
			    SendClientMessageEx(playerid, COLOR_GREY, "Ban khong o tren phuong tien Trucker de co the tra xe va nhan tien thuong");
				return 1;
			}
			new string[1280];
		    new skilllevel = PlayerInfo[playerid][pTruckSkill];
           
		    KyNangTrucker[playerid] += 1;
			 		 
		    if(PlayerTruck[playerid][HangHoa][SlotGiaoHang[playerid]] == 4) {
		    	if(GetPVarInt(playerid, "FloatGiaoTruckerr") == 0) {
		    		VatLieuTrucker[playerid] += 75;
					TienTrucker[playerid] += 14800;
					format(string, sizeof(string), "{ffffff}[{ff0000}!{ffffff}] Ban da giao thanh cong hang hoa %s (Phan thuong VND%s - %s Vat Lieu) den vi tri duoc chi dinh", TenLoaiHangTrucker(PlayerTruck[playerid][HangHoa][SlotGiaoHang[playerid]]), number_format(TienTrucker[playerid]), number_format(VatLieuTrucker[playerid]));
		    	}
		    	if(GetPVarInt(playerid, "FloatGiaoTruckerr") == 1) {
		    		VatLieuTrucker[playerid] += 115;
					TienTrucker[playerid] += 15100;
					format(string, sizeof(string), "{ffffff}[{ff0000}!{ffffff}] Ban da giao thanh cong hang hoa %s (Phan thuong VND%s - %s Vat Lieu) den vi tri duoc chi dinh", TenLoaiHangTrucker(PlayerTruck[playerid][HangHoa][SlotGiaoHang[playerid]]), number_format(TienTrucker[playerid]), number_format(VatLieuTrucker[playerid]));
		    	}
			}

			else if(PlayerTruck[playerid][HangHoa][SlotGiaoHang[playerid]] == 5) {
		    	if(GetPVarInt(playerid, "FloatGiaoTruckerr") == 2) {
		    		PotVatLieu[playerid] += 3;
					CrackVatLieu[playerid] += 1;
					TienTrucker[playerid] += 15100;
					format(string, sizeof(string), "{ffffff}[{ff0000}!{ffffff}] Ban da giao thanh cong hang hoa %s (Phan Thuong VND%s - %s Pot - %s Crack) den vi tri duoc chi dinh", TenLoaiHangTrucker(PlayerTruck[playerid][HangHoa][SlotGiaoHang[playerid]]), number_format(TienTrucker[playerid]), number_format(PotVatLieu[playerid]), number_format(CrackVatLieu[playerid]));
		    	}
		    	if(GetPVarInt(playerid, "FloatGiaoTruckerr") == 3) {
		    		PotVatLieu[playerid] += 2;
					TienTrucker[playerid] += 15100;
					format(string, sizeof(string), "{ffffff}[{ff0000}!{ffffff}] Ban da giao thanh cong hang hoa %s (Phan Thuong VND%s - %s Pot) den vi tri duoc chi dinh", TenLoaiHangTrucker(PlayerTruck[playerid][HangHoa][SlotGiaoHang[playerid]]), number_format(TienTrucker[playerid]), number_format(PotVatLieu[playerid]));
		    	}
			}

			else if(PlayerTruck[playerid][HangHoa][SlotGiaoHang[playerid]] == 6) {

				if(GetPVarInt(playerid, "FloatGiaoTruckerr") == 4) {
					TienTrucker[playerid] += 15100;
					BanVeTrucker[playerid] += 1;
					format(string, sizeof(string), "{ffffff}[{ff0000}!{ffffff}] Ban da giao thanh cong hang hoa %s (Phan Thuong VND%s - %s Ban Ve) den vi tri duoc chi dinh", TenLoaiHangTrucker(PlayerTruck[playerid][HangHoa][SlotGiaoHang[playerid]]), number_format(TienTrucker[playerid]), number_format(BanVeTrucker[playerid]));
				}
				if(GetPVarInt(playerid, "FloatGiaoTruckerr") == 5) {
					TienTrucker[playerid] += 15100;
					BanVeTrucker[playerid] += 3;
					format(string, sizeof(string), "{ffffff}[{ff0000}!{ffffff}] Ban da giao thanh cong hang hoa %s (Phan Thuong VND%s - %s Ban Ve) den vi tri duoc chi dinh", TenLoaiHangTrucker(PlayerTruck[playerid][HangHoa][SlotGiaoHang[playerid]]), number_format(TienTrucker[playerid]), number_format(BanVeTrucker[playerid]));
				}
			}
		
		    SendClientMessageEx(playerid, COLOR_YELLOW, string);

			PlayerTruck[playerid][HangHoa][SlotGiaoHang[playerid]] = 0;
		    SlotGiaoHang[playerid] = -1; 

		    DeletePVar(playerid, "GiaoTruckerNee");
		    DeletePVar(playerid, "FloatGiaoTruckerr");
		    DisablePlayerCheckpoint(playerid);
		    
		    if(PlayerTruck[playerid][HangHoa][0] == 0 && PlayerTruck[playerid][HangHoa][1] == 0 && PlayerTruck[playerid][HangHoa][2] == 0 && PlayerTruck[playerid][HangHoa][3] == 0 && PlayerTruck[playerid][HangHoa][4] == 0){
                
				if(!IsATruckerCar(vehicleid)) {
					SendClientMessageEx(playerid, COLOR_GREY, "Ban khong o tren phuong tien Trucker de co the tra xe va nhan tien thuong");
					return 1;
				}
				
				if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER) {
				    SendClientMessageEx(playerid, COLOR_GREY, "Ban khong o tren phuong tien Trucker de co the tra xe va nhan tien thuong");
					return 1;
				}
				SetPVarInt(playerid, "TraXeChoTao", 1);
				SetPlayerCheckpoint(playerid, 2482.2764,-2089.6123,13.5469, 4);
				SendClientMessageEx(playerid, COLOR_GREY, "Ban da giao het toan bo so hang hoa da nhan truoc do hay quay lai ben cang de tra xe va nhan tien thuong");
		    }
		}
	}

	if(GetPVarInt(playerid, "TraXeChoTao") == 1){
	    if(IsPlayerInRangeOfPoint(playerid, 4, 2482.2764,-2089.6123,13.5469)){
	    	new vehicleid = GetPlayerVehicleID(playerid);
			if(!IsATruckerCar(vehicleid)) {
				SendClientMessageEx(playerid, COLOR_GREY, "Ban khong o tren phuong tien Trucker de co the tra xe va nhan tien thuong");
				return 1;
			}
			
			if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER) {
			    SendClientMessageEx(playerid, COLOR_GREY, "Ban khong o tren phuong tien Trucker de co the tra xe va nhan tien thuong");
				return 1;
			}

	        new string[1280];
		    format(string, sizeof(string), "{ffffff}[{ff0000}!{ffffff}] Ban da hoan thanh cong viec van chuyen mot cach tuyet voi ban nhan duoc (VND%s) (+%d diem ky nang)", number_format(TienTrucker[playerid]), KyNangTrucker[playerid]);
		    /*
			    case 4: name = "Vat lieu";
				case 5: name = "Ma tuy";
				case 6: name = "Vu khi";
		    */
		    if(VatLieuTrucker[playerid] > 0) {
		    	PlayerInfo[playerid][pMats] += VatLieuTrucker[playerid];
		    	format(string, sizeof(string), "{ffffff}[{ff0000}!{ffffff}] Ban nhan duoc %s Vat Lieu va VND%s tu viec van chuyen hang bat hop phap", number_format(VatLieuTrucker[playerid]), number_format(TienTrucker[playerid]));
		    }
		    if(BanVeTrucker[playerid] > 0) {
		    	PlayerInfo[playerid][pBanve] += BanVeTrucker[playerid];
		    	format(string, sizeof(string), "{ffffff}[{ff0000}!{ffffff}] Ban nhan duoc %s Ban Ve va VND%s tu viec van chuyen hang bat hop phap", number_format(BanVeTrucker[playerid]), number_format(TienTrucker[playerid]));
		    }
		    else if(PotVatLieu[playerid] > 0) {
		    	PlayerInfo[playerid][pPot] += PotVatLieu[playerid];
		    	PlayerInfo[playerid][pCrack] += CrackVatLieu[playerid];
		    	format(string, sizeof(string), "{ffffff}[{ff0000}!{ffffff}] Ban nhan duoc %s Pot - %s Crack va VND%s tu viec van chuyen hang bat hop phap", number_format(PotVatLieu[playerid]), number_format(CrackVatLieu[playerid]), number_format(TienTrucker[playerid]));
		    }

		    PlayerInfo[playerid][pCash] += TienTrucker[playerid];        
			SendClientMessageEx(playerid, COLOR_YELLOW, string);

		    DeletePVar(playerid, "GiaoTruckerNe");
		    DeletePVar(playerid, "FloatGiaoTrucker");
		    DeletePVar(playerid, "TraXeChoTao");
		    DisablePlayerCheckpoint(playerid);

		    SetVehicleToRespawn(vehicleid);

		    PlayerInfo[playerid][pTruckSkill] += KyNangTrucker[playerid];
		    PlayerInfo[playerid][pSoLanGiaoTrucker] += 1;

		    PlayerInfo[playerid][pXP] += 1;

            PlayerTruck[playerid][HangHoa][0] = 0;
            PlayerTruck[playerid][HangHoa][1] = 0;
            PlayerTruck[playerid][HangHoa][2] = 0;
            PlayerTruck[playerid][HangHoa][3] = 0;
            PlayerTruck[playerid][HangHoa][4] = 0;

            TienTrucker[playerid] = 0;
            VatLieuTrucker[playerid] = 0;
            BanVeTrucker[playerid] = 0;
            PotVatLieu[playerid] = 0;
            CrackVatLieu[playerid] = 0;
            PlayerWeapon[playerid] = 0;
            KyNangTrucker[playerid] = 0;
            
            if(PlayerInfo[playerid][pSoLanGiaoTrucker] == 10) {
            	PlayerInfo[playerid][pCash] += 30000;
            	PlayerInfo[playerid][pSoLanGiaoTrucker] += 1;
            	SendClientMessage(playerid, COLOR_WHITE, "Chuc mung ban da hoan thanh 10 lan van chuyen Trucker lan dau tien va ban nhan duoc {00ff00}30.000VND{FFFFFF} tu may chu");

            	new thongbao[1280];
            	format(thongbao, sizeof(thongbao), "[SAMPVIET Community] Nguoi choi {00ff00}%s{FFFFFF} vua hoan thanh 10 lan van chuyen {99cc00}Trucker{FFFFFF} va nhan duoc phan thuong {00ff00}30.000VND{FFFFFF} tu may chu", GetPlayerNameEx(playerid));
			    SendClientMessageToAll(-1, thongbao);
            }
	    }
	}
	return 1;
}

stock TenLoaiHangTrucker(loaihang){
	new name[1280];
	switch(loaihang){
		case 1: name = "Thuc pham va Do uong";
		case 2: name = "Quan ao";
		case 3: name = "Trai cay";
		case 4: name = "Vat lieu";
		case 5: name = "Ma tuy";
		case 6: name = "Vu khi";
	}
	return name;
}

stock ChonSlotHang(playerid){
    new str[2460], str1[1280], str2[1280], str3[1280], str4[1280], str5[1280], name[1280];

	new loaihang_1[1280], loaihang_2[1280], loaihang_3[1280], loaihang_4[1280], loaihang_5[1280];
	if(PlayerTruck[playerid][HangHoa][0] == 0)
		loaihang_1 = "Chua Co Gi Het";
	else
	    format(loaihang_1, sizeof(loaihang_1), "%s", TenLoaiHangTrucker(PlayerTruck[playerid][HangHoa][0]));

    if(PlayerTruck[playerid][HangHoa][1] == 0)
		loaihang_2 = "Chua Co Gi Het";
	else
	    format(loaihang_2, sizeof(loaihang_2), "%s", TenLoaiHangTrucker(PlayerTruck[playerid][HangHoa][1]));

    if(PlayerTruck[playerid][HangHoa][2] == 0)
		loaihang_3 = "Chua Co Gi Het";
	else
	    format(loaihang_3, sizeof(loaihang_3), "%s", TenLoaiHangTrucker(PlayerTruck[playerid][HangHoa][2]));

    if(PlayerTruck[playerid][HangHoa][3] == 0)
		loaihang_4 = "Chua Co Gi Het";
	else
	    format(loaihang_4, sizeof(loaihang_4), "%s", TenLoaiHangTrucker(PlayerTruck[playerid][HangHoa][3]));

    if(PlayerTruck[playerid][HangHoa][4] == 0)
		loaihang_5 = "Chua Co Gi Het";
	else
	    format(loaihang_5, sizeof(loaihang_5), "%s", TenLoaiHangTrucker(PlayerTruck[playerid][HangHoa][4]));

    format(str1, sizeof(str), "(1) %s", loaihang_1);
    format(str2, sizeof(str), "(2) %s", loaihang_2);
    format(str3, sizeof(str), "(3) %s", loaihang_3);
    format(str4, sizeof(str), "(4) %s", loaihang_4);
    format(str5, sizeof(str), "(5) %s", loaihang_5);
    format(str, sizeof(str), "%s\n%s\n%s\n%s\n%s", str1,str2,str3,str4,str5);
    format(name, sizeof(name), "Chat Hang Len Xe");
	ShowPlayerDialog(playerid, DIALOG_SLOTXEMHANG, DIALOG_STYLE_LIST, name, str, "Chat Hang", "Huy Bo");
	return 1;
}

stock RandomGiaoHang(playerid){
    new vehicleid = GetPlayerVehicleID(playerid);
	if(IsATruckerCar(vehicleid) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER){
		if(GetPVarInt(playerid, "GiaoTruckerNe") == 0){
			new rand;
			if(PlayerTruck[playerid][HangHoa][0] == 1 || PlayerTruck[playerid][HangHoa][0] == 3) {
				rand = random(2); // 0 - 1 - 2
				if(rand == 0) rand = 1;
			}
			else {
				rand = 2 + random(3);
				if(rand == 0) rand = 1;
				if(rand == 1) rand = 1;
				if(rand == 2) rand = 1;
			}
			
			SetPVarInt(playerid, "FloatGiaoTrucker", rand);
		    SetPVarInt(playerid, "GiaoTruckerNe", 1);
			SetPlayerCheckpoint(playerid, GiaoTrucker[rand][0], GiaoTrucker[rand][1], GiaoTrucker[rand][2], 4);
			new zone[MAX_ZONE_NAME];
			Get3DZone(GiaoTrucker[rand][0], GiaoTrucker[rand][1], GiaoTrucker[rand][2], zone, sizeof(zone));
            new thongbao[1280];
	        format(thongbao, sizeof(thongbao), "{ffffff}[{ff0000}!{ffffff}] Ban duoc yeu cau giao hang den %s ( Cham do tren Radar )", zone);
			SendClientMessageEx(playerid, COLOR_WHITE, thongbao);
		}else SendClientMessageEx(playerid, COLOR_GREY, "Ban da giao mot chuyen hang khac truoc do roi hay giao xong de tiep tuc giao chuyen hang khac");
	}else SendClientMessageEx(playerid, COLOR_GREY, "Ban khong o tren phuong tien giao hang cua ban");
	return 1;
}

stock RandomGiaoHangNguyHiem(playerid){
    new vehicleid = GetPlayerVehicleID(playerid);
	if(IsATruckerCar(vehicleid) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER){
		if(GetPVarInt(playerid, "GiaoTruckerNee") == 0){
			//new rand = random(sizeof(GiaoTruckerr));
			new rand;
			if(PlayerTruck[playerid][HangHoa][0] == 4) {
				rand = random(1); // VAT LIEU
				if(rand == 0) rand = 1;
				if(rand == 1) rand = 0;
				SetPVarInt(playerid, "FloatGiaoTruckerr", rand);
			}
			else if(PlayerTruck[playerid][HangHoa][0] == 5) {
				rand = random(1); // Ma tuy
				if(rand == 0) rand = 2;
				if(rand == 1) rand = 3;
				SetPVarInt(playerid, "FloatGiaoTruckerr", rand);
			}
			else if(PlayerTruck[playerid][HangHoa][0] == 6) {
				rand = random(1);
				if(rand == 0) rand = 4;
				if(rand == 1) rand = 5;
				SetPVarInt(playerid, "FloatGiaoTruckerr", rand);
			}
			
		    SetPVarInt(playerid, "GiaoTruckerNee", 1);
			SetPlayerCheckpoint(playerid, GiaoTruckerr[rand][0], GiaoTruckerr[rand][1], GiaoTruckerr[rand][2], 4);
			new zone[MAX_ZONE_NAME];
			Get3DZone(GiaoTruckerr[rand][0], GiaoTruckerr[rand][1], GiaoTruckerr[rand][2], zone, sizeof(zone));
            new thongbao[1280];
	        format(thongbao, sizeof(thongbao), "{ffffff}[{ff0000}!{ffffff}] Ban duoc yeu cau giao hang den %s ( Cham do tren Radar )", zone);
			SendClientMessageEx(playerid, COLOR_WHITE, thongbao);
		}else SendClientMessageEx(playerid, COLOR_GREY, "Ban da giao mot chuyen hang khac truoc do roi hay giao xong de tiep tuc giao chuyen hang khac");
	}else SendClientMessageEx(playerid, COLOR_GREY, "Ban khong o tren phuong tien giao hang cua ban");
	return 1;
}

stock RandomCreTrucker(playerid) {
	new rand = random(100);
	if(rand >= 0 && rand <= 30) {
		new cre = 10+random(40);
		PlayerInfo[playerid][pnDP] += cre;
		new thongbao[1280];
	    format(thongbao, sizeof(thongbao), "[LS Community] Chuc mung nguoi choi %s vua nhan duoc %s Cre tu viec van chuyen hang Trucker <3", GetPlayerNameEx(playerid), number_format(cre));
	    SendClientMessageToAllEx(COLOR_LIGHTBLUE, thongbao);
	}
	return 1;
}

hook OnPlayerDisconnect(playerid, reason){
    DeletePVar(playerid, "GiaoTruckerNe");
    DeletePVar(playerid, "FloatGiaoTrucker");
    DeletePVar(playerid, "TraXeChoTao");
    DeletePVar(playerid, "GiaoTruckerNe");
	DeletePVar(playerid, "FloatGiaoTrucker");
	DeletePVar(playerid, "GiaoTruckerNee");
	DeletePVar(playerid, "FloatGiaoTruckerr");
	SlotGiaoHang[playerid] = -1;
	PlayerTruck[playerid][HangHoa][0] = 0;
	PlayerTruck[playerid][HangHoa][1] = 0;
	PlayerTruck[playerid][HangHoa][2] = 0;
	PlayerTruck[playerid][HangHoa][3] = 0;
	PlayerTruck[playerid][HangHoa][4] = 0;
	VatLieuTrucker[playerid] = 0;
	BanVeTrucker[playerid] = 0;
    PotVatLieu[playerid] = 0;
    CrackVatLieu[playerid] = 0;
	return 1;
}
