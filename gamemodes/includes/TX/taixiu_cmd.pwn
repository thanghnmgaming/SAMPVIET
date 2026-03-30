#include <YSI\y_hooks>

CMD:locktaixiu(playerid, params[]) {
	if(PlayerInfo[playerid][pAdmin] < 99999) return 1;
	if(LockTaiXiu == 0) {
        LockTaiXiu = 1;
        khoaDatCuocTX = 0;

        new string[1280];
        format(string, sizeof(string), "AdmCmd: Admin %s da khoa he thong [TAI/XIU]", GetPlayerNameEx(playerid));
        SendClientMessageToAll(COLOR_LIGHTRED, string);
    }else {
        LockTaiXiu = 0;
        khoaDatCuocTX = 0;

        new string[1280];
        format(string, sizeof(string), "AdmCmd: Admin %s da mo khoa he thong [TAI/XIU] - Su dung /taixiu de tham gia", GetPlayerNameEx(playerid));
        SendClientMessageToAll(COLOR_LIGHTRED, string);

        new log[1280];
        format(log,sizeof(log), "%s da mo khoa he thong [TAI/XIU]", GetPlayerNameEx(playerid));
        Log("logs/locktaixiu.log", log);
    }
	return 1;
}

CMD:edittaixiu(playerid, params[]) {
	if(PlayerInfo[playerid][pAdmin] >= 99999)
 	{
		new chon[32];
	    if(sscanf(params, "s[32]", chon))
		{
			SendClientMessageEx(playerid, COLOR_GREY, "SU DUNG: /edittaixiu [chon]");
			SendClientMessageEx(playerid, COLOR_GREY, "CHON: Tai - Xiu - Ngaunhien - Thang - Thua");
			return 1;
		}
		else if(strcmp(chon,"tai",true) == 0)
		{
	        HeThongTaiXiu = 1;
	        new string[1280];
	        format(string, sizeof(string), "{FFFFFF}[{ff0000}!{FFFFFF}] Ban da chon phien tai xiu (%d) se la : {ff0000}Tai{FFFFFF}", Phientaixiu);
	        SendClientMessageEx(playerid, -1,string);
		}
		else if(strcmp(chon,"xiu",true) == 0)
		{
	        HeThongTaiXiu = 2;
	        new string[1280];
	        format(string, sizeof(string), "{FFFFFF}[{ff0000}!{FFFFFF}] Ban da chon phien tai xiu (%d) se la : {00ff00}Xiu{FFFFFF}", Phientaixiu);
	        SendClientMessageEx(playerid, -1,string);
		}
		else if(strcmp(chon,"ngaunhien",true) == 0)
		{
	        HeThongTaiXiu = 0;
	        SendClientMessageEx(playerid, -1,"{FFFFFF}[{ff0000}!{FFFFFF}] Ban da chon phien tai xiu (%d) se la : {ffff00}Ngau Nhien{FFFFFF}", Phientaixiu);
		}
		else if(strcmp(chon,"thang",true) == 0)
		{
	        HeThongTaiXiu = 3;
	        SendClientMessageEx(playerid, -1,"{FFFFFF}[{ff0000}!{FFFFFF}] Ban da chon phien tai xiu (%d) se la : {ffff00}Ben nao nhieu tien cuoc se Winner{FFFFFF}", Phientaixiu);
		}
		else if(strcmp(chon,"thua",true) == 0)
		{
	        HeThongTaiXiu = 4;
	        SendClientMessageEx(playerid, -1,"{FFFFFF}[{ff0000}!{FFFFFF}] Ban da chon phien tai xiu (%d) se la : {ffff00}Ben nao it tien cuoc se Winner{FFFFFF}", Phientaixiu);
		}
	}
	else SendClientMessageEx(playerid, COLOR_GREY, "Lenh khong ton tai");
	return 1;
}

CMD:tx(playerid, params[]) {
    return cmd_taixiu(playerid, params);
}
CMD:taixiu(playerid, params[]) 
{
	if(LockTaiXiu == 1) {
		SendClientMessageEx(playerid, -1, "{ffe066}[!]{FFFFFF} Hien tai he thong tai xiu chua duoc mo - Hay quay lai sau");
		return 1;
	}
	ShowPlayerDialog(playerid, DIALOG_TAIXIU, DIALOG_STYLE_LIST, "{ff0000}TAI{FFFFFF}/{00ff00}XIU{FFFFFF}", "{ffe066}>{FFFFFF} Thong Tin Phien Tai Xiu Hien Tai\n{ffe066}>{FFFFFF} Danh Sach Nguoi Dat Cuoc Tai Xiu\n{ffe066}>{FFFFFF} Xem Lich Su Phien Tai Xiu\n-------------------------------------\n{ff0000}>{ffe066} Dat Cuoc Tai Xiu\n{FFFFFF}-------------------------------------", "Chon", "Thoat");
	return 1;
}
