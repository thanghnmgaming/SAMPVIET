#define POS_BUY_OOCITEM 1803.79272, -1571.33899, 13.32000

CMD:shopcredits(playerid, params[])
{
    if(IsPlayerConnected(playerid) && gPlayerLogged{playerid})
    {
        if(Lock_OOCShop == false) return SendClientMessageEx(playerid, COLOR_GREY, "Shop Credits da dong cua, hay quay lai sau.");
        if(IsPlayerInRangeOfPoint(playerid, 3.0, POS_BUY_OOCITEM))
        {
            ShowOOCShop(playerid);
        }
        else return SendClientMessage(playerid, COLOR_GREY, "Ban khong dung tai noi ban vat pham OOC.");
    }
    return 1;
}

stock ShowOOCShop(playerid)
{
    new string[32];
    format(string, sizeof(string), "Vouchers\nVat pham");
    ShowPlayerDialog(playerid, DIALOG_OOCSHOP, DIALOG_STYLE_LIST, "Ban muon mua gi?", string, "Chon", "Thoat");
    SendClientMessage(playerid, COLOR_LIGHTBLUE, "Chao mung den voi Shop OOC. Hay chon danh muc san pham ban muon mua!");
    return 1;
}

stock ShowVoucherMenu(playerid)
{
    new string[512];
	strcat(string, "#\tTen Vat Pham\tGia(Credits)");
	for(new i = 0; i < sizeof(OOCVoucherMenu); i++)
	{
		format(string, sizeof(string), "%s\n%d\t%s\t{04F9F2}%s", string, i+1, OOCVoucherMenu[i][oocItemName], number_format(OOCVoucherMenu[i][oocItemPrice]));
	}
	ShowPlayerDialog(playerid, DIALOG_OOCVOUCHERMENU, DIALOG_STYLE_TABLIST_HEADERS, "DANH MUC VOUCHER", string, "Chon", "Thoat");
    return 1;
}

stock ShowItemMenu(playerid)
{
    new string[512];
	strcat(string, "#\tTen Vat Pham\tSo Luong (Cai)\tGia(Credits)");
	for(new i = 0; i < sizeof(OOCItemMenu); i++)
	{
		format(string, sizeof(string), "%s\n%d\t%s\t%s\t{04F9F2}%s", string, i+1, OOCItemMenu[i][oocItemName], number_format(OOCItemMenu[i][oocItemAmount]), number_format(OOCItemMenu[i][oocItemPrice]));
	}
	ShowPlayerDialog(playerid, DIALOG_OOCITEMMENU, DIALOG_STYLE_TABLIST_HEADERS, "DANH MUC ITEM", string, "Chon", "Thoat");
    return 1;
}

CMD:lockshopcredits(playerid, params[])
{
    if(IsPlayerConnected(playerid) && gPlayerLogged{playerid})
    {
        if(PlayerInfo[playerid][pAdmin] > 99999)
        {
            if(Lock_OOCShop)
			{
				Lock_OOCShop = false;
				SendClientMessage(playerid, -1, "[{33CCFF}+{FFFFFF}] Ban da {FF0000}KHOA{FFFFFF} Shop Credits !");
			}
			else
			{
				Lock_OOCShop = true;
				SendClientMessage(playerid, -1, "[{33CCFF}+{FFFFFF}] Ban da {00FF00}MO{FFFFFF} Shop Credits !");
			}
        }
    }
    return 1;
}
