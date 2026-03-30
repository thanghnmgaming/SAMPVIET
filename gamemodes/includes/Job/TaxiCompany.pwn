#include <YSI\y_hooks>


#define 			JOB_TaxiCompany  			(6305)

new JobTaxiCompanyID = 17;
new TaxiCar[MAX_PLAYERS];
new Text3D:TaxiCarText[MAX_PLAYERS];
new TaxiString[1280];

stock ShowJOB_TaxiCompany(playerid) {
	new name[1280];
	if(PlayerInfo[playerid][pJob] == JobTaxiCompanyID || PlayerInfo[playerid][pJob2] == JobTaxiCompanyID)
		format(name, sizeof(name), "{ffff00}=>{FFFFFF} Huong Dan Cong Viec\n{ffff00}=>{FFFFFF} Xin Viec\n{ffff00}=>{FFFFFF} Nghi Viec\n{ffff00}=>{FFFFFF} Thue Phuong Tien (300VND)\n{ffff00}=>{FFFFFF} Tra Phuong Tien");
	else
		format(name, sizeof(name), "{ffff00}=>{FFFFFF} Huong Dan Cong Viec\n{ffff00}=>{FFFFFF} Xin Viec\n{ffff00}=>{FFFFFF} Nghi Viec");
	ShowPlayerDialog(playerid, JOB_TaxiCompany, DIALOG_STYLE_LIST, "TAXI JOB", name, "Chon", "Huy Bo");
	return 1;
}


hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys) {
	if(PRESSED(KEY_YES)){
		if(ActorPos(playerid, ActorJob[5])) return ShowJOB_TaxiCompany(playerid);
	}
	return 1;
}

task UpdateReloadCars[300000] ()
{
	foreach(new playerid: Player)
	{
		if(PlayerInfo[playerid][pJob] == JobTaxiCompanyID || PlayerInfo[playerid][pJob2] == JobTaxiCompanyID)
		{
			if(GetPVarInt(playerid, "DaLayXePizza") == 1)
			{
				if(!IsPlayerInRangeOfVehicle(playerid, TaxiCar[playerid], 50))
				{
					DeletePVar(playerid, "DaLayXePizza");
					DestroyVehicle(TaxiCar[playerid]);
			    	Delete3DTextLabel(TaxiCarText[playerid]);
				}
			}
		}
	}
}

stock TraXeTaxi(playerid) {
	if(GetPVarInt(playerid, "DaLayXePizza") == 1)
	{
		DeletePVar(playerid, "DaLayXePizza");
		DestroyVehicle(TaxiCar[playerid]);
	    Delete3DTextLabel(TaxiCarText[playerid]);
	}
	return 1;
}

stock LayXeTaxi(playerid)
{
	if(PlayerInfo[playerid][pJob] == JobTaxiCompanyID || PlayerInfo[playerid][pJob2] == JobTaxiCompanyID) {
		if(GetPVarInt(playerid, "DaLayXePizza") == 0)
		{
			TaxiCar[playerid] = CreateVehicle(420, 1779.5149,-1897.7979,13.3890 , 194, 194, 1000, 0);
			SetPlayerCheckpoint(playerid, 1779.5149, -1897.7979, 13.3890, 10.0);
			SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Vi tri phuong tien ban vua thue da duoc danh dau tren ban do ( Cham do tren Radar )");

			format(TaxiString, sizeof TaxiString, "{ffffff}Vehicle rented by {FFFF00}%s{FFFFFF}", GetPlayerNameEx(playerid));
			TaxiCarText[playerid] = Create3DTextLabel(TaxiString, COLOR_WHITE, 0.0, 0.0, 0.0, 50.0, 0, 1);
			Attach3DTextLabelToVehicle(TaxiCarText[playerid], TaxiCar[playerid], 0.0, 0.0, 0.0);

			SetPVarInt(playerid, "DaLayXePizza", 1);
			PlayerInfo[playerid][pCash] -= 3000;
			SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da thue thanh cong phuong tien Taxi voi gia 3.000VND");
			return 1;
		}else SendClientMessage(playerid, COLOR_GREY, "Ban da thue phuong tien truoc do roi - Vui long tra xe de co the thue phuong tien khac");
	}
	return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
	if(dialogid == JOB_TaxiCompany && response == 1) {
		if(listitem == 0) {

		}
		if(listitem == 1) {
			if(PlayerInfo[playerid][pDonateRank] == 0) {
				if(PlayerInfo[playerid][pJob] == 0) {
					PlayerInfo[playerid][pJob] = JobTaxiCompanyID;
					new name[1280];
    				format(name, sizeof(name), "[{ff0000}!{ffffff}} Ban da nhan cong viec {99cc00}%s{ffffff} thanh cong", GetJobName(PlayerInfo[playerid][pJob]));
    				SendClientMessage(playerid, COLOR_WHITE, name);
					SetPlayerSkin(playerid, 61);
					PlayerInfo[playerid][pModel] = 61;
					return 1;
				}else {
					new name[1280];
    				format(name, sizeof(name), "Ban hien dang lam cong viec {99cc00}%s{AFAFAF} nen khong the xin them cong viec nay duoc ((/nghiviec))", GetJobName(PlayerInfo[playerid][pJob]));
    				SendClientMessage(playerid, COLOR_GREY, name);
    				return 1;
				}
			}else {
				if(PlayerInfo[playerid][pJob] == 0) {
					PlayerInfo[playerid][pJob] = JobTaxiCompanyID;
					SetPlayerSkin(playerid, 61);
					PlayerInfo[playerid][pModel] = 61;
					new name[1280];
    				format(name, sizeof(name), "[{ff0000}!{ffffff}] Ban da nhan cong viec {99cc00}%s (2){ffffff} thanh cong", GetJobName(PlayerInfo[playerid][pJob]));
    				SendClientMessage(playerid, COLOR_WHITE, name);
    				return 1;
				}else if(PlayerInfo[playerid][pJob2] == 0){
					PlayerInfo[playerid][pJob2] = JobTaxiCompanyID;
					new name[1280];
    				format(name, sizeof(name), "[{ff0000}!{ffffff}] Ban da nhan cong viec {99cc00}%s (2){ffffff} thanh cong", GetJobName(PlayerInfo[playerid][pJob2]));
    				SendClientMessage(playerid, COLOR_WHITE, name);
					SetPlayerSkin(playerid, 61);
					PlayerInfo[playerid][pModel] = 61;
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
			LayXeTaxi(playerid);
		}
		if(listitem == 4)
		{
			TraXeTaxi(playerid);
			PlayerInfo[playerid][pCash] += 2000;
			SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da tra phuong tien Taxi thanh cong va duoc tra lai 2.000VND");
		}
	}
	return 1;
}


