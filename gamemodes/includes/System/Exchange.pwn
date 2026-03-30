#include <a_samp>
#include <YSI\y_hooks>

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
	if(newkeys & KEY_YES)
	{
		if(IsPlayerInRangeOfPoint(playerid, 3.0, -2072.3179,-2499.2393,30.6250))
		{
			return Dialog_Show(playerid, DIALOG_DIRTYMONEY, DIALOG_STYLE_INPUT, "RUA TIEN BAN", "{ffffff}[{ff0000}!{ffffff}] So Tien Ban Hien Co: %d\n{ffffff}[{ff0000}!{ffffff}] Vui long nhap so tien can rua vao o ben duoi:", "Rua Tien", "Thoat", PlayerInfo[playerid][pDirtyMoney]);
		}
	}
	return 1;
}

Dialog:DIALOG_DIRTYMONEY(playerid, response, listitem, inputtext[]) {
	if(response)
	{
		if(strfind(inputtext, "%", true) != -1) {
			return Dialog_Show(playerid, DIALOG_DIRTYMONEY, DIALOG_STYLE_INPUT, "RUA TIEN BAN", "{ffffff}[{ff0000}!{ffffff}] So Tien Ban Hien Co: $%d\n{ffffff}[{ff0000}!{ffffff}] Vui long nhap so tien can rua vao o ben duoi:", "Rua Tien", "Thoat", PlayerInfo[playerid][pDirtyMoney]);
		}
		if(strfind(inputtext, "c", true) != -1) {
			return Dialog_Show(playerid, DIALOG_DIRTYMONEY, DIALOG_STYLE_INPUT, "RUA TIEN BAN", "{ffffff}[{ff0000}!{ffffff}] So Tien Ban Hien Co: $%d\n{ffffff}[{ff0000}!{ffffff}] Vui long nhap so tien can rua vao o ben duoi:", "Rua Tien", "Thoat", PlayerInfo[playerid][pDirtyMoney]);
		}
		new amount = strval(inputtext);
		if (amount > PlayerInfo[playerid][pDirtyMoney] || amount < 1)
		{
			SendClientMessageEx(playerid, COLOR_GRAD2, "So tien can rua khong hop le");
			return 1;
		}
		if(amount < 0 || amount > 1000000000) {
		    SendClientMessageEx(playerid, COLOR_GRAD2, "So tien can rua khong hop le");
			return 1;
		}
		else {
			new tiennhan = amount * 75 / 100;
			PlayerInfo[playerid][pDirtyMoney] -= amount;
			PlayerInfo[playerid][pCash] += tiennhan;

			new string[1280];
			format(string, sizeof(string), "{ffffff}[{ff0000}!{ffffff}] Ban da rua thanh cong $%d tien ban thanh $%d tien sach", amount, tiennhan);
			SendClientMessageEx(playerid, COLOR_WHITE, string);
			new stringlog[1280], ip[32];
			GetPlayerIp(playerid, ip, sizeof(ip));
			format(stringlog, sizeof(stringlog), "%s [ID: %d] [IP: %s] da rua $%d tien ban thanh $%d tien sach", GetPlayerNameEx(playerid), playerid, ip,amount, tiennhan);
			Log("logs/dirtymoney.log", stringlog);
		}
    }
    return 1;
}