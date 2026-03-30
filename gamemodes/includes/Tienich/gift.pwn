#include <a_samp>
#define POS_SPAWNCAROOC 1833.0881,-1579.6935,13.5405,327.0676

CMD:mohopqua(playerid, params[])
{
	if(IsPlayerConnected(playerid) && gPlayerLogged{playerid})
	{
		new string[128], id;
		if(sscanf(params, "d", id))
		{
			SendClientMessageEx(playerid, COLOR_GREY, "SERVER: /mohopqua [id]");
			format(string, sizeof(string), "|BSecret: %s |BMedium: %s |BChristmas: %s |BMaster: %s"
			, number_format(PlayerInfo[playerid][pBoxSecret]), number_format(PlayerInfo[playerid][pBoxSecretMedium])
			, number_format(PlayerInfo[playerid][pBoxSecretChristmas]), number_format(PlayerInfo[playerid][pBoxSecretMaster]));
			SendClientMessage(playerid, COLOR_GREY, string);
			return 1;
		
		}
		switch (id)
		{
			case 1:{
				if(PlayerInfo[playerid][pBoxSecret] < 1) return SendClientMessage(playerid, -1, "Ban khong co Box Secret nao!");
				GiftBoxSecret(playerid);
			}
			case 2:
			{
				if(PlayerInfo[playerid][pBoxSecretMedium] < 1) return SendClientMessage(playerid, -1, "Ban khong co Box Medium nao!");
				GiftBoxMedium(playerid);
			}
			case 3:
			{
				if(PlayerInfo[playerid][pBoxSecretChristmas] < 1) return SendClientMessage(playerid, -1, "Ban khong co Box Christmas nao!");
				GiftBoxChristmas(playerid);
			}
			case 4:
			{
				if(PlayerInfo[playerid][pBoxSecretMaster] < 1) return SendClientMessage(playerid, -1, "Ban khong co Box Master nao!");
				GiftBoxMaster(playerid);
			}
			default:
			{
				format(string, sizeof(string), "Lua chon khong hop le.");
				SendClientMessage(playerid, -1, string);
			}
		}
	}
	return 1;
}

stock GiftBoxSecret(playerid)
{
	new string[512];
	new strings[128];
	new cash = Random(50000, 100000);
	new mats = Random(1000, 5000);
	new credits = Random(0, 5);
	//
	PlayerInfo[playerid][pCash] += cash;
	PlayerInfo[playerid][pMats] += mats;
	PlayerInfo[playerid][pCredits] += credits;
	PlayerInfo[playerid][pBoxSecret]--;
	//
	format(string, sizeof(string), "Chuc Mung ! Ban nhan duoc [{FFFF5C}SAD: %s{FFFFFF}] [{FFFF5C}Vat Lieu: %s{FFFFFF}] [{FFFF5C}Credits: %s{FFFFFF}]",
									number_format(cash), number_format(mats), number_format(credits));
	ShowPlayerDialog(playerid, DIALOG_NOTHING, DIALOG_STYLE_MSGBOX, "BOX SECRET", string, "OK", "");
	format(string, sizeof(string), "[BOX SECRET] Mo hop qua thanh cong.(Con lai: %s)", number_format(PlayerInfo[playerid][pBoxSecret]));
	SendClientMessage(playerid, COLOR_YELLOW, strings);
	return 1;
}
stock GiftBoxMedium(playerid)
{
	new 
		string[512],
		strings[128],
		cash = 5000000,
		mats = 5000,
		carid = 426;
	//
	PlayerInfo[playerid][pCash] += cash;
	PlayerInfo[playerid][pMats] += mats;
	PlayerInfo[playerid][pBoxSecretMedium]--;
	CreatePlayerVehicle(playerid, GetPlayerFreeVehicleId(playerid), carid, POS_SPAWNCAROOC, -1, -1, 2000000, GetPlayerVirtualWorld(playerid), GetPlayerInterior(playerid));
	//
	format(string, sizeof(string), "Chuc Mung ! Ban nhan duoc [{FFFF5C}SAD: %s{FFFFFF}]-[{FFFF5C}Vat Lieu: %s{FFFFFF}] \n\n\
									VA DAC BIET LA:\n\t{75E6DA} 1 CHIEC XE Premier.",
									number_format(cash), number_format(mats));
	ShowPlayerDialog(playerid, DIALOG_NOTHING, DIALOG_STYLE_MSGBOX, "BOX SECRET MEDIUM", string, "OK", "");
	
	format(string, sizeof(string), "[BOX SECRET MEDIUM] Mo hop qua thanh cong.(Con lai: %s)", number_format(PlayerInfo[playerid][pBoxSecretMedium]));
	SendClientMessage(playerid, COLOR_YELLOW, strings);
	SendClientMessage(playerid, COLOR_LIGHTBLUE, "Ban vua nhan duoc +1 Premier. Hay kiem tra lai trong kho xe.(/chinhxe)");
	return 1;
}
stock GiftBoxChristmas(playerid)
{
	new 
		string[512],
		strings[128],
		cash = 20000000,
		mats = 20000,
		pots = 50,
		carid = 510;
	//
	PlayerInfo[playerid][pCash] += cash;
	PlayerInfo[playerid][pMats] += mats;
	PlayerInfo[playerid][pPot] += pots;
	PlayerInfo[playerid][pBoxSecretChristmas]--;
	CreatePlayerVehicle(playerid, GetPlayerFreeVehicleId(playerid), carid, POS_SPAWNCAROOC, -1, -1, 2000000, GetPlayerVirtualWorld(playerid), GetPlayerInterior(playerid));
	//
	format(string, sizeof(string), "Chuc Mung ! Ban nhan duoc [{FFFF5C}SAD: %s{FFFFFF}]-[{FFFF5C}Vat Lieu: %s{FFFFFF}]-[{FFFF5C}Pot: %s{FFFFFF}] \n\n\
									VA DAC BIET LA:\n\t{75E6DA} 1 CHIEC XE Mountain Bike.",
									number_format(cash), number_format(mats), number_format(pots));
	ShowPlayerDialog(playerid, DIALOG_NOTHING, DIALOG_STYLE_MSGBOX, "BOX SECRET CHRISTMAS", string, "OK", "");
	
	format(string, sizeof(string), "[BOX SECRET CHRISTMAS] Mo hop qua thanh cong.(Con lai: %s)", number_format(PlayerInfo[playerid][pBoxSecretChristmas]));
	SendClientMessage(playerid, COLOR_YELLOW, strings);
	SendClientMessage(playerid, COLOR_LIGHTBLUE, "Ban vua nhan duoc +1 Mountain Bike. Hay kiem tra lai trong kho xe.(/chinhxe)");
	return 1;
}
stock GiftBoxMaster(playerid)
{
	new 
		string[512],
		strings[128],
		cash = 50000000,
		mats = 50000,
		pots = 100,
		carid = 500;
	//
	PlayerInfo[playerid][pCash] += cash;
	PlayerInfo[playerid][pMats] += mats;
	PlayerInfo[playerid][pPot] += pots;
	PlayerInfo[playerid][pBoxSecretMaster]--;
	CreatePlayerVehicle(playerid, GetPlayerFreeVehicleId(playerid), carid, POS_SPAWNCAROOC, -1, -1, 2000000, GetPlayerVirtualWorld(playerid), GetPlayerInterior(playerid));
	//
	format(string, sizeof(string), "Chuc Mung ! Ban nhan duoc [{FFFF5C}SAD: %s{FFFFFF}]-[{FFFF5C}Vat Lieu: %s{FFFFFF}]-[{FFFF5C}Pot: %s{FFFFFF}] \n\n\
									VA DAC BIET LA:\n\t{75E6DA} 1 CHIEC XE Mesa.",
									number_format(cash), number_format(mats), number_format(pots));
	ShowPlayerDialog(playerid, DIALOG_NOTHING, DIALOG_STYLE_MSGBOX, "BOX SECRET MASTER", string, "OK", "");
	
	format(string, sizeof(string), "[BOX SECRET MASTER] Mo hop qua thanh cong.(Con lai: %s)", number_format(PlayerInfo[playerid][pBoxSecretMaster]));
	SendClientMessage(playerid, COLOR_YELLOW, strings);
	SendClientMessage(playerid, COLOR_LIGHTBLUE, "Ban vua nhan duoc +1 Mesa. Hay kiem tra lai trong kho xe.(/chinhxe)");
	return 1;
}

task CheckBoxSecret[1000]()
{
	foreach(new i: Player)
	{
		if(PlayerInfo[i][pBoxSecret] <= 0) PlayerInfo[i][pBoxSecret] = 0;
		if(PlayerInfo[i][pBoxSecretMedium] <= 0) PlayerInfo[i][pBoxSecretMedium] = 0;
		if(PlayerInfo[i][pBoxSecretChristmas] <= 0) PlayerInfo[i][pBoxSecretChristmas] = 0;
		if(PlayerInfo[i][pBoxSecretMaster] <= 0) PlayerInfo[i][pBoxSecretMaster] = 0;
	}
}