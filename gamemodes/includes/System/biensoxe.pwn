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
    {"Cao Bang#11",   11},
    {"Lang Son#12",   12},
    {"Quang Ninh#14",   14},
    {"Hai Phong#15",   15},
    {"Hai Phong#16",   16},
    {"Thai Binh#17",   17},
    {"Nam Dinh#18",   18},
    {"Phu Tho#19",   19},
    {"Thai Nguyen#20",   20},
    {"Yen Bai#21",   21},
    {"Tuyen Quang#22",   22},
    {"Ha Giang#23",   23},
    {"Lao Cai#24",   24},
    {"Lai Chau#25",   25},
    {"Son La#26",   26},
    {"Dien Bien#27",   27},
    {"Hoa Binh#28",   28},
    {"Ha Noi#29",   29},
    {"Ha Noi#30",   30},
    {"Ha Noi#31",   31},
    {"Ha Noi#32",   32},
    {"Ha Noi#33",   33},
    {"Hai Duong#34",   34},
    {"Ninh Binh#35",   35},
    {"Thanh Hoa#36",   36},
    {"Nghe An#37",   37},
    {"Ha Tinh#38",   38},
    {"Da Nang#43",   43},
    {"Daklak#47",   47},
    {"Dak Nong#48",   48},
    {"Lam Dong#49",   49},
    {"Ho Chi Minh#59",   59},
    {"Dong Nai#39",   39},
    {"Dong Nai#60",   60},
    {"Binh Duong#61",   61},
    {"Long An#62",   62},
    {"Tien Giang#63",   63},
    {"Vinh Long#64",   64},
    {"Can Tho#65",   65},
    {"Dong Thap#66",   66},
    {"An Giang#67",   67},
    {"Kien Giang#68",   68},
    {"Ca Mau#69",   69},
    {"Tay Ninh#70",   70},
    {"Ben Tre#71",   71},
    {"Ba Ria - Vung Tau#72",   72},
    {"Quang Binh#73",   73},
    {"Quang Tri#74",   74},
    {"Thua Thien - Hue#75",   75},
    {"Quang Ngai#76",   76},
    {"Binh Dinh#77",   77},
    {"Phu Yen#78",   78},
    {"Khanh Hoa#79",   79},
    {"Gia Lai#81",   81},
    {"Kon Tum#82",   82},
    {"Soc Trang#83",   83},
    {"Tra Vinh#84",   84},
    {"Ninh Thuan#85",   85},
    {"Binh Thuan#86",   86},
    {"Vinh Phuc#88",   88},
    {"Hung Yen#89",   89},
    {"Ha Nam#90",   90},
    {"Quang Nam#92",   92},
    {"Binh Phuoc#93",   93},
    {"Bac Lieu#94",   94},
    {"Hau Giang#95",   95},
    {"Bac Kan#97",   97},
    {"Bac Giang#98",   98},
    {"Bac Ninh#99",   99}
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
        //format(vstring, sizeof(vstring), "%s\n{40FFFF}Them slot xe {FFD700}(Credits: %s){A9C4E4}", vstring, number_format(ShopItems[23][sItemPrice]));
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
                if(PlayerInfo[playerid][pCash] < 100000) {
                    SendClientMessage(playerid, -1, "Ban hien khong du tien dang ky bien so xe.");
                    return 1;
                }

                new vehid = GetPVarInt(playerid, "dkbiensoxeID");

                new rand = 1000 + random(8999);
                format(PlayerVehicleInfo[playerid][vehid][pvPlate], 1280, "%d-%d", CityVNName[i][vn_sotinh], rand);

                PlayerInfo[playerid][pCash] -= 100000;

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