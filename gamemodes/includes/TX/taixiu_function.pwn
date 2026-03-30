#include <YSI\y_hooks>

stock thongtin_phienTX(playerid) {
	new str1[1280],str2[1280],str3[1280],str4[1280],str5[1280],str6[1280],str7[1280],str8[1280],str9[1280];

	format(str1, sizeof(str1), "\t{FFFFFF}#THONG TIN PHIEN {ff0000}TAI{FFFFFF}/{00ff00}XIU{FFFFFF}");
	format(str2, sizeof(str2), "{FFFFFF}---------------------------------------------------------------------");
	format(str3, sizeof(str3), "{FFFFFF}(*) Thoi Gian Con Lai : {ff0000}%d giay{FFFFFF}", TimeTaiXiu);
	format(str4, sizeof(str4), "{FFFFFF}(*) Ty Le Dat Cuoc Hien Tai : ");
	format(str5, sizeof(str5), "{FFFFFF}     - {ff0000}Tai{FFFFFF} : %d nguoi | Tong Tien Cuoc Tai : $%s", ChonTaiAll, number_format(TienCuocTaiAll));
	format(str6, sizeof(str6), "{FFFFFF}     - {00ff00}Xiu{FFFFFF} : %d nguoi | Tong Tien Cuoc Xiu : $%s", ChonXiuAll, number_format(TienCuocXiuAll));
	
	format(str7, sizeof(str7), "{FFFFFF}(*) Tinh trang cua ban : ");

	new taixiuid[128];
	if(ChonTaiXiu[playerid] > 0) {
		if(ChonTaiXiu[playerid] == 1) taixiuid = "{ff0000}Tai{ffffff}";
		else if(ChonTaiXiu[playerid] == 2) taixiuid = "{00ff00}Xiu{ffffff}";
		format(str8, sizeof(str8), "{FFFFFF}     - Ban da dat cuoc vao %s voi so tien $%s vao phien tai xiu hien tai", taixiuid, number_format(TienCuocTaiXiu[playerid]));
	}
	else {
		format(str8, sizeof(str8), "{FFFFFF}     - Ban chua dat cuoc vao phien tai xiu hien tai", taixiuid, number_format(TienCuocTaiXiu[playerid]));
	}

	format(str9, sizeof(str9), "{FFFFFF}---------------------------------------------------------------------");

	new str_taixiu[15000];
	format(str_taixiu, sizeof(str_taixiu), "%s\n%s\n%s\n\n%s\n%s\n%s\n\n%s\n%s\n%s", str1, str2, str3, str4, str5, str6, str7, str8, str9);
	ShowPlayerDialog(playerid, DIALOG_NOTHING, DIALOG_STYLE_MSGBOX, "{ff0000}TAI{FFFFFF}/{00ff00}XIU{FFFFFF}", str_taixiu, "Dong Y", "");
	return 1;
}

stock showAllPlayerTX(playerid) {
	new string[50000];
	new count = 0;
	new taixiuid[128];
	foreach(new i: Player) {
		if(ChonTaiXiu[i] > 0) {
			count += 1;

			if(ChonTaiXiu[i] == 1) taixiuid = "{ff0000}Tai{ffffff}";
			else if(ChonTaiXiu[i] == 2) taixiuid = "{00ff00}Xiu{ffffff}";
			format(string, sizeof(string), "%s{ffffff}(%d) %s (%s - %s$)\n", string, count, GetPlayerNameEx(i), taixiuid, number_format(TienCuocTaiXiu[i]));
		}
	}

	if(isnull(string)) {
		SendClientMessage(playerid, COLOR_GREY, "Phien tai xiu hien tai chua co nguoi nao dat cuoc het");
		return 1;
	}
	ShowPlayerDialog(playerid, DIALOG_NOTHING, DIALOG_STYLE_LIST, "{ff0000}TAI{FFFFFF}/{00ff00}XIU{FFFFFF}", string, "Dong Y", "");
	return 1;
}

stock HistoryTX(playerid, phien) {
	new str1[1280],str2[1280],str3[1280],str4[1280],str5[1280],str6[1280],str7[1280],str8[1280],str9[1280];

	format(str1, sizeof(str1), "\t{FFFFFF}#LICH SU PHIEN {ff0000}TAI{FFFFFF}/{00ff00}XIU{FFFFFF}");
	format(str2, sizeof(str2), "{FFFFFF}---------------------------------------------------------------------");
	format(str3, sizeof(str3), "{FFFFFF}- Thong Tin Phien Tai Xiu : {ffe066}%d{FFFFFF}", phien);
	format(str4, sizeof(str4), "{FFFFFF}- Thoi Gian Dien Ra : %s", tx_Time[phien]);
	format(str5, sizeof(str5), "{FFFFFF}- Tong Tien Cuoc {ff0000}Tai{ffffff} : $%s", number_format(tx_countMoney_Tai[phien]));
	format(str6, sizeof(str6), "{FFFFFF}- Tong Tien Cuoc {00ff00}Xiu{ffffff} : $%s", number_format(tx_countMoney_Xiu[phien]));
	format(str7, sizeof(str7), "{FFFFFF}- Ket Qua  : %s", tx_Ketqua[phien]);
	format(str8, sizeof(str8), "{FFFFFF}- Nguoi Thang Nhieu Nhat : %s ($%s)", tx_NguoiWinner[phien], number_format(tx_WinnerMoney[phien]));
	format(str9, sizeof(str9), "{FFFFFF}---------------------------------------------------------------------");

	new str_taixiu[15000];
	format(str_taixiu, sizeof(str_taixiu), "%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s", str1, str2, str3, str4, str5, str6, str7, str8, str9);
	ShowPlayerDialog(playerid, DIALOG_NOTHING, DIALOG_STYLE_MSGBOX, "{ff0000}TAI{FFFFFF}/{00ff00}XIU{FFFFFF}", str_taixiu, "Dong Y", "");
	return 1;
}

stock DangKyTaiXiu(playerid) {
	if(ChonTaiXiu[playerid] == 0) {
		ShowPlayerDialog(playerid, DIALOG_DANGKY_TAIXIU, DIALOG_STYLE_LIST, "{ff0000}TAI{FFFFFF}/{00ff00}XIU{FFFFFF}", "{ffe066}>{ff0000} Tai{ffffff}\n{ffe066}>{00ff00} Xiu{ffffff}", "Chon", "Huy Bo");
	}
	else {
		new string[1280], taixiuid[128];
		if(ChonTaiXiu[playerid] == 1) taixiuid = "{ff0000}Tai{ffffff}";
		else if(ChonTaiXiu[playerid] == 2) taixiuid = "{00ff00}Xiu{ffffff}";

		format(string, sizeof(string), "{ffe066}>{FFFFFF} Ban da dat cuoc vao (%s) voi so tien {00ff00}$%s{FFFFFF} roi nen ban chi co the '{ff0000}Them Tien{FFFFFF}': ", taixiuid, number_format(TienCuocTaiXiu[playerid]));
		ShowPlayerDialog(playerid, DIALOG_THEMTIEN_TAIXIU, DIALOG_STYLE_INPUT, "{ff0000}TAI{FFFFFF}/{00ff00}XIU{FFFFFF}", string, "Dong Y", "");
	}
	return 1;
}

stock datcuoc_taixiu(playerid, taixiu) {
	if(taixiu == 0)
		ShowPlayerDialog(playerid, DIALOG_DATCUOC_TAI, DIALOG_STYLE_INPUT, "{ff0000}TAI{FFFFFF}/{00ff00}XIU{FFFFFF}", "{ffe066}>{ffffff} Ban da chon dat cuoc vao ({ff0000}Tai{ffffff}) vui long nhap so tien ban muon dat cuoc vao o ben duoi:", "Dat Cuoc", "Huy Bo");
	else
		ShowPlayerDialog(playerid, DIALOG_DATCUOC_XIU, DIALOG_STYLE_INPUT, "{ff0000}TAI{FFFFFF}/{00ff00}XIU{ffffff}", "{ffe066}>{ffffff} Ban da chon dat cuoc vao ({00ff00}Xiu{ffffff}) vui long nhap so tien ban muon dat cuoc vao o ben duoi:", "Dat Cuoc", "Huy Bo");
	return 1;
}