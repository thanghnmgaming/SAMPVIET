#include <ysi\y_hooks>
new Text:lixitd[15];


hook OnGameModeInit()
{
	lixitdfun();
	return 1;
}



lixitdfun(){
	lixitd[0] = TextDrawCreate(158.000000, 102.000000, "ld_dual:white");
	TextDrawFont(lixitd[0], 4);
	TextDrawLetterSize(lixitd[0], 0.600000, 2.000000);
	TextDrawTextSize(lixitd[0], 340.500000, 252.000000);
	TextDrawSetOutline(lixitd[0], 1);
	TextDrawSetShadow(lixitd[0], 0);
	TextDrawAlignment(lixitd[0], 1);
	TextDrawColor(lixitd[0], -764862721);
	TextDrawBackgroundColor(lixitd[0], 1097458175);
	TextDrawBoxColor(lixitd[0], 50);
	TextDrawUseBox(lixitd[0], 1);
	TextDrawSetProportional(lixitd[0], 1);
	TextDrawSetSelectable(lixitd[0], 0);

	lixitd[1] = TextDrawCreate(172.000000, 165.000000, "ld_dual:white");
	TextDrawFont(lixitd[1], 4);
	TextDrawLetterSize(lixitd[1], 0.600000, 2.000000);
	TextDrawTextSize(lixitd[1], 82.500000, 159.000000);
	TextDrawSetOutline(lixitd[1], 1);
	TextDrawSetShadow(lixitd[1], 0);
	TextDrawAlignment(lixitd[1], 1);
	TextDrawColor(lixitd[1], -1);
	TextDrawBackgroundColor(lixitd[1], 255);
	TextDrawBoxColor(lixitd[1], 50);
	TextDrawUseBox(lixitd[1], 1);
	TextDrawSetProportional(lixitd[1], 1);
	TextDrawSetSelectable(lixitd[1], true);

	lixitd[2] = TextDrawCreate(190.000000, 209.000000, "chuc_mung");
	TextDrawFont(lixitd[2], 2);
	TextDrawLetterSize(lixitd[2], 0.191666, 2.099999);
	TextDrawTextSize(lixitd[2], 400.000000, 17.000000);
	TextDrawSetOutline(lixitd[2], 0);
	TextDrawSetShadow(lixitd[2], 0);
	TextDrawAlignment(lixitd[2], 1);
	TextDrawColor(lixitd[2], 255);
	TextDrawBackgroundColor(lixitd[2], 255);
	TextDrawBoxColor(lixitd[2], 50);
	TextDrawUseBox(lixitd[2], 0);
	TextDrawSetProportional(lixitd[2], 1);
	TextDrawSetSelectable(lixitd[2], 0);

	lixitd[3] = TextDrawCreate(193.000000, 226.000000, "ld_dual:white");
	TextDrawFont(lixitd[3], 4);
	TextDrawLetterSize(lixitd[3], 0.600000, 2.000000);
	TextDrawTextSize(lixitd[3], 38.000000, 2.500000);
	TextDrawSetOutline(lixitd[3], 1);
	TextDrawSetShadow(lixitd[3], 0);
	TextDrawAlignment(lixitd[3], 1);
	TextDrawColor(lixitd[3], -16776961);
	TextDrawBackgroundColor(lixitd[3], 255);
	TextDrawBoxColor(lixitd[3], 50);
	TextDrawUseBox(lixitd[3], 1);
	TextDrawSetProportional(lixitd[3], 1);
	TextDrawSetSelectable(lixitd[3], true);

	lixitd[4] = TextDrawCreate(196.000000, 225.000000, "nam_moi");
	TextDrawFont(lixitd[4], 2);
	TextDrawLetterSize(lixitd[4], 0.191666, 2.099999);
	TextDrawTextSize(lixitd[4], 400.000000, 17.000000);
	TextDrawSetOutline(lixitd[4], 0);
	TextDrawSetShadow(lixitd[4], 0);
	TextDrawAlignment(lixitd[4], 1);
	TextDrawColor(lixitd[4], 255);
	TextDrawBackgroundColor(lixitd[4], 255);
	TextDrawBoxColor(lixitd[4], 50);
	TextDrawUseBox(lixitd[4], 0);
	TextDrawSetProportional(lixitd[4], 1);
	TextDrawSetSelectable(lixitd[4], 0);

	lixitd[5] = TextDrawCreate(187.000000, 262.000000, "2024");
	TextDrawFont(lixitd[5], 1);
	TextDrawLetterSize(lixitd[5], 0.604166, 4.400000);
	TextDrawTextSize(lixitd[5], 400.000000, 17.000000);
	TextDrawSetOutline(lixitd[5], 0);
	TextDrawSetShadow(lixitd[5], 0);
	TextDrawAlignment(lixitd[5], 1);
	TextDrawColor(lixitd[5], -16776961);
	TextDrawBackgroundColor(lixitd[5], 255);
	TextDrawBoxColor(lixitd[5], 50);
	TextDrawUseBox(lixitd[5], 0);
	TextDrawSetProportional(lixitd[5], 1);
	TextDrawSetSelectable(lixitd[5], 0);

	lixitd[6] = TextDrawCreate(291.000000, 165.000000, "ld_dual:white");
	TextDrawFont(lixitd[6], 4);
	TextDrawLetterSize(lixitd[6], 0.600000, 2.000000);
	TextDrawTextSize(lixitd[6], 82.500000, 159.000000);
	TextDrawSetOutline(lixitd[6], 1);
	TextDrawSetShadow(lixitd[6], 0);
	TextDrawAlignment(lixitd[6], 1);
	TextDrawColor(lixitd[6], -16776961);
	TextDrawBackgroundColor(lixitd[6], 255);
	TextDrawBoxColor(lixitd[6], 50);
	TextDrawUseBox(lixitd[6], 1);
	TextDrawSetProportional(lixitd[6], 1);
	TextDrawSetSelectable(lixitd[6], true);

	lixitd[7] = TextDrawCreate(307.000000, 213.000000, "ld_dual:white");
	TextDrawFont(lixitd[7], 4);
	TextDrawLetterSize(lixitd[7], 0.600000, 2.000000);
	TextDrawTextSize(lixitd[7], 54.500000, 52.500000);
	TextDrawSetOutline(lixitd[7], 1);
	TextDrawSetShadow(lixitd[7], 0);
	TextDrawAlignment(lixitd[7], 1);
	TextDrawColor(lixitd[7], -16776961);
	TextDrawBackgroundColor(lixitd[7], 255);
	TextDrawBoxColor(lixitd[7], 50);
	TextDrawUseBox(lixitd[7], 1);
	TextDrawSetProportional(lixitd[7], 1);
	TextDrawSetSelectable(lixitd[7], 0);

	lixitd[8] = TextDrawCreate(309.000000, 215.000000, "ld_dual:white");
	TextDrawFont(lixitd[8], 4);
	TextDrawLetterSize(lixitd[8], 0.600000, 2.000000);
	TextDrawTextSize(lixitd[8], 51.500000, 49.000000);
	TextDrawSetOutline(lixitd[8], 1);
	TextDrawSetShadow(lixitd[8], 0);
	TextDrawAlignment(lixitd[8], 1);
	TextDrawColor(lixitd[8], -1094795521);
	TextDrawBackgroundColor(lixitd[8], 255);
	TextDrawBoxColor(lixitd[8], 50);
	TextDrawUseBox(lixitd[8], 1);
	TextDrawSetProportional(lixitd[8], 1);
	TextDrawSetSelectable(lixitd[8], 0);

	lixitd[9] = TextDrawCreate(314.000000, 214.000000, "TET");
	TextDrawFont(lixitd[9], 2);
	TextDrawLetterSize(lixitd[9], 0.583333, 5.199999);
	TextDrawTextSize(lixitd[9], 400.000000, 17.000000);
	TextDrawSetOutline(lixitd[9], 0);
	TextDrawSetShadow(lixitd[9], 0);
	TextDrawAlignment(lixitd[9], 1);
	TextDrawColor(lixitd[9], -1);
	TextDrawBackgroundColor(lixitd[9], 255);
	TextDrawBoxColor(lixitd[9], 50);
	TextDrawUseBox(lixitd[9], 0);
	TextDrawSetProportional(lixitd[9], 1);
	TextDrawSetSelectable(lixitd[9], 0);

	lixitd[10] = TextDrawCreate(409.000000, 164.000000, "ld_dual:white");
	TextDrawFont(lixitd[10], 4);
	TextDrawLetterSize(lixitd[10], 0.600000, 2.000000);
	TextDrawTextSize(lixitd[10], 82.500000, 159.000000);
	TextDrawSetOutline(lixitd[10], 1);
	TextDrawSetShadow(lixitd[10], 0);
	TextDrawAlignment(lixitd[10], 1);
	TextDrawColor(lixitd[10], -1094795521);
	TextDrawBackgroundColor(lixitd[10], 255);
	TextDrawBoxColor(lixitd[10], 50);
	TextDrawUseBox(lixitd[10], 1);
	TextDrawSetProportional(lixitd[10], 1);
	TextDrawSetSelectable(lixitd[10], true);

	lixitd[11] = TextDrawCreate(408.000000, 275.000000, "ld_pool:ball");
	TextDrawFont(lixitd[11], 4);
	TextDrawLetterSize(lixitd[11], 0.600000, 2.000000);
	TextDrawTextSize(lixitd[11], 85.000000, 48.500000);
	TextDrawSetOutline(lixitd[11], 3);
	TextDrawSetShadow(lixitd[11], 0);
	TextDrawAlignment(lixitd[11], 3);
	TextDrawColor(lixitd[11], -16776961);
	TextDrawBackgroundColor(lixitd[11], 255);
	TextDrawBoxColor(lixitd[11], 50);
	TextDrawUseBox(lixitd[11], 0);
	TextDrawSetProportional(lixitd[11], 1);
	TextDrawSetSelectable(lixitd[11], 0);

	lixitd[12] = TextDrawCreate(397.000000, 150.000000, "Preview_Model");
	TextDrawFont(lixitd[12], 5);
	TextDrawLetterSize(lixitd[12], 0.600000, 2.000000);
	TextDrawTextSize(lixitd[12], 106.500000, 128.000000);
	TextDrawSetOutline(lixitd[12], 0);
	TextDrawSetShadow(lixitd[12], 0);
	TextDrawAlignment(lixitd[12], 1);
	TextDrawColor(lixitd[12], -1);
	TextDrawBackgroundColor(lixitd[12], 0);
	TextDrawBoxColor(lixitd[12], 255);
	TextDrawUseBox(lixitd[12], 0);
	TextDrawSetProportional(lixitd[12], 1);
	TextDrawSetSelectable(lixitd[12], 0);
	TextDrawSetPreviewModel(lixitd[12], 3528);
	TextDrawSetPreviewRot(lixitd[12], 10.000000, -2.000000, 115.000000, 1.000000);
	TextDrawSetPreviewVehCol(lixitd[12], 1, 1);

	lixitd[13] = TextDrawCreate(250.000000, 150.000000, "Preview_Model");
	TextDrawFont(lixitd[13], 5);
	TextDrawLetterSize(lixitd[13], 0.600000, 2.000000);
	TextDrawTextSize(lixitd[13], 112.500000, 150.000000);
	TextDrawSetOutline(lixitd[13], 0);
	TextDrawSetShadow(lixitd[13], 0);
	TextDrawAlignment(lixitd[13], 1);
	TextDrawColor(lixitd[13], -1);
	TextDrawBackgroundColor(lixitd[13], 0);
	TextDrawBoxColor(lixitd[13], 255);
	TextDrawUseBox(lixitd[13], 0);
	TextDrawSetProportional(lixitd[13], 1);
	TextDrawSetSelectable(lixitd[13], 0);
	TextDrawSetPreviewModel(lixitd[13], 18688);
	TextDrawSetPreviewRot(lixitd[13], -10.000000, 0.000000, -20.000000, 0.970000);
	TextDrawSetPreviewVehCol(lixitd[13], 1, 1);

	lixitd[14] = TextDrawCreate(429.000000, 284.000000, "TET_2024");
	TextDrawFont(lixitd[14], 1);
	TextDrawLetterSize(lixitd[14], 0.329166, 2.399999);
	TextDrawTextSize(lixitd[14], 400.000000, 17.000000);
	TextDrawSetOutline(lixitd[14], 1);
	TextDrawSetShadow(lixitd[14], 0);
	TextDrawAlignment(lixitd[14], 1);
	TextDrawColor(lixitd[14], -1);
	TextDrawBackgroundColor(lixitd[14], 255);
	TextDrawBoxColor(lixitd[14], 50);
	TextDrawUseBox(lixitd[14], 0);
	TextDrawSetProportional(lixitd[14], 1);
	TextDrawSetSelectable(lixitd[14], 0);
	return 1;
}

CMD:lixicc(playerid, params[])
{
	if(PlayerInfo[playerid][pNhanlixi] == 1) return SendClientMessage(playerid, COLOR_RED, "[THAM LAM] BAN DA NHAN LI XI R MA");
		TextDrawShowForPlayer(playerid, lixitd[0]);
		TextDrawShowForPlayer(playerid, lixitd[1]);
		TextDrawShowForPlayer(playerid, lixitd[2]);
		TextDrawShowForPlayer(playerid, lixitd[3]);
		TextDrawShowForPlayer(playerid, lixitd[4]);
		TextDrawShowForPlayer(playerid, lixitd[5]);
		TextDrawShowForPlayer(playerid, lixitd[6]);
		TextDrawShowForPlayer(playerid, lixitd[7]);
		TextDrawShowForPlayer(playerid, lixitd[8]);
		TextDrawShowForPlayer(playerid, lixitd[9]);
		TextDrawShowForPlayer(playerid, lixitd[10]);
		TextDrawShowForPlayer(playerid, lixitd[11]);
		TextDrawShowForPlayer(playerid, lixitd[12]);
		TextDrawShowForPlayer(playerid, lixitd[13]);
		TextDrawShowForPlayer(playerid, lixitd[14]);
		PlayerPlaySound(playerid, 1135, 0,0,0);
        SelectTextDraw(playerid, 0xA3B4C5FF);
		return 1;
}




clicklixitd(playerid, Text:clickedid)
{
	if(clickedid ==	lixitd[1])
	{
		switch(random(30)) {
            case 0 .. 10: {
            	new lixi = Random(100, 1000000);
            	PlayerInfo[playerid][pCash] += lixi;
            	new string[1310];
            	format(string, sizeof(string), "ban nhan duoc %d$ chuc ban co 1 cai tet vui ve.",lixi);
    			SendClientMessage(playerid, -1, string);
            }
  			case 11 .. 20: {
  					PlayerInfo[playerid][pGVIPVoucher] += 1;
  					SendClientMessage(playerid, -1, "ban nhan duoc 1 voucher vip gold");
  			}
  			case 21 .. 30: {
  				 PlayerInfo[playerid][pCarVoucher] += 2;
  				SendClientMessage(playerid, -1, "ban nhan duoc 1 voucher xe");
  			}
    	}
    	TextDrawDestroy(lixitd[0]);
		TextDrawDestroy(lixitd[1]);
		TextDrawDestroy(lixitd[2]);
		TextDrawDestroy(lixitd[3]);
		TextDrawDestroy(lixitd[4]);
		TextDrawDestroy(lixitd[5]);
		TextDrawDestroy(lixitd[6]);
		TextDrawDestroy(lixitd[7]);
		TextDrawDestroy(lixitd[8]);
		TextDrawDestroy(lixitd[9]);
		TextDrawDestroy(lixitd[10]);
		TextDrawDestroy(lixitd[11]);
		TextDrawDestroy(lixitd[12]);
		TextDrawDestroy(lixitd[13]);
		TextDrawDestroy(lixitd[14]);
		PlayerInfo[playerid][pNhanlixi] = 1;
		CancelSelectTextDraw(playerid);
		PlayerPlaySound(playerid, 1135, 0,0,0);
	}
	if(clickedid ==	lixitd[6])
	{
		switch(random(30)) {
            case 0 .. 10: {
            	new lixi = Random(100, 1000000);
            	PlayerInfo[playerid][pCash] += lixi;
            	new string[1310];
            	format(string, sizeof(string), "ban nhan duoc %d$ chuc ban co 1 cai tet vui ve.",lixi);
    			SendClientMessage(playerid, -1, string);
            }
  			case 11 .. 20: {
  					PlayerInfo[playerid][pGVIPVoucher] += 1;
  					SendClientMessage(playerid, -1, "ban nhan duoc 1 voucher vip gold");
  			}
  			case 21 .. 30: {
  				 PlayerInfo[playerid][pCarVoucher] += 2;
  				SendClientMessage(playerid, -1, "ban nhan duoc 1 voucher xe");
  			}
    	}
    	TextDrawDestroy(lixitd[0]);
		TextDrawDestroy(lixitd[1]);
		TextDrawDestroy(lixitd[2]);
		TextDrawDestroy(lixitd[3]);
		TextDrawDestroy(lixitd[4]);
		TextDrawDestroy(lixitd[5]);
		TextDrawDestroy(lixitd[6]);
		TextDrawDestroy(lixitd[7]);
		TextDrawDestroy(lixitd[8]);
		TextDrawDestroy(lixitd[9]);
		TextDrawDestroy(lixitd[10]);
		PlayerInfo[playerid][pNhanlixi] = 1;
		TextDrawDestroy(lixitd[11]);
		TextDrawDestroy(lixitd[12]);
		TextDrawDestroy(lixitd[13]);
		TextDrawDestroy(lixitd[14]);
		CancelSelectTextDraw(playerid);
		PlayerPlaySound(playerid, 1135, 0,0,0);
	}
	if(clickedid ==	lixitd[10])
	{
		switch(random(30)) {
            case 0 .. 10: {
            	new lixi = Random(100, 1000000);
            	PlayerInfo[playerid][pCash] += lixi;
            	new string[1310];
            	format(string, sizeof(string), "ban nhan duoc %d$ chuc ban co 1 cai tet vui ve.",lixi);
    			SendClientMessage(playerid, -1, string);
            }
  			case 11 .. 20: {
  					PlayerInfo[playerid][pGVIPVoucher] += 1;
  					SendClientMessage(playerid, -1, "ban nhan duoc 1 voucher vip gold");
  			}
  			case 21 .. 30: {
  				 PlayerInfo[playerid][pCarVoucher] += 2;
  				SendClientMessage(playerid, -1, "ban nhan duoc 1 voucher xe");
  			}
    	}
    	TextDrawDestroy(lixitd[0]);
		TextDrawDestroy(lixitd[1]);
		TextDrawDestroy(lixitd[2]);
		TextDrawDestroy(lixitd[3]);
		TextDrawDestroy(lixitd[4]);
		TextDrawDestroy(lixitd[5]);
		TextDrawDestroy(lixitd[6]);
		TextDrawDestroy(lixitd[7]);
		TextDrawDestroy(lixitd[8]);
		TextDrawDestroy(lixitd[9]);
		TextDrawDestroy(lixitd[10]);
		TextDrawDestroy(lixitd[11]);
		TextDrawDestroy(lixitd[12]);
		PlayerInfo[playerid][pNhanlixi] = 1;
		TextDrawDestroy(lixitd[13]);
		TextDrawDestroy(lixitd[14]);
		CancelSelectTextDraw(playerid);
		PlayerPlaySound(playerid, 1135, 0,0,0);
    }
	return 0;
}
