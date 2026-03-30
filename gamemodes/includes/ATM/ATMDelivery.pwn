/*
 * Irresistible Gaming (c) 2024
 * Developed by Alex Phuc
 * Module: CUOP ATM
 * Purpose: ATM EVENT
 */

new DangCuopATM[MAX_PLAYERS];
new bool:Cuopatm_Lock = false;


CMD:cuopatm(playerid, params[])
{
    if(PlayerInfo[playerid][pWantedLevel] >= 6) return SendClientMessageEx(playerid, COLOR_LIGHTRED, "Ban Dang La Toi Pham Bi Truy Na Toan Quoc ( 6 Sao ) Khong The Cuop ATM Them nua.");
    if(Cuopatm_Lock)
	{
        SendClientMessageEx(playerid, COLOR_GREY, "May chu hien tai da khoa chuc nang nay, vui long thu lai sau.");
		return 1;
	}
	if(!IsAtATM(playerid))
	{
		SendClientMessageEx(playerid, COLOR_GREY, "   Ban phai o ATM!");
		return 1;
	}
    if(DangCuopATM[playerid] == 0)
    {
        SetPVarInt(playerid, "CuopATMTime", 30);
    	SetTimerEx("CuopATM", 1000, 0, "d", playerid);

    	DangCuopATM[playerid] = 1;
    	return 1;
    }else SendClientMessageEx(playerid, COLOR_GREEN, "Ban dang Cuop ATM roi khong the tiep tuc");
	return 1;
}

forward CuopATM(playerid);
public CuopATM(playerid)
{
    SetPVarInt(playerid, "CuopATMTime", GetPVarInt(playerid, "CuopATMTime")-1);

    new string[1280];
    format(string, sizeof(string), "~n~~n~~n~~n~~n~~n~~n~~n~~n~~w~%d Giay Con Lai", GetPVarInt(playerid, "CuopATMTime"));
    GameTextForPlayer(playerid, string, 1100, 3);
	ApplyAnimation(playerid, "COP_AMBIENT", "COPBROWSE_LOOP", 4.1, 1, 0, 0, 0, 0, 1);

	if(GetPVarInt(playerid, "CuopATMTime") > 0) SetTimerEx("CuopATM", 1000, 0, "d", playerid);

    if(GetPVarInt(playerid, "CuopATMTime") <= 0)
    {
        ClearAnimations(playerid);
        DeletePVar(playerid, "CuopATMTime");
        DeletePVar(playerid, "CuopATM");

        DangCuopATM[playerid] = 0;

        PlayerInfo[playerid][pWantedLevel] += 6;
        PlayerInfo[playerid][pCash] += 1000000;
        SendClientMessageEx(playerid, COLOR_GREEN, "Ban ATM Thanh Cong Va Nhan Duoc 1 trieu vnd$");
    }
	return 1;
}

stock LockCuopAtm()
{
	Cuopatm_Lock = false;
}

stock MoCuopAtm()
{
	Cuopatm_Lock = true;
}

CMD:lockcuopatm(playerid, params[])
{
	if(PlayerInfo[playerid][pAdmin] >= 99999)
	{
		if(!Cuopatm_Lock)
		{
            new string[128];
			Cuopatm_Lock = true;
			format(string, sizeof(string), "LSGORP: ADMIN Da khoa lai Cuop ATM.");
		    SendClientMessageToAllEx(COLOR_WHITE, string);
		}
		else
		{
            new string[128];
			format(string, sizeof(string), "LSGORP: ADMIN Da Mo khoa  Cuop ATM Moi Nguoi Co The Den ATM De Cuop nhe'.");
		    SendClientMessageToAllEx(COLOR_WHITE, string);
			Cuopatm_Lock = false;
		}
	}
	return 1;
}

CMD:NgungCuop(playerid, params[])
{
   if(DangCuopATM[playerid] == 0)
    {
        ClearAnimations(playerid);
        DeletePVar(playerid, "CuopATMTime");
        DeletePVar(playerid, "CuopATM");
        SendClientMessageEx(playerid, COLOR_GREY, "Ban Huy Thanh Cong");
        DangCuopATM[playerid] = 0;
}
        else SendClientMessageEx(playerid, COLOR_GREY, "Ban Khong Cuop Atm");
}
