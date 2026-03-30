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
    cd = CreateDynamic3DTextLabel("{fff900} KHU VUC CHIEM DONG\n{eb1000}VUI LONG NHAN PHIM\n{54b800}Y De CHIEM DONG", COLOR_WHITE, 1882.9307,-2035.7571,13.4297, 12); //1
    CreateDynamicPickup(1254, 14, 1882.9307,-2035.7571,13.4297, .playerid = playerid, .worldid = GetPlayerVirtualWorld(playerid), .interiorid = 0);
    cd = CreateDynamic3DTextLabel("{fff900} KHU VUC CHIEM DONG\n{eb1000}VUI LONG NHAN PHIM\n{54b800}Y De CHIEM DONG", COLOR_WHITE, 2305.3535,-1438.5059,23.9925, 12); //1
    CreateDynamicPickup(1254, 14, 2305.3535,-1438.5059,23.9925, .playerid = playerid, .worldid = GetPlayerVirtualWorld(playerid), .interiorid = 0);
    cd = CreateDynamic3DTextLabel("{fff900} KHU VUC CHIEM DONG\n{eb1000}VUI LONG NHAN PHIM\n{54b800}Y De CHIEM DONG", COLOR_WHITE, 2322.5388,-1998.2255,13.5496, 12); //1
    CreateDynamicPickup(1254, 14, 2322.5388,-1998.2255,13.5496, .playerid = playerid, .worldid = GetPlayerVirtualWorld(playerid), .interiorid = 0);
   kvcd = GangZoneCreate(-1991.181884, 418.554351, -1841.374755, 505.975799);
   tgcd = 20;
   lockchiemdong = 3;
    return 1;
}

enum chiemdong{
	ttcd,
	ngcd,
}
new CdInfo[chiemdong];


CMD:cd(playerid, params[])
{
	if(PlayerInfo[playerid][pAdmin] == 99999)
	{
		ShowPlayerDialog(playerid, cddialogmain, DIALOG_STYLE_LIST, "MENU CHIEM DONG","Tro giup\nTrang Thai Chiem Dong", "chon", "huy bo");
	}
	else
	{
		ShowPlayerDialog(playerid, cddialogmain, DIALOG_STYLE_LIST, "MENU CHIEM DONG","Tro giup\nTrang Thai Chiem Dong\nADMIN SETTING", "chon", "huy bo");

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
				format(string, sizeof(string), "Cach chiem dong la den vi tri chiem dong\nSau do nhan Y de chiem dong ( cho trong thoi gian %d giay )\nLuu y neu roi xa khu vuc chiem dong, chet hoac bi nguoi khac chiem se that bai\nvung mau xanh la co nghia la chua chiem dong\nvung mau vang co nghia dang trong thoi gian tranh chap\nvung mau do co nghia la da duoc chiem dong",tgcd);
				ShowPlayerDialog(playerid, CDTT, DIALOG_STYLE_MSGBOX, "Thong tin CHIEM DONG", string, "Dong", "");
			}
			if(listitem == 1)
	        {
			    new string[1280];
				format(string, sizeof(string), "KHU VUC 1 : TRANG THAI : %s.",Ttcdd(CdInfo[ttcd]));
				ShowPlayerDialog(playerid, CDTT, DIALOG_STYLE_MSGBOX, "Thong tin CHIEM DONG", string, "Dong", "");
			}
			if(listitem == 2)
	        {
			    ShowPlayerDialog(playerid, cdadst, DIALOG_STYLE_LIST, "MENU CHIEM DONG ADMIIN","DONG/MO\nSET Thoi gian Chiem Donng\nRESET Chiem Dong", "chon", "huy bo");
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
			   		SendClientMessageToAll(COLOR_RED, "Chiem Dong Da Duoc Mo Va Reset hay Den de chiem Dong ( /cd de tim hieu )");
			   		CdInfo[ttcd] = 0;
					new string[1234];
				    format(string, 128, "{fff900} KHU VUC CHIEM DONG\n{eb1000}VUI LONG NHAN PHIM\n{54b800}Y De chiem dong");
					UpdateDynamic3DTextLabelText(cd, -1, string);
					GangZoneShowForAll(kvcd, COLOR_GREEN);
				}
			   	else
			   	{
			   		lockchiemdong = 1;
			   		GangZoneHideForAll(kvcd);
			   		SendClientMessageToAll(COLOR_RED, "Chiem Dong Da Duoc Dong Lai ( /cd de tim hieu )");
			   	}
			}
			if(listitem == 1)
	        {
			   ShowPlayerDialog(playerid, settgcd, DIALOG_STYLE_INPUT, "Nhap thoi gian chiem dong", "tinh = giay","Chon","Huy bo");
			}
			if(listitem == 2)
	        {
				CdInfo[ttcd] = 0;
				new string[1234];
			    format(string, 128, "{fff900} KHU VUC CHIEM DONG\n{eb1000}VUI LONG NHAN PHIM\n{54b800}Y De chiem dong");
				UpdateDynamic3DTextLabelText(cd, -1, string);
				SendClientMessageToAll(COLOR_RED, "CHIEM DONG DA DUOC RESET LAI CAC GANGTER HAY DEN DE CHIEM DIA BAN CUA MINH !!!");
				GangZoneShowForAll(kvcd, COLOR_GREEN);
			}
		}
	}
	if(dialogid == settgcd) {
		if(response) {
			tgcd = strval(inputtext);
			SendClientMessage(playerid, COLOR_WHITE, "da set thanh cong");
		}
	}

}
hook OnPlayerUpdate(playerid){
	if(dangchiemdong[playerid] == 1)
	{
		if(!IsPlayerInRangeOfPoint(playerid, 50.0, 1882.9307,-2035.7571,13.4297)) {
			cdthatbai(playerid);
			SendClientMessage(playerid, COLOR_RED, "ban da that bai do di qua xa");
		}
	}
	if(CdInfo[ttcd] == 1)
	{
		new string[3456];
		format(string, sizeof(string), "NGUOI CHIEM DONG : {eb1000}%s\n{fff900}GANG : %s\ntinh trang : %s (%d giay) \n{eb1000} HAY NHAN [Y] DE CHIEM DONG LAI VI TRI NAY", GetPlayerNameEx(CdInfo[ngcd]),FamilyInfo[PlayerInfo[CdInfo[ngcd]][pFMember]][FamilyName],Ttcdd(CdInfo[ttcd]),GetPVarInt(CdInfo[ngcd], "Cdtime"));
		UpdateDynamic3DTextLabelText(cd, -1, string);
	}
	return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
	if(newkeys & KEY_YES) {
		if(IsPlayerInRangeOfPoint(playerid, 3.0, 1882.9307,-2035.7571,13.4297))
		{
			if(PlayerInfo[playerid][pFMember] < INVALID_FAMILY_ID)
			{
					if(lockchiemdong == 1) return SendClientMessage(playerid, COLOR_WHITE, "hien tai chiem dong chua mo");
					if(GetPVarInt(playerid,"Injured") == 1)
				    {
				        SendClientMessageEx(playerid, COLOR_GRAD1, " Ban khong the chiem dong khi dang bi thuong!");
				        return 1;
				    }
				    if(CdInfo[ttcd] == 1){
				    	cdthatbai(CdInfo[ngcd]);
				    	SendClientMessage(CdInfo[ngcd], COLOR_RED, "ban da that bai do da bi nguoi khac chiem");
				    }
				    new string[1234];
				    new family = PlayerInfo[playerid][pFMember];
				    if(CdInfo[ttcd] == 2) return SendClientMessage(playerid, COLOR_RED, "khu vuc nay da bi chiem dong");
				    if(dangchiemdong[playerid] == 1) return SendClientMessage(playerid, COLOR_RED, "ban dang chiem dong");
				    SetPVarInt(playerid, "Cdtime", tgcd);
				    SetTimerEx("Cdtime", 1000, 0, "d", playerid);
				    dangchiemdong[playerid] = 1;
				    GangZoneShowForAll(kvcd, COLOR_YELLOW);
				    CdInfo[ttcd] = 1;
				     CdInfo[ngcd] = playerid;
				    format(string, sizeof(string), "NGUOI CHIEM DONG : {eb1000}%s\n{fff900}GANG : %s\ntinh trang : %s (%d giay) \n{eb1000} HAY NHAN [Y] DE CHIEM DONG LAI VI TRI NAY", GetPlayerNameEx(playerid),FamilyInfo[family][FamilyName],Ttcdd(CdInfo[ttcd]),GetPVarInt(playerid, "Cdtime"));
					UpdateDynamic3DTextLabelText(cd, -1, string);
				    format(string, sizeof string, "GANG : %s / NGUOI CHIEM %s DA CHIEM DONG HAY DEN DE TRANH CHAP ( %ds )",FamilyInfo[family][FamilyName],GetPlayerNameEx(playerid),tgcd);
				    SendClientMessageToAll(COLOR_RED, string);
				    format(string, sizeof string, "thoi gian chiem dong la %ds trong khoang thoi gian nay vui long k roi khoi noi nay va neu chet se that bai",tgcd);
				    SendClientMessage(playerid, COLOR_GRAD1, string);
			} else SendClientMessage(playerid, -1, "ban khong co o trong gang nao.");		
		} 
	}
	return 1;
}

forward Cdtime(playerid);
public Cdtime(playerid)
{
	SetPVarInt(playerid, "Cdtime", GetPVarInt(playerid, "Cdtime")-1);
    new string[1280];
    format(string, sizeof(string), "~n~~n~~n~~n~~n~~n~~n~~n~~n~~w~%d giay con lai", GetPVarInt(playerid, "Cdtime"));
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
		SendClientMessage(playerid, COLOR_RED, "ban da that bai do da  chet");
	}
}

cdthatbai(playerid)
{
	//SendClientMessage(playerid, COLOR_RED, "ban da that bai trong viec chiem dong -_-");
	DeletePVar(playerid, "Cdtime");
    DeletePVar(playerid, "Cdtime");
    CdInfo[ttcd] = 0;
    new string[1234];
    format(string, 128, "{fff900} KHU VUC CHIEM DONG\n{eb1000}VUI LONG NHAN PHIM\n{54b800}Y De chiem dong");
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
	format(string, 128, "NGUOI CHIEM DONG : {eb1000}%s\n{fff900}GANG : %s\n{eb1000}TRANG THAI : %s.", GetPlayerNameEx(playerid),FamilyInfo[family][FamilyName],Ttcdd(CdInfo[ttcd]));
	UpdateDynamic3DTextLabelText(cd, -1, string);
	GangZoneShowForAll(kvcd, COLOR_RED);
	SendClientMessage(playerid, COLOR_WHITE, "chiem dong thanh cong");
	format(string, sizeof string, "GANG : %s DA THANH CONG CHIEM DONG KHU VUC 1",FamilyInfo[family][FamilyName]);
	SendClientMessageToAll(COLOR_RED, string);
	return 1;
}

stock Ttcdd(i) {
    new name[1280];
    if(i == 0) name = "{1aa400}Chua Bi Chiem";
    else if(i == 1) name = "{ca9600}Dang Tranh Chap";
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
    format(string, 128, "{fff900} KHU VUC CHIEM DONG\n{eb1000}VUI LONG NHAN PHIM\n{54b800}Y De chiem dong");
	UpdateDynamic3DTextLabelText(cd, -1, string);
	SendClientMessageToAll(COLOR_RED, "CHIEM DONG DA DUOC RESET LAI CAC GANGTER HAY DEN DE CHIEM DIA BAN CUA MINH !!!");
	GangZoneShowForAll(kvcd, COLOR_GREEN);
	return 1;
}
