//-------------------------------------------------------------------
	//					Project create by #nDP 						   //
	//					Fb.com/nguyenduyphuong.com  			       //
	//					Copyright by nDP" 							   //
	//-------------------------------------------------------------------

//____________________________________________________________________________//

/*hook OnPlayerEnterCheckpoint(playerid)
{
   if(CP[playerid] == 52013)
    {
		CP[playerid] = 0;
		DangGiaoBao[playerid] = 0;
		Sobao[playerid] -= 1;
		DisablePlayerCheckpoint(playerid);
	    PlayerInfo[playerid][pCash] += 15000;
	    SendClientMessageEx(playerid, -1, "Ban Da Nhan Duoc 15000$ Hay /giaobao de tiep tuc");
	    return 1;
    }
}*/
CMD:laybao(playerid, params[])
{
	if(!IsPlayerInRangeOfPoint(playerid, 10.0, 1143.72, -1521.08, 15.79)) return SendClientMessage(playerid, COLOR_GREY, "Ban khong o khu vuc  Lay bao.");
     if(IsPlayerInAnyVehicle(playerid))
     {   
         new vehicleid = GetPlayerVehicleID(playerid);
		 if(GetVehicleModel(vehicleid) == 481 || GetVehicleModel(vehicleid) == 509 || GetVehicleModel(vehicleid) == 510)
		{
			if(Sobao[playerid] >= 1) return SendClientMessageEx(playerid, COLOR_LIGHTRED, "Ban da lay bao vui long giao het.");
	         Sobao[playerid] = 5;
	         SendClientMessageEx(playerid, -1, "Ban Da Lay 5 to bao vui long /giaobao de giao");
         }
         else return SendClientMessageEx(playerid, COLOR_LIGHTRED, "Ban khong o tren mot chiec xe Dap Nao Ca.");
     }
     else return SendClientMessageEx(playerid, COLOR_LIGHTRED, "Ban khong o tren mot chiec xe Dap Nao Ca.");
	return 1;
}

CMD:giaobao(playerid, params[])
{
     if(IsPlayerInAnyVehicle(playerid))
     {   
         new vehicleid = GetPlayerVehicleID(playerid);
		 if(GetVehicleModel(vehicleid) == 481 || GetVehicleModel(vehicleid) == 509 || GetVehicleModel(vehicleid) == 510)
		{
			if(Sobao[playerid] == 0) return SendClientMessageEx(playerid, COLOR_LIGHTRED, "Ban da giao het so bao.");
			if(DangGiaoBao[playerid] == 1) return SendClientMessageEx(playerid, COLOR_LIGHTRED, "Ban da co dia diem giao bao.");
	         SetTimerEx("Giaobaotime", 100, false, "i", playerid);
	         SendClientMessageEx(playerid, -1, "vui Long Den Checkpoint de giao bao");
         }
         else return SendClientMessageEx(playerid, COLOR_LIGHTRED, "Ban khong o tren mot chiec xe Dap Nao Ca.");
     }
     else return SendClientMessageEx(playerid, COLOR_LIGHTRED, "Ban khong o tren mot chiec xe Dap Nao Ca.");
	return 1;
}

forward Giaobaotime(playerid);
public Giaobaotime(playerid)
{
    new rand = random(3);
             switch(rand)
             {
			   case 0:
			   {
				   SetPlayerCheckpoint(playerid,924.45, -1821.75, 12.59, 3.0);
			   }
			   case 1:
			   {
				   SetPlayerCheckpoint(playerid, 485.18, -1543.18, 18.85, 3.0);
				}
				case 2:
			   {
				   SetPlayerCheckpoint(playerid, 597.50, -1246.08, 18.23, 3.0);
				}
				case 3:
			   {
				   SetPlayerCheckpoint(playerid, 1110.8666,-1796.3992,16.5938,93.1407, 3.0);
			   }
            }
          CP[playerid] = 52013;
          DangGiaoBao[playerid] = 1;
}
