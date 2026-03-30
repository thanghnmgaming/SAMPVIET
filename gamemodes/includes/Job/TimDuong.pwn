#include <YSI\y_hooks>

#define         TIMDUONG            (7015)
#define         TIMDUONG_MAIN            (7016)
#define 		DIALOG_TIMNHA				(7017)
#define         DIALOG_TIMKHUSUAXE                  (7019)

CMD:timduong(playerid, params[]) {
	ShowPlayerDialog(playerid, TIMDUONG_MAIN, DIALOG_STYLE_LIST, "TIM DUONG", "Tim Duong\nTim Nha", "Tim Duong", "Huy Bo");
	return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[]) {
	if(dialogid == TIMDUONG_MAIN && response == 1) {
		if(listitem == 0) return ShowPlayerDialog(playerid, TIMDUONG, DIALOG_STYLE_LIST, "TIM DUONG", "(1) Benh Vien Los Santos\n(2) So Canh Sat Los Santos\n(3) Garage Mechanic\n(4) Trung Tam DMV\n(5) City Hall\n(6) Khu Vuc Thi Bang Lai\n(7) Cua Hang Vu Khi\n(8) Arena Paintball\n(9) Shop Xe Cao Cap\n(10) Shop Xe Cu\n(11) Phong Tap Gym\n(12) Ngan Hang Los Santos\n(13) Cay Xang\n(14) Cua Hang Quan Ao\n(15) Khu vuc giao dich - mua ban\n(16) Che Bien Can Sa\n(17) Ban Can Sa\n(18) Cua Hang 247\n(19) Cua Hang 247 (2)\n(20) Ban Pot Can Sa\n(21) Trung Tam Xo So\n(22) Trung Tam Viec Lam\n(23) Khu Vuc Che Bien Dau\n(24) Cua Hang Dien Tu\n(25) Khu Vuc Xu Ly Rac Thai\n(26) Khu Vuc ATM 1\n(27) Khu Vuc ATM 2", "Tim Duong", "Thoat");
		if(listitem == 1) {
			new string[35000];
			new str[35000];
			for(new houseid = 0; houseid < 100; houseid++) {
				if(HouseInfo[houseid][hExteriorX] !=  50000) {
					if(HouseInfo[houseid][hOwned]) {

						if(HouseInfo[houseid][hRentable]) format(string, sizeof(string), "%s\n{00ff99}HOUSE{FFFFFF}\tSo Huu: {00FF00}%s{FFFFFF}", string, StripUnderscore(HouseInfo[houseid][hOwnerName]));
						else format(string, sizeof(string), "%s\n{00ff99}HOUSE{FFFFFF}\tSo Huu: {00FF00}%s{FFFFFF}", string, StripUnderscore(HouseInfo[houseid][hOwnerName]));
					}
					else format(string, sizeof(string), "%s\n{00ff99}NHA DANG BAN - ID: {ff9900}%d{FFFFFF}", string, houseid);
				}
			}
		    format(str, sizeof(str), "%s", string);
			ShowPlayerDialog(playerid, DIALOG_TIMNHA, DIALOG_STYLE_LIST, "TIM NHA", str, "Tim Nha", "Huy Bo");
		}
	}
	if(dialogid == DIALOG_TIMNHA && response == 1) {
		for(new houseid = 0; houseid < 100; houseid++) {
			if(listitem == houseid) {
				if(HouseInfo[houseid][hExteriorX] != 50000) {
					PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
					SetPlayerCheckpoint(playerid, HouseInfo[houseid][hExteriorX], HouseInfo[houseid][hExteriorY], HouseInfo[houseid][hExteriorZ], 3.0);
	                CP[playerid] = 252000;
	                SendClientMessage(playerid, -1, "[TIM DUONG] Vi tri can nha da duoc danh dau tren ban do ( Cham do tren Radar )");
	                return 1;
				}
			}
		}
	}
	if(dialogid == TIMDUONG)
	{
	    if(response)
	    {
	       	if(listitem == 0) 
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 2029.1572,-1411.5380,16.9989, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 1) 
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1543.2882,-1675.8728,13.5562, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 2) 
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1951.9747,-1978.3328,13.5469, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 3) 
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1777.0688,-1723.7227,13.5469, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 4) 
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1480.9337,-1770.5126,18.7958, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 5) 
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, -2124.3508,-406.9236,35.3359, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 6) 
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1366.3826,-1280.0139,13.5469, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 7) 
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1296.1858,-1421.8223,14.9596, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 8) 
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1273.4333,-1561.5544,13.4969, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 9) 
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 2071.4600,-1913.7900,13.5469, 3.0);
                CP[playerid] = 252000;
				return 1;
			}

			if(listitem == 10)
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 2229.6101,-1721.4301,13.5628, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 11) 
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1456.9688,-1010.9767,26.8438, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 12)
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1936.3287,-1775.2457,13.3828, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 13)
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 2244.5222,-1664.8657,15.4766, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 14)
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1478.1539,-1715.9590,14.0469, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 15)
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 655.3301,-503.1071,16.3359, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 16)
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 2260.5229,-2499.5591,8.2969, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 17)
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1827.7090,-1863.6097,13.4074, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 18)
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1215.6404,-1377.7402,13.4429, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 19)
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1395.4938,-1458.9150,8.6677, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 20)
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1266.0646,-1267.4836,13.6475, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 21)
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1379.4286,-1756.7775,13.5469, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 22)
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 2624.7546,-2202.6233,13.5469, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 22)
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1364.4701,-1384.2544,13.6805, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 23)
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1363.9958,-1384.1973,13.6801, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 24)
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, -85.3450,-1126.2877,1.0781, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 25)
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 2065.439453125, -1897.5510253906, 13.19670009613, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 26)
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 2139.4487304688, -1164.0811767578, 23.63508605957, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
		}
	}
	return 1;
}
