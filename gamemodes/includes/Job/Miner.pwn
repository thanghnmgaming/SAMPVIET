#include <YSI\y_hooks>


#define 			JOB_DaoDa  			(5503)
#define 			DIALOG_BANDA		(5504)
#define 			DIALOG_SELL_SIVLER	(5505)
#define 			DIALOG_SELL_GOLD	(5506)
#define 			DIALOG_SELL_DIAMOND	(5507)
#define             DIALOG_SELL_DAVUN   (5508)

#define 			MAX_KHOANGSAN		50

new JobDaoDaID = 23;
new SoLuongDa;
new MinerCar[MAX_PLAYERS];
new Text3D:MinerCarText[MAX_PLAYERS];
new MinerString[1280];

new Float:ObjectKhoangSan[][3] = {
    {616.0671,873.8607,-42.9609},
	{630.0038,876.0084,-42.9534},
	{640.4700,887.4532,-42.9534},
	{640.7593,914.8481,-42.1097},
	{631.4636,926.6185,-40.0212},
	{648.8322,929.3754,-38.8971},
	{663.8436,921.9180,-40.9124},
	{672.1652,909.2040,-40.3984},
	{654.7423,875.5439,-41.6099},
	{635.9856,862.8460,-42.7592},
	{623.6885,844.9437,-42.9609},
	{612.0897,839.2362,-43.1410},
	{598.0178,838.4096,-43.4323},
	{578.3010,849.7295,-42.4778},
	{572.9676,863.1837,-43.1172},
	{560.5632,866.3093,-43.2886},
	{539.5189,872.7471,-41.2570},
	{518.6860,885.5667,-37.2481},
	{512.3287,919.7903,-28.4474},
	{521.9579,923.8163,-25.9540},
	{534.2772,930.7048,-23.9923},
	{539.6697,948.6830,-21.0787},
	{560.5609,954.6831,-18.7245},
	{575.5362,956.4248,-18.6513},
	{597.3118,956.9318,-18.6469},
	{621.6031,959.0474,-18.6525},
	{643.4501,958.9131,-18.6418},
	{661.9590,959.4500,-13.5152},
	{679.7631,955.0833,-12.6072},
	{701.2105,938.9854,-18.6479},
	{707.0375,925.3887,-18.6519},
	{719.3030,908.9221,-19.4963},
	{706.1810,868.2015,-29.1832},
	{702.9139,853.2194,-30.1763},
	{692.9590,842.4251,-26.8962},
	{681.5792,823.6375,-26.8318},
	{654.0844,800.0640,-30.1619},
	{633.5298,800.2962,-30.7148},
	{613.9116,802.4370,-32.0147},
	{593.7394,805.9265,-31.0044},
	{580.0602,808.6151,-29.0756},
	{561.3848,811.3842,-28.9563},
	{548.0983,821.4026,-29.6341},
	{540.0537,826.0716,-28.5412},
	{523.5467,830.7252,-26.6017},
	{519.4385,821.8518,-25.1700},
	{521.9689,813.2689,-24.9242},
	{513.1287,805.3853,-22.5833},
	{502.3717,807.8586,-21.9453},
	{493.2206,801.2158,-21.9659}
};

new DavunGia, DavunGiaOld, SilverGia, SilverGiaOld, GoldGia, GoldGiaOld, DiamondGia, DiamondGiaOld;
new GiaTienRDRock[4];

enum KhoangSanInfo {
	ObjectKS_ID,
	ObjectKS,
	Float:PosKS[3],
	PlayerKhaiThac,
}
new PlayerKS[MAX_KHOANGSAN][KhoangSanInfo];
new DangDaoDa[MAX_PLAYERS];

stock LoadObjectDaoDa()
{
	GiaTienRDRock[3] = 40; 
	GiaTienRDRock[0] = 250;
	GiaTienRDRock[1] = 900;
	GiaTienRDRock[2] = 2300; 
	
    SoLuongDa = 50;

    RandomGiaDavun();
	RandomGiaSilver();
	RandomGiaGold();
	RandomGiaDiamond();
	return 1;
}

stock LoadKS()
{
    for(new ks = 0; ks < MAX_KHOANGSAN; ks++) {
		if(PlayerKS[ks][ObjectKS] == 0) {
			PlayerKS[ks][PlayerKhaiThac] = INVALID_PLAYER_ID;
			PlayerKS[ks][ObjectKS] = CreateDynamicObject(3931,  ObjectKhoangSan[ks][0],  ObjectKhoangSan[ks][1],  ObjectKhoangSan[ks][2]-0.75, 0, 0, 0, .worldid = 0, .streamdistance = 700);
		}
	}
	return 1;
}

task UpdateReloadCarss[300000] ()
{
	foreach(new playerid: Player)
	{
		if(PlayerInfo[playerid][pJob] == JobDaoDaID || PlayerInfo[playerid][pJob2] == JobDaoDaID)
		{
			if(GetPVarInt(playerid, "DaLayXePizza") == 1)
			{
				if(!IsPlayerInRangeOfVehicle(playerid, MinerCar[playerid], 50))
				{
					DeletePVar(playerid, "DaLayXePizza");
					DestroyVehicle(MinerCar[playerid]);
			    	Delete3DTextLabel(MinerCarText[playerid]);
				}
			}
		}
	}
}

stock TraXeMiner(playerid)
{
	if(GetPVarInt(playerid, "DaLayXePizza") == 1)
	{
		DeletePVar(playerid, "DaLayXePizza");
		DestroyVehicle(MinerCar[playerid]);
	    Delete3DTextLabel(MinerCarText[playerid]);
	}
	return 1;
}

stock LayXeMiner(playerid)
{
	if(PlayerInfo[playerid][pJob] == JobDaoDaID || PlayerInfo[playerid][pJob2] == JobDaoDaID)
	{
		if(GetPVarInt(playerid, "DaLayXePizza") == 0)
		{
			MinerCar[playerid] = CreateVehicle(422, 823.2001,850.7809,11.4757 , 3, 3, 1000, 0);
			PutPlayerInVehicle(playerid, MinerCar[playerid] ,0);

			format(MinerString, sizeof MinerString, "{75a3a3}Miner{FFFFFF}\nVehicle rented by {FF6347}%s{FFFFFF}", GetPlayerNameEx(playerid));
			MinerCarText[playerid] = Create3DTextLabel(MinerString, COLOR_WHITE, 0.0, 0.0, 0.0, 50.0, 0, 1);
			Attach3DTextLabelToVehicle(MinerCarText[playerid], MinerCar[playerid], 0.0, 0.0, 0.0);

			SetPVarInt(playerid, "DaLayXePizza", 1);
			PlayerInfo[playerid][pCash] -= 3350;
			SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da thue thanh cong phuong tien voi gia 3.350VND");
			return 1;
		}else SendClientMessage(playerid, COLOR_GREY, "Ban da thue phuong tien truoc do roi - Vui long tra phuong tien truoc khi thue phuong tien khac");
	}
	return 1;
}

task UploadKhoangSan[900000]()
{   
	RandomGiaDavun();
    RandomGiaSilver();
	RandomGiaGold();
	RandomGiaDiamond();
	SoLuongDa = 50;
	for(new ks = 0; ks < MAX_KHOANGSAN; ks++) {
		if(PlayerKS[ks][ObjectKS] == 0) {
			PlayerKS[ks][PlayerKhaiThac] = INVALID_PLAYER_ID;
			PlayerKS[ks][ObjectKS] = CreateDynamicObject(3931,  ObjectKhoangSan[ks][0],  ObjectKhoangSan[ks][1],  ObjectKhoangSan[ks][2]-0.75, 0, 0, 0, .worldid = 0, .streamdistance = 700);
		}
	}
	return 1;
}

stock RandomGiaDavun()
{
    DavunGiaOld = DavunGia;
	new rand = 70+random(GiaTienRDRock[3]);
	DavunGia = rand;
	return 1;
}

stock RandomGiaSilver()
{
    SilverGiaOld = SilverGia;
	new rand = 600+random(GiaTienRDRock[0]);
	SilverGia = rand;
	return 1;
}

stock RandomGiaGold()
{
    GoldGiaOld = GoldGia;
	new rand = 2200+random(GiaTienRDRock[1]);
	GoldGia = rand;
	return 1;
}

stock RandomGiaDiamond()
{
    DiamondGiaOld = DiamondGia;
	new rand = 4500+random(GiaTienRDRock[2]);
	new string[128];
	DiamondGia = rand;
	format(string, sizeof(string), "[{00ffff}JEWELRY{ffffff}] Gia kim cuong hien tai la %dVND", DiamondGia);
	foreach(new i: Player)
	{
		SendClientMessageEx(i, COLOR_WHITE, string);
	}
	return 1;
}

CMD:resetkhoangsan(playerid, params[])
{
    SoLuongDa = 50;
	if(PlayerInfo[playerid][pLevel] >= 1) {
		for(new ks = 0; ks < MAX_KHOANGSAN; ks++) {
			if(PlayerKS[ks][ObjectKS] == 0) {
				PlayerKS[ks][PlayerKhaiThac] = INVALID_PLAYER_ID;
				PlayerKS[ks][ObjectKS] = CreateDynamicObject(3931,  ObjectKhoangSan[ks][0],  ObjectKhoangSan[ks][1],  ObjectKhoangSan[ks][2]-0.75, 0, 0, 0, .worldid = 0, .streamdistance = 700);
			}
		}
	}
	return 1;
}

stock ShowBanDa(playerid)
{
	new string[1280];
	format(string, sizeof(string), "{ffff00}>{ffffff} Da Vun: %s\n{ffff00}>{ffffff} Sat: %s\n{ffff00}>{ffffff} Vang: %s\n{ffff00}>{ffffff} Kim Cuong: %s", number_format(PlayerInfo[playerid][KSSARP][3]), number_format(PlayerInfo[playerid][KSSARP][0]), number_format(PlayerInfo[playerid][KSSARP][1]), number_format(PlayerInfo[playerid][KSSARP][2]));
	ShowPlayerDialog(playerid, DIALOG_BANDA, DIALOG_STYLE_LIST, "BAN KHOANG SAN", string, "Ban", "Huy Bo");
	return 1;
}

GetDate_VMiner(&day, &month, &year)
{
   getdate(year, month, day);
}

forward ResetDaoDa(playerid);
public ResetDaoDa(playerid)
{
	new d, m, y;
	GetDate_VMiner(d, m, y);
	if(d != PlayerInfo[playerid][pDateNV])
	{
		PlayerInfo[playerid][pDateNV] = d;
		PlayerInfo[playerid][pNV][0] = 0;
		PlayerInfo[playerid][pNV][1] = 0;
		PlayerInfo[playerid][pNV][2] = 0;
		PlayerInfo[playerid][pNV_Pizza] = 0;
		PlayerInfo[playerid][pNV_Trucker] = 0;
		PlayerInfo[playerid][pNV_DaoDa] = 0;
		SendClientMessage(playerid, COLOR_WHITE, "[{00ff00}DAILY QUESTION] Nhiem vu hom nay cua ban da duoc tro lai trang thai nhu ban dau");
	}
	return 1;
}

CMD:daoda(playerid, params[])
{
	if(PlayerInfo[playerid][pJob] == JobDaoDaID || PlayerInfo[playerid][pJob2] == JobDaoDaID) {
		if(PlayerInfo[playerid][pSLDaoda] == 200) {
			SendClientMessageEx(playerid, COLOR_GREY, "So lan dao da trong hom nay cua ban da dat gioi han toi - Hay quay lai vao ngay mai");
			return 1;
		}
		for(new ks = 0; ks < MAX_KHOANGSAN; ks++) {
			new Float:Pos[3];
			GetDynamicObjectPos(PlayerKS[ks][ObjectKS], Pos[0], Pos[1], Pos[2]);
			if(IsPlayerInRangeOfPoint(playerid, 3.0, Pos[0], Pos[1], Pos[2])) {
				if(PlayerKS[ks][PlayerKhaiThac] == INVALID_PLAYER_ID) {
					if(DangDaoDa[playerid] == 0)
			        {
			        	PlayerKS[ks][PlayerKhaiThac] = playerid;
			        	SetPVarInt(playerid, "KhoangSanID", ks);
                        ApplyAnimation(playerid, "BASEBALL", "Bat_4", 4.1, 1, 0, 0, 1, 0, 1);
    					SetPlayerAttachedObject(playerid, 6, 19631, 6, 0.053999, 0.016, 0.171, -88.3, -91.8, 0, 1.191, 1.5, 1.5);
						TogglePlayerControllable(playerid, 0);
						SetPlayerArmedWeapon(playerid, 0);
						
						new time = 10;
						DangDaoDa[playerid] = 1;
						SetPVarInt(playerid, "DaoDaTime_", time);
						SetTimerEx("DaoDa_", 1000, 0, "d", playerid);
						return 1;
					}else return SendClientMessageEx(playerid, COLOR_GREY, "Ban dang dao da - Vui long cho doi");
				}else return SendClientMessageEx(playerid, COLOR_GREY, "Khoang san nay da co nguoi khai thac roi - Hay tim khoang san khac");
			}
		}
	}
	return 1;
}

CMD:xemkhoangsan(playerid, params[]) {
	new string[1280];
	format(string, sizeof(string), "{ffff00}>{ffffff} Da Vun: %s\n{ffff00}>{ffffff} Sat: %s\n{ffff00}>{ffffff} Vang: %s\n{ffff00}>{ffffff} Kim Cuong: %s", number_format(PlayerInfo[playerid][KSSARP][3]),number_format(PlayerInfo[playerid][KSSARP][0]), number_format(PlayerInfo[playerid][KSSARP][1]), number_format(PlayerInfo[playerid][KSSARP][2]));
	ShowPlayerDialog(playerid, DIALOG_NOTHING, DIALOG_STYLE_LIST, "XEM KHOANG SAN", string, "Dong Y", "Huy Bo");
	return 1;
}

CMD:checkkhoangsan(playerid, params[]) {
    new playa;
	if(sscanf(params, "u", playa)) return SendClientMessageEx(playerid, COLOR_GREY, "SU DUNG: /checkkhoangsan [player]");
	if(PlayerInfo[playerid][pAdmin] >= 2)
	{
	    if(IsPlayerConnected(playa)) {
			if(playa != INVALID_PLAYER_ID){
			    new string[1280];
				format(string, sizeof(string), "{75a3a3}Da Vun: %s\n{ffffff}Sat: %s\n{ffff00}Vang: %s\n{00cc66}Kim Cuong: %s", number_format(PlayerInfo[playa][KSSARP][3]),number_format(PlayerInfo[playa][KSSARP][0]), number_format(PlayerInfo[playa][KSSARP][1]), number_format(PlayerInfo[playa][KSSARP][2]));
				ShowPlayerDialog(playerid, DIALOG_NOTHING, DIALOG_STYLE_LIST, "XEM KHOANG SAN", string, "Dong Y", "Huy Bo");
			}
		}else SendClientMessageEx(playerid, COLOR_GREY, "Nguoi choi khong hop le");
	}
	return 1;
}

forward DaoDa_(playerid);
public DaoDa_(playerid)
{
    SetPVarInt(playerid, "DaoDaTime_", GetPVarInt(playerid, "DaoDaTime_")-1);

    new string[1280];
    format(string, sizeof(string), "~n~~n~~n~~n~~n~~n~~n~~n~~n~~w~Dang Dao Da");
    GameTextForPlayer(playerid, string, 1100, 3);
    ApplyAnimation(playerid, "BASEBALL", "Bat_4", 4.1, 1, 0, 0, 1, 0, 1);
	if(GetPVarInt(playerid, "DaoDaTime_") > 0) SetTimerEx("DaoDa_", 1000, 0, "d", playerid);


    if(GetPVarInt(playerid, "DaoDaTime_") <= 0)
    {
        DeletePVar(playerid, "DaoDaTime_");
        DeletePVar(playerid, "DaoDa_");

        TogglePlayerControllable(playerid, 1);
        ClearAnimations(playerid);
        RemovePlayerAttachedObject(playerid, 6);

		if(GetPVarInt(playerid,"giaoda") == 0)
        {          
            RemovePlayerAttachedObject(playerid, 0);
        	RandomKS(playerid);
        	PlayerInfo[playerid][pSLDaoda] += 1;
            
        	DropObjects(playerid);
			DeletePVar(playerid, "giaoda");
			DeletePVar(playerid, "DaoDaTime_");
			DeletePVar(playerid, "DaoDa_");
			DangDaoDa[playerid] = 0;
			
			SoLuongDa -= 1;

			SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
			DisablePlayerCheckpoint(playerid);
            DestroyDynamicObject(PlayerKS[GetPVarInt(playerid,"KhoangSanID")][ObjectKS]);
            PlayerKS[GetPVarInt(playerid,"KhoangSanID")][ObjectKS] = 0;
            PlayerKS[GetPVarInt(playerid,"KhoangSanID")][PlayerKhaiThac] = INVALID_PLAYER_ID;
            
            if(SoLuongDa == 5) {
				cmd_resetkhoangsan(playerid, "");
			}
            return 1;
        }
        return 1;
    }
    return 1;
}

stock RandomKS(playerid)
{
	new rand = random(100);
	switch(rand) {
		case 0..50: { 
			new string[1280];
			format(string, sizeof(string), "* Ban da dao duoc mot cuc Da Vun");
			SendClientMessage(playerid, COLOR_LIGHTBLUE, string);
			PlayerInfo[playerid][KSSARP][3] += 1;

			new xp = random(100);
	        if(xp >= 0 && xp <= 30) {
	            PlayerInfo[playerid][pXP] += 10;
	        }
		}
		case 51..90: { 
			new string[1280];
			format(string, sizeof(string), "* Ban da dao duoc mot cuc Sat");
			SendClientMessage(playerid, COLOR_LIGHTBLUE, string);
			PlayerInfo[playerid][KSSARP][0] += 1;

			new xp = random(100);
	        if(xp >= 0 && xp <= 30) {
	            PlayerInfo[playerid][pXP] += 10;
	        }
		}
		case 91..105: { 
			new string[1280];
			format(string, sizeof(string), "* Ban da dao duoc mot cuc Vang");
			SendClientMessage(playerid, COLOR_LIGHTBLUE, string);
			PlayerInfo[playerid][KSSARP][1] += 1;

			new xp = random(100);
	        if(xp >= 0 && xp <= 30) {
	            PlayerInfo[playerid][pXP] += 10;
	        }
		}
		case 106..109: { 
			new string[1280];
			format(string, sizeof(string), "* Ban da dao duoc mot cuc Kim Cuong");
			SendClientMessage(playerid, COLOR_LIGHTBLUE, string);
			PlayerInfo[playerid][KSSARP][2] += 1;

			new xp = random(100);
	        if(xp >= 0 && xp <= 30) {
	            PlayerInfo[playerid][pXP] += 10;
	        }
		}
	}
	return 1;
}


forward DropObjects(playerid);
public DropObjects(playerid)
{
	SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
	ApplyAnimation(playerid, "CARRY", "putdwn", 4.1, 0, 1, 1, 0, 0, 1);
    DeletePVar(playerid, "giaoda");
    DeletePVar(playerid, "DaoDaTime_");
	DeletePVar(playerid, "DaoDa_");
    RemovePlayerAttachedObject(playerid, 0);
    RemovePlayerAttachedObject(playerid, 1);
    DangDaoDa[playerid] = 0;
	return 1;
}

stock ShowJOB_DaoDa(playerid) {
	new name[1280];
	if(PlayerInfo[playerid][pJob] == JobDaoDaID || PlayerInfo[playerid][pJob2] == JobDaoDaID){
		format(name, sizeof(name), "{ffff00}=>{FFFFFF} Huong Dan Cong Viec\n{ffff00}=>{FFFFFF} Xin Viec\n{ffff00}=>{FFFFFF} Nghi Viec\n{ffff00}=>{FFFFFF} Thue Phuong Tien (3.350VND)\n{ffff00}=>{FFFFFF} Tra Phuong Tien");
	}else {
		format(name, sizeof(name), "{ffff00}=>{FFFFFF} Huong Dan Cong Viec\n{ffff00}=>{FFFFFF} Xin Viec\n{ffff00}=>{FFFFFF} Nghi Viec");
	}
	ShowPlayerDialog(playerid, JOB_DaoDa, DIALOG_STYLE_LIST, "MINER JOB", name, "Chon", "Huy Bo");
	return 1;
}


hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys) {
	if(PRESSED(KEY_YES)){
		if(ActorPos(playerid, ActorJob[9])) return ShowJOB_DaoDa(playerid);
		cmd_daoda(playerid, "");
	}
	if(PRESSED(KEY_YES)){
		if(ActorPos(playerid, ActorJob[12])) return ShowBanDa(playerid);
	}
	return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[]) {
	if(dialogid == JOB_DaoDa && response == 1) {
		if(listitem == 0) {

		}
		if(listitem == 1) {
			if(PlayerInfo[playerid][pDonateRank] == 0) {
				if(PlayerInfo[playerid][pJob] == 0) {
					PlayerInfo[playerid][pJob] = JobDaoDaID;
					new name[1280];
    				format(name, sizeof(name), "[{ff0000}!{ffffff}} Ban da nhan cong viec {99cc00}%s{ffffff} thanh cong", GetJobName(PlayerInfo[playerid][pJob]));
    				SendClientMessage(playerid, COLOR_WHITE, name);
    				return 1;
				}else {
					new name[1280];
    				format(name, sizeof(name), "Ban hien dang lam cong viec {99cc00}%s{AFAFAF} nen khong the xin them cong viec nay duoc ((/nghiviec))", GetJobName(PlayerInfo[playerid][pJob]));
    				SendClientMessage(playerid, COLOR_GREY, name);
    				return 1;
				}
			}else {
				if(PlayerInfo[playerid][pJob] == 0) {
					PlayerInfo[playerid][pJob] = JobDaoDaID;
					new name[1280];
    				format(name, sizeof(name), "[{ff0000}!{ffffff}] Ban da nhan cong viec {99cc00}%s (2){ffffff} thanh cong", GetJobName(PlayerInfo[playerid][pJob]));
    				SendClientMessage(playerid, COLOR_WHITE, name);
    				return 1;
				}else if(PlayerInfo[playerid][pJob2] == 0){
					PlayerInfo[playerid][pJob2] = JobDaoDaID;
					new name[1280];
    				format(name, sizeof(name), "[{ff0000}!{ffffff}] Ban da nhan cong viec {99cc00}%s (2){ffffff} thanh cong", GetJobName(PlayerInfo[playerid][pJob2]));
    				SendClientMessage(playerid, COLOR_WHITE, name);
    				return 1;
				}else {
					SendClientMessage(playerid, COLOR_GREY, "Ban da nhan cong viec truoc do roi - Ban khong the nhan viec them nua");
					return 1;
				}
			}
		}
		if(listitem == 2) {
			ShowNghiViec(playerid);
		}
        if(listitem == 3) {
			LayXeMiner(playerid);
		}
		if(listitem == 4)
		{
			TraXeMiner(playerid);
			SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da tra phuong tien thanh cong");
		}
	}
	if(dialogid == DIALOG_BANDA && response == 1) {
		if(listitem == 0) {
			Sell_Davun(playerid);
		}
		if(listitem == 1) {
			Sell_Silver(playerid);
		}
		if(listitem == 2) {
			Sell_Gold(playerid);
		}
		if(listitem == 3) {
			Sell_Diamond(playerid);
		}
	}
	
	if(dialogid == DIALOG_SELL_DAVUN && response == 1)
	{
        if(strfind(inputtext, "%", true) != -1) {
			return Sell_Davun(playerid);
		}
		if(strfind(inputtext, "c", true) != -1) {
			return Sell_Davun(playerid);
		}

  		new silver = strval(inputtext);

		if(PlayerInfo[playerid][KSSARP][3] > 0)
		{
		    if(PlayerInfo[playerid][KSSARP][3] >= silver)
		    {
		        if(silver > 99999 || silver < -1)
		        {
		            SendClientMessage(playerid, COLOR_GREY, "Loi - Vui long thu lai");
		            return 1;
		        }
		        if(silver > 9999999999999999)
		        {
		            new str[1280];
					format(str, sizeof(str), "AdmWarning: Nguoi choi %s co the dang Bug khoang san voi so luong %d", silver);
					ABroadCast(COLOR_YELLOW, str, 2);
		        }
				else
				{
				    PlayerInfo[playerid][pCash] += silver * DavunGia;
		            new str[1280];
					format(str, sizeof(str), "[{ff0000}!{ffffff}] Ban da ban thanh cong %d Da Vun voi gia %sVND", silver, number_format(silver * DavunGia));
					SendClientMessage(playerid, COLOR_WHITE, str);
					Log("logs/SELL_ROCKSILVER.log", str);
					PlayerInfo[playerid][KSSARP][3] -= silver;
					DavunGiaOld = DavunGia;
				}
		    }
		    else SendClientMessage(playerid, COLOR_GREY, "So luong ban vua nhap lon hon so luong ban dang co - Vui long thu lai");
		}
		else SendClientMessage(playerid, COLOR_GREY, "Ban khong co Da Vun de ban");
	}
	if(dialogid == DIALOG_SELL_SIVLER && response == 1){
        if(strfind(inputtext, "%", true) != -1) {
			return Sell_Silver(playerid);
		}
		if(strfind(inputtext, "c", true) != -1) {
			return Sell_Silver(playerid);
		}

  		new silver = strval(inputtext);

		if(PlayerInfo[playerid][KSSARP][0] > 0)
		{
		    if(PlayerInfo[playerid][KSSARP][0] >= silver)
		    {
		        if(silver > 99999 || silver < -1)
		        {
		            SendClientMessage(playerid, COLOR_GREY, "Loi - Vui long thu lai");
		            return 1;
		        }
		        if(silver > 9999999999999999)
		        {
		            new str[1280];
					format(str, sizeof(str), "AdmWarning: Nguoi choi %s co the dang Bug khoang san voi so luong %d", silver);
					ABroadCast(COLOR_YELLOW, str, 2);
		        }
				else
				{

				    PlayerInfo[playerid][pCash] += silver * SilverGia;

		            new str[1280];
					format(str, sizeof(str), "[{ff0000}!{ffffff}] Ban da ban thanh cong %d Sat voi gia %sVND", silver, number_format(silver * SilverGia));
					SendClientMessage(playerid, COLOR_WHITE, str);
					
					Log("logs/SELL_ROCKSILVER.log", str);

					PlayerInfo[playerid][KSSARP][0] -= silver;
					
					SilverGiaOld = SilverGia;
				}
		    }else SendClientMessage(playerid, COLOR_GREY, "So luong ban vua nhap lon hon so luong ban dang co - Vui long thu lai");
		}else SendClientMessage(playerid, COLOR_GREY, "Ban khong co Sat de ban");
	}

	if(dialogid == DIALOG_SELL_GOLD && response == 1){
        if(strfind(inputtext, "%", true) != -1) {
			return Sell_Silver(playerid);
		}
		if(strfind(inputtext, "c", true) != -1) {
			return Sell_Silver(playerid);
		}

  		new gold = strval(inputtext);

		if(PlayerInfo[playerid][KSSARP][1] > 0)
		{
		    if(PlayerInfo[playerid][KSSARP][1] >= gold)
		    {
		        if(gold > 99999 || gold < -1)
		        {
		            SendClientMessage(playerid, COLOR_GREY, "Loi - Vui long thu lai");
		            return 1;
		        }
		        if(gold > 9999999999999999)
		        {
		            new str[1280];
					format(str, sizeof(str), "AdmWarning: Nguoi choi %s co the dang Bug khoang san voi so luong %d", gold);
					ABroadCast(COLOR_YELLOW, str, 2);
		        }
				else
				{
				    PlayerInfo[playerid][pCash] += gold * GoldGia;

		            new str[1280];
					format(str, sizeof(str), "[{ff0000}!{ffffff}] Ban da ban thanh cong %d Vang voi gia %sVND", gold, number_format(gold * GoldGia));
					SendClientMessage(playerid, COLOR_WHITE, str);
					
					Log("logs/SELL_ROCKGOLD.log", str);

					PlayerInfo[playerid][KSSARP][1] -= gold;
					
					GoldGiaOld = GoldGia;
				}
		    }else SendClientMessage(playerid, COLOR_GREY, "So luong ban vua nhap lon hon so luong ban dang co - Vui long thu lai");
		}else SendClientMessage(playerid, COLOR_GREY, "Ban khong co Vang de ban");
	}

	if(dialogid == DIALOG_SELL_DIAMOND && response == 1){
        if(strfind(inputtext, "%", true) != -1) {
			return Sell_Silver(playerid);
		}
		if(strfind(inputtext, "c", true) != -1) {
			return Sell_Silver(playerid);
		}

  		new diamond = strval(inputtext);

		if(PlayerInfo[playerid][KSSARP][2] > 0)
		{
		    if(PlayerInfo[playerid][KSSARP][2] >= diamond)
		    {
		        if(diamond > 99999 || diamond < -1)
		        {
		            SendClientMessage(playerid, COLOR_GREY, "Loi - Vui long thu lai sau");
		            return 1;
		        }
		        if(diamond > 9999999999999999)
		        {
		            new str[1280];
					format(str, sizeof(str), "AdmWarning: Nguoi choi %s co the dang Bug khoang san voi so luong %d", diamond);
					ABroadCast(COLOR_YELLOW, str, 2);
		        }
				else
				{
				    PlayerInfo[playerid][pCash] += diamond * DiamondGia;

		            new str[1280];
					format(str, sizeof(str), "[{ff0000}!{ffffff}] Ban da ban thanh cong %d Kim Cuong voi gia %sVND", diamond, number_format(diamond * DiamondGia));
					SendClientMessage(playerid, COLOR_WHITE, str);
					
					Log("logs/SELL_ROCKDIAMOND.log", str);

					PlayerInfo[playerid][KSSARP][2] -= diamond;
					
					DiamondGiaOld = DiamondGia;
				}
		    }else SendClientMessage(playerid, COLOR_GREY, "So luong ban vua nhap lon hon so luong ban dang co - Vui long thu lai");
		}else SendClientMessage(playerid, COLOR_GREY, "Ban khong co Kim Cuong de ban");
	}
	return 1;
}

stock Sell_Davun(playerid) {
	new tinhtrang[1280];
    if(DavunGia > DavunGiaOld)
        format(tinhtrang, sizeof(tinhtrang), "{ff0000}Tang (%sVND){FFFFFF}", number_format(DavunGia - DavunGiaOld));
	else
	    format(tinhtrang, sizeof(tinhtrang), "{ff9900}Giam (%sVND){FFFFFF}", number_format(DavunGiaOld - DavunGia));

    new str[2460], str1[1280], str2[1280], str3[1280], str4[1280], str5[1280], str6[1280], str7[1280], str8[1280], str9[1280], name[1280];
    format(str1, sizeof(str), "");
    format(str2, sizeof(str), "\\c {ffffff}So Luong Da Vun Hien Co: {ffff00}%s", number_format(PlayerInfo[playerid][KSSARP][3]));
    format(str3, sizeof(str), "{ffffff}------------------------------------------------------------------------------------------.");
    format(str4, sizeof(str), "\\c {ffff00}THI TRUONG - {ffa31a}KHOANG SAN");
    format(str5, sizeof(str), "\n{ffffff} -> Tinh Trang : %s", tinhtrang);
    format(str6, sizeof(str), "{ffffff} -> Gia Truoc Do : %sVND / {ffff00}1 don vi{FFFFFF}", number_format(DavunGiaOld));
    format(str7, sizeof(str), "{ffffff} -> Gia Hien Tai : %sVND/ {ffff00}1 don vi{FFFFFF}\n", number_format(DavunGia));
    format(str8, sizeof(str), "{ffffff}------------------------------------------------------------------------------------------.");
    format(str9, sizeof(str), "Vui long nhap so luong can ban vao o ben duoi: ");
    format(str, sizeof(str), "%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s", str1,str2,str3,str4,str5,str6,str7,str8,str9);
    format(name, sizeof(name), "{00ff00}BAN KHOANG SAN{FFFFFF}");
	ShowPlayerDialog(playerid, DIALOG_SELL_DAVUN, DIALOG_STYLE_INPUT, name, str, "Ban", "Huy Bo");
	return 1;
}

stock Sell_Silver(playerid) {
	new tinhtrang[1280];
    if(SilverGia > SilverGiaOld)
        format(tinhtrang, sizeof(tinhtrang), "{ff0000}Tang (%sVND){FFFFFF}", number_format(SilverGia - SilverGiaOld));
	else
	    format(tinhtrang, sizeof(tinhtrang), "{ff9900}Giam (%sVND){FFFFFF}", number_format(SilverGiaOld - SilverGia));

    new str[2460], str1[1280], str2[1280], str3[1280], str4[1280], str5[1280], str6[1280], str7[1280], str8[1280], str9[1280], name[1280];
    format(str1, sizeof(str), "");
    format(str2, sizeof(str), "\\c {ffffff}So Luong Sat Hien Co: {ffff00}%s", number_format(PlayerInfo[playerid][KSSARP][0]));
    format(str3, sizeof(str), "{ffffff}------------------------------------------------------------------------------------------.");
    format(str4, sizeof(str), "\\c {ffff00}THI TRUONG - {ffa31a}KHOANG SAN");
    format(str5, sizeof(str), "\n{ffffff} -> Tinh Trang : %s", tinhtrang);
    format(str6, sizeof(str), "{ffffff} -> Gia Truoc do : %sVND / {ffff00}1 don vi{FFFFFF}", number_format(SilverGiaOld));
    format(str7, sizeof(str), "{ffffff} -> Gia Hien Tai : %sVND/ {ffff00}1 don vi{FFFFFF}\n", number_format(SilverGia));
    format(str8, sizeof(str), "{ffffff}------------------------------------------------------------------------------------------.");
    format(str9, sizeof(str), "Vui long nhap so luong can ban vao o ben duoi: ");
    format(str, sizeof(str), "%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s", str1,str2,str3,str4,str5,str6,str7,str8,str9);
    format(name, sizeof(name), "{00ff00}BAN KHOANG SAN{FFFFFF}");
	ShowPlayerDialog(playerid, DIALOG_SELL_SIVLER, DIALOG_STYLE_INPUT, name, str, "Ban", "Huy Bo");
	return 1;
}

stock Sell_Gold(playerid) {
	new tinhtrang[1280];
    if(GoldGia > GoldGiaOld)
        format(tinhtrang, sizeof(tinhtrang), "{ff0000}Tang (%sVND){FFFFFF}", number_format(GoldGia - GoldGiaOld));
	else
	    format(tinhtrang, sizeof(tinhtrang), "{ff9900}Giam (%sVND){FFFFFF}", number_format(GoldGiaOld - GoldGia));

    new str[2460], str1[1280], str2[1280], str3[1280], str4[1280], str5[1280], str6[1280], str7[1280], str8[1280], str9[1280], name[1280];
    format(str1, sizeof(str), "");
    format(str2, sizeof(str), "\\c {ffffff}So Luong Vang Hien Co: {ffff00}%s", number_format(PlayerInfo[playerid][KSSARP][1]));
    format(str3, sizeof(str), "{ffffff}------------------------------------------------------------------------------------------.");
    format(str4, sizeof(str), "\\c {ffff00}THI TRUONG - {ffa31a}KHOANG SAN");
    format(str5, sizeof(str), "\n{ffffff} -> Tinh Trang : %s", tinhtrang);
    format(str6, sizeof(str), "{ffffff} -> Gia Truoc Do : %sVND / {ffff00}1 don vi{FFFFFF}", number_format(GoldGiaOld));
    format(str7, sizeof(str), "{ffffff} -> Gia Hien Tai : %sVND/ {ffff00}1 don vi{FFFFFF}\n", number_format(GoldGia));
    format(str8, sizeof(str), "{ffffff}------------------------------------------------------------------------------------------.");
    format(str9, sizeof(str), "Vui long nhap so luong can ban vao o ben duoi: ");
    format(str, sizeof(str), "%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s", str1,str2,str3,str4,str5,str6,str7,str8,str9);
    format(name, sizeof(name), "{00ff00}BAN KHOANG SAN{FFFFFF}");
	ShowPlayerDialog(playerid, DIALOG_SELL_GOLD, DIALOG_STYLE_INPUT, name, str, "Ban", "Huy Bo");
	return 1;
}

stock Sell_Diamond(playerid) {
	new tinhtrang[1280];
    if(DiamondGia > DiamondGiaOld)
        format(tinhtrang, sizeof(tinhtrang), "{ff0000}Tang (%sVND){FFFFFF}", number_format(DiamondGia - DiamondGiaOld));
	else
	    format(tinhtrang, sizeof(tinhtrang), "{ff9900}Giam (%sVND){FFFFFF}", number_format(DiamondGiaOld - DiamondGia));

    new str[2460], str1[1280], str2[1280], str3[1280], str4[1280], str5[1280], str6[1280], str7[1280], str8[1280], str9[1280], name[1280];
    format(str1, sizeof(str), "");
    format(str2, sizeof(str), "\\c {ffffff}So Luong Kim Cuong Hien Co: {ffff00}%s", number_format(PlayerInfo[playerid][KSSARP][2]));
    format(str3, sizeof(str), "{ffffff}------------------------------------------------------------------------------------------.");
    format(str4, sizeof(str), "\\c {ffff00}THI TRUONG - {ffa31a}KHOANG SAN");
    format(str5, sizeof(str), "\n{ffffff} -> Tinh Trang : %s", tinhtrang);
    format(str6, sizeof(str), "{ffffff} -> Gia Truoc Do : %sVND / {ffff00}1 don vi{FFFFFF}", number_format(DiamondGiaOld));
    format(str7, sizeof(str), "{ffffff} -> Gia Hien Tai : %sVND / {ffff00}1 don vi{FFFFFF}\n", number_format(DiamondGia));
    format(str8, sizeof(str), "{ffffff}------------------------------------------------------------------------------------------.");
    format(str9, sizeof(str), "Vui long nhap so luong can ban vao o ben duoi: ");
    format(str, sizeof(str), "%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s", str1,str2,str3,str4,str5,str6,str7,str8,str9);
    format(name, sizeof(name), "{00ff00}BAN KHOANG SAN{FFFFFF}");
	ShowPlayerDialog(playerid, DIALOG_SELL_DIAMOND, DIALOG_STYLE_INPUT, name, str, "Ban", "Huy Bo");
	return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    if(GetPVarInt(playerid, "DaoDaTime_") > 0) {
        PlayerKS[GetPVarInt(playerid,"KhoangSanID")][PlayerKhaiThac] = INVALID_PLAYER_ID;
	}
	DeletePVar(playerid, "giaoda");
    DeletePVar(playerid, "DaoDaTime_");
	DeletePVar(playerid, "DaoDa_");
    DangDaoDa[playerid] = 0;
	return 1;
}

hook OnPlayerDeath(playerid, killerid, reason)
{
    DeletePVar(playerid, "giaoda");
    DeletePVar(playerid, "DaoDaTime_");
	DeletePVar(playerid, "DaoDa_");
    DangDaoDa[playerid] = 0;
	return 1;
}
