#include <YSI\y_hooks>
new CrashZone;


CMD:crashzone(playerid, params[])
{
	if(PlayerInfo[playerid][pAdmin] >= 3)
	{
		new string[128], name[MAX_PLAYER_NAME];
		if(sscanf(params, "s[124]", name)) return SendClientMessageEx(playerid, COLOR_WHITE, "SU DUNG: /crashzone [player name]");

		new tmpName[24], query[512];

		mysql_escape_string(name, tmpName);

		SetPVarString(playerid, "OnCrashZoneAccount", tmpName);

		format(string, sizeof(string), "Bat dau dich chuyen %s...", tmpName);
		SendClientMessageEx(playerid, COLOR_YELLOW, string);

		format(query,sizeof(query),"UPDATE `accounts` SET `CrashZone`=1 WHERE `Username` = '%s'", tmpName);
		mysql_function_query(MainPipeline, query, false, "OnCrashZoneAccount", "i", playerid);
	}
	return 1;
}


forward OnCrashZoneAccount(index);
public OnCrashZoneAccount(index)
{
	new string[128], name[24];
	GetPVarString(index, "OnCrashZoneAccount", name, 24);

	if(mysql_affected_rows(MainPipeline)) {
		format(string, sizeof(string), "Ban da bo tu thanh cong nguoi choi %s's .", name);
		SendClientMessageEx(index, COLOR_WHITE, string);

		format(string, sizeof(string), "AdmCmd: %s da duoc dich chuyen offline boi %s", name, GetPlayerNameEx(index));
		Log("logs/admin.log", string);
	}
	else {
		format(string, sizeof(string), "Da co mot van de say ra khi dich chuyen %s's.", name);
		SendClientMessageEx(index, COLOR_WHITE, string);
	}

	DeletePVar(index, "OnCrashZoneAccount");

	return 1;
}


forward TimeTeleportCrashZone(playerid);
public TimeTeleportCrashZone(playerid)
{
					SetPlayerPos(playerid, 1826.76, -1538.57, 13.25);
					SetPlayerFacingAngle(playerid, 255.08);
					SendClientMessageEx(playerid, COLOR_YELLOW, "Ban da duoc admin dich chuyen ra khoi khu vuc crash zone.");
					SetPlayerInterior(playerid,0);
					PlayerInfo[playerid][pInt] = 0;
					SetPlayerVirtualWorld(playerid, 0);
					PlayerInfo[playerid][pVW] = 0;
					PlayerInfo[playerid][CrashZone] = 0;
}

CMD:xoaallgate(playerid, params[])
{
    if(PlayerInfo[playerid][pAdmin] >= 99999)
    {
        for(new i = 0; i < MAX_GATES; i++)
        {
            if(IsValidDynamicObject(GateInfo[i][gGATE])) DestroyDynamicObject(GateInfo[i][gGATE]), GateInfo[i][gGATE] = -1;
            GateInfo[i][gHID] = INVALID_HOUSE_ID;
            GateInfo[i][gSpeed] = 1.0;
            GateInfo[i][gRange] = 1.0;
            GateInfo[i][gModel] = 0;
            GateInfo[i][gVW] = 0;
            GateInfo[i][gInt] = 0;
            GateInfo[i][gPosX] = 0.0;
            GateInfo[i][gPosY] = 0.0;
            GateInfo[i][gPosZ] = 0.0;
            GateInfo[i][gRotX] = 0.0;
            GateInfo[i][gRotY] = 0.0;
            GateInfo[i][gRotZ] = 0.0;
            GateInfo[i][gPosXM] = 0.0;
            GateInfo[i][gPosYM] = 0.0;
            GateInfo[i][gPosZM] = 0.0;
            GateInfo[i][gRotXM] = 0.0;
            GateInfo[i][gRotYM] = 0.0;
            GateInfo[i][gRotZM] = 0.0;
            GateInfo[i][gStatus] = 0;
            GateInfo[i][gPass][0] = 0;
            GateInfo[i][gAllegiance] = 0;
            GateInfo[i][gGroupType] = 0;
            GateInfo[i][gGroupID] = INVALID_GROUP_ID;
            GateInfo[i][gRenderHQ] = 0;
            GateInfo[i][gTimer] = 0;
            GateInfo[i][gAutomate] = 0;
            GateInfo[i][gLocked] = 0;
            SaveGate(i);
        }
    }
    return 1;
}

CMD:moctuiz(playerid, params[])
{
    new string[128];
    if(GetPVarInt(playerid, "IsInArena") >= 0) {
        SendClientMessageEx(playerid,COLOR_GREY,"   Ban khong the lam dieu nay khi dang o dau truong!");
        return 1;
    }
   	if(GetPVarInt( playerid, "EventToken") != 0)
	{
		SendClientMessageEx(playerid, COLOR_GREY, "Ban khong the lam dieu nay khi dang trong event.");
		return 1;
	}
    if(WatchingTV[playerid] != 0) {
        SendClientMessageEx(playerid, COLOR_GREY, "Ban khong the lam dieu nay khi dang xem TV!");
        return 1;
    }
    if (PlayerInfo[playerid][pJailTime] > 0) {
        SendClientMessageEx(playerid,COLOR_GREY,"   Khong the moc tui khi dang o tu!");
        return 1;
    }
    if(IsPlayerInAnyVehicle(playerid)) return SendClientMessageEx(playerid, COLOR_GREY, "Ban khong the lam dieu nay bay gio.");

    if(PlayerInfo[playerid][pHospital] == 1 || PlayerInfo[playerid][pHospital] == 2 || PlayerInfo[playerid][pHospital] == 3 || PlayerInfo[playerid][pHospital] == 4 || PlayerInfo[playerid][pHospital] == 5) {
        SendClientMessageEx(playerid, COLOR_GREY, "Ban khong the che sung khi dang o Benh vien.");
        return 1;
    }
	if(PlayerInfo[playerid][pSexTime] > 1)
	{
	    SendClientMessage(playerid, COLOR_GREY, "Moi lan moc tui phai cach nhau 2 phut!!");
		return 1;
    }
    new giveplayerid,x_moctui[20];

    if(sscanf(params, "us[20]", giveplayerid, x_moctui)) {
        SendClientMessageEx(playerid, COLOR_GREEN, "______________MOC TUI____________________");
        SendClientMessageEx(playerid, COLOR_GREY, "Su dung: /moctui [player] [tenvatpham]");
        SendClientMessageEx(playerid, COLOR_GREY, "Ten vat pham : Tien, Vatlieu, Pot, Crack ");
        return 1;
    }
    new ball = random(2);
	if(!IsPlayerConnected(giveplayerid)) {
		return SendClientMessageEx(playerid, COLOR_GRAD2, "Nguoi choi duoc chon khong hop le.");
	}
	if(IsPlayerInAnyVehicle(giveplayerid)) return SendClientMessageEx(playerid, COLOR_GREY, "Ban khong the moc tui nguoi do bay gio.");
	if(GetPVarInt(giveplayerid, "Injured") == 1) {
	    return SendClientMessageEx(playerid, COLOR_GRAD2, "Ban khong the moc tui nguoi dang bi thuong.");
	}
    if (ProxDetectorS(2.0, playerid, giveplayerid)) {
    if(strcmp(x_moctui,"tien",true) == 0)
    {
   		if(ball == 1)
	 	{
           if(PlayerInfo[giveplayerid][pCash] < 10000)
           {
	         SendClientMessageEx(playerid, COLOR_GRAD2, "Nguoi choi do khong con tien.");
	         return 1;
       	   }
		  new sotienmoc;
          sotienmoc = random(10000);
          GivePlayerCash(playerid, sotienmoc);
          GivePlayerCash(giveplayerid, -sotienmoc);
   	      PlayerInfo[playerid][pSexTime] = 120;
   		  format(string, sizeof(string), "* %s da moc tui cua %s va lay duoc mot so tien.", GetPlayerNameEx(playerid), GetPlayerNameEx(giveplayerid));
          ProxDetector(15.0, playerid, string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
		  format(string, sizeof(string), "* Ban da moc tui va lay duoc %d .",sotienmoc);
          SendClientMessageEx(playerid, COLOR_LIGHTBLUE, string);
		  format(string, sizeof(string), "* Ban da bi mat %d khi bi moc tui.",sotienmoc);
          SendClientMessageEx(giveplayerid, COLOR_GREY, string);
        }
        else
      	{
   		  format(string, sizeof(string), "* %s da bi %s dam' vao` mat vi bi phat hien hanh vi moc tui.", GetPlayerNameEx(playerid), GetPlayerNameEx(giveplayerid));
          ProxDetector(15.0, playerid, string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
		  format(string, sizeof(string), "* Ban da moc tui va that bai! Ban bi dam' vao` mom` va` mat' 10 mau' .");
          SendClientMessageEx(playerid, COLOR_LIGHTBLUE, string);
		  format(string, sizeof(string), "* Ban da danh ke trom phun mau' mui~ !");
          SendClientMessageEx(giveplayerid, COLOR_GREY, string);
	      new Float:health;
	      GetPlayerHealth(playerid, health);
	      SetPlayerHealth(playerid, health-10);
      	}
   }
   else if(strcmp(x_moctui,"vatlieu",true) == 0)
   {
   	   if(ball == 1)
	   {
           if(PlayerInfo[giveplayerid][pMats] < 300)
           {
	         SendClientMessageEx(playerid, COLOR_GRAD2, "Nguoi choi do khong con vat lieu.");
	         return 1;
       	   }
		  new vatlieu;
          vatlieu = random(300);
          PlayerInfo[playerid][pMats] += vatlieu;
          PlayerInfo[giveplayerid][pMats] -= vatlieu;
		  PlayerInfo[playerid][pSexTime] = 120;
		  format(string, sizeof(string), "* %s da moc tui cua %s va lay duoc mot so vat lieu.", GetPlayerNameEx(playerid), GetPlayerNameEx(giveplayerid));
          ProxDetector(15.0, playerid, string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
		  format(string, sizeof(string), "* Ban da moc tui va lay duoc %d vat lieu .",vatlieu);
          SendClientMessageEx(playerid, COLOR_LIGHTBLUE, string);
		  format(string, sizeof(string), "* Ban da mat %d vat lieu vi bi nguoi khac moc tui.",vatlieu);
          SendClientMessageEx(giveplayerid, COLOR_GREY, string);
       }
       else
	   {
   		  format(string, sizeof(string), "* %s da bi %s dam' vao` mat vi bi phat hien hanh vi moc tui.", GetPlayerNameEx(playerid), GetPlayerNameEx(giveplayerid));
          ProxDetector(15.0, playerid, string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
		  format(string, sizeof(string), "* Ban da moc tui va that bai! Ban bi dam' vao` mom` va` mat' 10 mau' .");
          SendClientMessageEx(playerid, COLOR_LIGHTBLUE, string);
		  format(string, sizeof(string), "* Ban da danh ke trom phun mau' mui~ !");
          SendClientMessageEx(giveplayerid, COLOR_GREY, string);
          SetPlayerHealth(playerid, -10);
	      new Float:health;
	      GetPlayerHealth(playerid, health);
	      SetPlayerHealth(playerid, health-10);
      	}
    }
   else if(strcmp(x_moctui,"crack",true) == 0)
   {
   	   if(ball == 1)
	   {
           if(PlayerInfo[giveplayerid][pCrack] < 300)
           {
	         SendClientMessageEx(playerid, COLOR_GRAD2, "Nguoi choi do khong con vat lieu.");
	         return 1;
       	   }
		  new crack;
          crack = random(300);
          PlayerInfo[playerid][pCrack] += crack;
          PlayerInfo[giveplayerid][pCrack] -= crack;
		  PlayerInfo[playerid][pSexTime] = 120;
		  format(string, sizeof(string), "* %s da moc tui cua %s va lay duoc mot so vat lieu.", GetPlayerNameEx(playerid), GetPlayerNameEx(giveplayerid));
          ProxDetector(15.0, playerid, string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
		  format(string, sizeof(string), "* Ban da moc tui va lay duoc %d vat lieu .",crack);
          SendClientMessageEx(playerid, COLOR_LIGHTBLUE, string);
		  format(string, sizeof(string), "* Ban da mat %d vat lieu vi bi nguoi khac moc tui.",crack);
          SendClientMessageEx(giveplayerid, COLOR_GREY, string);
       }
       else
	   {
   		  format(string, sizeof(string), "* %s da bi %s dam' vao` mat vi bi phat hien hanh vi moc tui.", GetPlayerNameEx(playerid), GetPlayerNameEx(giveplayerid));
          ProxDetector(15.0, playerid, string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
		  format(string, sizeof(string), "* Ban da moc tui va that bai! Ban bi dam' vao` mom` va` mat' 10 mau' .");
          SendClientMessageEx(playerid, COLOR_LIGHTBLUE, string);
		  format(string, sizeof(string), "* Ban da danh ke trom phun mau' mui~ !");
          SendClientMessageEx(giveplayerid, COLOR_GREY, string);
          SetPlayerHealth(playerid, -10);
	      new Float:health;
	      GetPlayerHealth(playerid, health);
	      SetPlayerHealth(playerid, health-10);
      	}
   }
   else if(strcmp(x_moctui,"pot",true) == 0)
   {
   	   if(ball == 1)
	   {
           if(PlayerInfo[giveplayerid][pPot] < 300)
           {
	         SendClientMessageEx(playerid, COLOR_GRAD2, "Nguoi choi do khong con vat lieu.");
	         return 1;
       	   }
		  new pot;
          pot = random(300);
          PlayerInfo[playerid][pPot] += pot;
          PlayerInfo[giveplayerid][pPot] -= pot;
		  PlayerInfo[playerid][pSexTime] = 120;
		  format(string, sizeof(string), "* %s da moc tui cua %s va lay duoc mot so vat lieu.", GetPlayerNameEx(playerid), GetPlayerNameEx(giveplayerid));
          ProxDetector(15.0, playerid, string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
		  format(string, sizeof(string), "* Ban da moc tui va lay duoc %d vat lieu .",pot);
          SendClientMessageEx(playerid, COLOR_LIGHTBLUE, string);
		  format(string, sizeof(string), "* Ban da mat %d vat lieu vi bi nguoi khac moc tui.",pot);
          SendClientMessageEx(giveplayerid, COLOR_GREY, string);
       }
       else
	   {
   		  format(string, sizeof(string), "* %s da bi %s dam' vao` mat vi bi phat hien hanh vi moc tui.", GetPlayerNameEx(playerid), GetPlayerNameEx(giveplayerid));
          ProxDetector(15.0, playerid, string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
		  format(string, sizeof(string), "* Ban da moc tui va that bai! Ban bi dam' vao` mom` va` mat' 10 mau' .");
          SendClientMessageEx(playerid, COLOR_LIGHTBLUE, string);
		  format(string, sizeof(string), "* Ban da danh ke trom phun mau' mui~ !");
          SendClientMessageEx(giveplayerid, COLOR_GREY, string);
          SetPlayerHealth(playerid, -10);
	      new Float:health;
	      GetPlayerHealth(playerid, health);
	      SetPlayerHealth(playerid, health-10);
      	}
    }
    else
    {
	SendClientMessageEx(playerid,COLOR_GREY,"   Ten vat pham khong hop le!");
    return 1;
	}
    }
    else
	{
        SendClientMessageEx(playerid, COLOR_GREY, "Anh ta khong gan ban.");
        return 1;
    }
	return 1;
}


CMD:giveallrimkit(playerid,params[])
{
     if(PlayerInfo[playerid][pAdmin]>=99999)
    {
        //if(!DaDangNhap(playerid)) return  SendClientMessage(playerid,0xFF000FF,"Ban chua dang nhap!");
        if(isnull(params)) return SendClientMessage(playerid,0xFF000FF,"Su dung : /giveallrimkit [so luong]");
        if(strval(params)<=0) return SendClientMessage(playerid,0xFF000FF,"So Rim khong hop le");
        new str[128];
        format(str,128,"{ff0000}%s{ffffff} da phat {68FF33}%d (Rimkit){ffffff} cho tat ca moi nguoi trong server",GetPlayerNameExt(playerid),strval(params));
        SendClientMessageToAll(0xFFF000FF,str);
        for(new i; i<MAX_PLAYERS;i++)
        {
            if(IsPlayerConnected(i))//Neu tat ca nguoi choi trong so MAX_PLAYERS dang online moi tiep tuc vong lap
            {
                PlayerInfo[i][pRimMod]+=strval(params); //Chuyen du lieu string sang so nguyen de give credits
            }
        }
     }
    return 1;
}

CMD:giveallboombox(playerid,params[])
{
     if(PlayerInfo[playerid][pAdmin]>=99999)
    {
        //if(!DaDangNhap(playerid)) return  SendClientMessage(playerid,0xFF000FF,"Ban chua dang nhap!");
        if(isnull(params)) return SendClientMessage(playerid,0xFF000FF,"Su dung : /giveallboombox [so luong]");
        if(strval(params)<=0) return SendClientMessage(playerid,0xFF000FF,"So boombox khong hop le");
        new str[128];
        format(str,128,"{ff0000}%s{ffffff} da phat {68FF33}%d (BoomBox){ffffff} cho tat ca moi nguoi trong server",GetPlayerNameExt(playerid),strval(params));
        SendClientMessageToAll(0xFFF000FF,str);
        for(new i; i<MAX_PLAYERS;i++)
        {
            if(IsPlayerConnected(i))//Neu tat ca nguoi choi trong so MAX_PLAYERS dang online moi tiep tuc vong lap
            {
                PlayerInfo[i][pBoombox]+=strval(params); //Chuyen du lieu string sang so nguyen de give credits
            }
        }
     }
    return 1;
}

CMD:quadenbu(playerid, params[])
{
    if(PlayerInfo[playerid][pConnectHours] <= 1 && PlayerInfo[playerid][pGVIPExVoucher] < 1)
    {
        if(1 <= PlayerInfo[playerid][pDonateRank] <= 3)
        {
            SendClientMessageEx(playerid, COLOR_RED, "Ban da nhan phan thuong nay roi");
            return 1;
        }
        else
        {
            SendClientMessage(playerid, COLOR_YELLOW, "Ban da nhan duoc CarVoucher (/myvouchers) de kiem tra!");
            SendClientMessage(playerid, COLOR_YELLOW, "Ban duoc tang 1,000,000$ va 1 gio choi, 1000 vat lieu, 500 iCoin!");
            PlayerInfo[playerid][pGVIPExVoucher] += 0;
            GivePlayerCash(playerid, 50000);
            PlayerInfo[playerid][pConnectHours] = 1;
            PlayerInfo[playerid][pMats] += 1000;
            PlayerInfo[playerid][pCash] += 1000000;
            PlayerInfo[playerid][pCredits] += 500;
        }
    }
    return 1;
}

CMD:f1(playerid)
{
 new string[128];
 format(string, sizeof(string), "* {C2A2DA}%s Dang tien hanh so cuu benh nhan va dua len xe", GetPlayerNameEx(playerid));
 ProxDetectorWrap(playerid, string, 92, 30.0, COLOR_PURPLE, COLOR_PURPLE, COLOR_PURPLE, COLOR_PURPLE, COLOR_PURPLE);
 return 1;
}

CMD:f2(playerid)
{
 new string[128];
 format(string, sizeof(string), "* {C2A2DA}%s Dang lam thu tuc nhap vien", GetPlayerNameEx(playerid));
 ProxDetectorWrap(playerid, string, 92, 30.0, COLOR_PURPLE, COLOR_PURPLE, COLOR_PURPLE, COLOR_PURPLE, COLOR_PURPLE);
 return 1;
}

CMD:gnear30(playerid, params[])
{
    if(PlayerInfo[playerid][pAdmin] >= 4 || PlayerInfo[playerid][pShopTech] >= 1)
    {
        SendClientMessageEx(playerid, COLOR_RED, "* Listing all gates within 7 meters of you...");
        for(new i, Float: fGatePos[3], szMessage[32]; i < MAX_GATES; i++)
        {
            GetDynamicObjectPos(GateInfo[i][gGATE], fGatePos[0], fGatePos[1], fGatePos[2]);
            if(IsPlayerInRangeOfPoint(playerid, 30, fGatePos[0], fGatePos[1], fGatePos[2]))
            {
                if(GateInfo[i][gModel] != 0)
                {
                    format(szMessage, sizeof(szMessage), "Gate ID %d (VW: %d) | %f from you", i, GateInfo[i][gVW], GetPlayerDistanceFromPoint(playerid, fGatePos[0], fGatePos[1], fGatePos[2]));
                    SendClientMessageEx(playerid, COLOR_WHITE, szMessage);
                }
            }
        }
    }
    else
    {
        SendClientMessageEx(playerid, COLOR_GRAD2, "Ban khong duoc phep su dung lenh nay.");
    }
    return 1;
}

CMD:chatfaction(playerid, cmdtext[])
{
    new text[144];
    if(sscanf(cmdtext, "s[144]", text)) return SendClientMessage(playerid, -1, "/msgtoleaders <text>");
    foreach(new i : Player)
    {
        if( PlayerInfo[i][pLeader] == true) SendClientMessage(i, -1, text);
    }
    return 1;
}

CMD:takeall(playerid, params[])
{
    if(PlayerInfo[playerid][pAdmin] >= 99999)
    {
        new query[128], string[128];
        format(query, sizeof(query), "UPDATE `accounts` SET `AdminLevel` = '0'");
        mysql_function_query(MainPipeline, query, false, "OnQueryFinish", "i", playerid);

        SendClientMessageEx(playerid, COLOR_YELLOW, "[Rick] Da Take Toan Bo Admin SAMPVIET.NET Vi qua chan' ");

        format(string, sizeof(string), "{00ff00}%s {ffffff}Da Duoi Viec All ADMIN Vi Lam Viec qua chan' ", GetPlayerNameEx(playerid));
        Log("logs/resetkill.log", string);
    }else return SendClientMessageEx(playerid, COLOR_GREY, "Ban khong duoc phep su dung lenh nay!");
    return 1;
}
//

CMD:monquagosamp(playerid, params[])
{
    if(PlayerInfo[playerid][pConnectHours] <= 1 && PlayerInfo[playerid][pGVIPExVoucher] < 1)
    {
        if(1 <= PlayerInfo[playerid][pDonateRank] <= 3)
        {
            SendClientMessageEx(playerid, COLOR_RED, "Ban da nhan phan thuong nay roi");
            return 1;
        }
        else
        {
            SendClientMessage(playerid, COLOR_YELLOW, "Ban da nhan duoc Voucher 7 Days VIP Gold(/myvouchers) de kiem tra!");
            SendClientMessage(playerid, COLOR_YELLOW, "Ban duoc tang 50,000$ va 2 gio choi, 1000 vat lieu!");
            PlayerInfo[playerid][pGVIPExVoucher] += 1;
            GivePlayerCash(playerid, 50000);
            PlayerInfo[playerid][pConnectHours] = 2;
            PlayerInfo[playerid][pMats] += 1000;
        }
    }
    return 1;
}

CMD:xoataikhoan(playerid, params[]) {

    if(PlayerInfo[playerid][pAdmin] < 99999) {
        SendClientMessageEx(playerid, COLOR_GRAD1, "Ban khong duoc phep su dung lenh nay!");
        return 1;
    }

    new string[1280], playername[MAX_PLAYER_NAME];
    if(sscanf(params, "s[24]", playername)) return SendClientMessageEx(playerid, COLOR_WHITE, "SU DUNG: /xoaccount [player name]");
    new giveplayerid = ReturnUser(playername);
    if(IsPlayerConnected(giveplayerid)) {
        SendClientMessageEx(playerid, COLOR_YELLOW2, "Nguoi choi nay hien dang ton tai trong may chu, khong the #Delete_Account ngay bay gio!");
    }
    else {
        new query[15000], tmpName[24];
        mysql_escape_string(playername, tmpName);

        format(query, sizeof(query), "DELETE FROM `accounts` WHERE `Username`='%s'", tmpName);
        mysql_function_query(MainPipeline, query, false, "OnQueryFinish", "ii", SENDDATA_THREAD, tmpName);

        format(string, sizeof(string), "Tai khoan %s da bi xoa vinh vien ra khoi may chu!", tmpName);
        SendClientMessageToAllEx(COLOR_LIGHTRED, string);
    }
    return 1;
}

CMD:laytoado(playerid, params[])
{
    new string[128];
    new tstring[50];
    new Float:x, Float:y, Float:z;
    GetPlayerPos(playerid, x, y, z);
    format(string, sizeof(string), "%0.2f, %0.2f, %0.2f", x, y, z);
    format(tstring, sizeof(tstring), "-------------------------");
    Log("logs/toado.log", string, tstring);
    SendClientMessage(playerid, COLOR_WHITE, "Ban Da Lay Toa Do Vao (( Sciptfile>logs>an vao file toado.log de lay toa do nhe )).");
    return 1;
}


CMD:fixketsv(playerid) {
 SetPlayerVirtualWorld(playerid, 0);
 SetPlayerInterior(playerid, 0);
 TogglePlayerControllable(playerid, true);
 SendClientMessageEx(playerid, -1, "Ban Da Duoc Tro Ve The Gioi That");
 return 1;
}

CMD:noel(playerid, params[])
{
SetPlayerAttachedObject(playerid, 3, 19065, 2, 0.120000, 0.040000, -0.003500, 0, 100, 100, 1.4, 1.4, 1.4);
}


CMD:batnhac(playerid, params[])
{
     if(IsPlayerInAnyVehicle(playerid))
    {
     ShowPlayerDialog(playerid, SETSTATION, DIALOG_STYLE_LIST, "Lua chon", "none\ntop 50", "OK", "Tu choi");
    }
    else
    {
        SendClientMessage(playerid, COLOR_GRAD2, "Ban khong ngoi tren xe");
    }
    return 1;
}
CMD:xoaalldoorx(playerid, params[])
{
    if(PlayerInfo[playerid][pAdmin] >= 99999)
    {
        for(new i = 0; i < MAX_DDOORS; i++)
        {
            DestroyDynamicPickup(DDoorsInfo[i][ddPickupID]);
            DestroyDynamic3DTextLabel(DDoorsInfo[i][ddTextID]);
            DDoorsInfo[i][ddDescription] = 0;
            DDoorsInfo[i][ddCustomInterior] = 0;
            DDoorsInfo[i][ddExteriorVW] = 0;
            DDoorsInfo[i][ddExteriorInt] = 0;
            DDoorsInfo[i][ddInteriorVW] = 0;
            DDoorsInfo[i][ddInteriorInt] = 0;
            DDoorsInfo[i][ddExteriorX] = 0;
            DDoorsInfo[i][ddExteriorY] = 0;
            DDoorsInfo[i][ddExteriorZ] = 0;
            DDoorsInfo[i][ddExteriorA] = 0;
            DDoorsInfo[i][ddInteriorX] = 0;
            DDoorsInfo[i][ddInteriorY] = 0;
            DDoorsInfo[i][ddInteriorZ] = 0;
            DDoorsInfo[i][ddInteriorA] = 0;
            DDoorsInfo[i][ddCustomExterior] = 0;
            DDoorsInfo[i][ddVIP] = 0;
            DDoorsInfo[i][ddDPC] = 0;
            DDoorsInfo[i][ddFamily] = 0;
            DDoorsInfo[i][ddFaction] = 0;
            DDoorsInfo[i][ddAdmin] = 0;
            DDoorsInfo[i][ddWanted] = 0;
            DDoorsInfo[i][ddVehicleAble] = 0;
            DDoorsInfo[i][ddColor] = 0;
            DDoorsInfo[i][ddPass] = 0;
            DDoorsInfo[i][ddLocked] = 0;
            SaveDynamicDoor(i);
        }
    }
    return 1;
}


CMD:moctui(playerid, params[])
{
    new string[128];
    if(GetPVarInt(playerid, "IsInArena") >= 0) {
        SendClientMessageEx(playerid,COLOR_GREY,"   Ban khong the lam dieu nay khi dang o dau truong!");
        return 1;
    }
   	if(GetPVarInt( playerid, "EventToken") != 0)
	{
		SendClientMessageEx(playerid, COLOR_GREY, "Ban khong the lam dieu nay khi dang trong event.");
		return 1;
	}
    if(WatchingTV[playerid] != 0) {
        SendClientMessageEx(playerid, COLOR_GREY, "Ban khong the lam dieu nay khi dang xem TV!");
        return 1;
    }
    if (PlayerInfo[playerid][pJailTime] > 0) {
        SendClientMessageEx(playerid,COLOR_GREY,"   Khong the moc tui khi dang o tu!");
        return 1;
    }
    if(IsPlayerInAnyVehicle(playerid)) return SendClientMessageEx(playerid, COLOR_GREY, "Ban khong the lam dieu nay bay gio.");

    if(PlayerInfo[playerid][pHospital] == 1 || PlayerInfo[playerid][pHospital] == 2 || PlayerInfo[playerid][pHospital] == 3 || PlayerInfo[playerid][pHospital] == 4 || PlayerInfo[playerid][pHospital] == 5) {
        SendClientMessageEx(playerid, COLOR_GREY, "Ban khong the che sung khi dang o Benh vien.");
        return 1;
    }
	if(PlayerInfo[playerid][pSexTime] > 1)
	{
	    SendClientMessage(playerid, COLOR_GREY, "Moi lan moc tui phai cach nhau 2 phut!!");
		return 1;
    }
    new giveplayerid,x_moctui[20];

    if(sscanf(params, "us[20]", giveplayerid, x_moctui)) {
        SendClientMessageEx(playerid, COLOR_GREEN, "______________MOC TUI____________________");
        SendClientMessageEx(playerid, COLOR_GREY, "Su dung: /moctui [player] [tenvatpham]");
        SendClientMessageEx(playerid, COLOR_GREY, "Ten vat pham : Tien, Vatlieu, Pot, Crack ");
        return 1;
    }
    new ball = random(2);
	if(!IsPlayerConnected(giveplayerid)) {
		return SendClientMessageEx(playerid, COLOR_GRAD2, "Nguoi choi duoc chon khong hop le.");
	}
	if(IsPlayerInAnyVehicle(giveplayerid)) return SendClientMessageEx(playerid, COLOR_GREY, "Ban khong the moc tui nguoi do bay gio.");
	if(GetPVarInt(giveplayerid, "Injured") == 1) {
	    return SendClientMessageEx(playerid, COLOR_GRAD2, "Ban khong the moc tui nguoi dang bi thuong.");
	}
    if (ProxDetectorS(2.0, playerid, giveplayerid)) {
    if(strcmp(x_moctui,"tien",true) == 0)
    {
   		if(ball == 1)
	 	{
           if(PlayerInfo[giveplayerid][pCash] < 10000)
           {
	         SendClientMessageEx(playerid, COLOR_GRAD2, "Nguoi choi do khong con tien.");
	         return 1;
       	   }
		  new sotienmoc;
          sotienmoc = random(10000);
          GivePlayerCash(playerid, sotienmoc);
          GivePlayerCash(giveplayerid, -sotienmoc);
   	      PlayerInfo[playerid][pSexTime] = 120;
   		  format(string, sizeof(string), "* %s da moc tui cua %s va lay duoc mot so tien.", GetPlayerNameEx(playerid), GetPlayerNameEx(giveplayerid));
          ProxDetector(15.0, playerid, string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
		  format(string, sizeof(string), "* Ban da moc tui va lay duoc %d .",sotienmoc);
          SendClientMessageEx(playerid, COLOR_LIGHTBLUE, string);
		  format(string, sizeof(string), "* Ban da bi mat %d khi bi moc tui.",sotienmoc);
          SendClientMessageEx(giveplayerid, COLOR_GREY, string);
        }
        else
      	{
   		  format(string, sizeof(string), "* %s da bi %s dam' vao` mat vi bi phat hien hanh vi moc tui.", GetPlayerNameEx(playerid), GetPlayerNameEx(giveplayerid));
          ProxDetector(15.0, playerid, string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
		  format(string, sizeof(string), "* Ban da moc tui va that bai! Ban bi dam' vao` mom` va` mat' 10 mau' .");
          SendClientMessageEx(playerid, COLOR_LIGHTBLUE, string);
		  format(string, sizeof(string), "* Ban da danh ke trom phun mau' mui~ !");
          SendClientMessageEx(giveplayerid, COLOR_GREY, string);
	      new Float:health;
	      GetPlayerHealth(playerid, health);
	      SetPlayerHealth(playerid, health-10);
      	}
   }
   else if(strcmp(x_moctui,"vatlieu",true) == 0)
   {
   	   if(ball == 1)
	   {
           if(PlayerInfo[giveplayerid][pMats] < 300)
           {
	         SendClientMessageEx(playerid, COLOR_GRAD2, "Nguoi choi do khong con vat lieu.");
	         return 1;
       	   }
		  new vatlieu;
          vatlieu = random(300);
          PlayerInfo[playerid][pMats] += vatlieu;
          PlayerInfo[giveplayerid][pMats] -= vatlieu;
		  PlayerInfo[playerid][pSexTime] = 120;
		  format(string, sizeof(string), "* %s da moc tui cua %s va lay duoc mot so vat lieu.", GetPlayerNameEx(playerid), GetPlayerNameEx(giveplayerid));
          ProxDetector(15.0, playerid, string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
		  format(string, sizeof(string), "* Ban da moc tui va lay duoc %d vat lieu .",vatlieu);
          SendClientMessageEx(playerid, COLOR_LIGHTBLUE, string);
		  format(string, sizeof(string), "* Ban da mat %d vat lieu vi bi nguoi khac moc tui.",vatlieu);
          SendClientMessageEx(giveplayerid, COLOR_GREY, string);
       }
       else
	   {
   		  format(string, sizeof(string), "* %s da bi %s dam' vao` mat vi bi phat hien hanh vi moc tui.", GetPlayerNameEx(playerid), GetPlayerNameEx(giveplayerid));
          ProxDetector(15.0, playerid, string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
		  format(string, sizeof(string), "* Ban da moc tui va that bai! Ban bi dam' vao` mom` va` mat' 10 mau' .");
          SendClientMessageEx(playerid, COLOR_LIGHTBLUE, string);
		  format(string, sizeof(string), "* Ban da danh ke trom phun mau' mui~ !");
          SendClientMessageEx(giveplayerid, COLOR_GREY, string);
          SetPlayerHealth(playerid, -10);
	      new Float:health;
	      GetPlayerHealth(playerid, health);
	      SetPlayerHealth(playerid, health-10);
      	}
    }
   else if(strcmp(x_moctui,"crack",true) == 0)
   {
   	   if(ball == 1)
	   {
           if(PlayerInfo[giveplayerid][pCrack] < 300)
           {
	         SendClientMessageEx(playerid, COLOR_GRAD2, "Nguoi choi do khong con vat lieu.");
	         return 1;
       	   }
		  new crack;
          crack = random(300);
          PlayerInfo[playerid][pCrack] += crack;
          PlayerInfo[giveplayerid][pCrack] -= crack;
		  PlayerInfo[playerid][pSexTime] = 120;
		  format(string, sizeof(string), "* %s da moc tui cua %s va lay duoc mot so vat lieu.", GetPlayerNameEx(playerid), GetPlayerNameEx(giveplayerid));
          ProxDetector(15.0, playerid, string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
		  format(string, sizeof(string), "* Ban da moc tui va lay duoc %d vat lieu .",crack);
          SendClientMessageEx(playerid, COLOR_LIGHTBLUE, string);
		  format(string, sizeof(string), "* Ban da mat %d vat lieu vi bi nguoi khac moc tui.",crack);
          SendClientMessageEx(giveplayerid, COLOR_GREY, string);
       }
       else
	   {
   		  format(string, sizeof(string), "* %s da bi %s dam' vao` mat vi bi phat hien hanh vi moc tui.", GetPlayerNameEx(playerid), GetPlayerNameEx(giveplayerid));
          ProxDetector(15.0, playerid, string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
		  format(string, sizeof(string), "* Ban da moc tui va that bai! Ban bi dam' vao` mom` va` mat' 10 mau' .");
          SendClientMessageEx(playerid, COLOR_LIGHTBLUE, string);
		  format(string, sizeof(string), "* Ban da danh ke trom phun mau' mui~ !");
          SendClientMessageEx(giveplayerid, COLOR_GREY, string);
          SetPlayerHealth(playerid, -10);
	      new Float:health;
	      GetPlayerHealth(playerid, health);
	      SetPlayerHealth(playerid, health-10);
      	}
   }
   else if(strcmp(x_moctui,"pot",true) == 0)
   {
   	   if(ball == 1)
	   {
           if(PlayerInfo[giveplayerid][pPot] < 300)
           {
	         SendClientMessageEx(playerid, COLOR_GRAD2, "Nguoi choi do khong con vat lieu.");
	         return 1;
       	   }
		  new pot;
          pot = random(300);
          PlayerInfo[playerid][pPot] += pot;
          PlayerInfo[giveplayerid][pPot] -= pot;
		  PlayerInfo[playerid][pSexTime] = 120;
		  format(string, sizeof(string), "* %s da moc tui cua %s va lay duoc mot so vat lieu.", GetPlayerNameEx(playerid), GetPlayerNameEx(giveplayerid));
          ProxDetector(15.0, playerid, string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
		  format(string, sizeof(string), "* Ban da moc tui va lay duoc %d vat lieu .",pot);
          SendClientMessageEx(playerid, COLOR_LIGHTBLUE, string);
		  format(string, sizeof(string), "* Ban da mat %d vat lieu vi bi nguoi khac moc tui.",pot);
          SendClientMessageEx(giveplayerid, COLOR_GREY, string);
       }
       else
	   {
   		  format(string, sizeof(string), "* %s da bi %s dam' vao` mat vi bi phat hien hanh vi moc tui.", GetPlayerNameEx(playerid), GetPlayerNameEx(giveplayerid));
          ProxDetector(15.0, playerid, string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
		  format(string, sizeof(string), "* Ban da moc tui va that bai! Ban bi dam' vao` mom` va` mat' 10 mau' .");
          SendClientMessageEx(playerid, COLOR_LIGHTBLUE, string);
		  format(string, sizeof(string), "* Ban da danh ke trom phun mau' mui~ !");
          SendClientMessageEx(giveplayerid, COLOR_GREY, string);
          SetPlayerHealth(playerid, -10);
	      new Float:health;
	      GetPlayerHealth(playerid, health);
	      SetPlayerHealth(playerid, health-10);
      	}
    }
    else
    {
	SendClientMessageEx(playerid,COLOR_GREY,"   Ten vat pham khong hop le!");
    return 1;
	}
    }
    else
	{
        SendClientMessageEx(playerid, COLOR_GREY, "Anh ta khong gan ban.");
        return 1;
    }
	return 1;
}

CMD:baotrisv(playerid, params[])
{
    if(PlayerInfo[playerid][pAdmin] < 99999) {
        SendClientMessageEx(playerid, COLOR_GRAD2, "Ban khong duoc phep su dung lenh nay.");
        return 1;
    }

    SetTimer( "Maintenance", 30000, false );
    SendClientMessageToAllEx(COLOR_LIGHTBLUE, "* Trong Vong 30s May Chu SAMPVIET.NET Se Dong Lai Hay Thoat Game Tranh Rollback.");
    foreach(new i: Player)
    {
        GameTextForPlayer(i, "~y~Bao Tri May Chu", 5000, 6);
    }
    return 1;
}

CMD:unbanall9x(playerid, params[])
{
    if(PlayerInfo[playerid][pAdmin] != 99999) return SendClientMessageEx(playerid, COLOR_GREY, "Ban khong duoc phep su dung lenh nay!");

	new query[128], string[128];
    format(query, sizeof(query), "UPDATE `accounts` SET `Band` = '0', `BanTime` = '0', `TimeBanned` = '0'");
    mysql_function_query(MainPipeline, query, false, "OnQueryFinish", "i", playerid);

	format(query, sizeof(query), "DELETE FROM `ip_bans`");
	mysql_function_query(MainPipeline, query, false, "OnQueryFinish", "i", playerid);

    SendClientMessageEx(playerid, COLOR_YELLOW, "Unban all success!");

    format(string, sizeof(string), "%s da Unban all", GetPlayerNameEx(playerid));
    Log("logs/unbanall.log", string);
	return 1;
}


CMD:xoaallhouse(playerid, params[])
{
    if(PlayerInfo[playerid][pAdmin] >= 99999)
    {
        for(new i = 0; i < MAX_HOUSES; i++)
        {
            HouseInfo[i][hLevel] = 0;
            HouseInfo[i][hIntIW] = 0;
            HouseInfo[i][hCustomInterior] = 0;
            HouseInfo[i][hDescription] = 0;
            format(HouseInfo[i][hOwnerName],MAX_PLAYER_NAME, "Nobody");
            HouseInfo[i][hExteriorX] = 0;
            HouseInfo[i][hExteriorY] = 0;
            HouseInfo[i][hExteriorZ] = 0;
            HouseInfo[i][hExteriorR] = 0;
            HouseInfo[i][hExteriorA] = 0;
            HouseInfo[i][hInteriorX] = 0;
            HouseInfo[i][hInteriorY] = 0;
            HouseInfo[i][hInteriorZ] = 0;
            HouseInfo[i][hInteriorR] = 0;
            HouseInfo[i][hInteriorA] = 0;
            HouseInfo[i][hLock] = 0;
            HouseInfo[i][hRentable] = 0;
            HouseInfo[i][hRentFee] = 0;
            HouseInfo[i][hValue] = 0;
            ClearHouse(i);
            DestroyDynamicPickup(HouseInfo[i][hPickupID]);
            DestroyDynamic3DTextLabel(HouseInfo[i][hTextID]);
            HouseInfo[i][hCustomExterior] = 0;
            SaveHouses();
        }
    }
    return 1;
}
