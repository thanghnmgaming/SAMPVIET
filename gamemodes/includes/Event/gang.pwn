#include <YSI\y_hooks>
#define		Gang_Main   	0
#define		Gang_Main2    	1
#define		Gang_Main3    	2
#define		Gang_Main4    	3
//#define		DIALOG_VitriCD 18530
#define		DIALOG_GMaTuy  18531

new Text:TDE_Gang[7];
new Text:TDE_Gang_M1[MAX_FAMILY];
new Text:TDE_Gang_M2[MAX_FAMILY];
new Text:TDE_Gang_M3[MAX_FAMILY];
new Text:TDE_Gang_M4[MAX_FAMILY];
new Text:TDE_Gang_Tog[MAX_FAMILY];

enum CDInfo
{
	cd_Name[32],
	cd_Load,
	Float:cd_X,
	Float:cd_Y,
	Float:cd_Z,
	cd_FOw,
	cd_POw,
	Text3D:cd_Text,
	cd_Time,
}
enum MTInfo
{
	mtLoad,
    mtPot,
	mtCrack,
	mtSkin,
	Float:mt_X,
	Float:mt_Y,
	Float:mt_Z,
	Float:mt_R,
	mtTime,
 	Text3D:mtText,
}

new CD_GangZ[4];
new CD_Obj[4];
new Text3D:TopCD;
new NPC_MaTuy[20];
new MaTuyInfo[20][MTInfo] = {
{ 0, 0, 0, 140, -2612.0427, 720.2148, 28.1152, 276.0017,0},
{ 0, 0, 0, 55, -2400.9380,803.0362,35.1797,11.8824,0},
{ 0, 0, 0, 63, -2494.6094,1085.6802,55.7266,0.8923,0},
{ 0, 0, 0, 64, -2612.1250,982.3485,78.2725,265.9748,0},
{ 0, 0, 0, 75, -2745.4807,872.4846,66.1423,93.6398,0},
{ 0, 0, 0, 87, -2856.5176,477.1618,4.3167,268.4810,0},
{ 0, 0, 0, 90, -2814.3494,161.3484,7.1797,274.1211,0},
{ 0, 0, 0, 92, -2556.5220,174.6121,4.8523,93.6394,0},
{ 0, 0, 0, 138, -2601.4495,401.0585,11.7745,96.1460,0},
{ 0, 0, 0, 139, -2233.7183,736.5132,49.4141,180.4570,0},
{ 0, 0, 0, 2, -2748.8923,200.7957,7.0907,87.8505,0},
{ 0, 0, 0, 4, -2658.8120,-165.7005,4.1334,275.6139,0},
{ 0, 0, 0, 22, -2109.8242,-4.4336,35.3203,98.4251,0},//
{ 0, 0, 0, 104, -2214.3970,11.8663,35.3203,359.1062,0},
{ 0, 0, 0, 121, -2191.4392,453.4707,35.1642,87.7570,0},
{ 0, 0, 0, 181, -1956.1165,789.3832,55.7246,358.4329,0},
{ 0, 0, 0, 280, -1783.8961,694.2351,35.1719,177.9512,0},
{ 0, 0, 0, 252, -1657.4913,790.2919,18.0216,359.3495,0},
{ 0, 0, 0, 291, -1739.4039,1235.4000,7.5469,334.7643,0},
{ 0, 0, 0, 292, -2043.5865,1001.9685,54.6771,1.5661,0}
};

new CD_Gang[4][CDInfo] = {
{"Kho Vat Lieu", 0, -1438.0212,-567.2477,14.1484,255,255},
{"Kho Ma Tuy", 0, -2459.6685,-128.6647,25.8627,255,255},
{"Kho Vang", 0, -777.1050,1556.9137,27.1172,255,255},
{"Kho Vu Khi", 0, -2517.5098,1216.3612,37.4283,255,255}
};
enum floginfo
{
	f_Log1[128],
	f_Log2[128],
	f_Log3[128],
	f_Log4[128],
	f_Log5[128],
	f_Log6[128],
	f_Log7[128],
	f_Log8[128],
	f_Log9[128],
	f_Log10[128],
	f_Log11[128],
	f_Log12[128],
	f_Log13[128],
	f_Log14[128],
	f_Log15[128],
	f_Log16[128],
	f_Log17[128],
	f_Log18[128],
}
new f_log[17][floginfo];

stock LogGang(f,string[])
{
	new ftring[1024];
	format(f_log[f][f_Log18],128,"%s",f_log[f][f_Log17]);
	format(f_log[f][f_Log17],128,"%s",f_log[f][f_Log16]);
	format(f_log[f][f_Log16],128,"%s",f_log[f][f_Log15]);
	format(f_log[f][f_Log15],128,"%s",f_log[f][f_Log14]);
	format(f_log[f][f_Log14],128,"%s",f_log[f][f_Log13]);
	format(f_log[f][f_Log13],128,"%s",f_log[f][f_Log12]);
	format(f_log[f][f_Log12],128,"%s",f_log[f][f_Log11]);
	format(f_log[f][f_Log11],128,"%s",f_log[f][f_Log10]);
	format(f_log[f][f_Log10],128,"%s",f_log[f][f_Log9]);
	format(f_log[f][f_Log9],128,"%s",f_log[f][f_Log8]);
	format(f_log[f][f_Log8],128,"%s",f_log[f][f_Log7]);
	format(f_log[f][f_Log7],128,"%s",f_log[f][f_Log6]);
	format(f_log[f][f_Log6],128,"%s",f_log[f][f_Log5]);
	format(f_log[f][f_Log5],128,"%s",f_log[f][f_Log4]);
	format(f_log[f][f_Log4],128,"%s",f_log[f][f_Log3]);
	format(f_log[f][f_Log3],128,"%s",f_log[f][f_Log2]);
	format(f_log[f][f_Log2],128,"%s",f_log[f][f_Log1]);
	format(f_log[f][f_Log1],128,"%s",string);
	
	format(ftring, 1024,"%s~n~%s~n~%s~n~%s~n~%s~n~%s~n~%s~n~%s~n~%s~n~%s~n~%s~n~%s~n~%s~n~%s~n~%s~n~%s~n~%s~n~%s",f_log[f][f_Log1],f_log[f][f_Log2],f_log[f][f_Log3],f_log[f][f_Log4],f_log[f][f_Log5],f_log[f][f_Log6],f_log[f][f_Log7],f_log[f][f_Log8],f_log[f][f_Log9],f_log[f][f_Log10],
	f_log[f][f_Log11],f_log[f][f_Log12],f_log[f][f_Log13],f_log[f][f_Log14],f_log[f][f_Log15],f_log[f][f_Log16],f_log[f][f_Log17],f_log[f][f_Log18]);
	
    TextDrawSetString(TDE_Gang_Tog[f], ftring);
}
stock GetGangZ(playerid,CD)
{
    new Float:x, Float:y, Float:z;
	GetPlayerPos(playerid, x, y, z);
	if(x < CD_Gang[CD][cd_X]-60 || x > CD_Gang[CD][cd_X]+60 || y < CD_Gang[CD][cd_Y]-60 || y > CD_Gang[CD][cd_Y]+60)
	{
	    CD_Gang[CD][cd_FOw] = 255;
	    CD_Gang[CD][cd_POw] = 255;
	    CD_Gang[CD][cd_Load] = 1;
	    CD_Gang[CD][cd_Time] = 0;
	    new string[512];
		format(string,128,"{FFFFFF}%s\n{FFFF00}San Sang Chiem Dong\n{00FF00}Gangster chiem dong: {CC33FF}None",CD_Gang[CD][cd_Name]);
	    UpdateDynamic3DTextLabelText(CD_Gang[CD][cd_Text], COLOR_LIGHTBLUE, string);
	    SetPlayerToTeamColor(playerid);
	    GangZoneStopFlashForAll(CD_GangZ[CD]);
	    SendClientMessageEx(playerid, -1, "{FF0000}HE THONG{FFFFFF}: Ban da roi khoi pham vi chiem dong");
	}
	else
	{
        CD_Gang[CD][cd_Time]--;
        new fam = CD_Gang[CD][cd_FOw],string[512];
		format(string,128,"{FFFFFF}%s\n{00FF00}Dang Chiem Dong\n{FFFFFF}Gangter chiem dong: {CC33FF}%s\n{FFFFFF}Time:{FFCC00} %s",CD_Gang[CD][cd_Name],FamilyInfo[fam][FamilyName],format_time(CD_Gang[CD][cd_Time]));
    	UpdateDynamic3DTextLabelText(CD_Gang[CD][cd_Text], COLOR_LIGHTBLUE, string);
	}
}
stock ResetVNHN(f)
{
	new year, month, day;
	getdate(year, month, day);
	if(FamilyInfo[f][fNVHN] != day)
	{
	    FamilyInfo[f][fNVHN] = day;
	    FamilyInfo[f][FamilyGMT] = 0;
	    FamilyInfo[f][FamilyGVK] = 0;
	    FamilyInfo[f][FamilyGCD] = 0;
	}
}
stock ResetCD(CD)
{
    if(CD_Gang[CD][cd_Load] == 2)
	{
		GangZoneStopFlashForAll(CD_GangZ[CD]);
	}
	if(CD_Gang[CD][cd_Load] == 3)
	{
		GangZoneShowForAll(CD_GangZ[CD],COLOR_RED);
	}
	CD_Gang[CD][cd_FOw] = 255;
    CD_Gang[CD][cd_POw] = 255;
    CD_Gang[CD][cd_Load] = 1;
    CD_Gang[CD][cd_Time] = 0;
    new string[512];
	format(string,128,"{ffffff}%s\n{FFFF00}San Sang Chiem Dong\n{00FF00}Gangster chiem dong: {CC33FF}None",CD_Gang[CD][cd_Name]);
    UpdateDynamic3DTextLabelText(CD_Gang[CD][cd_Text], COLOR_LIGHTBLUE, string);
}
stock HideGangTextDraw(playerid)
{
    new fam = PlayerInfo[playerid][pFMember];
    for(new i; i < 7; i++)
    {
        TextDrawHideForPlayer(playerid,TDE_Gang[i]);
    }
    TextDrawHideForPlayer(playerid,TDE_Gang_M1[fam]);
    TextDrawHideForPlayer(playerid,TDE_Gang_M2[fam]);
    TextDrawHideForPlayer(playerid,TDE_Gang_M3[fam]);
    TextDrawHideForPlayer(playerid,TDE_Gang_M4[fam]);
    TextDrawHideForPlayer(playerid,TDE_Gang_Tog[fam]);
    CancelSelectTextDraw(playerid);
}
stock ShowGangTextDraw(playerid,sType)
{
	new string[1024];
    HideGangTextDraw(playerid);
	new fam = PlayerInfo[playerid][pFMember];
	for(new i; i < 7; i++)
    {
        TextDrawShowForPlayer(playerid,TDE_Gang[i]);
    }
    TextDrawShowForPlayer(playerid,TDE_Gang_Tog[fam]);
	switch(sType)
	{
	    case Gang_Main:
		{

		    format(string, 1024, "%s (F %d)~n~Quan ly : ~r~%s~w~~n~Thanh vien : %d~n~Bank : $ %s~n~Cash : $ %s~n~Pot : %d~n~Crack : %d~n~Vat Lieu : %d~n~Diem Hoat Dong : %d~n~\
											~r~Motd~n~[1]%s~n~[2]%s~n~[3]%s~n~~b~PayDay : %s$       ( Diem Hoat Dong )",
											FamilyInfo[fam][FamilyName],
											fam,FamilyInfo[fam][FamilyLeader],
											FamilyInfo[fam][FamilyMembers],
											number_format(FamilyInfo[fam][FamilyBank]),
											number_format(FamilyInfo[fam][FamilyCash]),
											FamilyInfo[fam][FamilyPot],
											FamilyInfo[fam][FamilyCrack],
											FamilyInfo[fam][FamilyMats],
											FamilyInfo[fam][FamilyDCD],
											FamilyMOTD[fam][0],FamilyMOTD[fam][1],FamilyMOTD[fam][2],
											number_format(FamilyInfo[fam][FamilyDCD]));
    		TextDrawSetString(TDE_Gang_M1[fam], string);
		    TextDrawShowForPlayer(playerid,TDE_Gang_M1[fam]);

		}
		case Gang_Main2:
		{
		    format(string, sizeof(string), "Giao Ma Tuy ~r~%d/20~w~ (+30)~n~~n~Trom Xang ~r~%d/500~w~  (+1)~n~~n~Chiem Dong Khu Vuc ~r~%d/4~w~  (+1.000)",
			FamilyInfo[fam][FamilyGMT],FamilyInfo[fam][FamilyGVK],FamilyInfo[fam][FamilyGCD]);
		    TextDrawSetString(TDE_Gang_M2[fam], string);
		    TextDrawShowForPlayer(playerid,TDE_Gang_M2[fam]);
		}
		case Gang_Main3:
		{
		    new tt[4][64];
		    for(new CD; CD < 4; CD++)
		    {
		        switch(CD_Gang[CD][cd_Load])
		        {
		            case 0: tt[CD] = "~r~Chua Xuat Hien~w~";
		            case 1: tt[CD] = "~b~Da Xuat Hien~w~";
		            case 2: tt[CD] = "~g~Dang Bi Chiem Dong~w~";
		            case 3: tt[CD] = "~y~Chiem Dong Thanh Cong~w~";
		        }
		    }
		    format(string, sizeof(string), "---~n~%s~n~Trang Thai: %s~n~Time Xuat Hien: 19h~n~---~n~%s~n~Trang Thai: %s~n~Time Xuat Hien: 20h~n~---~n~%s~n~Trang Thai: %s~n~Time Xuat Hien: 21h~n~---~n~%s~n~Trang Thai: %s~n~Time Xuat Hien: 22h",
			CD_Gang[0][cd_Name],tt[0],CD_Gang[1][cd_Name],tt[1],CD_Gang[2][cd_Name],tt[2],CD_Gang[3][cd_Name],tt[3]);
		    TextDrawSetString(TDE_Gang_M3[fam], string);
		    TextDrawShowForPlayer(playerid,TDE_Gang_M3[fam]);
		}
		case Gang_Main4:
		{
		    foreach(new i: Player)
			{
		        if(PlayerInfo[i][pFMember] == fam)
		        {
		            format(string, sizeof(string), "%s~n~%s ~r~(Rank %d)~w~",string,GetPlayerNameEx(i),PlayerInfo[i][pRank]);
		        }
		    }
		    TextDrawSetString(TDE_Gang_M4[fam], string);
		    TextDrawShowForPlayer(playerid,TDE_Gang_M4[fam]);
		}
	}
	SelectTextDraw(playerid, 0x999999FF);
}
stock DestroyNPC_MaTuy(i)
{
    DestroyActor(NPC_MaTuy[i]);
    MaTuyInfo[i][mtLoad] = 0;
    MaTuyInfo[i][mtTime] = 300;
    DestroyDynamic3DTextLabel(MaTuyInfo[i][mtText]);
}
stock CreateNPC_MaTuy(i)
{
    NPC_MaTuy[i] = CreateActor(MaTuyInfo[i][mtSkin], MaTuyInfo[i][mt_X], MaTuyInfo[i][mt_Y], MaTuyInfo[i][mt_Z], MaTuyInfo[i][mt_R]); //
    MaTuyInfo[i][mtLoad] = 1;
    MaTuyInfo[i][mtPot] = random(3) + 1;
    MaTuyInfo[i][mtCrack] = random(3) + 1;
    MaTuyInfo[i][mtText] = CreateDynamic3DTextLabel("{f4ed45}Con Nghien\n{FFFFFF}((An {FF0000}Y {FFFFFF}vao NPC de tuong tac))",COLOR_RED,MaTuyInfo[i][mt_X], MaTuyInfo[i][mt_Y], MaTuyInfo[i][mt_Z],6.0);
}
stock CheckBXH()
{
    new Cache:Result, namef[64], dcd, String[2000], string1[2000];
    
    Result = mysql_query(MainPipeline, "SELECT `DCD`, `Name` FROM `families` ORDER BY `DCD` DESC LIMIT 3");
    if(cache_num_rows())
	{
        for(new i = 0; i < cache_num_rows(); ++ i)
		{
			cache_get_field_content(i, "Name", namef);
			dcd = cache_get_field_content_int(i, "DCD");

			format(String, sizeof(String), "{ffffff}Diem %d: {CC33FF}%s{ffffff}\n", dcd,namef);
			strcat(string1, String, sizeof(string1));
		}
	}
	format(String, sizeof(String), "{FFFF00}Diem Chiem Dong Gangster\n\n{ffffff}%s", string1);
	cache_delete(Result);
	UpdateDynamic3DTextLabelText(TopCD, COLOR_LIGHTBLUE, String);
}
CMD:resetdcd(playerid, params[])
{
	if(PlayerInfo[playerid][pAdmin] == 99999)
	{
	    for(new i; i < MAX_FAMILY; i++)
	    {
	        FamilyInfo[i][FamilyDCD] = 0;
	        SaveFamily(i);
	    }
	    UpdateDynamic3DTextLabelText(TopCD, COLOR_LIGHTBLUE, "{FFFF00}Diem Chiem Dong Gangster\n\n{ffffff}Diem 0: {CC33FF}None\n{ffffff}Diem 0: {CC33FF}None\n{ffffff}Diem 0: {CC33FF}None{ffffff}");
	    SendClientMessageEx(playerid, -1, "{FF0000}HE THONG{ffffff}: Ban da thiet lap lai tat ca diem chiem dong thanh 0");
	}
	else
	{
	    SendClientMessageEx(playerid, -1, "{FF0000}HE THONG{ffffff}: Ban khong du quyen han dung lenh nay");
	}
	return 1;
}
CMD:open1(playerid, params[])
{
    if(PlayerInfo[playerid][pAdmin] < 99999) return SendClientMessageEx(playerid, -1, "{FF0000}HE THONG{ffffff}: Ban khong du quyen han dung lenh nay");
	new string[256];
    format(string,256,"[Gangster] {FFFF00}Kho Vat Lieu {FFFFFF}da san sang de chiem dong, mau keo anh em den do de chiem dong ngay nao !");
	SendClientMessageToAll(0xFF0000AA,string);
    CD_Gang[0][cd_Load] = 1;
    UpdateDynamic3DTextLabelText(CD_Gang[0][cd_Text], COLOR_LIGHTBLUE, "{ffffff}Kho Vat Lieu\n{FFFF00}San Sang Chiem Dong\n{00FF00}Gangster chiem dong: {CC33FF}None");
    SetDynamicObjectPos(CD_Obj[0],CD_Gang[0][cd_X], CD_Gang[0][cd_Y], CD_Gang[0][cd_Z]-0.5);
    GangZoneShowForAll(CD_GangZ[0],COLOR_RED);
    return 1;
}

CMD:open2(playerid, params[])
{
	if(PlayerInfo[playerid][pAdmin] < 99999) return SendClientMessageEx(playerid, -1, "{FF0000}HE THONG{ffffff}: Ban khong du quyen han dung lenh nay");
	new string[256];
    format(string,256,"[Gangster] {FFFF00}Kho Ma Tuy {FFFFFF}da san sang de chiem dong, mau keo anh em den do de chiem dong ngay nao !");
	SendClientMessageToAll(0xFF0000AA,string);
    CD_Gang[1][cd_Load] = 1;
    UpdateDynamic3DTextLabelText(CD_Gang[1][cd_Text], COLOR_LIGHTBLUE, "{ffffff}Kho Ma Tuy\n{FFFF00}San Sang Chiem Dong\n{00FF00}Gangster chiem dong: {CC33FF}None");
    SetDynamicObjectPos(CD_Obj[1],CD_Gang[1][cd_X], CD_Gang[1][cd_Y], CD_Gang[1][cd_Z]-0.5);
    GangZoneShowForAll(CD_GangZ[1],COLOR_RED);
    return 1;
}
CMD:open3(playerid, params[])
{
    if(PlayerInfo[playerid][pAdmin] < 99999) return SendClientMessageEx(playerid, -1, "{FF0000}HE THONG{ffffff}: Ban khong du quyen han dung lenh nay");
	new string[256];
    format(string,256,"[Gangster] {FFFF00}Kho Vang {FFFFFF}da san sang de chiem dong, mau keo anh em den do de chiem dong ngay nao !");
	SendClientMessageToAll(0xFF0000AA,string);
    CD_Gang[2][cd_Load] = 1;
    UpdateDynamic3DTextLabelText(CD_Gang[2][cd_Text], COLOR_LIGHTBLUE, "{ffffff}Kho Kho Vang\n{FFFF00}San Sang Chiem Dong\n{00FF00}Gangster chiem dong: {CC33FF}None");
    SetDynamicObjectPos(CD_Obj[2],CD_Gang[2][cd_X], CD_Gang[2][cd_Y], CD_Gang[2][cd_Z]-0.5);
    GangZoneShowForAll(CD_GangZ[2],COLOR_RED);
    return 1;
}
CMD:open4(playerid, params[])
{
    if(PlayerInfo[playerid][pAdmin] < 99999) return SendClientMessageEx(playerid, -1, "{FF0000}HE THONG{ffffff}: Ban khong du quyen han dung lenh nay");
	new string[256];
    format(string,256,"[Gangster] {FFFF00}Kho Khu Khi {FFFFFF}da san sang de chiem dong, mau keo anh em den do de chiem dong ngay nao !");
	SendClientMessageToAll(0xFF0000AA,string);
    CD_Gang[3][cd_Load] = 1;
    UpdateDynamic3DTextLabelText(CD_Gang[3][cd_Text], COLOR_LIGHTBLUE, "{ffffff}Kho Khu Khi\n{FFFF00}San Sang Chiem Dong\n{00FF00}Gangster chiem dong: {CC33FF}None");
    SetDynamicObjectPos(CD_Obj[3],CD_Gang[3][cd_X], CD_Gang[3][cd_Y], CD_Gang[3][cd_Z]-0.5);
    GangZoneShowForAll(CD_GangZ[3],COLOR_RED);
    return 1;
}
CMD:chiemdong(playerid, params[])
{
    if(PlayerInfo[playerid][pFMember] == 255) return SendClientMessageEx(playerid, -1, "{FF0000}HE THONG{ffffff}: Ban can phai o trong mot Gangtser");
    if(PlayerInfo[playerid][pRank] < 5) return SendClientMessageEx(playerid, -1, "{FF0000}HE THONG{ffffff}: Ban can phai dat rank 5-6 moi co the su dung lenh nay");
    if(IsPlayerInAnyVehicle(playerid)) return SendClientMessageEx(playerid, COLOR_GRAD1, "{FF0000}HE THONG{ffffff}: Ban khong the thuc hien chiem dong khi dang ngoi tren xe");
    if(GetPVarInt(playerid, "Injured") == 1) return SendClientMessageEx(playerid, COLOR_GRAD1, "{FF0000}HE THONG{ffffff}: Ban khong the thuc hien chiem dong khi dang bi thuong");
    else
    {
        for(new CD; CD < 4; CD++)
        {
	        if(IsPlayerInRangeOfPoint(playerid, 3.0, CD_Gang[CD][cd_X], CD_Gang[CD][cd_Y], CD_Gang[CD][cd_Z]))
	        {
	            if(CD_Gang[CD][cd_Load] == 1)
	            {
	                new string[512];
	            	GangZoneFlashForAll(CD_GangZ[CD],COLOR_GREEN);
	            	CD_Gang[CD][cd_Load] = 2;
	            	CD_Gang[CD][cd_Time] = 360;
	            	CD_Gang[CD][cd_FOw] = PlayerInfo[playerid][pFMember];
	            	CD_Gang[CD][cd_POw] = playerid;
	            	SetPlayerColor(playerid,COLOR_ORANGE);
	            	ApplyAnimation(playerid, "BOMBER", "BOM_Plant", 4.1, 0, 1, 1, 0, 0, 1);
	            	new fam = CD_Gang[CD][cd_FOw];
	                format(string,512,"[Gangster] {CC33FF}%s {FFFFFF}dang co gang chiem linh %s, mau mau den cuop lai ngay nao!",FamilyInfo[fam][FamilyName],CD_Gang[CD][cd_Name]);
	            	SendClientMessageToAll(0xFF0000AA,string);
	            	format(string,512,"%s: dang kiem soat %s",GetPlayerNameEx(playerid),CD_Gang[CD][cd_Name]);
	            	LogGang(PlayerInfo[playerid][pFMember],string);
	                return 1;
				}
				if(CD_Gang[CD][cd_Load] == 2)
				{
				    SendClientMessageEx(playerid, COLOR_LIGHTBLUE, "{FF0000}HE THONG{ffffff}: Ban can phai tieu diet nguoi thuc hien dang chiem dong");
				}
				if(CD_Gang[CD][cd_Load] == 3)
				{
				    SendClientMessageEx(playerid, COLOR_LIGHTBLUE, "{FF0000}HE THONG{ffffff}: Khu vuc nay da bi chiem dong");
				}
	            return 1;
	        }
	    }
    }
    return 1;
}
CMD:gangter(playerid, params[])
{
    if(PlayerInfo[playerid][pFMember] == 255) return SendClientMessageEx(playerid, -1, "{FF0000}HE THONG{ffffff}: Ban can phai o trong mot Gangtser");
    else
    {
        ShowGangTextDraw(playerid,Gang_Main);
    }
    return 1;
}
hook OnPlayerConnect(playerid)
{
	if(CD_Gang[0][cd_Load] == 1)
	{
	    GangZoneShowForPlayer(playerid,CD_GangZ[0],COLOR_RED);
	}
	if(CD_Gang[0][cd_Load] == 2)
	{
	    GangZoneShowForPlayer(playerid,CD_GangZ[0],COLOR_RED);
	    GangZoneFlashForPlayer(playerid,CD_GangZ[0],COLOR_GREEN);
	}
	if(CD_Gang[0][cd_Load] == 3)
	{
	    GangZoneShowForPlayer(playerid,CD_GangZ[0],COLOR_GREEN);
	}
	if(CD_Gang[1][cd_Load] == 1)
	{
	    GangZoneShowForPlayer(playerid,CD_GangZ[1],COLOR_RED);
	}
	if(CD_Gang[1][cd_Load] == 2)
	{
	    GangZoneShowForPlayer(playerid,CD_GangZ[1],COLOR_RED);
	    GangZoneFlashForPlayer(playerid,CD_GangZ[1],COLOR_GREEN);
	}
	if(CD_Gang[1][cd_Load] == 3)
	{
	    GangZoneShowForPlayer(playerid,CD_GangZ[1],COLOR_GREEN);
	}
	if(CD_Gang[2][cd_Load] == 1)
	{
	    GangZoneShowForPlayer(playerid,CD_GangZ[2],COLOR_RED);
	}
	if(CD_Gang[2][cd_Load] == 2)
	{
	    GangZoneShowForPlayer(playerid,CD_GangZ[2],COLOR_RED);
	    GangZoneFlashForPlayer(playerid,CD_GangZ[2],COLOR_GREEN);
	}
	if(CD_Gang[2][cd_Load] == 3)
	{
	    GangZoneShowForPlayer(playerid,CD_GangZ[2],COLOR_GREEN);
	}
	if(CD_Gang[3][cd_Load] == 1)
	{
	    GangZoneShowForPlayer(playerid,CD_GangZ[3],COLOR_RED);
	}
	if(CD_Gang[3][cd_Load] == 2)
	{
	    GangZoneShowForPlayer(playerid,CD_GangZ[3],COLOR_RED);
	    GangZoneFlashForPlayer(playerid,CD_GangZ[3],COLOR_GREEN);
	}
	if(CD_Gang[3][cd_Load] == 3)
	{
	    GangZoneShowForPlayer(playerid,CD_GangZ[3],COLOR_GREEN);
	}
	return 1;
}
task udt_dcd[305000]()
{
    CheckBXH();
}
task udt_cd[1000]()
{
	for(new NPC; NPC < 20; NPC++)
	{
	    if(MaTuyInfo[NPC][mtTime] > 0) MaTuyInfo[NPC][mtTime]--;
	    if(MaTuyInfo[NPC][mtTime] == 0 && MaTuyInfo[NPC][mtLoad] == 0)
	    {
	        CreateNPC_MaTuy(NPC);
	    }

	}
	for(new CD; CD < 4; CD++)
	{
		if(CD_Gang[CD][cd_Time] > 0)
		{
		    new fam = CD_Gang[CD][cd_FOw];
		    new string[512];
		    if(CD_Gang[CD][cd_Time] == 120 || CD_Gang[CD][cd_Time] == 180 || CD_Gang[CD][cd_Time] == 240 || CD_Gang[CD][cd_Time] == 300)// || CD_Gang[CD][cd_Time] == 360 || CD_Gang[CD][cd_Time] == 420 || CD_Gang[CD][cd_Time] == 480 || CD_Gang[CD][cd_Time] == 540)
		    {
		        format(string,512,"{FF0000}[Gangster] {CC33FF}%s{FFFFFF} dang co gang chiem linh %s, mau mau den cuop lai ngay nao !",FamilyInfo[fam][FamilyName],CD_Gang[CD][cd_Name]);
		        SendClientMessageToAll(-1,string);
		    }
		    GetGangZ(CD_Gang[CD][cd_POw],CD);
	    }
	    if(CD_Gang[CD][cd_Time] == 0 && CD_Gang[CD][cd_POw] != 255 && CD_Gang[CD][cd_Load] == 2)
	    {
	        new fam = CD_Gang[CD][cd_FOw];
		    new string[512];
	        format(string,512,"{FF0000}[Gangster] {FFFF00}%s {FFFFFF}da bi chiem linh thanh cong by Gangster: {CC33FF}%s",CD_Gang[CD][cd_Name],FamilyInfo[fam][FamilyName]);
	        SendClientMessageToAll(-1,string);
	        format(string,512,"{FFFFFF}%s\n{FF0000}Da bi chiem\n{FFFFFF}Gangster chiem duoc: {CC33FF}%s",CD_Gang[CD][cd_Name],FamilyInfo[fam][FamilyName]);
	        UpdateDynamic3DTextLabelText(CD_Gang[CD][cd_Text], COLOR_LIGHTBLUE, string);
	        CD_Gang[CD][cd_Load] = 3;
	        SetDynamicObjectPos(CD_Obj[CD],CD_Gang[CD][cd_X], CD_Gang[CD][cd_Y], CD_Gang[CD][cd_Z]-100);
	        GangZoneStopFlashForAll(CD_GangZ[CD]);
	        GangZoneShowForAll(CD_GangZ[CD],COLOR_GREEN);
	        FamilyInfo[fam][FamilyDCD] += 1000;
	        FamilyInfo[fam][FamilyGCD] += 1;
	        SaveFamily(fam);
	        SetPlayerToTeamColor(CD_Gang[CD][cd_POw]);
	        format(string,512,"%s: da chiem %s %d/4 (+ 1000 diem)",GetPlayerNameEx(CD_Gang[CD][cd_POw]),CD_Gang[CD][cd_Name],FamilyInfo[fam][FamilyGCD]);
	        LogGang(fam,string);
	        foreach(new i: Player)
			{
				new Float:x, Float:y, Float:z;
				GetPlayerPos(i, x, y, z);
				if(IsPlayerInRangeOfPoint(i, 20.0, CD_Gang[CD][cd_X], CD_Gang[CD][cd_Y], CD_Gang[CD][cd_Z]) && PlayerInfo[i][pFMember] == CD_Gang[CD][cd_FOw])
				{
				    if(CD == 0)
				    {
				        PlayerInfo[i][pMats] += 18000;
				        PlayerInfo[i][pExp] += 2;
				        PlayerInfo[i][pCash] += 15000;
				        SendClientMessageEx(i, COLOR_LIGHTBLUE, "{FF66CC}[Phan Thuong]{FFFFFF} + 18,000 Vat lieu + 2 EXP + 15,0000$ + 100HP/100Giap/Nguoi");
				    }
				    if(CD == 1)
				    {
				        PlayerInfo[i][pCrack] += 15;
				        PlayerInfo[i][pPot] += 18;
				        PlayerInfo[i][pCash] += 15000;
				        SendClientMessageEx(i, COLOR_LIGHTBLUE, "{FF66CC}[Phan Thuong]{FFFFFF} + 15 Crack + 18 Pot + 2 EXP + 15,0000$ + 100HP/100Giap/Nguoi");
				    }
				    if(CD == 2)
				    {
				        PlayerInfo[i][pFe] += 20;
						PlayerInfo[i][pAu] += 6;
						PlayerInfo[i][pCu] += 15;
				        PlayerInfo[i][pCash] += 10000;
				        SendClientMessageEx(i, COLOR_LIGHTBLUE, "{FF66CC}[Phan Thuong]{FFFFFF} + 6 Au + 15 Cu + 20 Fe + 2 EXP + 10,0000$ + 100HP/100Giap/Nguoi");
				    }
				    if(CD == 3)
				    {
				        GivePlayerValidWeapon(i, 24, 60000);
				        GivePlayerValidWeapon(i, 29, 60000);
				        GivePlayerValidWeapon(i, 25, 60000);
				        PlayerInfo[i][pCash] += 10000;
				        SendClientMessageEx(i, COLOR_LIGHTBLUE, "{FF66CC}[Phan Thuong]{FFFFFF} + Shotgun + Deagle + Mp5 + 2 EXP + 10,000$ + 100HP/100Giap/Nguoi");
				    }
				    PlayerInfo[i][pHealth] = 100;
					PlayerInfo[i][pArmor] = 100;
					SetPlayerHealth(i,PlayerInfo[i][pHealth]);
					SetPlayerArmor(i,PlayerInfo[i][pArmor]);
				}
			}
	    }
	}
}
hook OnGameModeInit()
{
	for(new i; i < 20; i++)
	{
    	CreateNPC_MaTuy(i);
    }

    TopCD = CreateDynamic3DTextLabel("Diem Chiem Dong Gangster\nnone\nnone\nnone",COLOR_LIGHTBLUE,-2566.7434,556.2244,14.4609,30.0); //Top chiem dong

    CD_GangZ[0] = GangZoneCreate(CD_Gang[0][cd_X]-60, CD_Gang[0][cd_Y]-60, CD_Gang[0][cd_X]+60, CD_Gang[0][cd_Y]+60);// x-40 x+40
    CD_Obj[0] = CreateDynamicObject(3524, CD_Gang[0][cd_X], CD_Gang[0][cd_Y], CD_Gang[0][cd_Z]-30, 0.000, 0.000, 31.799978);
    CD_Gang[0][cd_Text] = CreateDynamic3DTextLabel("",COLOR_LIGHTBLUE,CD_Gang[0][cd_X], CD_Gang[0][cd_Y], CD_Gang[0][cd_Z],15.0);
    
    CD_GangZ[1] = GangZoneCreate(CD_Gang[1][cd_X]-60, CD_Gang[1][cd_Y]-60, CD_Gang[1][cd_X]+60, CD_Gang[1][cd_Y]+60);// x-40 x+40
    CD_Obj[1] = CreateDynamicObject(3524, CD_Gang[1][cd_X], CD_Gang[1][cd_Y], CD_Gang[1][cd_Z]-30, 0.000, 0.000, -89.100021);
    CD_Gang[1][cd_Text] = CreateDynamic3DTextLabel("",COLOR_LIGHTBLUE,CD_Gang[1][cd_X], CD_Gang[1][cd_Y], CD_Gang[1][cd_Z],15.0);
    
    CD_GangZ[2] = GangZoneCreate(CD_Gang[2][cd_X]-60, CD_Gang[2][cd_Y]-60, CD_Gang[2][cd_X]+60, CD_Gang[2][cd_Y]+60);// x-40 x+40
    CD_Obj[2] = CreateDynamicObject(3524, CD_Gang[2][cd_X], CD_Gang[2][cd_Y], CD_Gang[2][cd_Z]-30, 0.000, 0.000, 90.500030);
    CD_Gang[2][cd_Text] = CreateDynamic3DTextLabel("",COLOR_LIGHTBLUE,CD_Gang[2][cd_X], CD_Gang[2][cd_Y], CD_Gang[2][cd_Z],15.0);
    
    CD_GangZ[3] = GangZoneCreate(CD_Gang[3][cd_X]-60, CD_Gang[3][cd_Y]-60, CD_Gang[3][cd_X]+60, CD_Gang[3][cd_Y]+60);// x-40 x+40
    CD_Obj[3] = CreateDynamicObject(3524, CD_Gang[3][cd_X], CD_Gang[3][cd_Y], CD_Gang[3][cd_Z]-30, 0.000, 0.000, 88.099998);
    CD_Gang[3][cd_Text] = CreateDynamic3DTextLabel("",COLOR_LIGHTBLUE,CD_Gang[3][cd_X], CD_Gang[3][cd_Y], CD_Gang[3][cd_Z],15.0);
    
	TDE_Gang[0] = TextDrawCreate(70.000000, 130.000000, "box");
	TextDrawLetterSize(TDE_Gang[0], 0.000000, 30.000000);
	TextDrawTextSize(TDE_Gang[0], 560.000000, 0.000000);
	TextDrawAlignment(TDE_Gang[0], 1);
	TextDrawColor(TDE_Gang[0], -1);
	TextDrawUseBox(TDE_Gang[0], 1);
	TextDrawBoxColor(TDE_Gang[0], 327935);
	TextDrawSetShadow(TDE_Gang[0], 0);
	TextDrawBackgroundColor(TDE_Gang[0], 255);
	TextDrawFont(TDE_Gang[0], 1);
	TextDrawSetProportional(TDE_Gang[0], 1);

	TDE_Gang[1] = TextDrawCreate(110.000000, 135.000000, "Main");
	TextDrawLetterSize(TDE_Gang[1], 0.390999, 1.247407);
	TextDrawTextSize(TDE_Gang[1], 17.000000, 65.000000);
	TextDrawAlignment(TDE_Gang[1], 2);
	TextDrawColor(TDE_Gang[1], -1);
	TextDrawUseBox(TDE_Gang[1], 1);
	TextDrawBoxColor(TDE_Gang[1], -1);
	TextDrawSetShadow(TDE_Gang[1], 0);
	TextDrawSetOutline(TDE_Gang[1], 1);
	TextDrawBackgroundColor(TDE_Gang[1], 255);
	TextDrawFont(TDE_Gang[1], 2);
	TextDrawSetProportional(TDE_Gang[1], 1);
	TextDrawSetSelectable(TDE_Gang[1], true);

	TDE_Gang[2] = TextDrawCreate(190.000000, 135.000000, "Mission");
	TextDrawLetterSize(TDE_Gang[2], 0.390999, 1.247407);
	TextDrawTextSize(TDE_Gang[2], 17.000000, 65.000000);
	TextDrawAlignment(TDE_Gang[2], 2);
	TextDrawColor(TDE_Gang[2], -1);
	TextDrawUseBox(TDE_Gang[2], 1);
	TextDrawBoxColor(TDE_Gang[2], -1);
	TextDrawSetShadow(TDE_Gang[2], 0);
	TextDrawSetOutline(TDE_Gang[2], 1);
	TextDrawBackgroundColor(TDE_Gang[2], 255);
	TextDrawFont(TDE_Gang[2], 2);
	TextDrawSetProportional(TDE_Gang[2], 1);
	TextDrawSetSelectable(TDE_Gang[2], true);

	TDE_Gang[3] = TextDrawCreate(270.000000, 135.000000, "Occupy");
	TextDrawLetterSize(TDE_Gang[3], 0.390999, 1.247407);
	TextDrawTextSize(TDE_Gang[3], 17.000000, 65.000000);
	TextDrawAlignment(TDE_Gang[3], 2);
	TextDrawColor(TDE_Gang[3], -1);
	TextDrawUseBox(TDE_Gang[3], 1);
	TextDrawBoxColor(TDE_Gang[3], -1);
	TextDrawSetShadow(TDE_Gang[3], 0);
	TextDrawSetOutline(TDE_Gang[3], 1);
	TextDrawBackgroundColor(TDE_Gang[3], 255);
	TextDrawFont(TDE_Gang[3], 2);
	TextDrawSetProportional(TDE_Gang[3], 1);
	TextDrawSetSelectable(TDE_Gang[3], true);

	TDE_Gang[4] = TextDrawCreate(350.000000, 135.000000, "Online");
	TextDrawLetterSize(TDE_Gang[4], 0.390999, 1.247407);
	TextDrawTextSize(TDE_Gang[4], 17.000000, 65.000000);
	TextDrawAlignment(TDE_Gang[4], 2);
	TextDrawColor(TDE_Gang[4], -1);
	TextDrawUseBox(TDE_Gang[4], 1);
	TextDrawBoxColor(TDE_Gang[4], -1);
	TextDrawSetShadow(TDE_Gang[4], 0);
	TextDrawSetOutline(TDE_Gang[4], 1);
	TextDrawBackgroundColor(TDE_Gang[4], 255);
	TextDrawFont(TDE_Gang[4], 2);
	TextDrawSetProportional(TDE_Gang[4], 1);
	TextDrawSetSelectable(TDE_Gang[4], true);

    TDE_Gang[5] = TextDrawCreate(76.999984, 158.474075, "box");
	TextDrawLetterSize(TDE_Gang[5], 0.000000, 25.800003);
	TextDrawTextSize(TDE_Gang[5], 383.000000, 0.000000);
	TextDrawAlignment(TDE_Gang[5], 1);
	TextDrawColor(TDE_Gang[5], -1);
	TextDrawUseBox(TDE_Gang[5], 1);
	TextDrawBoxColor(TDE_Gang[5], -136);
	TextDrawSetShadow(TDE_Gang[5], 0);
	TextDrawBackgroundColor(TDE_Gang[5], 255);
	TextDrawFont(TDE_Gang[5], 1);
	TextDrawSetProportional(TDE_Gang[5], 1);

	TDE_Gang[6] = TextDrawCreate(520.000000, 135.000000, "Closed");
	TextDrawLetterSize(TDE_Gang[6], 0.390999, 1.247407);
	TextDrawTextSize(TDE_Gang[6], 17.000000, 65.000000);
	TextDrawAlignment(TDE_Gang[6], 2);
	TextDrawColor(TDE_Gang[6], -1);
	TextDrawUseBox(TDE_Gang[6], 1);
	TextDrawBoxColor(TDE_Gang[6], -1);
	TextDrawSetShadow(TDE_Gang[6], 0);
	TextDrawSetOutline(TDE_Gang[6], 1);
	TextDrawBackgroundColor(TDE_Gang[6], 255);
	TextDrawFont(TDE_Gang[6], 3);
	TextDrawSetProportional(TDE_Gang[6], 1);
	TextDrawSetSelectable(TDE_Gang[6], true);


	for(new i; i < MAX_FAMILY; i++)
	{
		TDE_Gang_M1[i] = TextDrawCreate(81.333305, 160.133407, "1~n~2~n~3~n~4~n~5~n~6~n~7~n~8~n~9~n~10~n~11~n~12~n~13~n~14~n~15~n~16~n~17~n~18~n~19~n~20");
		TextDrawLetterSize(TDE_Gang_M1[i], 0.180665, 1.280590);
		TextDrawAlignment(TDE_Gang_M1[i], 1);
		TextDrawColor(TDE_Gang_M1[i], -1);
		TextDrawSetShadow(TDE_Gang_M1[i], 0);
		TextDrawSetOutline(TDE_Gang_M1[i], 1);
		TextDrawBackgroundColor(TDE_Gang_M1[i], 255);
		TextDrawFont(TDE_Gang_M1[i], 1);
		TextDrawSetProportional(TDE_Gang_M1[i], 1);
		
		TDE_Gang_M2[i] = TextDrawCreate(81.333305, 160.133407, "1~n~2~n~3~n~4~n~5~n~6~n~7~n~8~n~9~n~10~n~11~n~12~n~13~n~14~n~15~n~16~n~17~n~18~n~19~n~20");
		TextDrawLetterSize(TDE_Gang_M2[i], 0.180665, 1.280590);
		TextDrawAlignment(TDE_Gang_M2[i], 1);
		TextDrawColor(TDE_Gang_M2[i], -1);
		TextDrawSetShadow(TDE_Gang_M2[i], 0);
		TextDrawSetOutline(TDE_Gang_M2[i], 1);
		TextDrawBackgroundColor(TDE_Gang_M2[i], 255);
		TextDrawFont(TDE_Gang_M2[i], 1);
		TextDrawSetProportional(TDE_Gang_M2[i], 1);
		
		TDE_Gang_M3[i] = TextDrawCreate(81.333305, 160.133407, "1~n~2~n~3~n~4~n~5~n~6~n~7~n~8~n~9~n~10~n~11~n~12~n~13~n~14~n~15~n~16~n~17~n~18~n~19~n~20");
		TextDrawLetterSize(TDE_Gang_M3[i], 0.180665, 1.280590);
		TextDrawAlignment(TDE_Gang_M3[i], 1);
		TextDrawColor(TDE_Gang_M3[i], -1);
		TextDrawSetShadow(TDE_Gang_M3[i], 0);
		TextDrawSetOutline(TDE_Gang_M3[i], 1);
		TextDrawBackgroundColor(TDE_Gang_M3[i], 255);
		TextDrawFont(TDE_Gang_M3[i], 1);
		TextDrawSetProportional(TDE_Gang_M3[i], 1);
		
		TDE_Gang_M4[i] = TextDrawCreate(81.333305, 160.133407, "1~n~2~n~3~n~4~n~5~n~6~n~7~n~8~n~9~n~10~n~11~n~12~n~13~n~14~n~15~n~16~n~17~n~18~n~19~n~20");
		TextDrawLetterSize(TDE_Gang_M4[i], 0.180665, 1.280590);
		TextDrawAlignment(TDE_Gang_M4[i], 1);
		TextDrawColor(TDE_Gang_M4[i], -1);
		TextDrawSetShadow(TDE_Gang_M4[i], 0);
		TextDrawSetOutline(TDE_Gang_M4[i], 1);
		TextDrawBackgroundColor(TDE_Gang_M4[i], 255);
		TextDrawFont(TDE_Gang_M4[i], 1);
		TextDrawSetProportional(TDE_Gang_M4[i], 1);

		TDE_Gang_Tog[i] = TextDrawCreate(467.000091, 154.740814, "");
		TextDrawLetterSize(TDE_Gang_Tog[i], 0.175999, 1.102221);
		TextDrawAlignment(TDE_Gang_Tog[i], 2);
		TextDrawColor(TDE_Gang_Tog[i], -1);
		TextDrawSetShadow(TDE_Gang_Tog[i], 0);
		TextDrawBackgroundColor(TDE_Gang_Tog[i], 255);
		TextDrawFont(TDE_Gang_Tog[i], 1);
		TextDrawSetProportional(TDE_Gang_Tog[i], 1);
	}
	return 1;
}
hook OnPlayerEnterVehicle(playerid, vehicleid, ispassenger)
{
    for(new CD; CD < 4; CD++)
    {
        if(playerid == CD_Gang[CD][cd_POw] && CD_Gang[CD][cd_Load] == 2)
        {
            new Float:slx, Float:sly, Float:slz;
			GetPlayerPos(playerid, slx, sly, slz);
			SetPlayerPos(playerid, slx, sly, slz+1.3);
			PlayerPlaySound(playerid, 1130, slx, sly, slz+1.3);
		    RemovePlayerFromVehicle(playerid);
		    SendClientMessageEx(playerid, COLOR_GRAD2, "{FF0000}HE THONG{FFFFFF}: Ban khong the len xe khi dang la nguoi thuc hien chiem dong");
		    return 1;
        }
    }
    return 1;
}
hook OnPlayerDeath(playerid, killerid, reason)
{
	for(new CD; CD < 4; CD++)
	{
		if(CD_Gang[CD][cd_POw] == playerid && CD_Gang[CD][cd_Load] == 2)
		{
		    ResetCD(CD);
		}
	}
	return 1;
}
hook OnPlayerDisconnect(playerid, reason)
{
    for(new CD; CD < 4; CD++)
	{
	    if(CD_Gang[CD][cd_POw] == playerid && CD_Gang[CD][cd_Load] == 2)
		{
		    ResetCD(CD);
		}
	}
    return 1;
}
