

#define         DIALOG_TIMDUONGSF             5094
#define         DIALOG_TIMDUONGLS             5095
#define         DIALOG_MAP1                   5096
#define         DIALOG_TIMVIECLAMSF           5097
#define         DIALOG_TIMVIECLAMLS           5094
#define         DIALOG_TIMVIECLAMTONGHOP      5092
#define         DIALOG_TIMDUONGTONGHOP        5093
#define         DIALOG_MAP                    5098


CMD:aiwjfjafjowawf1(playerid, params[])
{
   return ShowPlayerDialog(playerid, DIALOG_TIMVIECLAMTONGHOP, DIALOG_STYLE_LIST, "Ban can tim viec lam Tai Dau ?","Tim Viec Lam Tai (LS)\nTim Viec Lam Tai (SF)", "Chon", "Huy Bo");
}

CMD:awfjaofjawf1(playerid, params[])
{
   return ShowPlayerDialog(playerid, DIALOG_TIMDUONGTONGHOP, DIALOG_STYLE_LIST, "Ban can tim duong Tai dau ?","Tim Duong Tai (LS)\nTim Duong Tai (SF)", "Chon", "Huy bo");
}

CMD:ahjwlofijahofi(playerid, params[])
{
	if(CheckPointCheck(playerid))
	{
	    SendClientMessage(playerid, -1, "/xoamuctieu truoc khi su dung /map");
	}
	else
	{
	    ShowPlayerDialog(playerid, DIALOG_TIMDUONGTONGHOP,  DIALOG_STYLE_LIST, "Tim Duong Tai", "Tim Duong Los Santos\nTim Duong San Fierro (Chua Hoat Dong)", "Chon", "huy");
	}
	return 1;
}

CMD:asfwfafafadwai(playerid, params[])
{
	if(CheckPointCheck(playerid))
	{
	    SendClientMessage(playerid, -1, "/xoamuctieu truoc khi su dung /map");
	}
	else
	{
	    ShowPlayerDialog(playerid, DIALOG_TIMVIECLAMTONGHOP,  DIALOG_STYLE_LIST, "Hay chon viec lam o Thanh Pho Ban Sinh Song", "Tim Cong Viec Los Santos\nTim Cong Viec San Fierro (Chua Hoat Dong)", "Chon", "huy");
	}
	return 1;
}

CMD:aiwjfjafjowawf(playerid, params[]) {
   return ShowPlayerDialog(playerid, TIMVIECLAM, DIALOG_STYLE_LIST, "Ban can tim viec lam ?","Tham Tu\nLuat Su\nGai diem\nBan thuoc phien\nVe Si\nTho sua xe\nBan vu khi\nVo Si\nTai Xe Taxi\nBuon thuoc phien\nTho Thu Cong\nNguoi pha ruou\nPizza Boys\nTrucker\nHai Can Sa\nRau Muong\nGiao Vat Lieu\nDau Mo\nTho Moc\nNgu Dan (UPDATE)", "Chon", "Huy Bo");
}

CMD:awfjaofjawf(playerid, params[]) {
   return ShowPlayerDialog(playerid, TIMDUONG, DIALOG_STYLE_LIST, "Ban can tim duong den dau ?","Market\nShop Xe\nCity Hall\nCua Hang 24|7\nVIP LS\nBank Los Santos\nBenh Vien\nPaintBall\nTaxi | Grab\nSan Bay Los Santos\nRua Rau\nBan Rau\nBan Dau\nChe Tao Bang Dan", "Chon", "Huy bo");
}

CMD:map(playerid, params[]) {
	if(CheckPointCheck(playerid)) {
		SendClientMessage(playerid, -1, "/xoamuctieu truoc khi su dung Map");
	}
	else {
		ShowPlayerDialog(playerid, DIALOG_MAP, DIALOG_STYLE_LIST, "Menu Map", "Tim viec lam\nTim duong", "Chon", "Huy");
	}
	return 1;
}

CMD:timduong(playerid, params[])
{
	if(IsPlayerConnected(playerid)) {
		SendClientMessage(playerid, -1, "Lenh da duoc thay doi, su dung /map");
	}
	return 1;
}

CMD:timvieclam(playerid, params[])
{
	if(IsPlayerConnected(playerid)) {
		SendClientMessage(playerid, -1, "Lenh da duoc thay doi, su dung /map");
	}
	return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
	if(dialogid == DIALOG_MAP)
	{
		if(response)
		{
			if(listitem == 0)//timvieclam
			{
				cmd_asfwfafafadwai(playerid, "");
			}
			if(listitem == 1)//timduong
			{
                cmd_ahjwlofijahofi(playerid, "");
			}
		}
	}

	if(dialogid == DIALOG_TIMDUONGTONGHOP)
	{
		if(response)
		{
			if(listitem == 0)// Tim duong LS
			{
				ShowPlayerDialog(playerid, DIALOG_TIMDUONGLS, DIALOG_STYLE_LIST, "Ban can tim duong (LS)?","Market\nShop Xe\nCity Hall\nCua Hang 24|7\nVIP LS\nBank Los Santos\nBenh Vien\nPaintBall\nTaxi | Grab\nSan Bay Los Santos\nRua Rau\nBan Rau\nBan Dau\nChe Tao Bang Dan", "Chon", "Huy bo");
			}
			if(listitem == 1)//timduong SF
			{
                ShowPlayerDialog(playerid, DIALOG_TIMDUONGSF, DIALOG_STYLE_LIST, "Ban Can Tim Duong (SF)?","Dang Update them", "Chon", "Huy Bo");
			}
		}
	}

    if(dialogid == DIALOG_TIMVIECLAMTONGHOP)
	{
		if(response)
		{
			if(listitem == 0)// TIm Viec Lam LS
			{
				ShowPlayerDialog(playerid, DIALOG_TIMVIECLAMLS, DIALOG_STYLE_LIST, "Ban can tim viec lam Tai (LS) ?","Tham Tu\nLuat Su\nGai diem\nBan thuoc phien\nVe Si\nTho sua xe\nBan vu khi\nVo Si\nTai Xe Taxi\nBuon thuoc phien\nTho Thu Cong\nNguoi pha ruou\nPizza Boys\nTrucker\nHai Can Sa\nRau Muong\nGiao Vat Lieu\nDau Mo\nTho Moc\nNgu Dan (UPDATE)", "Chon", "Huy Bo");
			}
			if(listitem == 1)//timduong
			{
                ShowPlayerDialog(playerid, DIALOG_TIMVIECLAMSF, DIALOG_STYLE_LIST, "Ban Can Tim Viec Lam Tai (SF)?","Dang Update", "Chon", "Huy Bo");
			}
		}
	}

    if(dialogid == DIALOG_TIMDUONGLS)
    {
        if(response)
        {
            if(listitem == 0) // Market
            {
                PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
                SetPlayerCheckpoint(playerid, 1128.6963,-1414.8859,13.5921, 3.0);
                CP[playerid] = 252000;
                return 1;
            }
            if(listitem == 1) //Shop xe
            {
                PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
                SetPlayerCheckpoint(playerid, 556.6661,-1274.8967,17.2422, 3.0);
                CP[playerid] = 252000;
                return 1;
            }
            if(listitem == 2) //City hall
            {
                PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
                SetPlayerCheckpoint(playerid, 1481.1385,-1744.7123,13.5469, 3.0);
                CP[playerid] = 252000;
                return 1;
            }
            if(listitem == 3) //24/7
            {
                PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
                SetPlayerCheckpoint(playerid, 1830.9098,-1841.9701,13.5781, 3.0);
                CP[playerid] = 252000;
                return 1;
            }
            if(listitem == 4) //vip ls
            {
                PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
                SetPlayerCheckpoint(playerid, 1815.0100,-1573.3334,13.5469, 3.0);
                CP[playerid] = 252000;
                return 1;
            }
            if(listitem == 5) //bank ls
            {
                PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
                SetPlayerCheckpoint(playerid, 1458.0076,-1024.3982,23.8281, 3.0);
                CP[playerid] = 252000;
                return 1;
            }
            if(listitem == 6) //benh vien
            {
                PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
                SetPlayerCheckpoint(playerid, 1185.4918,-1323.2808,13.5718, 3.0);
                CP[playerid] = 252000;
                return 1;
            }
            if(listitem == 7) //painbat
            {
                PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
                SetPlayerCheckpoint(playerid, 1297.2168,-1415.5149,13.4011, 3.0);
                CP[playerid] = 252000;
                return 1;
            }
            if(listitem == 8) //taxi community
            {
                PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
                SetPlayerCheckpoint(playerid, 1814.1472,-1890.2361,13.4141, 3.0);
                CP[playerid] = 252000;
                return 1;
            }
            if(listitem == 9) //San bay Los Santos
            {
                PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
                SetPlayerCheckpoint(playerid, 1964.1465,-2195.8738,13.5469, 3.0);
                CP[playerid] = 252000;
                return 1;
            }
            if(listitem == 10) //Rua Rau
            {
                PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
                SetPlayerCheckpoint(playerid, -1761.6367,-189.9472,1.9609, 3.0);
                CP[playerid] = 252000;
                return 1;
            }
            if(listitem == 11) //Ban Rau
            {
                PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
                SetPlayerCheckpoint(playerid, -1754.6458,-160.3201,3.5547, 3.0);
                CP[playerid] = 252000;
                return 1;
            }
            if(listitem == 12) //ban dau mo
            {
                PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
                SetPlayerCheckpoint(playerid, -329.0348,835.7458,14.2422, 3.0);
                CP[playerid] = 252000;
                return 1;
            }
            if(listitem == 13) //che tao dan
            {
                PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
                SetPlayerCheckpoint(playerid, 569.0270,-1764.5034,5.8223, 3.0);
                CP[playerid] = 252000;
                return 1;
            }
        }
    }
    
    if(dialogid == DIALOG_TIMVIECLAMLS)
	{
	    if(response)
	    {
	       	if(listitem == 0) // Tham Tu
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1555.1487,-1675.4943,16.1953, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
			if(listitem == 1) //Luat Su
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1555.1487,-1675.4943,16.1953, 3.0);
                CP[playerid] = 252000;
				return 1;
			}
		    if(listitem == 2) //Gai Diem
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1744.1862,-1579.4226,13.5471, 3.0);
                CP[playerid] = 252000;
                return 1;
			}
			if(listitem == 3) //Buon Thuoc Phien
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 2354.2808,-1169.2959,28.0066, 3.0);
                CP[playerid] = 252000;
                return 1;
			}
			if(listitem == 4) //Ve si
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1099.73,-1504.67,15.800, 3.0);
                CP[playerid] = 252000;
                return 1;
			}
			if(listitem == 5) //Tho Sua Xe
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1930.1753,-1767.7589,13.5469, 3.0);
                CP[playerid] = 252000;
                return 1;
			}
			if(listitem == 6) //Buon Vu khi
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1366.4325,-1275.2096,13.5469, 3.0);
                CP[playerid] = 252000;
                return 1;
			}
			if(listitem == 7) //Vo si
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 2229.8237,-1721.5117,13.5638, 3.0);
                CP[playerid] = 252000;
                return 1;
			}
			if(listitem == 8) // Tai Xe Taxi
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1741.6218,-1863.6486,13.5748, 3.0);
                CP[playerid] = 252000;
                return 1;
			}
			if(listitem == 9) // Van chuyen thuoc phien
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 2166.3772,-1675.3829,15.0859, 3.0);
                CP[playerid] = 252000;
                return 1;
			}
			if(listitem == 10) // Tho Thu Cong
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 2195.8335,-1973.0638,13.5589, 3.0);
                CP[playerid] = 252000;
                return 1;
			}
			if(listitem == 11) // Nguoi pha ruou
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1836.6337,-1682.4321,13.3398, 3.0);
                CP[playerid] = 252000;
                return 1;
			}
			if(listitem == 12) //Pizza Boy
		    {
				PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 2104.826,-1809.680,13.129, 3.0);
                CP[playerid] = 252000;
                return 1;
			}
			if(listitem == 13) //Trucker
			{
			    PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 2425.5664,-2102.2090,13.5990, 3.0);
				CP[playerid] = 252000;
                return 1;
			}
			if(listitem == 14) //Hai Can
			{
			    PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, -746.9074,-175.9268,67.2027, 3.0);
				CP[playerid] = 252000;
                return 1;
			}
			if(listitem == 15) //Rau Muong
			{
			    PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 268.2044,1139.5591,10.3302, 3.0);
				CP[playerid] = 252000;
                return 1;
			}
			if(listitem == 16) //vat lieu
			{
			    PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 1807.0516,-1688.5138,13.5321, 3.0);
				CP[playerid] = 252000;
                return 1;
			}
			if(listitem == 17) //daumo
			{
			    PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, -473.6861,908.3481,-0.5819, 3.0);
				CP[playerid] = 252006;
                return 1;
			}
			if(listitem == 18)//thomoc
			{
			    PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, 317.8037,-652.4544,6.8091, 3.0);
				CP[playerid] = 252006;
                return 1;
			}
			if(listitem == 19)//ngudan
			{
			    PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
				SetPlayerCheckpoint(playerid, -1726.2939,1431.1316,1.4067, 3.0);
				CP[playerid] = 252006;
                return 1;
			}
		}
	}
    return 1;
}
