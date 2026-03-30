#include <YSI\y_hooks>
new CuopXe[MAX_PLAYERS];
new PassBeKhoaCar[MAX_PLAYERS];
#define MATMAXE (8748)

CMD:tromxe(playerid, params[])
{
    new carid = GetPlayerVehicleID(playerid);
    new closestcar = GetClosestCar(playerid,carid);
    if(!IsPlayerInRangeOfVehicle(playerid, closestcar, 9.0)) return SendClientMessageEx(playerid, COLOR_GRAD2, "Ban phai toi gan chiec xe!");
	foreach(new i: Player)
	{
		CuopXe[playerid] = closestcar;
		PassBeKhoaCar[playerid] = random(999);
		SetTimerEx("Bkxtime", 15000, 0, "d", playerid);
		TogglePlayerControllable(playerid, 0);
	}
	return 1;
}

CMD:xemmkxe(playerid, params[])
{
    new mk = PassBeKhoaCar[playerid];
    new string[1280];
    format(string, sizeof(string), "mk %d", mk);
	SendClientMessageEx(playerid, COLOR_RED, string);
 	return 1;
}

forward Bkxtime(playerid);
public Bkxtime(playerid)
{
	GameTextForPlayer(playerid, "Dang Bat Dau Mo Khoa", 1100, 3);
	TogglePlayerControllable(playerid, 1);
	new str[45+1];
	format(str, sizeof(str), "Mat Ma Se Tu 0 den 999");
	ShowPlayerDialog(playerid, MATMAXE, DIALOG_STYLE_INPUT, "Nhap mat ma~ de mo khoa xe", str, "dong y", "huy");
	return 1;
}


hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
	 if(dialogid == MATMAXE)
    {
        if(!response)
        {
            SendClientMessageEx(playerid, COLOR_RED, "Ban Da Bo Be Khoa");
            CuopXe[playerid] = 0;
			PassBeKhoaCar[playerid] = 0;
        }
        else
        {
            new amount = strval(inputtext);
            if(amount > PassBeKhoaCar[playerid])
            {
     			new str[45+1];
				format(str, sizeof(str), "so be' hon %d",amount);
				ShowPlayerDialog(playerid, MATMAXE, DIALOG_STYLE_INPUT, "Nhap mat ma~ de mo khoa xe", str, "dong y", "huy");
            }
            else if(amount < PassBeKhoaCar[playerid])
            {
     		   new str[45+1];
				format(str, sizeof(str), "so lon hon %d",amount);
				ShowPlayerDialog(playerid, MATMAXE, DIALOG_STYLE_INPUT, "Nhap mat ma~ de mo khoa xe", str, "dong y", "huy");
            }
            else if(amount == PassBeKhoaCar[playerid])
            {
            	SendClientMessageEx(playerid, COLOR_GRAD2, "Ban da nhap dung pass");
           	 new vehicleid = CuopXe[playerid];
            	vehicle_unlock_doors(vehicleid);
            	CuopXe[playerid] = 0;
				PassBeKhoaCar[playerid] = 0;
            }
        }
        return 1;
    }
    return 0;
}
