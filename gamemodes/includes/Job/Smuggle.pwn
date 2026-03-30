#include <YSI\y_hooks>

#define     POS_THUHOACH       2351.6477, -649.7277, 128.0547
#define     POS_SANXUAT        -1112.0500,-1673.7257,76.3672
#define     POS_RUATIENBAN       -2072.3179,-2499.2393,30.6250
#define     HAICANSA            (3421)



#define 	WEAPON_COLT45_EXCHANGE			    (3)
#define 	WEAPON_SILENCED_EXCHANGE			(4)
#define 	WEAPON_DEAGLE_EXCHANGE			    (5)
#define 	WEAPON_SHOTGUN_EXCHANGE			    (5)
#define 	WEAPON_MP5_EXCHANGE			    	(7)
#define     WEAPON_AK47_EXCHANGE                (10)

#define MAX_CANSA (16) 

enum CANSA_ENUM
{
    CanSaID,
    TrangThaiCanSa, 
    CanSaObject,
    Timer:cTime,
    cTimeReset, 
    Text3D:CanSaText, 
    Float:CanSaPosition[3], 
}

static g_cInfo[MAX_CANSA][CANSA_ENUM];
static Timer:ccHarvesting[MAX_PLAYERS];


timer HarvestDone[20000](playerid, i)
{
    new string[129],
        rand = 1 + random(2);

    TogglePlayerControllable(playerid, true);
    ClearAnimations(playerid);
    
    
    g_cInfo[i][TrangThaiCanSa] = 2;
    g_cInfo[i][CanSaID] = 0;
    DestroyDynamicObject(g_cInfo[i][CanSaObject]);
    DestroyDynamic3DTextLabel(g_cInfo[i][CanSaText]);

    PlayerInfo[playerid][pWSeeds] += rand;
    format(string, sizeof(string), "{ffffff}[{Ff0000}!{ffffff}] Ban da hai thanh cong cay can sa va nhan duoc %d can sa tho", rand);
    SendClientMessage(playerid, COLOR_WHITE, string);

    g_cInfo[i][cTimeReset] = 1;
    g_cInfo[i][cTime] = defer cRespawn(i);
    SetPVarInt(playerid, "Harvesting", 0);
}

timer cRespawn[60000 * 45](i)
{
    g_cInfo[i][cTimeReset] = 0;

    if(g_cInfo[i][cTimeReset] == 0) 
    {
        new string[129];

        g_cInfo[i][CanSaID] = i;
        g_cInfo[i][TrangThaiCanSa] = 1;
        g_cInfo[i][CanSaObject] = CreateDynamicObject(19473, g_cInfo[i][CanSaPosition][0] ,g_cInfo[i][CanSaPosition][1] ,g_cInfo[i][CanSaPosition][2], 0,0,0);
        format(string, sizeof(string), "Marijuana %i\nNhan Y de hai", i);
        g_cInfo[i][CanSaText] = CreateDynamic3DTextLabel(string, -1, g_cInfo[i][CanSaPosition][0] ,g_cInfo[i][CanSaPosition][1] ,g_cInfo[i][CanSaPosition][2]+1, 27.0);
        stop g_cInfo[i][cTime];
    }
}

CMD:resetcansa(playerid, params[]) {
    if(PlayerInfo[playerid][pAdmin] >= 99999) {
        for(new i = 1; i < MAX_CANSA; i++)
        {
            g_cInfo[i][cTimeReset] = 0;
            if(g_cInfo[i][cTimeReset] == 0) 
            {
                new string[129];
                g_cInfo[i][CanSaID] = i;
                g_cInfo[i][TrangThaiCanSa] = 1;
                g_cInfo[i][CanSaObject] = CreateDynamicObject(19473, g_cInfo[i][CanSaPosition][0] ,g_cInfo[i][CanSaPosition][1] ,g_cInfo[i][CanSaPosition][2], 0,0,0);
                format(string, sizeof(string), "Marijuana %i\nNhan Y de hai", i);
                g_cInfo[i][CanSaText] = CreateDynamic3DTextLabel(string, -1, g_cInfo[i][CanSaPosition][0] ,g_cInfo[i][CanSaPosition][1] ,g_cInfo[i][CanSaPosition][2]+1, 27.0);
                stop g_cInfo[i][cTime];
                printf("[MARIJUANA] Marijuana %d | X%f | Y%f | Z%f", i, g_cInfo[i][CanSaPosition][0] ,g_cInfo[i][CanSaPosition][1] ,g_cInfo[i][CanSaPosition][2]);
            }
        }
        SendClientMessageEx(playerid, COLOR_WHITE,"{ffffff}[{ff0000}!{ffffff}] Ban da Reset tat ca cay can sa thanh cong");
    }
    return 1;
}


hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES)
    {
        for(new i = 1; i < MAX_CANSA; i++)
        {
            if(IsPlayerInRangeOfPoint(playerid, 2, g_cInfo[i][CanSaPosition][0] ,g_cInfo[i][CanSaPosition][1] ,g_cInfo[i][CanSaPosition][2]))
            {
                return cmd_thuhoachcansa(playerid, "");
            }
        }
    }
    if(IsPlayerInRangeOfPoint(playerid, 3, POS_SANXUAT))
    {
        if(PRESSED(KEY_YES)){
            return cmd_chebiencansa(playerid);
        }
    }
    if(PRESSED(KEY_YES)){
        if(ActorPos(playerid, ActorJob[34])) return cmd_bancansa(playerid);
    }
    return 1;
}

hook OnGameModeInit()
{
    new string[128];

    g_cInfo[0][CanSaPosition][0]  = 2374.30273, g_cInfo[0][CanSaPosition][1] = -668.35852,g_cInfo[0][CanSaPosition][2] = 127.30390;
    g_cInfo[1][CanSaPosition][0] = 2319.34961, g_cInfo[1][CanSaPosition][1] = -735.72479,g_cInfo[1][CanSaPosition][2] = 129.93410; 
    g_cInfo[2][CanSaPosition][0]  = 2327.78638, g_cInfo[2][CanSaPosition][1] = -742.43237,g_cInfo[2][CanSaPosition][2] = 129.93410;
    g_cInfo[3][CanSaPosition][0]  = 2326.91602, g_cInfo[3][CanSaPosition][1] = -727.64380,g_cInfo[3][CanSaPosition][2] = 129.43410;
    g_cInfo[4][CanSaPosition][0]  = 2352.79272, g_cInfo[4][CanSaPosition][1] = -611.94751,g_cInfo[4][CanSaPosition][2] = 125.35460;
    g_cInfo[5][CanSaPosition][0]  = 2363.78320, g_cInfo[5][CanSaPosition][1] = -611.49792,g_cInfo[5][CanSaPosition][2] = 124.35460;
    g_cInfo[6][CanSaPosition][0]  = 2360.08301, g_cInfo[6][CanSaPosition][1] = -623.05823,g_cInfo[6][CanSaPosition][2] = 125.35460;
    g_cInfo[7][CanSaPosition][0]  = 2382.54297, g_cInfo[7][CanSaPosition][1] = -717.28265,g_cInfo[7][CanSaPosition][2] = 124.80390;
    g_cInfo[8][CanSaPosition][0]  = 2388.09741, g_cInfo[8][CanSaPosition][1] = -725.18903,g_cInfo[8][CanSaPosition][2] = 123.30390;
    g_cInfo[9][CanSaPosition][0]  = 2389.94727, g_cInfo[9][CanSaPosition][1] = -717.56958,g_cInfo[9][CanSaPosition][2] = 123.30390;
    g_cInfo[10][CanSaPosition][0] = 2350.92139, g_cInfo[10][CanSaPosition][1] = -683.69757,g_cInfo[10][CanSaPosition][2] = 131.80389;
      




    for(new i=1;i<MAX_CANSA;i++)
    {
        g_cInfo[i][CanSaID] = i;
        g_cInfo[i][TrangThaiCanSa] = 1;
        g_cInfo[i][CanSaObject] = CreateDynamicObject(19473, g_cInfo[i][CanSaPosition][0] ,g_cInfo[i][CanSaPosition][1] ,g_cInfo[i][CanSaPosition][2], 0,0,0);
        format(string, sizeof(string), "Marijuana %i\nNhan Y de hai", i);
        g_cInfo[i][CanSaText] = CreateDynamic3DTextLabel(string, -1, g_cInfo[i][CanSaPosition][0] ,g_cInfo[i][CanSaPosition][1] ,g_cInfo[i][CanSaPosition][2]+1, 27.0);
        printf("[MARIJUANA] Marijuana %d | X%f | Y%f | Z%f", i, g_cInfo[i][CanSaPosition][0] ,g_cInfo[i][CanSaPosition][1] ,g_cInfo[i][CanSaPosition][2]);
    }


    return 1;
}

CMD:haican(playerid, params[]) {
    return cmd_thuhoachcansa(playerid, params);
}
CMD:thuhoachcansa(playerid, params[])
{
    new check = 0;
    if(GetPVarInt(playerid, "Harvesting") == 1) return SendClientMessage(playerid, COLOR_GREY, "Ban hien dang thu hoach can sa roi");
    for(new i=1;i<MAX_CANSA;i++)
    {
        if(g_cInfo[i][TrangThaiCanSa] == 1)
        {
            if(IsPlayerInRangeOfPoint(playerid, 2, g_cInfo[i][CanSaPosition][0] ,g_cInfo[i][CanSaPosition][1] ,g_cInfo[i][CanSaPosition][2]))
            {                       
                new string[129];  
                TogglePlayerControllable(playerid, false);
                SetPVarInt(playerid, "Harvesting", 1);
                ApplyAnimation(playerid, "COP_AMBIENT", "Copbrowse_loop", 4.1, 1, 0, 0, 0, 0, 1);
                ccHarvesting[playerid] = defer HarvestDone(playerid, i);
                g_cInfo[i][TrangThaiCanSa] = 0;
                LoaderStarting(playerid, HAICANSA,"DANG HAI CAN SA", 0.5, random(6));
                format(string, sizeof(string),  "Marijuana %i\nNhan Y de hai", i);
                UpdateDynamic3DTextLabelText(g_cInfo[i][CanSaText], -1, string);
                SetPVarInt(playerid, "mHarvesting", i);
                check = 0;
                break;
            }
            else {
                check = 2;
            }
        }
    }
    if(check == 2)
    {
        SendClientMessage(playerid, COLOR_GREY, "Ban khong o gan cay can sa nao de co the thu hoach");
    }
    return 1;
}



CMD:trogiupcansa(playerid, params[])
{
	if(CheckPointCheck(playerid)) return SendClientMessageEx(playerid, COLOR_GRAD2, "Vui long xoa Checkpoint truoc do de co the tim vi tri");
    ShowPlayerDialog(playerid, DIALOG_BUONLAUCANSA, DIALOG_STYLE_LIST, "SMUGGLE", "Vi Tri Cong Viec\nLenh Cua Cong Viec", "Chon", "Huy");
    return 1;
}

hook OnPlayerEnterCheckpoint(playerid)
{
    if(gPlayerCheckpointStatus[playerid] == CHECKPOINT_MAP)
    {
        DisableCheckPoint(playerid);
        SendClientMessage(playerid, -1, "{ffffff}[{ff0000}!{ffffff}] Ban da den vi tri can den");
        gPlayerCheckpointStatus[playerid] = CHECKPOINT_NONE;
    }
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    if(dialogid == DIALOG_BUONLAUCANSA)
    {
        if(response)
        {
            new string[128];
            switch(listitem)
            {
                case 0: // Vi tri cua cong viec 
                {
                    format(string, sizeof string, 
                    "{ffff00}>{ffffff} Thu Hoach Can Sa\n\
                    {ffff00}>{ffffff} Che Bien Can Sa\n\
                    {ffff00}>{ffffff} Ban Can Sa\n\
                    {ffff00}>{ffffff} Rua Tien Ban");
                    ShowPlayerDialog(playerid, DIALOG_VITRIBUONLAUCANSA, DIALOG_STYLE_LIST, "SMUGGLE", string, "Chon", "Huy");
                }
                case 1:
                {
                    format(string, sizeof string, 
                    "/thuhoachcansa - /chebiencansa - /bancansa");
                    ShowPlayerDialog(playerid, DIALOG_NOTHING, DIALOG_STYLE_MSGBOX, "SMUGGLE", string, "Dong", "");
                }
            }
        }
    }
    if(dialogid == DIALOG_VITRIBUONLAUCANSA)
    {
        if(response)
        {
            switch(listitem)
            {
                case 0: 
                {
                    SetPlayerCheckpoint(playerid, POS_THUHOACH, 5.0);
                    gPlayerCheckpointStatus[playerid] = CHECKPOINT_MAP;
                    GameTextForPlayer(playerid, "~r~Checkpoint Set", 2000, 1);
                    PlayerPlaySound(playerid, 1057, 0.0, 0.0, 0.0);
                }
                case 1: 
                {
                    SetPlayerCheckpoint(playerid, POS_SANXUAT, 5.0);
                    gPlayerCheckpointStatus[playerid] = CHECKPOINT_MAP;
                    GameTextForPlayer(playerid, "~r~Checkpoint Set", 2000, 1);
                    PlayerPlaySound(playerid, 1057, 0.0, 0.0, 0.0);
                }
                case 2:
                {
                    SetPlayerCheckpoint(playerid, 2542.2092,-1363.9985,31.4491, 5.0);
                    gPlayerCheckpointStatus[playerid] = CHECKPOINT_MAP;
                    GameTextForPlayer(playerid, "~r~Checkpoint Set", 2000, 1);
                    PlayerPlaySound(playerid, 1057, 0.0, 0.0, 0.0);
                }
                case 3:
                {
                    SetPlayerCheckpoint(playerid, POS_RUATIENBAN, 5.0);
                    gPlayerCheckpointStatus[playerid] = CHECKPOINT_MAP;
                    GameTextForPlayer(playerid, "~r~Checkpoint Set", 2000, 1);
                    PlayerPlaySound(playerid, 1057, 0.0, 0.0, 0.0);
                }
            }
        }
    }
    if(dialogid == DIALOG_TRAODOITHUOC)
    {
        if(response)
        {
            new string[128];
            new amount = strval(inputtext);
            if(amount <= 0) return ShowPlayerDialog(playerid, DIALOG_TRAODOITHUOC, DIALOG_STYLE_INPUT, "BAN CAN SA",
            "{ffffff}[{ff0000}!{ffffff}] Nhap so goi can sa nguyen chat ban can ban vao o ben duoi\n\
            {ffffff}[{ff0000}!{ffffff}] Ti Gia: 1 goi can sa nguyen chat = 350VND tien ban", "Ban", "Huy");
            if(amount > PlayerInfo[playerid][pCrack]) return ShowPlayerDialog(playerid, DIALOG_TRAODOITHUOC, DIALOG_STYLE_INPUT, "BAN CAN SA", 
            "{ffffff}[{ff0000}!{ffffff}] Nhap so goi can sa nguyen chat ban can ban vao o ben duoi\n\
            {ffffff}[{ff0000}!{ffffff}] Ti Gia: 1 goi can sa nguyen chat = 350VND tien ban", "Ban", "Huy");
            PlayerInfo[playerid][pCrack] -= amount;
            format(string, sizeof(string), "{ffffff}[{ff0000}!{ffffff}] Ban da ban thanh cong %d can sa nguyen chat va nhan duoc VND%d tien ban", amount, amount*350);
            SendClientMessageEx(playerid, COLOR_WHITE, string);
            PlayerInfo[playerid][pDirtyMoney] += amount*350;
        }
    }
    return 1;
}
CMD:tuidocansa(playerid, params[])
{
	if(gPlayerLogged{playerid} != 1) return SendClientMessageEx(playerid, COLOR_WHITE, "Ban chua dang nhap vao may chu de co the su dung lenh nay");

	new string[128];
	SendClientMessageEx(playerid, COLOR_GREEN, "__________ Tui Do __________");

	format(string, sizeof(string), "Tien Ngan Hang: (VND%d) - Tien Trong Tui: (VND%d) - Tien Ban: (VND%d)",
		PlayerInfo[playerid][pAccount],
        PlayerInfo[playerid][pCash],
        PlayerInfo[playerid][pDirtyMoney]
	);
	SendClientMessageEx(playerid, COLOR_WHITE, string);

    format(string, sizeof(string), "Can Sa (Nguyen Chat): (%d) - Can Sa (Tho): (%d)",
        PlayerInfo[playerid][pCrack],
        PlayerInfo[playerid][pWSeeds]
    );
    SendClientMessageEx(playerid, COLOR_WHITE, string);

	SendClientMessageEx(playerid, COLOR_GREEN, "______________________________");
	return 1;
}

CMD:bancansa(playerid, params[])
{
	if(IsPlayerInRangeOfPoint(playerid, 5.0, 2542.2092, -1363.9985, 31.4491))
	{
        ShowPlayerDialog(playerid, DIALOG_TRAODOITHUOC, DIALOG_STYLE_INPUT, "BAN CAN SA", 
        "{ffffff}[{ff0000}!{ffffff}] Nhap so goi can sa nguyen chat ban can ban vao o ben duoi\n\
        {ffffff}[{ff0000}!{ffffff}] Ti Gia: 1 goi can sa nguyen chat = 350VND tien ban", "Ban", "Huy");
    }
    else return SendClientMessage(playerid, COLOR_GREY, "Ban khong o vi tri ban can sa de co the ban can sa");
    return 1;
}

forward RuaTienTimer(playerid);
public RuaTienTimer(playerid)
{
	ClearAnimations(playerid);
	TogglePlayerControllable(playerid, 1);
	DeletePVar(playerid, "RuaTienTimer");
	SetPVarInt(playerid, "RuaTien", 0);
	new dirtymoney = PlayerInfo[playerid][pDirtyMoney];
	PlayerInfo[playerid][pCash] += dirtymoney;
	PlayerInfo[playerid][pDirtyMoney] = 0;
	new string[128];
	format(string, sizeof(string), "Ban nhan duoc {ff00ff}VND%d{ffffff} ", PlayerInfo[playerid][pDirtyMoney]);
	SendClientMessageEx(playerid, -1, string);
}

CMD:cbcs(playerid, params[]) return cmd_chebiencansa(playerid, params);
CMD:chebiencansa(playerid, params[])
{
    if(PlayerInfo[playerid][pLevel] < 2) return SendClientMessage(playerid, COLOR_WHITE, "{ffffff}[{ff0000}!{ffffff}] Ban can dat cap do 2 tro len moi co the che bien can sa");
	if(IsPlayerInRangeOfPoint(playerid, 3.0, POS_SANXUAT))
	{
        if(PlayerInfo[playerid][pWSeeds] <= 0) return SendClientMessage(playerid, COLOR_WHITE, "{ffffff}[{ff0000}!{ffffff}] Ban da het can sa tho de co the che bien");
		if(GetPVarInt(playerid, "SanXuat") < 1)
		{   
			SetTimerEx("SanXuatTimer", 15000, 0, "d", playerid);
			TogglePlayerControllable(playerid, 0);		
			ApplyAnimation(playerid, "BOMBER", "BOM_Plant", 4.0, 1, 0, 0, 0, 0, 1);				
			SetPVarInt(playerid, "SanXuat", 1);
			GameTextForPlayer(playerid, "~n~~n~~n~~n~~n~~n~~n~Dang Che Bien", 15000, 5);
		}
		else return SendClientMessageEx(playerid, COLOR_GREY, "Ban dang che bien can sa roi");
	}
	else return SendClientMessageEx(playerid, COLOR_GREY, "Ban khong dung o noi che bien can sa");
	return 1;
}

forward SanXuatTimer(playerid);
public SanXuatTimer(playerid)
{
	ClearAnimations(playerid);
	TogglePlayerControllable(playerid, 1);
	DeletePVar(playerid, "SanXuatTimer");
	SetPVarInt(playerid, "SanXuat", 0);
    PlayerInfo[playerid][pWSeeds]--;
	PlayerInfo[playerid][pCrack]++;
	new string[128];
	format(string, sizeof(string), "{ffffff}[{ff0000}!{ffffff}] Ban da che bien thanh cong 1 Can Sa ( Tho ) va ban nhan duoc 1 Can Sa ( Nguyen Chat )");
	SendClientMessageEx(playerid, COLOR_WHITE, string);
}


hook OnPlayerConnect(playerid)
{
    SetPVarInt(playerid, "ThuHoach", 0);
    SetPVarInt(playerid, "SanXuat", 0);
    SetPVarInt(playerid, "RuaTien", 0);
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    SetPVarInt(playerid, "ThuHoach", 0);
    SetPVarInt(playerid, "SanXuat", 0);
    SetPVarInt(playerid, "RuaTien", 0);
    return 1;
}

