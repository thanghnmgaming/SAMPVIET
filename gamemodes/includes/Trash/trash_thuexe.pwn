#include <YSI\y_hooks>

	//-------------------------------------------------------------------
	//					Project create by #nDP 						   //
	//					Fb.com/nguyenduyphuong.com  			       //
	//					Copyright by nDP" 							   //
	//-------------------------------------------------------------------

//____________________________________________________________________________//

/*new Float:posTrashVehicle[][4] = {
	{-2315.1641, -124.7884, 35.7296, 180.0000},
	{-2318.8438, -124.7884, 35.7296, 180.0000},
	{-2322.5857, -124.7884, 35.7296, 180.0000},
	{-2326.2261, -124.7884, 35.7296, 180.0000},
	{-2329.9082, -124.7884, 35.7296, 180.0000},
	{-2333.6101, -124.7884, 35.7296, 180.0000},
	{-2337.3511, -124.7884, 35.7296, 180.0000},
	{-2341.0503, -124.7884, 35.7296, 180.0000},
	{-2344.7488, -124.7884, 35.7296, 180.0000},
	{-2348.4700, -124.7884, 35.7296, 180.0000}
};*/

hook OnPlayerConnect(playerid) {
	myCarTrash[playerid] = INVALID_VEHICLE_ID;
	return 1;
}

hook OnPlayerDisconnect(playerid, reason) {
	if(myCarTrash[playerid] != INVALID_VEHICLE_ID) {
		xoaxerac(playerid);
	}
	return 1;
}

CMD:timxerac(playerid, params[]) {
	if(myCarTrash[playerid] == INVALID_VEHICLE_ID) {
		SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} Ban hien tai chua thue phuong tien cong viec nay.");
		return 1;
	}

	new Float: carPos[3];
    GetVehiclePos(myCarTrash[playerid], carPos[0], carPos[1], carPos[2]);

    new zone[MAX_ZONE_NAME];
    new string[1280];
	Get3DZone(carPos[0], carPos[1], carPos[2], zone, sizeof(zone));
	format(string, sizeof(string), "Your vehicle is located in %s.", zone);
	SendClientMessageEx(playerid, COLOR_YELLOW, string);
	SetPlayerCheckpoint(playerid, carPos[0], carPos[1], carPos[2], 5.0);
	SendClientMessageEx(playerid, COLOR_WHITE, "Hint: Di theo diem checkpoint de tim kiem xe cua ban!");

	PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
    CP[playerid] = 252000;
	return 1;
}

stock layxerac(playerid) {
	ShowPlayerDialog(playerid, DIALOG_THUEXERAC, DIALOG_STYLE_LIST, "Phuong tien cong viec?", "{00ff00}>{FFFFFF} Thue phuong tien cong viec (15,000$)\n{ff0000}>{FFFFFF} Tra phuong tien", "Chon", "Huy bo");
	return 1;
}

/*hook OnPlayerStateChange(playerid, newstate, oldstate)
{
	if(myCarTrash[playerid] != INVALID_VEHICLE_ID) {
	    if (GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
	    {
	        SetVehicleVirtualWorld(myCarTrash[playerid], 0);
			LinkVehicleToInterior(myCarTrash[playerid], 0);
	    }
	    else{
	        SetVehicleVirtualWorld(myCarTrash[playerid], 0);
			LinkVehicleToInterior(myCarTrash[playerid], 0);
	    }
	}
    return 1;
}*/

/*
hook OnPlayerEnterVehicle(playerid, vehicleid, ispassenger) {
	if(!ispassenger) {
		if(myCarTrash[playerid] != INVALID_VEHICLE_ID) {
			SetVehicleVirtualWorld(myCarTrash[playerid], 0);
			LinkVehicleToInterior(myCarTrash[playerid], 0);
			return 1;
		}
	}
	return 1;
}
*/

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[]) {
	if(dialogid == DIALOG_THUEXERAC && response == 1) {
		if(listitem == 0) {
			if(myCarTrash[playerid] != INVALID_VEHICLE_ID) {
				SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} Ban da thue mot phuong tien cong viec nay truoc do roi, khong the thue tiep tuc (/huybo xerac).");
				return 1;
			}
			PlayerInfo[playerid][pCash] -= 15000;

			// new rand = random(sizeof(posTrashVehicle));
			// myCarTrash[playerid] = CreateVehicle(408, posTrashVehicle[rand][0], posTrashVehicle[rand][1], posTrashVehicle[rand][2], posTrashVehicle[rand][3], -1, -1, 0);
			myCarTrash[playerid] = CreateVehicle(408, -79.7758,-1129.4226,1.6300,66.2217, -1, -1, 0);
			VehicleFuel[myCarTrash[playerid]] = 100;
			SetVehicleVirtualWorld(myCarTrash[playerid], 0);
			LinkVehicleToInterior(myCarTrash[playerid], 0);
			
			SetPVarInt(playerid, "KhongHacking", 1);
			PutPlayerInVehicle(playerid, myCarTrash[playerid], 0);
			
			/*
			new biensocar[1280];
        	format(biensocar, sizeof(biensocar), "SA-%d\nXe rac thuoc so huu : {ff0000}%s{FFFFFF}",  myCarTrash[playerid], GetPlayerNameEx(playerid));
			txtCarTrash[playerid] = Create3DTextLabel(biensocar, -1, 0.0, 0.0, 0.0, 50.0, -1, 1);
			Attach3DTextLabelToVehicle(txtCarTrash[playerid], myCarTrash[playerid] , 0.0, 0.0, -0.5);
			*/

			SendClientMessage(playerid, COLOR_YELLOW2, "Ban da thue mot phuong tien cong viec thanh cong.");
			return 1;
		}

		if(listitem == 1) {
			if(myCarTrash[playerid] == INVALID_VEHICLE_ID) {
				SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} Ban hien tai chua thue phuong tien cong viec nay.");
				return 1;
			}

			xoaxerac(playerid);

			PlayerInfo[playerid][pCash] += 7500;
			SendClientMessage(playerid, COLOR_YELLOW2, "Ban da duoc hoan tra 7,500$ khi tra phuong tien cong viec cho cong ty.");
			return 1;
		}
	}
	return 1;
}

stock xoaxerac(playerid) {
	DestroyVehicle(myCarTrash[playerid]);
	//Delete3DTextLabel(txtCarTrash[playerid]);
	myCarTrash[playerid] = INVALID_VEHICLE_ID;
	return 1;
}
