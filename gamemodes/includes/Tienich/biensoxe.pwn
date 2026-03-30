#include <YSI\y_hooks>

    //-------------------------------------------------------------------
    //                  Project create by #nDP                         //
    //                  Fb.com/nguyenduyphuong.com                     //
    //                  Copyright by nDP"                              //
    //-------------------------------------------------------------------

//____________________________________________________________________________//

#define                 DIALOG_DANGKY_BSX                   (9501)
#define                 DIALOG_DK_BIENSOXE                  (9502)

enum E_DATA_VIETNAM {
    vn_tentinhthanh[128],
    vn_sotinh,
};

new CityVNName[][E_DATA_VIETNAM] = {
    {"An giang #67",   67},
    {"Ba ria - Vung tau #1",   1},
    {"Bac giang #56",   56},
    {"Bac kan #6",   6},
    {"Bac lieu #55",   55},
    {"Bac ninh #31",   31},
    {"Ben tre #47",   47},
    {"Binh dinh #48",   48},
    {"Binh duong #74",   74},
    {"Binh phuoc #75",   75},
    {"Binh thuan #60",   60},
    {"Ca mau #70",   70},
    {"Can tho #92",   92},
    {"Cao bang #4",   4},
    {"Da nang #49",   49},
    {"Dak lak #66",   66},
    {"Dak nong #67",   67},
    {"Dien bien #11",   11},
    {"Dong nai #73",   73},
    {"Dong thap #45",   45},
    {"Gia lai #64",   64},
    {"Ha giang #2",   2},
    {"Ha nam #35",   35},
    {"Ha noi #30",   30},
    {"Ha tinh #42",   42},
    {"Hai duong #16",   16},
    {"Hai phong #31",   31},
    {"Hau giang #93",   93},
    {"Hoa binh #14",   14},
    {"Hung yen #89",   89},
    {"Khanh hoa #56",   56},
    {"Kien giang #91",   91},
    {"Kon tum #62",   62},
    {"Lai chau #12",   12},
    {"Lam dong #68",   68},
    {"Lang son #20",   20},
    {"Lao cai #10",   10},
    {"Long an #80",   80},
    {"Nam dinh #36",   36},
    {"Nghe an #40",   40},
    {"Ninh binh #37",   37},
    {"Ninh thuan #58",   58},
    {"Phu tho #25",   25},
    {"Phu yen #54",   54},
    {"Quang binh #44",   44},
    {"Quang nam #49",   49},
    {"Quang ngai #51",   51},
    {"Quang ninh #22",   22},
    {"Quang tri #45",   45},
    {"Soc trang #82",   82},
    {"Son la #14",   14},
    {"Tay ninh #72",   72},
    {"Thai binh #34",   34},
    {"Thai nguyen #19",   19},
    {"Thanh hoa #38",   38},
    {"Thua thien hue #46",   46},
    {"Tien giang #46",   46},
    {"Tra vinh #84",   84},
    {"Tuyen quang #8",   8},
    {"Vinh long #86",   86},
    {"Vinh phuc #88",   88},
    {"Sai Gon #51",   51},
    {"Yen bai #15",   15}
};

CMD:biensoxe(playerid, params[])
{
    if(PlayerTied[playerid] != 0 || PlayerCuffed[playerid] != 0 || PlayerInfo[playerid][pJailTime] > 0 || GetPVarInt(playerid, "Injured")) return SendClientMessageEx(playerid, COLOR_GRAD2, "Ban khong the lam dieu nay vao luc nay.");
    if(PlayerInfo[playerid][pFreezeCar] == 0 || PlayerInfo[playerid][pAdmin] >= 2)
    {
        new vstring[4096], icount = GetPlayerVehicleSlots(playerid);
        for(new i, iModelID; i < icount; i++) {
            if((iModelID = PlayerVehicleInfo[playerid][i][pvModelId] - 400) >= 0) {
                if(PlayerVehicleInfo[playerid][i][pvImpounded]) {
                    format(vstring, sizeof(vstring), "%s%s (Tich thu)\n", vstring, VehicleName[iModelID]);
                }
                else if(PlayerVehicleInfo[playerid][i][pvDisabled]) {
                    format(vstring, sizeof(vstring), "%s%s (Khong dung duoc)\n", vstring, VehicleName[iModelID]);
                }
                else if(!PlayerVehicleInfo[playerid][i][pvSpawned]) {
                    format(vstring, sizeof(vstring), "%s%s (Trong kho)\n", vstring, VehicleName[iModelID]);
                }
                else format(vstring, sizeof(vstring), "%s%s (Dang su dung)\n", vstring, VehicleName[iModelID]);
            }
            else strcat(vstring, "\nTrong");
        }
        format(vstring, sizeof(vstring), "%s\n{40FFFF}Them slot xe {FFD700}(Credits: %s){A9C4E4}", vstring, number_format(ShopItems[23][sItemPrice]));
        ShowPlayerDialog(playerid, DIALOG_DANGKY_BSX, DIALOG_STYLE_LIST, "Xe cua toi", vstring, "Dong Y", "Huy bo");
    }
    else { return SendClientMessageEx(playerid, COLOR_GRAD2, "Chiec xe nay da bi thu boi so canh sat, vui long toi DMV de lam thu tuc lay xe ra."); }
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[]) {
    if(dialogid == DIALOG_DANGKY_BSX && response == 1) {
        if(strlen(PlayerVehicleInfo[playerid][listitem][pvPlate]) > 3) {
            SendClientMessage(playerid, -1, "{ff0000}[!]{FFFFFF} Xe nay da duoc dang ky bien so xe truoc do roi, khong the dang ky tiep tuc.");
            return 1;
        }
        SetPVarInt(playerid, "dkbiensoxeID", listitem);
        new string[5280];
        for(new i = 0; i < sizeof(CityVNName); i++) {
            if(strlen(CityVNName[i][vn_tentinhthanh]) > 0) {
                format(string, sizeof(string), "%s(%d) %s\n", string, i+1, CityVNName[i][vn_tentinhthanh]);
            }
        }

        if(isnull(string)) {
            SendClientMessage(playerid, -1, "Loi hien chua co tinh thanh nao duoc them het.");
            return 1;
        }

        ShowPlayerDialog(playerid, DIALOG_DK_BIENSOXE, DIALOG_STYLE_LIST, "- DANG KY BIEN SO XE -", string, "Dong y", "Huy bo");
        return 1;
    }

    if(dialogid == DIALOG_DK_BIENSOXE && response == 1) {
        for(new i = 0; i < sizeof(CityVNName); i++) {
            if(listitem == i) 
            {
                if(PlayerInfo[playerid][pCash] < 50000) {
                    SendClientMessage(playerid, -1, "Ban hien khong du tien dang ky bien so xe.");
                    return 1;
                }

                new vehid = GetPVarInt(playerid, "dkbiensoxeID");

                new rand = 1000 + random(8999);
                format(PlayerVehicleInfo[playerid][vehid][pvPlate], 1280, "%d-%d", CityVNName[i][vn_sotinh], rand);

                PlayerInfo[playerid][pCash] -= 50000;

                new string[1280];
                format(string, sizeof(string), "Ban da dang ky thanh cong (Bien so : %d-%d) thanh cong.", CityVNName[i][vn_sotinh], rand);
                SendClientMessage(playerid, COLOR_LIGHTBLUE, string);

                g_mysql_SaveVehicle(playerid, vehid);
                return 1;
            }
        }
    }
    return 1;
}
