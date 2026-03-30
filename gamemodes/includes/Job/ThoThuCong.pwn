#include <YSI\y_hooks>


#define 			JOB_ThoThuCong  			(6304)

new JobThoThuCongID = 18;

stock ShowJOB_ThoThuCong(playerid) {
	new name[1280];
    format(name, sizeof(name), "{ffff00}=>{FFFFFF} Huong Dan Cong Viec\n{ffff00}=>{FFFFFF} Xin Viec\n{ffff00}=>{FFFFFF} Nghi Viec");
	ShowPlayerDialog(playerid, JOB_ThoThuCong, DIALOG_STYLE_LIST, "CRAFTSMAN JOB", name, "Chon", "Huy Bo");
	return 1;
}


hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys) {
	if(PRESSED(KEY_YES)){
		if(ActorPos(playerid, ActorJob[4])) return ShowJOB_ThoThuCong(playerid);
	}
	return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[]) {
	if(dialogid == JOB_ThoThuCong && response == 1) {
		if(listitem == 0) {

		}
		if(listitem == 1) {
			if(PlayerInfo[playerid][pDonateRank] == 0) {
				if(PlayerInfo[playerid][pJob] == 0) {
					PlayerInfo[playerid][pJob] = JobThoThuCongID;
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
					PlayerInfo[playerid][pJob] = JobThoThuCongID;
					new name[1280];
    				format(name, sizeof(name), "[{ff0000}!{ffffff}] Ban da nhan cong viec {99cc00}%s (2){ffffff} thanh cong", GetJobName(PlayerInfo[playerid][pJob]));
    				SendClientMessage(playerid, COLOR_WHITE, name);
    				return 1;
				}else if(PlayerInfo[playerid][pJob2] == 0){
					PlayerInfo[playerid][pJob2] = JobThoThuCongID;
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
	}
	return 1;
}
