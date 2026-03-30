#include <a_samp>
#include <YSI\y_hooks>

#define    DIALOG_LAYHANGContainer         (5131)
#define    JOB_Container                   (5132)

#define    Time_LayHangContainer  10
#define    Time_LayHangContainer2  10
#define    Time_LayHangContainer3  10
#define    Time_LayHangContainer4  10

new bool:onContainerX[MAX_PLAYERS];
new bool:onContainerS[MAX_PLAYERS];
new bool:onContainerC[MAX_PLAYERS];
new bool:onContainerZ[MAX_PLAYERS];
new bool:onContainerB[MAX_PLAYERS];
new bool:onContainerV[MAX_PLAYERS];

new Trailer[MAX_PLAYERS];

new JobContainerID = 28;

stock ShowJOB_Container(playerid) {
	if(PlayerInfo[playerid][pLevel] <= 3) {
		SendClientMessageEx(playerid, COLOR_GREY, "Ban can phai dat cap do 3 tro len moi co the nhan cong viec nay");
		return 1;
	}
	new name[1280];
    format(name, sizeof(name), "{ffff00}=>{FFFFFF} Huong Dan Cong Viec\n{ffff00}=>{FFFFFF} Xin Viec\n{ffff00}=>{FFFFFF} Nghi Viec");
	ShowPlayerDialog(playerid, JOB_Container, DIALOG_STYLE_LIST, "CONTAINER JOB", name, "Chon", "Huy Bo");
	return 1;
}

stock ResetContainer()
{
	Container_Lock = False;
}

CMD:resetxecontainer(playerid, params[])
{
	if(PlayerInfo[playerid][pAdmin] >= 4)
	{
		for(new i = 0; i < sizeof(ContainerVehicles); i++)
		{
			if(!IsVehicleOccupied(ContainerVehicles[i]))
			{
				SetVehicleVirtualWorld(ContainerVehicles[i], 0);
				LinkVehicleToInterior(ContainerVehicles[i], 0);
				SetVehicleToRespawn(ContainerVehicles[i]);
			}
		}
		SendClientMessageEx(playerid, COLOR_WHITE, "[{FF0000}!{ffffff}] Ban da Reset toan bo phuong tien Container thanh cong");
	}
	return 1;
}

CMD:huybocontainer(playerid, params[])	{
	if(PlayerInfo[playerid][pJob] == 28 || PlayerInfo[playerid][pJob2] == 28)
	{
		if(GetPVarInt(playerid, "Dalayhangcontainer") == 1)
	    {
		    onContainerX[playerid] = false;
		    onContainerS[playerid] = false;
		    onContainerC[playerid] = false;
		    onContainerV[playerid] = false;
		    onContainerB[playerid] = false;
		    onContainerZ[playerid] = false;
			DisablePlayerCheckpoint(playerid);
			SetPVarInt(playerid, "Dalayhangcontainer", 0);
			SendClientMessage(playerid, COLOR_WHITE, "[{FF0000}!{ffffff}] Ban da huy bo thung hang Container thanh cong");
		    DestroyVehicle(Trailer[playerid]);
		} else return SendClientMessageEx(playerid, COLOR_GREY,"Ban hien tai khong co thung Container nao de huy bo");
	}
	return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[]) {
	if(dialogid == JOB_Container && response == 1) {
		if(listitem == 0) {

		}
		if(listitem == 1) {
			if(PlayerInfo[playerid][pDonateRank] == 0) {
				if(PlayerInfo[playerid][pJob] == 0) {
					PlayerInfo[playerid][pJob] = JobContainerID;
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
					PlayerInfo[playerid][pJob] = JobContainerID;
					new name[1280];
    				format(name, sizeof(name), "[{ff0000}!{ffffff}] Ban da nhan cong viec {99cc00}%s (1){ffffff} thanh cong", GetJobName(PlayerInfo[playerid][pJob]));
    				SendClientMessage(playerid, COLOR_WHITE, name);
    				return 1;
				}else if(PlayerInfo[playerid][pJob2] == 0){
					PlayerInfo[playerid][pJob2] = JobContainerID;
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
	if(dialogid == DIALOG_LAYHANGContainer && response == 1) {
       	if(listitem == 0) // Dau Mo
	    {
			SendClientMessageEx(playerid, COLOR_GREY, "Ban dang lay hang vui long doi trong giay lat");
            SetPVarInt(playerid, "ContainerTG", 10);
            SetTimerEx("ContainerTG", 1000, 0, "d", playerid);
            TogglePlayerControllable(playerid, false);
            SetPVarInt(playerid, "Dalayhangcontainer", 1);
		    Trailer[playerid] = CreateVehicle(584, 2742.1401,-2431.0876,13.3426,267.0903, 0, random(255), random(255), 60 * 10);
            SetTimerEx("LayHangContainer", Time_LayHangContainer*1000, 0, "ii", playerid);
			return 1;
		}
		if(listitem == 1) // Vu Khi
	    {
			SendClientMessageEx(playerid, COLOR_GREY, "Ban dang lay hang vui long doi trong giay lat");
            SetPVarInt(playerid, "ContainerTG", 10);
            SetTimerEx("ContainerTG", 1000, 0, "d", playerid);
            TogglePlayerControllable(playerid, false);
            SetPVarInt(playerid, "Dalayhangcontainer", 1);
		    Trailer[playerid] = CreateVehicle(435, 2742.1401,-2431.0876,13.3426,267.0903, 0, random(255), random(255), 60 * 10);
            SetTimerEx("LayHangContainer2", Time_LayHangContainer2*1000, 0, "ii", playerid);
			return 1;
		}
		if(listitem == 2) // Vat Lieu
	    {
			SendClientMessageEx(playerid, COLOR_GREY, "Ban dang lay hang vui long doi trong giay lat");
            SetPVarInt(playerid, "ContainerTG", 10);
            SetTimerEx("ContainerTG", 1000, 0, "d", playerid);
            TogglePlayerControllable(playerid, false);
            SetPVarInt(playerid, "Dalayhangcontainer", 1);
		    Trailer[playerid] = CreateVehicle(435, 2742.1401,-2431.0876,13.3426,267.0903, 0, random(255), random(255), 60 * 10);
            SetTimerEx("LayHangContainer2", Time_LayHangContainer2*1000, 0, "ii", playerid);
			return 1;
		}
	}
	return 1;
}

CMD:giaohang(playerid, params[]) {
	if(GetPVarInt(playerid, "Dalayhangcontainer") == 1) {
		if(IsPlayerInRangeOfPoint(playerid, 3.0, 2769.0081,-2456.1147,13.6432)) {

	        //new money = 4500+random(3200);
	        //PlayerInfo[playerid][pCash] += money;

	      //  new rand = random(100);
	       // if(rand >= 0 && rand <= 30) {
	        //	PlayerInfo[playerid][pXP] += 10;
	        }

	        new string[1280];
	       // format(string, sizeof(string), "{ffffff}[{ff0000}!{ffffff}] Ban da giao thanh cong thung hang den nha kho va ban nhan duoc %sVND", number_format(money));
			SendClientMessageEx(playerid, COLOR_WHITE, string);

			RemovePlayerAttachedObject(playerid, 1);
			SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

			ApplyAnimation(playerid,"BOMBER","BOM_Plant",4.0,0,0,0,0,0,1);

			//DaLayHangBV[playerid] = 0;
			DeletePVar(playerid,"Dalayhangcontainer");
			DisablePlayerCheckpoint(playerid);
		//	return 1;
		} else SendClientMessageEx(playerid, COLOR_GREY, "Ban khong o khu vuc giao thung hang de co the giao thung hang Container");
	//}else SendClientMessageEx(playerid, COLOR_GREY, "Ban dang lay thung hang hay cho");
	return 1;
}

hook OnPlayerDisconnect(playerid, reason)		{
	if(PlayerInfo[playerid][pJob] == 28 || PlayerInfo[playerid][pJob2] == 28)
	{
		if(GetPVarInt(playerid, "Dalayhangcontainer") == 1)
	    {
		    onContainerX[playerid] = false;
		    onContainerS[playerid] = false;
		    onContainerC[playerid] = false;
		    onContainerV[playerid] = false;
		    onContainerB[playerid] = false;
		    onContainerZ[playerid] = false;
			DisablePlayerCheckpoint(playerid);
			SetPVarInt(playerid, "Dalayhangcontainer", 0);
			SendClientMessage(playerid, COLOR_WHITE, "[{FF0000}!{ffffff}] Ban da huy bo thung hang Container thanh cong");
		    DestroyVehicle(Trailer[playerid]);
		} else return SendClientMessageEx(playerid, COLOR_GREY,"Ban hien tai khong co thung hang container nao de huy bo");
	}
	return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
	if(newkeys & KEY_ANALOG_UP)
	{
		if(IsPlayerInRangeOfPoint(playerid, 5.0, 2769.0081,-2456.1147,13.6432))
		{
			if(PlayerInfo[playerid][pJob] == 28 || PlayerInfo[playerid][pJob2] == 28)
			{
			    new vehicleid = GetPlayerVehicleID(playerid);
		        if(IsAContainerCar(vehicleid) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
		        {
			        if(GetPVarInt(playerid, "Dalayhangcontainer") == 0)
	                {
	                	ShowPlayerDialog(playerid, DIALOG_LAYHANGContainer, DIALOG_STYLE_LIST, "LAY HANG CONTAINER","Dau Mo\nVu Khi\nVat Lieu", "Lay Hang", "Huy Bo");
			        }else return SendClientMessageEx(playerid, COLOR_GREY, "Ban da lay hang truoc do roi - Ban khong the lay them duoc nua");
			    }else return SendClientMessageEx(playerid, COLOR_GREY, "Ban khong o tren xe Container de co the lay hang");
			} else SendClientMessageEx(playerid, COLOR_GREY, "Ban chua nhan cong viec Container nen khong the lay hang");
		}
	}
	if(PRESSED(KEY_YES)){
		if(ActorPos(playerid, ActorJob[33])) return ShowJOB_Container(playerid);
	}
    return 1;
}

hook OnPlayerExitVehicle(playerid, vehicleid, params[])
{
	return 1;
}

hook OnPlayerEnterCheckpoint(playerid)
{
	if(onContainerX[playerid]) // if it's true
    {
        new vehicleid = GetPlayerVehicleID(playerid);
	    if(IsAContainerCar(vehicleid) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
	    {
	      new trailer = GetVehicleTrailer(vehicleid);
	      if(IsTrailerAttachedToVehicle(vehicleid) && trailer == Trailer[playerid])
          {
	          if(IsPlayerInRangeOfPoint(playerid,10.0,250.0959,1396.4978,10.5859))
	          {
		          SendClientMessageEx(playerid, COLOR_WHITE, "[{FF0000}!{ffffff}] Ban da van chuyen thung hang Container den vi tri can giao thanh cong - Hay quay tro lai ben cang de nhan tien");
		          SetPlayerCheckpoint(playerid, 2769.0454,-2452.2751,13.6432, 10.0);
		          PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
		          onContainerX[playerid] = false;
		          onContainerS[playerid] = true;
	          }else return SendClientMessageEx(playerid, COLOR_GREY, "Vui long thu lai");
	       }else return SendClientMessageEx(playerid, COLOR_GREY, "Ban khong co thung hang nao de giao");
	    }else return SendClientMessageEx(playerid, COLOR_GREY, "Ban khong phuong tien yeu cau de giao hang");
    }
    if(onContainerS[playerid]) // if it's true
    {
        new vehicleid = GetPlayerVehicleID(playerid);
	    if(IsAContainerCar(vehicleid) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
	    {
          if(IsPlayerInRangeOfPoint(playerid,10.0,2769.0454,-2452.2751,13.6432))
          {
	        new cash = 1330+random(700);
	        new daumo = 3+random(2);
	        PlayerInfo[playerid][pCash] += cash;
	        PlayerInfo[playerid][pDau] += daumo;
            new string[1280];
            format(string, sizeof(string), "[{FF0000}!{ffffff}] Ban da giao thanh cong thung hang dau mo den vi tri can giao va nhan duoc %dVND va %dL Dau Mo", cash, daumo);
	        SendClientMessageEx(playerid, COLOR_WHITE, string);
	        DisablePlayerCheckpoint(playerid);
	        if(IsAContainerCar(vehicleid)) SetVehicleToRespawn(vehicleid);
	        DestroyVehicle(Trailer[playerid]);
	        onContainerS[playerid] = false;
	        SetPVarInt(playerid, "Dalayhangcontainer", 0);
          }
	    }
	    else return SendClientMessageEx(playerid, COLOR_GREY, "Ban khong lai phuong tien van tai hang hoa duoc yeu cau de co the tra xe va nhan tien");
    }
    // DON HANG 2
    if(onContainerZ[playerid]) // if it's true
    {
        new vehicleid = GetPlayerVehicleID(playerid);
	    if(IsAContainerCar(vehicleid) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
	    {
	      new trailer = GetVehicleTrailer(vehicleid);
	      if(IsTrailerAttachedToVehicle(vehicleid) && trailer == Trailer[playerid])
          {
	          if(IsPlayerInRangeOfPoint(playerid,10.0,405.7430,2453.0269,16.5000))
	          {
		          SendClientMessageEx(playerid, COLOR_WHITE, "[{FF0000}!{ffffff}] Ban da van chuyen thung hang Container den vi tri can giao thanh cong - Hay quay tro lai ben cang de nhan tien");
		          SetPlayerCheckpoint(playerid, 2769.0454,-2452.2751,13.6432, 10.0);
		          PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
		          onContainerZ[playerid] = false;
		          onContainerC[playerid] = true;
	          }else return SendClientMessageEx(playerid, COLOR_GREY, "Vui long thu lai");
	       }else return SendClientMessageEx(playerid, COLOR_GREY, "Ban khong co thung hang nao de giao");
	    }else return SendClientMessageEx(playerid, COLOR_GREY, "Ban khong phuong tien yeu cau de giao hang");
    }
    if(onContainerC[playerid]) // if it's true
    {
        new vehicleid = GetPlayerVehicleID(playerid);
	    if(IsAContainerCar(vehicleid) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
	    {
          if(IsPlayerInRangeOfPoint(playerid,10.0,2769.0454,-2452.2751,13.6432))
          {
	        new cash = 1900+random(700);
	        new banve = 3+random(4);
	        PlayerInfo[playerid][pCash] += cash;
	        PlayerInfo[playerid][pBanve] += banve;
            new string[1280];
            format(string, sizeof(string), "[{FF0000}!{ffffff}] Ban da giao thanh cong thung hang vu khi den vi tri can giao va nhan duoc %dVND va %d Ban Ve", cash, banve);
	        SendClientMessageEx(playerid, COLOR_WHITE, string);
	        DisablePlayerCheckpoint(playerid);
	        if(IsAContainerCar(vehicleid)) SetVehicleToRespawn(vehicleid);
	        DestroyVehicle(Trailer[playerid]);
	        onContainerC[playerid] = false;
	        SetPVarInt(playerid, "Dalayhangcontainer", 0);
          }
	    }
	    else return SendClientMessageEx(playerid, COLOR_GREY, "Ban khong lai phuong tien van tai hang hoa duoc yeu cau de co the tra xe va nhan tien");
    }
    // DON HANG 3
    if(onContainerB[playerid]) // if it's true
    {
        new vehicleid = GetPlayerVehicleID(playerid);
	    if(IsAContainerCar(vehicleid) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
	    {
	      new trailer = GetVehicleTrailer(vehicleid);
	      if(IsTrailerAttachedToVehicle(vehicleid) && trailer == Trailer[playerid])
          {
	          if(IsPlayerInRangeOfPoint(playerid,10.0,1053.2722,2190.2393,10.8203))
	          {
		          SendClientMessageEx(playerid, COLOR_WHITE, "[{FF0000}!{ffffff}] Ban da van chuyen thung hang Container den vi tri can giao thanh cong - Hay quay tro lai ben cang de nhan tien");
		          SetPlayerCheckpoint(playerid, 2769.0454,-2452.2751,13.6432, 10.0);
		          PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
		          onContainerB[playerid] = false;
		          onContainerV[playerid] = true;
	          }else return SendClientMessageEx(playerid, COLOR_GREY, "Vui long thu lai");
          }else return SendClientMessageEx(playerid, COLOR_GREY, "Ban khong co thung hang nao de giao");
	    }else return SendClientMessageEx(playerid, COLOR_GREY, "Ban khong phuong tien yeu cau de giao hang");
    }
    if(onContainerV[playerid]) // if it's true
    {
        new vehicleid = GetPlayerVehicleID(playerid);
	    if(IsAContainerCar(vehicleid) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
	    {
          if(IsPlayerInRangeOfPoint(playerid,10.0,2769.0454,-2452.2751,13.6432))
          {
	        new cash = 1700+random(600);
	        PlayerInfo[playerid][pCash] += cash;
	        //
	        new vatlieu = 370+random(300);
	        PlayerInfo[playerid][pMats] += vatlieu;
	        new randomxp = 10 + random(50);
	        PlayerInfo[playerid][pXP] += randomxp;
            new string[1280];
            format(string, sizeof(string), "[{FF0000}!{ffffff}] Ban da giao thanh cong thung hang vat lieu den vi tri can giao va nhan duoc %dVND va %d Vat Lieu", cash, vatlieu);
	        SendClientMessageEx(playerid, COLOR_WHITE, string);
	        DisablePlayerCheckpoint(playerid);
	        if(IsAContainerCar(vehicleid)) SetVehicleToRespawn(vehicleid);
	        DestroyVehicle(Trailer[playerid]);
	        onContainerV[playerid] = false;
	        SetPVarInt(playerid, "Dalayhangcontainer", 0);
          }
	    }
	    else return SendClientMessageEx(playerid, COLOR_GREY, "Ban khong lai phuong tien van tai hang hoa duoc yeu cau de co the tra xe va nhan tien");
    }
    return 1;
}
forward ContainerTG(playerid);
public ContainerTG(playerid)
{
    SetPVarInt(playerid, "ContainerTG", GetPVarInt(playerid, "ContainerTG")-1);
    new string[1280];
    format(string, sizeof(string), "~w~Ban Dang Lay Hang Vui Long Doi %d Giay", GetPVarInt(playerid, "ContainerTG"));
    GameTextForPlayer(playerid, string);

    if(GetPVarInt(playerid, "ContainerTG") > 0) SetTimerEx("ContainerTG", 1000, 0, "d", playerid);
    return 1;
}
forward LayHangContainer(playerid);
public LayHangContainer(playerid)
{
    SendClientMessageEx(playerid, COLOR_WHITE, "[{FF0000}!{ffffff}] Ban da lay thung hang dau mo thanh cong - Hay giao den vi tri chi dinh");
    SetPlayerCheckpoint(playerid, 250.0959,1396.4978,10.5859, 10.0);
    onContainerX[playerid] = true;
    SetTimerEx("AttachTrailer", 1000, 0, "d", playerid);
	return 1;
}
forward LayHangContainer2(playerid);
public LayHangContainer2(playerid)
{
    SendClientMessageEx(playerid, COLOR_WHITE, "[{FF0000}!{ffffff}] Ban da lay thung hang vu khi thanh cong - Hay giao den vi tri chi dinh");
    SetPlayerCheckpoint(playerid, 405.7430,2453.0269,16.5000, 10.0);
    onContainerZ[playerid] = true;
    SetTimerEx("AttachTrailer", 1000, 0, "d", playerid);
	return 1;
}
forward LayHangContainer3(playerid);
public LayHangContainer3(playerid)
{
    SendClientMessageEx(playerid, COLOR_WHITE, "[{FF0000}!{ffffff}] Ban da lay thung hang vat lieu thanh cong - Hay giao den vi tri chi dinh");
    SetPlayerCheckpoint(playerid, 1053.2722,2190.2393,10.8203, 10.0);
    onContainerB[playerid] = true;
    SetTimerEx("AttachTrailer", 1000, 0, "d", playerid);
	return 1;
}
forward AttachTrailer(playerid);
public AttachTrailer(playerid)
{
    new Float:pX, Float:pY, Float:pZ;
    GetPlayerPos(playerid,pX,pY,pZ);
    new Float:vX, Float:vY, Float:vZ;
    GetVehiclePos(Trailer[playerid],vX,vY,vZ);
    if((floatabs(pX-vX)<100.0)&&(floatabs(pY-vY)<100.0)&&(floatabs(pZ-vZ)<100.0)&&(Trailer[playerid]!=GetPlayerVehicleID(playerid)))  AttachTrailerToVehicle(Trailer[playerid],GetPlayerVehicleID(playerid));
    TogglePlayerControllable(playerid, true);
    return 1;
}
