#include <ysi\y_hooks>
new Text3D:cd;
new kvcd;
new dangchiemdong[MAX_PLAYERS];
new tgcd;
new lockchiemdong;
#define cddialogmain  (8320)
#define CDTT (8321)
#define trogiupcd (8322)
#define cdadst (8323)
#define settgcd (8324)
hook OnGameModeInit()
{
	new playerid;
    cd = CreateDynamic3DTextLabel("{00ff00}Khu Vuc Chiem Dong\n{ffffff}Nhan {ffff00}Y{ffffff} de bat dau chiem dong", COLOR_WHITE, 1776.6453, -2042.3397, 13.5348, 12);
    CreateDynamicPickup(1254, 14, 1776.6453, -2042.3397, 13.5348, .playerid = playerid, .worldid = GetPlayerVirtualWorld(playerid), .interiorid = 0);
   kvcd = GangZoneCreate(1665.0, -2147.0, 1814.0, -2024.0);
   tgcd = 20;
   lockchiemdong = 1;
    return 1;
}

enum chiemdong{
	ttcd,
	ngcd,
}
new CdInfo[chiemdong];

CMD:cd(playerid, params[]) {
	return cmd_chiemdong(playerid, params);
}
CMD:capture(playerid, params[]) {
	return cmd_chiemdong(playerid, params);
}
CMD:chiemdong(playerid, params[])
{
	if(PlayerInfo[playerid][pAdmin] == 0)
	{
		ShowPlayerDialog(playerid, cddialogmain, DIALOG_STYLE_LIST, "CHIEM DONG","Tro Giup\nTrang Thai Chiem Dong", "Chon", "Thoat");
	}
	else
	{
		ShowPlayerDialog(playerid, cddialogmain, DIALOG_STYLE_LIST, "CHIEM DONG","Tro Giup\nTrang Thai Chiem Dong\nAdmin Setting", "Chon", "Thoat");

	}
	return 1;
}




hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[]) {
	if(dialogid == cddialogmain)
	{
	    if(response)
	    {
	        if(listitem == 0)
	        {
			   	new string[12800];
				format(string, sizeof(string), "{ffffff}[{ff0000}!{ffffff}] Di den dia diem chiem dong nhan Y de tien hanh chiem dong ( Thoi gian chiem %d giay )\n{ffffff}[{ff0000}!{ffffff}] Neu ban di qua xa hoac bi ban chet khi dang chiem dong thi se chiem dong that bai\n{ffffff}[{ff0000}!{ffffff}] Vung mau xanh la co nghia la khu vuc chua duoc chiem dong\n{ffffff}[{ff0000}!{ffffff}] Vung mau vang co nghia la dang trong thoi gian tranh chap\n{ffffff}[{ff0000}!{ffffff}] Vung mau do co nghia la khu vuc da duoc chiem dong",tgcd);
				ShowPlayerDialog(playerid, CDTT, DIALOG_STYLE_MSGBOX, "CAPTURE INFO", string, "Dong", "");
			}
			if(listitem == 1)
	        {
			    new string[1280];
				format(string, sizeof(string), "Khu Vuc 1 - Trang Thai : %s",Ttcdd(CdInfo[ttcd]));
				ShowPlayerDialog(playerid, CDTT, DIALOG_STYLE_MSGBOX, "CAPTURE STATUS", string, "Dong", "");
			}
			if(listitem == 2)
	        {
			    ShowPlayerDialog(playerid, cdadst, DIALOG_STYLE_LIST, "CAPTURE ADMIN SETTING","Dong / Mo\nSet Thoi Gian Chiem Dong\nRest Chiem Dong", "Chon", "Huy Bo");
			}
		}
	}
	if(dialogid == cdadst)
	{
	    if(response)
	    {
	        if(listitem == 0)
	        {
			   	if(lockchiemdong == 1)
			   	{
			   		lockchiemdong = 0;
			   		SendClientMessageToAll(COLOR_LIGHTRED, "AdmCmd: He thong chiem dong da duoc mo - Su dung /chiemdong de xem them", GetPlayerNameEx(playerid));
			   		CdInfo[ttcd] = 0;
					new string[1234];
				    format(string, 128, "{00ff00}Khu Vuc Chiem Dong\n{ffffff}Nhan {ffff00}Y{ffffff} de bat dau chiem dong");
					UpdateDynamic3DTextLabelText(cd, -1, string);
					GangZoneShowForAll(kvcd, COLOR_GREEN);
				}
			   	else
			   	{
			   		lockchiemdong = 1;
			   		GangZoneHideForAll(kvcd);
			   		SendClientMessageToAll(COLOR_LIGHTRED, "AdmCmd: He thong chiem dong da duoc khoa - Hay quay lai sau");
			   	}
			}
			if(listitem == 1)
	        {
			   ShowPlayerDialog(playerid, settgcd, DIALOG_STYLE_INPUT, "CAPTURE ADMIN SETTING", "{ffffff}[{ff0000}!{ffffff}] Luu y: thoi gian duoc tinh = giay","Chon","Huy Bo");
			}
			if(listitem == 2)
	        {
				CdInfo[ttcd] = 0;
				new string[1234];
			    format(string, 128, "{00ff00}Khu Vuc Chiem Dong\n{ffffff}Nhan {ffff00}Y{ffffff} de bat dau chiem dong");
				UpdateDynamic3DTextLabelText(cd, -1, string);
				SendClientMessageToAll(COLOR_LIGHTRED, "AdmCmd: He thong chiem dong da duoc Reset - Su dung /chiemdong de xem them");
				GangZoneShowForAll(kvcd, COLOR_GREEN);
			}
		}
	}
	if(dialogid == settgcd) {
		if(response) {
			tgcd = strval(inputtext);
			SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da Set lai thoi gian chiem dong thanh cong");
		}
	}

}
hook OnPlayerUpdate(playerid){
	if(dangchiemdong[playerid] == 1)
	{
		if(!IsPlayerInRangeOfPoint(playerid, 50.0, 1776.6453,-2042.3397,13.5348)) {
			cdthatbai(playerid);
			SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da chiem dong that bai do ban di qua xa khu vuc chiem dong");
		}
	}
	if(CdInfo[ttcd] == 1)
	{
		new string[3456];
		format(string, sizeof(string), "{00ff00}Khu Vuc Chiem Dong\n{ffffff}Nguoi Chiem: {eb1000}%s{ffffff}\nBang Dang: {fff900}%s{ffffff}\nTinh Trang: %s (%d Giay) \nNhan {ffff00}Y{ffffff} de chiem dong lai khu vuc nay", GetPlayerNameEx(CdInfo[ngcd]),FamilyInfo[PlayerInfo[CdInfo[ngcd]][pFMember]][FamilyName],Ttcdd(CdInfo[ttcd]),GetPVarInt(CdInfo[ngcd], "Cdtime"));
		UpdateDynamic3DTextLabelText(cd, -1, string);
	}
	return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
	if(newkeys & KEY_YES) {
		if(IsPlayerInRangeOfPoint(playerid, 3.0, 1776.6453,-2042.3397,13.5348))
		{
			if(PlayerInfo[playerid][pFMember] < INVALID_FAMILY_ID)
			{
					if(lockchiemdong == 1) return SendClientMessage(playerid, COLOR_GREY, "Hien tai he thong chiem dong chua duoc mo - Hay quay lai sau");
					if(GetPVarInt(playerid,"Injured") == 1)
				    {
				        SendClientMessageEx(playerid, COLOR_GRAD1, "Ban khong the chiem dong khi dang bi thuong");
				        return 1;
				    }
				    if(CdInfo[ttcd] == 1){
				    	cdthatbai(CdInfo[ngcd]);
				    	SendClientMessage(CdInfo[ngcd], COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da chiem dong that do bi thuong khi dang chiem dong");
				    }
				    new string[1234];
				    new family = PlayerInfo[playerid][pFMember];
				    if(CdInfo[ttcd] == 2) return SendClientMessage(playerid, COLOR_GREY, "Khu vuc nay bi chiem dong roi");
				    if(dangchiemdong[playerid] == 1) return SendClientMessage(playerid, COLOR_GREY, "Ban hien dang chiem dong roi ban khong the chiem dong them nua");
				    SetPVarInt(playerid, "Cdtime", tgcd);
				    SetTimerEx("Cdtime", 1000, 0, "d", playerid);
				    dangchiemdong[playerid] = 1;
				    GangZoneShowForAll(kvcd, COLOR_YELLOW);
				    CdInfo[ttcd] = 1;
				     CdInfo[ngcd] = playerid;
				    format(string, sizeof(string), "{00ff00}Khu Vuc Chiem Dong\n{ffffff}Nguoi Chiem: {eb1000}%s\n{fff900}Bang Dang: %s{ffffff}\nTinh Trang: %s (%d Giay) \nNhan {ffff00}Y{ffffff} de chiem dong lai khu vuc nay", GetPlayerNameEx(playerid),FamilyInfo[family][FamilyName],Ttcdd(CdInfo[ttcd]),GetPVarInt(playerid, "Cdtime"));
					UpdateDynamic3DTextLabelText(cd, -1, string);
				    format(string, sizeof string, "Nguoi choi %s thuoc bang dang %s dang bat dau chiem dong khu vuc El Corona va khu vuc nay se thuoc ve ho sau %d giay",GetPlayerNameEx(playerid),FamilyInfo[family][FamilyName],tgcd);
				    SendClientMessageToAll(COLOR_WHITE, string);
				    format(string, sizeof string, "[{ff0000}!{ffffff}] Thoi gian chiem dong la %d giay neu trong thoi gian nay ban roi khoi khu vuc hoac bi chet ban se chiem dong that bai",tgcd);
				    SendClientMessage(playerid, COLOR_WHITE, string);
			} else SendClientMessage(playerid, COLOR_GREY, "Ban khong o trong Family / Gangster de co the chiem dong");		
		} 
	}
	return 1;
}

forward Cdtime(playerid);
public Cdtime(playerid)
{
	SetPVarInt(playerid, "Cdtime", GetPVarInt(playerid, "Cdtime")-1);
    new string[1280];
    format(string, sizeof(string), "~n~~n~~n~~n~~n~~n~~n~~n~~n~~w~%d Giay Con Lai", GetPVarInt(playerid, "Cdtime"));
    GameTextForPlayer(playerid, string, 1100, 3);
	if(GetPVarInt(playerid, "Cdtime") > 0) SetTimerEx("Cdtime", 1000, 0, "d", playerid);
    if(GetPVarInt(playerid, "Cdtime") <= 0)
    {
    	if(dangchiemdong[playerid] == 0) return 1;
    	DeletePVar(playerid, "Cdtime");
        DeletePVar(playerid, "Cdtime");
        dangchiemdong[playerid] = 0;
        cdthanhcong(playerid);
    }
	return 1;
}


hook OnPlayerDeath(playerid, killerid, reason) {
	if(dangchiemdong[playerid] == 1)
	{
		cdthatbai(playerid);
		SendClientMessage(playerid, COLOR_GREY, "Ban da chiem dong that bai vi ban da chet khi dang chiem dong");
	}
}

cdthatbai(playerid)
{
	//SendClientMessage(playerid, COLOR_RED, "ban da that bai trong viec chiem dong -_-");
	DeletePVar(playerid, "Cdtime");
    DeletePVar(playerid, "Cdtime");
    CdInfo[ttcd] = 0;
    new string[1234];
    format(string, 128, "{00ff00}Khu Vuc Chiem Dong\n{ffffff}Nhan {ffff00}Y{ffffff} de bat dau chiem dong");
	UpdateDynamic3DTextLabelText(cd, -1, string);
    dangchiemdong[playerid] = 0;
    GangZoneShowForAll(kvcd, COLOR_GREEN);
	return 1;
}

cdthanhcong(playerid)
{
	new family = PlayerInfo[playerid][pFMember];
					// Update3DTextLabelText(cd, COLOR_WHITE,"da chiem dong");
	new string[1280];
		CdInfo[ttcd] = 2;
	format(string, 128, "{00ff00}Khu vuc chiem dong\n{ffffff}Nguoi Chiem:{eb1000}%s{ffffff}\nBang Dang: {fff900}%s{ffffff}\nTinh Trang: {eb1000}%s", GetPlayerNameEx(playerid),FamilyInfo[family][FamilyName],Ttcdd(CdInfo[ttcd]));
	UpdateDynamic3DTextLabelText(cd, -1, string);
	GangZoneShowForAll(kvcd, COLOR_RED);
	PlayerInfo[playerid][pCash] += 20000;
	PlayerInfo[playerid][pPot] += 5;
	PlayerInfo[playerid][pCrack] += 3;
	PlayerInfo[playerid][pBanve] += 10;
	SendClientMessage(playerid, COLOR_WHITE, "Chuc mung ban da chiem dong thanh cong khu vuc El Corona va nhan duoc $20000 va 5 Pot 3 Crack va 10 Ban Ve");
	format(string, sizeof string, "[{ff0000}!{ffffff}] Bang dang %s da chiem dong thanh cong khu vuc El Corona",FamilyInfo[family][FamilyName]);
	SendClientMessageToAll(COLOR_WHITE, string);
	return 1;
}

stock Ttcdd(i) {
    new name[1280];
    if(i == 0) name = "{1aa400}Chua Bi Chiem";
    else if(i == 1) name = "{ca9600}Dang Bi Chiem";
    else if(i == 2) name = "{ff0000}Da Bi Chiem";
    return name;
}
 

hook OnPlayerDisconnect(playerid) {
	dangchiemdong[playerid] = 0;
	return 1;
}

task rscd[10800000]()
{
	CdInfo[ttcd] = 0;
	new string[1234];
    format(string, 128, "{00ff00}Khu Vuc Chiem Dong\n{ffffff}Nhan {ffff00}Y{ffffff} de bat dau chiem dong");
	UpdateDynamic3DTextLabelText(cd, -1, string);
	SendClientMessageToAll(COLOR_LIGHTRED, "AdmCmd: He thong chiem dong da duoc Reset - Su dung /chiemdong de xem them");
	GangZoneShowForAll(kvcd, COLOR_GREEN);
	return 1;
}