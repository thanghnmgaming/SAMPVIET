#include <YSI\y_hooks>

hook OnPlayerDisconnect(playerid, reason)
{
    if(ChonTaiXiu[playerid] == 1)
    {
        ChonTaiAll--;
        TienCuocTaiAll -= TienCuocTaiXiu[playerid];
        TienCuocTaiXiu[playerid] = 0;
        ChonTaiXiu[playerid] = 0;
    }
	if(ChonTaiXiu[playerid] == 2)
    {
        ChonXiuAll--;
        TienCuocXiuAll -= TienCuocTaiXiu[playerid];
        TienCuocTaiXiu[playerid] = 0;
        ChonTaiXiu[playerid] = 0;
    }
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[]) {
	if(dialogid == DIALOG_TAIXIU && response == 1) {
		if(listitem == 0) { 
			thongtin_phienTX(playerid);
			return 1;
		}

		if(listitem == 1) { 
			showAllPlayerTX(playerid);
			return 1;
		}

		if(listitem == 2) { 
			ShowPlayerDialog(playerid, DIALOG_LS_TAIXIU, DIALOG_STYLE_INPUT, "TAI/XIU", "{ffe066}>{FFFFFF} Vui long nhap phien tai xiu ma ban muon xem lai vao o ben duoi:", "Xem Lai", "Thoat");
			return 1;
		}

		if(listitem == 4) { 
			if(khoaDatCuocTX == 1) {
				SendClientMessage(playerid, COLOR_WHITE, "{ffffff}[{ff0000}!{FFFFFF}] Thoi gian dat cuoc da het vui long doi phien tai xiu tiep theo de co the dat cuoc");
				return 1;
			}
			DangKyTaiXiu(playerid);
			return 1;
		}
		return 1;
	}

	if(dialogid == DIALOG_LS_TAIXIU && response == 1) {
		if(!IsNumeric(inputtext) || strval(inputtext) < 0 || strval(inputtext) > MAX_PHIEN_TAIXIU) {
            SendClientMessage(playerid, COLOR_GREY, "Phien tai xiu ban vua nhap khong hop le");
            return 1;
        }

        if(strval(inputtext) > Phientaixiu + 1) {
        	new string[1280];
        	format(string, sizeof(string), "Phien tai xiu toi da hien tai la 200 - Ban khong the nhap lon hon");
        	SendClientMessage(playerid, COLOR_GREY, string);
        	return 1;
        }

        if(PlayerInfo[playerid][pAdmin] == 0) {
	        if(tx_countMoney_Tai[strval(inputtext)] == 0 || tx_countMoney_Tai[strval(inputtext)] == 0) {
	        	SendClientMessage(playerid, COLOR_GREY, "Phien tai xiu ban vua nhap khong hop le - Vui long thu lai");
	        	return 1;
	        }
	    }

        HistoryTX(playerid, strval(inputtext));
        return 1;
	}

	if(dialogid == DIALOG_DANGKY_TAIXIU && response == 1) {
		datcuoc_taixiu(playerid, listitem);
		return 1;
	}

	if(dialogid == DIALOG_DATCUOC_TAI && response == 1) 
	{
		if(LockTaiXiu == 1) {
			SendClientMessageEx(playerid, -1, "{ffe066}[!]{FFFFFF} Hien tai he thong tai xiu chua duoc mo - Hay quay lai sau");
			return 1;
		}

		if(khoaDatCuocTX == 1) {
			SendClientMessage(playerid, COLOR_WHITE, "{ffffff}[{ff0000}!{FFFFFF}] Thoi gian dat cuoc da het vui long doi phien tai xiu tiep theo de co the dat cuoc");
			return 1;
		}

		if(!IsNumeric(inputtext)) {
            SendClientMessage(playerid, COLOR_GREY, "Vui long nhap so tien hop le de co the dat cuoc");
            return 1;
        }

        if(strval(inputtext) < MIN_TAIXIU) {
        	new string[1280];
        	format(string, sizeof(string), "{ffffff}[{ff0000}!{FFFFFF}] So tien dat cuoc tai xiu khong duoc nho hon %s$", number_format(MIN_TAIXIU));
        	SendClientMessage(playerid, COLOR_WHITE, string);
        	return 1;
        }

        if(strval(inputtext) > MAX_TAIXIU) {
        	new string[1280];
        	format(string, sizeof(string), "{FFFFFF}[{ff0000}!{FFFFFF}] So tien dat cuoc tai xiu khong duoc lon hon %s$", number_format(MAX_TAIXIU));
        	SendClientMessage(playerid, COLOR_WHITE, string);
        	return 1;
        }

        // --------------------------------------------------------------------------
        new tiencuoc = strval(inputtext);
        if(tiencuoc > PlayerInfo[playerid][pCash]) {
        	SendClientMessage(playerid, COLOR_GREY, "So tien dat cuoc lon hon so tien cua ban dang co vui long thu lai");
        	return 1;
        }

        ChonTaiXiu[playerid] = 1;
        TienCuocTaiXiu[playerid] = tiencuoc;
        PlayerInfo[playerid][pCash] -= tiencuoc;
        ChonTaiAll++;
        TienCuocTaiAll += tiencuoc;
        TimeChonTaiXiu[playerid] = TimeTaiXiu;

        new string[1280];
        format(string,sizeof(string),"Ban da dat cuoc thanh cong $%s vao {ff0000}Tai{FFFFFF} o phien tai xiu so (%d)",number_format(tiencuoc), Phientaixiu);
        SendClientMessageEx(playerid, -1, string);

        if(tiencuoc > TienIdTaiWin)
        {
            IdTaiWin = playerid;
            TienIdTaiWin = tiencuoc;
        }

        new log_taixiu[1280];
        format(log_taixiu,sizeof(log_taixiu),"%s da dat cuoc $%s vao Tai o phien tai xiu so (%d)", GetPlayerNameEx(playerid), number_format(tiencuoc), Phientaixiu);
        Log("logs/datcuoc_taixiu.log", log_taixiu);
        // --------------------------------------------------------------------------
		return 1;
	}


	if(dialogid == DIALOG_DATCUOC_XIU && response == 1) {

		if(LockTaiXiu == 1) {
			SendClientMessageEx(playerid, -1, "{ffe066}[!]{FFFFFF} Hien tai he thong tai xiu chua duoc mo - Hay quay lai sau");
			return 1;
		}

		if(khoaDatCuocTX == 1) {
			SendClientMessage(playerid, COLOR_GREY, "{FFFFFF}[{ff0000}!{FFFFFF}] Thoi gian dat cuoc da het vui long doi phien tai xiu tiep theo de co the dat cuoc");
			return 1;
		}

		if(!IsNumeric(inputtext)) {
            SendClientMessage(playerid, COLOR_GREY, "Vui long nhap so tien hop le de co the dat cuoc");
            return 1;
        }

        if(strval(inputtext) < MIN_TAIXIU) {
        	new string[1280];
        	format(string, sizeof(string), "{FFFFFF}[{ff0000}!{FFFFFF}] So tien dat cuoc tai xiu khong duoc nho hon $%s", number_format(MIN_TAIXIU));
        	SendClientMessage(playerid, -1, string);
        	return 1;
        }

        if(strval(inputtext) > MAX_TAIXIU) {
        	new string[1280];
        	format(string, sizeof(string), "{FFFFFF}[{ff0000}!{FFFFFF}] So tien dat cuoc tai xiu khong duoc lon hon $%s", number_format(MAX_TAIXIU));
        	SendClientMessage(playerid, -1, string);
        	return 1;
        }

        // --------------------------------------------------------------------------
        new tiencuoc = strval(inputtext);
        if(tiencuoc > PlayerInfo[playerid][pCash]) {
        	SendClientMessage(playerid, COLOR_GREY, "So tien dat cuoc lon hon so tien cua ban dang co vui long thu lai");
        	return 1;
        }

        ChonTaiXiu[playerid] = 2;
        TienCuocTaiXiu[playerid] = tiencuoc;
        PlayerInfo[playerid][pCash] -= tiencuoc;
        ChonXiuAll++;
        TienCuocXiuAll += tiencuoc;
        TimeChonTaiXiu[playerid] = TimeTaiXiu;

        new string[1280];
        format(string,sizeof(string),"Ban da dat cuoc thanh cong %s$ vao {00ff00}Xiu{FFFFFF} o phien tai xiu so (%d)",number_format(tiencuoc), Phientaixiu);
        SendClientMessageEx(playerid, -1, string);

        if(tiencuoc > TienIdXiuWin)
        {
            IdXiuWin = playerid;
            TienIdXiuWin = tiencuoc;
        }

        new log_taixiu[1280];
        format(log_taixiu,sizeof(log_taixiu),"%s da dat cuoc $%s vao Xiu o phien tai xiu so (%d)", GetPlayerNameEx(playerid), number_format(tiencuoc), Phientaixiu);
        Log("logs/datcuoc_taixiu.log", log_taixiu);
        // --------------------------------------------------------------------------
		return 1;
	}
	return 1;
}

task eventtaixiu[1000]()
{
	if(LockTaiXiu == 0) {
	    if(TimeTaiXiu > 0) 
		{
		    TimeTaiXiu--;
		    if(TimeTaiXiu == 10) {
		    	khoaDatCuocTX = 1;
		    	new string_tx[1280];
		    	format(string_tx,sizeof(string_tx),"[TAI/XIU] Phien tai xiu #%s sap dien ra (( /taixiu ))",number_format(Phientaixiu));
        		SendClientMessageToAll(-1, string_tx);
		    }
		}

		if(TimeTaiXiu <= 0) {
		    new ketqua[32];
		    if(HeThongTaiXiu == 0)
		    {
				switch(random(4))
				{
		        	case 0,2,4: KetQuaTaiXiu = 1;
					case 1,3: KetQuaTaiXiu = 2;
				}
			}
			if(HeThongTaiXiu == 1)
		    {
				KetQuaTaiXiu = 1;
			}
			if(HeThongTaiXiu == 2)
		    {
				KetQuaTaiXiu = 2;
			}
			if(HeThongTaiXiu == 3 && TienCuocTaiAll > TienCuocXiuAll)
		    {
				KetQuaTaiXiu = 1;
			}
			if(HeThongTaiXiu == 3 && TienCuocTaiAll < TienCuocXiuAll)
		    {
				KetQuaTaiXiu = 2;
			}
			if(HeThongTaiXiu == 3 && TienCuocTaiAll == TienCuocXiuAll)
		    {
				switch(random(4)) // Random
				{
		        	case 0,2,4: KetQuaTaiXiu = 1;
					case 1,3: KetQuaTaiXiu = 2;
				}
			}
			if(HeThongTaiXiu == 4 && TienCuocTaiAll > TienCuocXiuAll)
		    {
				KetQuaTaiXiu = 2;
			}
			if(HeThongTaiXiu == 4 && TienCuocTaiAll < TienCuocXiuAll)
		    {
				KetQuaTaiXiu = 1;
			}
			if(HeThongTaiXiu == 4 && TienCuocTaiAll == TienCuocXiuAll)
		    {
				switch(random(4)) // Random
				{
		        	case 0,2,4: KetQuaTaiXiu = 1;
					case 1,3: KetQuaTaiXiu = 2;
				}
			}
			switch(KetQuaTaiXiu)
			{
			    case 1: ketqua = "{ff0000}Tai{ffffff}";
			    case 2: ketqua = "{00ff00}Xiu{ffffff}";
			}
			new totalwealth;
			totalwealth = TienCuocTaiAll + TienCuocXiuAll - TienCuocTraAll;
			new taixiucc[1280];
			if(TienCuocTaiAll == 0 && KetQuaTaiXiu == 1)
			{
        		format(taixiucc,sizeof(taixiucc),"[TAI/XIU] Phien #%s ket qua (%s) chien thang - Tong tien cuoc: $%s",number_format(Phientaixiu),ketqua,number_format(totalwealth));
        		SendClientMessageToAll(-1, taixiucc);
			}
			if(TienCuocTaiAll > 0 && KetQuaTaiXiu == 1)
			{
        		format(taixiucc,sizeof(taixiucc),"[TAI/XIU] Phien #%s ket qua (%s) chien thang - Tong tien cuoc: $%s - (%s $%s)",number_format(Phientaixiu),ketqua,number_format(totalwealth),GetPlayerNameEx(IdTaiWin),number_format(TienIdTaiWin*2));
        		SendClientMessageToAll(-1, taixiucc);
			}
			if(TienCuocXiuAll == 0 && KetQuaTaiXiu == 2)
			{
        		format(taixiucc,sizeof(taixiucc),"[TAI/XIU] Phien #%s ket qua (%s) chien thang - Tong tien cuoc: $%s",number_format(Phientaixiu),ketqua,number_format(totalwealth));
        		SendClientMessageToAll(-1, taixiucc);
			}
			if(TienCuocXiuAll > 0 && KetQuaTaiXiu == 2)
			{
        		format(taixiucc,sizeof(taixiucc),"[TAI/XIU] Phien #%s ket qua (%s) chien thang - Tong tien cuoc: $%s - (%s $%s)",number_format(Phientaixiu),ketqua,number_format(totalwealth),GetPlayerNameEx(IdXiuWin),number_format(TienIdXiuWin*2));
        		SendClientMessageToAll(-1, taixiucc);
			}

		    foreach(new i: Player)
			{
				if(TimeChonTaiXiu[i] < 10)
				{
				    if(TienCuocTaiXiu[i] > 0)
				    {
				    	new string[1280];
						format(string,sizeof(string),"{ffffff}[{ff0000}TAI/XIU{ffffff}] Ban da duoc tra lai $%s va bi loai khoi phien tai xiu nay de can bang giua tai va xiu", number_format(TienCuocTaiXiu[i]));
	            		SendClientMessageEx(i, -1, string);

	            		SendClientMessageEx(i, -1, "{ffffff}[{ff0000}TAI/XIU{ffffff}] Co gang tham gia som hon de khong bi loai ra nhe");
	            		
	            		PlayerInfo[i][pCash] += TienCuocTaiXiu[i];
	                    TienCuocTraAll = TienCuocTraAll + TienCuocTaiXiu[i];
					}
	            	ChonTaiXiu[i] = 0;
					TimeChonTaiXiu[i] = 0;
					TienCuocTaiXiu[i ]= 0;
				}
				if(TimeChonTaiXiu[i] >= 10)
				{
					if(ChonTaiXiu[i] == KetQuaTaiXiu)
					{  
		            	if(TienCuocTaiXiu[i] > 50000) {
		            		PlayerInfo[i][pCash] += TienCuocTaiXiu[i]*2;
		            		PlayerInfo[i][pCash] -= floatround((TienCuocTaiXiu[i]*2) * 0.1);

		            		new string[1280];
		            		format(string,sizeof(string),"[TAI/XIU] Chuc mung ban da chien thang trong phien tai xiu nay va nhan duoc $%s (Tien cuoc: $%s)", number_format(TienCuocTaiXiu[i]*2), number_format(floatround((TienCuocTaiXiu[i]*2) *1)));
		            		SendClientMessage(i, -1, string);
		            	}
		     			else {
		     				PlayerInfo[i][pCash] += TienCuocTaiXiu[i]*2;

		     				new string[1280];
		     				format(string,sizeof(string),"[TAI/XIU] Chuc mung ban da chien thang trong phien tai xiu nay va nhan duoc $%s",number_format(TienCuocTaiXiu[i]*2));
		            		SendClientMessage(i, -1, string);
		     			}

		            	ChonTaiXiu[i] = 0;
						TimeChonTaiXiu[i] = 0;
						TienCuocTaiXiu[i ]= 0;
					}
					else if(ChonTaiXiu[i] != KetQuaTaiXiu)
					{
		            	if(ChonTaiXiu[i] > 0)
		            	{
		            		SendClientMessageEx(i, -1, "[TAI/XIU] Ban da thua trong phien tai xiu nay xin chia buon");
						}
		            	ChonTaiXiu[i] = 0;
						TimeChonTaiXiu[i] = 0;
						TienCuocTaiXiu[i ]= 0;
					}
				}
			}

			// LỊCH SỬ PHIÊN TÀI XỈU 
			new year, month, day;
			getdate(year, month, day);
			format(tx_Time[Phientaixiu], 1280, "%d/%d/%d - %d:%d:%d", month, day, year, hour, minuite,second);
			tx_countMoney_Tai[Phientaixiu] = TienCuocTaiAll;
			tx_countMoney_Xiu[Phientaixiu] = TienCuocXiuAll;

			format(tx_Ketqua[Phientaixiu], 1280, "%s", ketqua);
			if(KetQuaTaiXiu == 1) {
				format(tx_NguoiWinner[Phientaixiu], 1280, "%s", GetPlayerNameEx(IdTaiWin));
				tx_WinnerMoney[Phientaixiu] = TienIdTaiWin*2;
			}
			else if(KetQuaTaiXiu == 2) {
				format(tx_NguoiWinner[Phientaixiu], 1280, "%s", GetPlayerNameEx(IdXiuWin));
				tx_WinnerMoney[Phientaixiu] = TienIdXiuWin*2;
			}

			// --------------------------------------------

			Phientaixiu++;
			KetQuaTaiXiu = 0;
			TimeTaiXiu = THOIGIAN_TAIXIU;
			ChonTaiAll = 0;
			ChonXiuAll = 0;
			TienCuocTaiAll = 0;
			TienCuocXiuAll = 0;
			IdTaiWin = -1;
			IdXiuWin = -1;
			TienIdTaiWin = -1;
			TienIdXiuWin = -1;
			TienCuocTraAll = 0;
			khoaDatCuocTX = 0;
		}
	}
	return 1;
}