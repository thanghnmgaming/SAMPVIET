#include <YSI\y_hooks>



#define 			JOB_BanVuKhi  			(6311)
#define         	CHETAODAN                   (5095)
#define 			DIALOG_AMMO_WEAPON			(6911)
#define 			DIALOG_CREATE_WEAPON		(6912)

//---------------------
// Materials
new vatlieu_9mm = 170;
new vatlieu_s9mm = 250;
new vatlieu_deagle = 420;
new vatlieu_shotgun = 500;
new vatlieu_mp5 = 620;
new vatlieu_uzi = 550;
new vatlieu_tec9 = 480;
new vatlieu_ak47 = 700;
new vatlieu_m4a1 = 700;
new vatlieu_rifle = 900;
new vatlieu_sniper = 1100;
new vatlieu_spas12 = 570;

// Money
new cash_9mm = 5200;
new cash_s9mm = 10280;
new cash_deagle = 20380;
new cash_shotgun = 30530;
new cash_mp5 = 35650;
new cash_uzi = 40600;
new cash_tec9 = 580;
new cash_ak47 = 51300;
new cash_m4a1 = 71300;
new cash_rifle = 103300;
new cash_sniper = 155000;
new cash_spas12 = 170990;

// -------------------------------------------

// Materials
new vatlieu_wp_9mm = 370;
new vatlieu_wp_s9mm = 400;
new vatlieu_wp_deagle = 650;
new vatlieu_wp_shotgun = 1100;
new vatlieu_wp_mp5 = 1400;
new vatlieu_wp_uzi = 1250;
new vatlieu_wp_tec9 = 1070;
new vatlieu_wp_ak47 = 3500;
new vatlieu_wp_m4a1 = 3500;
new vatlieu_wp_rifle = 5000;
new vatlieu_wp_sniper = 7000;
new vatlieu_wp_spas12 = 6500;
new vatlieu_wp_katana = 550;
new vatlieu_wp_pool = 280;
new vatlieu_wp_shovel = 250;
new vatlieu_wp_bat = 200;
new vatlieu_wp_c4 = 900;
new vatlieu_wp_khoaks = 1;
//------------------------------------------------------------------------------

// Blueprint
new banve_wp_9mm = 7;
new banve_wp_s9mm = 7;
new banve_wp_deagle = 15;
new banve_wp_shotgun = 22;
new banve_wp_mp5 = 30;
new banve_wp_uzi = 25;
new banve_wp_tec9 = 22;
new banve_wp_ak47 = 40;
new banve_wp_m4a1 = 40;
new banve_wp_rifle = 60;
new banve_wp_sniper = 90;
new banve_wp_spas12 = 50;
new banve_wp_katana = 3;
new banve_wp_pool = 2;
new banve_wp_shovel = 2;
new banve_wp_bat = 1;
new banve_wp_c4 = 10;
new banve_wp_khoaks = 1;
//------------------------------------------------------------------------------

// Money
new cash_wp_9mm = 20000;
new cash_wp_s9mm = 30000;
new cash_wp_deagle = 70000;
new cash_wp_shotgun = 100000;
new cash_wp_mp5 = 120000;
new cash_wp_uzi = 150000;
new cash_wp_tec9 = 300000;
new cash_wp_ak47 = 200000;
new cash_wp_m4a1 = 270000;
new cash_wp_rifle = 300000;
new cash_wp_sniper = 500000;
new cash_wp_spas12 = 600000;
new cash_wp_katana = 1000;
new cash_wp_pool = 3000;
new cash_wp_shovel = 5000;
new cash_wp_bat = 2200;
new cash_wp_c4 = 7700;
new cash_wp_khoaks = 1;
//------------------------------------------------------------------------------

stock ShowJOB_BanVuKhi(playerid) {
 	new name[15000];
 		format(name, sizeof(name), "{ffff00}=>{FFFFFF} Che Tao Sung\n{ffff00}=>{FFFFFF} Che Tao Dan");
 	ShowPlayerDialog(playerid, JOB_BanVuKhi, DIALOG_STYLE_LIST, "CHE TAO VU KHI", name, "Chon", "Huy Bo");
 	return 1;
}


hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys) {
 	if(PRESSED(KEY_YES)){
 		if(ActorPos(playerid, ActorJob[11])) return ShowJOB_BanVuKhi(playerid);
 	}
 	return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[]) {
	if(dialogid == JOB_BanVuKhi && response == 1) {
		if(listitem == 0) {
			ShowCheTaoSung(playerid);
			return 1;
		}

		if(listitem == 1) {
			ShowCheTaoDan(playerid);
		}
	}

	if(dialogid == DIALOG_AMMO_WEAPON && response == 1) {
		if(listitem == 0) {
			if(PlayerInfo[playerid][pMats] > vatlieu_9mm) {
				if(PlayerInfo[playerid][pCash] > cash_9mm) {
					if(PlayerInfo[playerid][p9mm] < 10) {
						PlayerInfo[playerid][pMats] -= vatlieu_9mm;
						PlayerInfo[playerid][pCash] -= cash_9mm;
						PlayerInfo[playerid][p9mm] += 1;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong 1 bang dan 9MM");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "So luong bang dan cua ban da day - Ban khong the che tao them nua");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao bang dan");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao bang dan");
		}

		if(listitem == 1) {
			if(PlayerInfo[playerid][pMats] > vatlieu_s9mm) {
				if(PlayerInfo[playerid][pCash] > cash_s9mm) {
					if(PlayerInfo[playerid][pSdpistol] < 10) {
						PlayerInfo[playerid][pMats] -= vatlieu_s9mm;
						PlayerInfo[playerid][pCash] -= cash_s9mm;
						PlayerInfo[playerid][pSdpistol] += 1;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong 1 bang dan Silenced 9MM");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "So luong bang dan cua ban da day - Ban khong the che tao them nua");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao bang dan");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao bang dan");
		}

		if(listitem == 2) {
			if(PlayerInfo[playerid][pMats] > vatlieu_deagle) {
				if(PlayerInfo[playerid][pCash] > cash_deagle) {
					if(PlayerInfo[playerid][pDeagle] < 10) {
						PlayerInfo[playerid][pMats] -= vatlieu_deagle;
						PlayerInfo[playerid][pCash] -= cash_deagle;
						PlayerInfo[playerid][pDeagle] += 1;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong 1 bang dan Desert Eagle");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "So luong bang dan cua ban da day - Ban khong the che tao them nua");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao bang dan");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao bang dan");
		}

		if(listitem == 3) {
			if(PlayerInfo[playerid][pMats] > vatlieu_shotgun) {
				if(PlayerInfo[playerid][pCash] > cash_shotgun) {
					if(PlayerInfo[playerid][pShotgun] < 10) {
						PlayerInfo[playerid][pMats] -= vatlieu_shotgun;
						PlayerInfo[playerid][pCash] -= cash_shotgun;
						PlayerInfo[playerid][pShotgun] += 1;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong 1 hop dan Shotgun");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "So luong bang dan cua ban da day - Ban khong the che tao them nua");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao hop dan Shotgun");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao hop dan Shotgun");
		}

		if(listitem == 4) {
			if(PlayerInfo[playerid][pMats] > vatlieu_mp5) {
				if(PlayerInfo[playerid][pCash] > cash_mp5) {
					if(PlayerInfo[playerid][pSMG] < 10) {
						PlayerInfo[playerid][pMats] -= vatlieu_mp5;
						PlayerInfo[playerid][pCash] -= cash_mp5;
						PlayerInfo[playerid][pSMG] += 1;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong 1 bang dan MP5");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "So luong bang dan cua ban da day - Ban khong the che tao them nua");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao bang dan");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao bang dan");
		}

		if(listitem == 5) {
			if(PlayerInfo[playerid][pMats] > vatlieu_uzi) {
				if(PlayerInfo[playerid][pCash] > cash_uzi) {
					if(PlayerInfo[playerid][pUzi] < 10) {
						PlayerInfo[playerid][pMats] -= vatlieu_uzi;
						PlayerInfo[playerid][pCash] -= cash_uzi;
						PlayerInfo[playerid][pUzi] += 1;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong 1 bang dan UZI");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "So luong bang dan cua ban da day - Ban khong the che tao them nua");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao bang dan");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao bang dan");
		}

		if(listitem == 6) {
			if(PlayerInfo[playerid][pMats] > vatlieu_tec9) {
				if(PlayerInfo[playerid][pCash] > cash_tec9) {
					if(PlayerInfo[playerid][pTec] < 10) {
						PlayerInfo[playerid][pMats] -= vatlieu_tec9;
						PlayerInfo[playerid][pCash] -= cash_tec9;
						PlayerInfo[playerid][pTec] += 1;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong 1 bang dan TEC-9");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "So luong bang dan cua ban da day - Ban khong the che tao them nua");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao bang dan");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao bang dan");
		}

		if(listitem == 7) {
			if(PlayerInfo[playerid][pMats] > vatlieu_ak47) {
				if(PlayerInfo[playerid][pCash] > cash_ak47) {
					if(PlayerInfo[playerid][pAka] < 10) {
						PlayerInfo[playerid][pMats] -= vatlieu_ak47;
						PlayerInfo[playerid][pCash] -= cash_ak47;
						PlayerInfo[playerid][pAka] += 1;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong 1 bang dan AK-47");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "So luong bang dan cua ban da day - Ban khong the che tao them nua");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao bang dan");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao bang dan");
		}

		if(listitem == 8) {
			if(PlayerInfo[playerid][pMats] > vatlieu_m4a1) {
				if(PlayerInfo[playerid][pCash] > cash_m4a1) {
					if(PlayerInfo[playerid][pMbon] < 10) {
						PlayerInfo[playerid][pMats] -= vatlieu_m4a1;
						PlayerInfo[playerid][pCash] -= cash_m4a1;
						PlayerInfo[playerid][pMbon] += 1;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong 1 bang dan M4A1");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "So luong bang dan cua ban da day - Ban khong the che tao them nua");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao bang dan");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao bang dan");
		}

		if(listitem == 9) {
			if(PlayerInfo[playerid][pMats] > vatlieu_rifle) {
				if(PlayerInfo[playerid][pCash] > cash_rifle) {
					if(PlayerInfo[playerid][pRifle] < 10) {
						PlayerInfo[playerid][pMats] -= vatlieu_rifle;
						PlayerInfo[playerid][pCash] -= cash_rifle;
						PlayerInfo[playerid][pRifle] += 1;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong 1 bang dan Rifle");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "So luong bang dan cua ban da day - Ban khong the che tao them nua");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao bang dan");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao bang dan");
		}

		if(listitem == 10) {
			if(PlayerInfo[playerid][pMats] > vatlieu_sniper) {
				if(PlayerInfo[playerid][pCash] > cash_sniper) {
					if(PlayerInfo[playerid][pSniper] < 10) {
						PlayerInfo[playerid][pMats] -= vatlieu_sniper;
						PlayerInfo[playerid][pCash] -= cash_sniper;
						PlayerInfo[playerid][pSniper] += 1;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong 1 bang dan Sniper Rifle");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "So luong bang dan cua ban da day - Ban khong the che tao them nua");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao bang dan");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao bang dan");
		}

		if(listitem == 11) {
			if(PlayerInfo[playerid][pMats] > vatlieu_spas12) {
				if(PlayerInfo[playerid][pCash] > cash_spas12) {
					if(PlayerInfo[playerid][pSpas] < 10) {
						PlayerInfo[playerid][pMats] -= vatlieu_spas12;
						PlayerInfo[playerid][pCash] -= cash_spas12;
						PlayerInfo[playerid][pSpas] += 1;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong 1 hop dan Spas 12");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "So luong bang dan cua ban da day - Ban khong the che tao them nua");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao hop dan Spas 12");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao hop dan Spas 12");
		}
	}


	if(dialogid == DIALOG_CREATE_WEAPON && response == 1) {
		if(listitem == 0) {
			if(PlayerInfo[playerid][pMats] > vatlieu_wp_9mm) {
				if(PlayerInfo[playerid][pCash] > cash_wp_9mm) {
				    if(PlayerInfo[playerid][pBanve] < banve_wp_9mm) {
				        SendClientMessage(playerid, COLOR_GREY, "Ban khong du ban ve de co the che tao vu khi");
						return 1;
					}
					if(PlayerInfo[playerid][pConnectHours] > 4) {
						PlayerInfo[playerid][pMats] -= vatlieu_wp_9mm;
						PlayerInfo[playerid][pCash] -= cash_wp_9mm;
						PlayerInfo[playerid][pBanve] -= banve_wp_9mm;
						GivePlayerValidWeapon(playerid, 22, 1);
						PlayerInfo[playerid][pGuns][2] = 22;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong khau sung 9MM");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "Ban can phai dat hon 4 gio choi de co the che tao vu khi");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao vu khi");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao vu khi");
		}

		if(listitem == 1) {
			if(PlayerInfo[playerid][pMats] > vatlieu_wp_s9mm) {
				if(PlayerInfo[playerid][pCash] > cash_wp_s9mm) {
				    if(PlayerInfo[playerid][pBanve] < banve_wp_s9mm) {
				        SendClientMessage(playerid, COLOR_GREY, "Ban khong du ban ve de co the che tao vu khi");
						return 1;
					}
					if(PlayerInfo[playerid][pConnectHours] > 4) {
						PlayerInfo[playerid][pMats] -= vatlieu_wp_s9mm;
						PlayerInfo[playerid][pCash] -= cash_wp_s9mm;
						PlayerInfo[playerid][pBanve] -= banve_wp_s9mm;
						GivePlayerValidWeapon(playerid, 23, 1);
						PlayerInfo[playerid][pGuns][2] = 23;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong khau sung Silenced 9MM");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "Ban can phai dat hon 4 gio choi de co the che tao vu khi");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao vu khi");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao vu khi");
		}

		if(listitem == 2) {
			if(PlayerInfo[playerid][pMats] > vatlieu_wp_deagle) {
				if(PlayerInfo[playerid][pCash] > cash_wp_deagle) {
				    if(PlayerInfo[playerid][pBanve] < banve_wp_deagle) {
				        SendClientMessage(playerid, COLOR_GREY, "Ban khong du ban ve de co the che tao vu khi");
						return 1;
					}
					if(PlayerInfo[playerid][pConnectHours] > 4) {
						PlayerInfo[playerid][pMats] -= vatlieu_wp_deagle;
						PlayerInfo[playerid][pCash] -= cash_wp_deagle;
						PlayerInfo[playerid][pBanve] -= banve_wp_deagle;
						GivePlayerValidWeapon(playerid, 24, 1);
						PlayerInfo[playerid][pGuns][2] = 24;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong khau sung Desert Eagle");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "Ban can phai dat hon 4 gio choi de co the che tao vu khi");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao vu khi");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao vu khi");
		}

		if(listitem == 3) {
			if(PlayerInfo[playerid][pMats] > vatlieu_wp_shotgun) {
				if(PlayerInfo[playerid][pCash] > cash_wp_shotgun) {
				    if(PlayerInfo[playerid][pBanve] < banve_wp_shotgun) {
				        SendClientMessage(playerid, COLOR_GREY, "Ban khong du ban ve de co the che tao vu khi");
						return 1;
					}
					if(PlayerInfo[playerid][pConnectHours] > 4) {
						PlayerInfo[playerid][pMats] -= vatlieu_wp_shotgun;
						PlayerInfo[playerid][pCash] -= cash_wp_shotgun;
						PlayerInfo[playerid][pBanve] -= banve_wp_shotgun;
						GivePlayerValidWeapon(playerid, 25, 1);
						PlayerInfo[playerid][pGuns][3] = 25;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong khau sung Shotgun");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "Ban can phai dat hon 4 gio choi de co the che tao vu khi");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao vu khi");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao vu khi");
		}

		if(listitem == 4) {
			if(PlayerInfo[playerid][pMats] > vatlieu_wp_mp5) {
				if(PlayerInfo[playerid][pCash] > cash_wp_mp5) {
					if(PlayerInfo[playerid][pBanve] < banve_wp_mp5) {
				        SendClientMessage(playerid, COLOR_GREY, "Ban khong du ban ve de co the che tao vu khi");
						return 1;
					}
					if(PlayerInfo[playerid][pConnectHours] > 4) {
						PlayerInfo[playerid][pMats] -= vatlieu_wp_mp5;
						PlayerInfo[playerid][pCash] -= cash_wp_mp5;
						PlayerInfo[playerid][pBanve] -= banve_wp_mp5;
						GivePlayerValidWeapon(playerid, 29, 1);
						PlayerInfo[playerid][pGuns][4] = 29;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong khau sung MP5");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "Ban can phai dat hon 4 gio choi de co the che tao vu khi");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao vu khi");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao vu khi");
		}

		if(listitem == 5) {
			if(PlayerInfo[playerid][pMats] > vatlieu_wp_uzi) {
				if(PlayerInfo[playerid][pCash] > cash_wp_uzi) {
				    if(PlayerInfo[playerid][pBanve] < banve_wp_uzi) {
				        SendClientMessage(playerid, COLOR_GREY, "Ban khong du ban ve de co the che tao vu khi");
						return 1;
					}
					if(PlayerInfo[playerid][pConnectHours] > 4) {
						PlayerInfo[playerid][pMats] -= vatlieu_wp_uzi;
						PlayerInfo[playerid][pCash] -= cash_wp_uzi;
						PlayerInfo[playerid][pBanve] -= banve_wp_uzi;
						GivePlayerValidWeapon(playerid, 28, 1);
						PlayerInfo[playerid][pGuns][4] = 28;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong khau sung UZI");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "Ban can phai dat hon 4 gio choi de co the che tao vu khi");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao vu khi");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao vu khi");
		}

		if(listitem == 6) {
			if(PlayerInfo[playerid][pMats] > vatlieu_wp_tec9) {
				if(PlayerInfo[playerid][pCash] > cash_wp_tec9) {
				    if(PlayerInfo[playerid][pBanve] < banve_wp_tec9) {
				        SendClientMessage(playerid, COLOR_GREY, "Ban khong du ban ve de co the che tao vu khi");
						return 1;
					}
					if(PlayerInfo[playerid][pConnectHours] > 4) {
						PlayerInfo[playerid][pMats] -= vatlieu_wp_tec9;
						PlayerInfo[playerid][pCash] -= cash_wp_tec9;
						PlayerInfo[playerid][pBanve] -= banve_wp_tec9;
						GivePlayerValidWeapon(playerid, 32, 1);
						PlayerInfo[playerid][pGuns][4] = 32;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong khau sung TEC-9");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "Ban can phai dat hon 4 gio choi de co the che tao vu khi");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao vu khi");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao vu khi");
		}

		if(listitem == 7) {
			if(PlayerInfo[playerid][pMats] > vatlieu_wp_ak47) {
				if(PlayerInfo[playerid][pCash] > cash_wp_ak47) {
				    if(PlayerInfo[playerid][pBanve] < banve_wp_ak47) {
				        SendClientMessage(playerid, COLOR_GREY, "Ban khong du ban ve de co the che tao vu khi");
						return 1;
					}
					if(PlayerInfo[playerid][pConnectHours] > 4) {
						PlayerInfo[playerid][pMats] -= vatlieu_wp_ak47;
						PlayerInfo[playerid][pCash] -= cash_wp_ak47;
						PlayerInfo[playerid][pBanve] -= banve_wp_ak47;
						GivePlayerValidWeapon(playerid, 30, 1);
						PlayerInfo[playerid][pGuns][5] = 30;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong khau sung AK-47");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "Ban can phai dat hon 4 gio choi de co the che tao vu khi");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao vu khi");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao vu khi");
		}

		if(listitem == 8) {
			if(PlayerInfo[playerid][pMats] > vatlieu_wp_m4a1) {
				if(PlayerInfo[playerid][pCash] > cash_wp_m4a1) {
				    if(PlayerInfo[playerid][pBanve] < banve_wp_m4a1) {
				        SendClientMessage(playerid, COLOR_GREY, "Ban khong du ban ve de co the che tao vu khi");
						return 1;
					}
					if(PlayerInfo[playerid][pConnectHours] > 4) {
						PlayerInfo[playerid][pMats] -= vatlieu_wp_m4a1;
						PlayerInfo[playerid][pCash] -= cash_wp_m4a1;
						PlayerInfo[playerid][pBanve] -= banve_wp_m4a1;
						GivePlayerValidWeapon(playerid, 31, 1);
						PlayerInfo[playerid][pGuns][5] = 31;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong khau sung M4A1");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "Ban can phai dat hon 4 gio choi de co the che tao vu khi");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao vu khi");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao vu khi");
		}

		if(listitem == 9) {
			if(PlayerInfo[playerid][pMats] > vatlieu_wp_rifle) {
				if(PlayerInfo[playerid][pCash] > cash_wp_rifle) {
				    if(PlayerInfo[playerid][pBanve] < banve_wp_rifle) {
				        SendClientMessage(playerid, COLOR_GREY, "Ban khong du ban ve de co the che tao vu khi");
						return 1;
					}
					if(PlayerInfo[playerid][pConnectHours] > 4) {
						PlayerInfo[playerid][pMats] -= vatlieu_wp_rifle;
						PlayerInfo[playerid][pCash] -= cash_wp_rifle;
						PlayerInfo[playerid][pBanve] -= banve_wp_rifle;
						GivePlayerValidWeapon(playerid, 33, 1);
						PlayerInfo[playerid][pGuns][6] = 33;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong khau sung Rifle");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "Ban can phai dat hon 4 gio choi de co the che tao vu khi");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao vu khi");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao vu khi");
		}

		if(listitem == 10) {
			if(PlayerInfo[playerid][pMats] > vatlieu_wp_sniper) {
				if(PlayerInfo[playerid][pCash] > cash_wp_sniper) {
				    if(PlayerInfo[playerid][pBanve] < banve_wp_sniper) {
				        SendClientMessage(playerid, COLOR_GREY, "Ban khong du ban ve de co the che tao vu khi");
						return 1;
					}
					if(PlayerInfo[playerid][pConnectHours] > 4) {
						PlayerInfo[playerid][pMats] -= vatlieu_wp_sniper;
						PlayerInfo[playerid][pCash] -= cash_wp_sniper;
						PlayerInfo[playerid][pBanve] -= banve_wp_sniper;
						GivePlayerValidWeapon(playerid, 34, 1);
						PlayerInfo[playerid][pGuns][6] = 34;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong khau sung Sniper Rifle");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "Ban can phai dat hon 4 gio choi de co the che tao vu khi");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao vu khi");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao vu khi");
		}

		if(listitem == 11) {
			if(PlayerInfo[playerid][pMats] > vatlieu_wp_spas12) {
				if(PlayerInfo[playerid][pCash] > cash_wp_spas12) {
				    if(PlayerInfo[playerid][pBanve] < banve_wp_spas12) {
				        SendClientMessage(playerid, COLOR_GREY, "Ban khong du ban ve de co the che tao vu khi");
						return 1;
					}
					if(PlayerInfo[playerid][pConnectHours] > 4) {
						PlayerInfo[playerid][pMats] -= vatlieu_wp_spas12;
						PlayerInfo[playerid][pCash] -= cash_wp_spas12;
						PlayerInfo[playerid][pBanve] -= banve_wp_spas12;
						GivePlayerValidWeapon(playerid, 27, 1);
						PlayerInfo[playerid][pGuns][3] = 27;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong khau sung Spas 12");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "Ban can phai dat hon 4 gio choi de co the che tao vu khi");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao vu khi");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao vu khi");
		}
		
		if(listitem == 12) {
			if(PlayerInfo[playerid][pMats] > vatlieu_wp_katana) {
				if(PlayerInfo[playerid][pCash] > cash_wp_katana) {
				    if(PlayerInfo[playerid][pBanve] < banve_wp_katana) {
				        SendClientMessage(playerid, COLOR_GREY, "Ban khong du ban ve de co the che tao vu khi");
						return 1;
					}
					if(PlayerInfo[playerid][pConnectHours] > 2) {
						PlayerInfo[playerid][pMats] -= vatlieu_wp_katana;
						PlayerInfo[playerid][pCash] -= cash_wp_katana;
						PlayerInfo[playerid][pBanve] -= banve_wp_katana;
						GivePlayerValidWeapon(playerid, 8, 1);
						PlayerInfo[playerid][pGuns][1] = 8;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong vu khi Katana");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "Ban can phai dat hon 2 gio choi de co the che tao vu khi");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao vu khi");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao vu khi");
		}
		
		if(listitem == 13) {
			if(PlayerInfo[playerid][pMats] > vatlieu_wp_pool) {
				if(PlayerInfo[playerid][pCash] > cash_wp_pool) {
				    if(PlayerInfo[playerid][pBanve] < banve_wp_pool) {
				        SendClientMessage(playerid, COLOR_GREY, "Ban khong du ban ve de co the che tao vu khi");
						return 1;
					}
					if(PlayerInfo[playerid][pConnectHours] > 2) {
						PlayerInfo[playerid][pMats] -= vatlieu_wp_pool;
						PlayerInfo[playerid][pCash] -= cash_wp_pool;
						PlayerInfo[playerid][pBanve] -= banve_wp_pool;
						GivePlayerValidWeapon(playerid, 7, 1);
						PlayerInfo[playerid][pGuns][1] = 7;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong vu khi Pool Cue");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "Ban can phai dat hon 2 gio choi de co the che tao vu khi");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao vu khi");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao vu khi");
		}
		
		if(listitem == 14) {
			if(PlayerInfo[playerid][pMats] > vatlieu_wp_shovel) {
				if(PlayerInfo[playerid][pCash] > cash_wp_shovel) {
				    if(PlayerInfo[playerid][pBanve] < banve_wp_shovel) {
				        SendClientMessage(playerid, COLOR_GREY, "Ban khong du ban ve de co the che tao vu khi");
						return 1;
					}
					if(PlayerInfo[playerid][pConnectHours] > 2) {
						PlayerInfo[playerid][pMats] -= vatlieu_wp_shovel;
						PlayerInfo[playerid][pCash] -= cash_wp_shovel;
						PlayerInfo[playerid][pBanve] -= banve_wp_shovel;
						GivePlayerValidWeapon(playerid, 6, 1);
						PlayerInfo[playerid][pGuns][1] = 6;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong vu khi Shovel");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "Ban can phai dat hon 2 gio choi de co the che tao vu khi");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao vu khi");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao vu khi");
		}
		
		if(listitem == 15) {
			if(PlayerInfo[playerid][pMats] > cash_wp_bat) {
				if(PlayerInfo[playerid][pCash] > cash_wp_shovel) {
				    if(PlayerInfo[playerid][pBanve] < banve_wp_shovel) {
				        SendClientMessage(playerid, COLOR_GREY, "Ban khong du ban ve de co the che tao vu khi");
						return 1;
					}
					if(PlayerInfo[playerid][pConnectHours] > 2) {
						PlayerInfo[playerid][pMats] -= vatlieu_wp_bat;
						PlayerInfo[playerid][pCash] -= cash_wp_bat;
						PlayerInfo[playerid][pBanve] -= banve_wp_bat;
						GivePlayerValidWeapon(playerid, 5, 1);
						PlayerInfo[playerid][pGuns][1] = 5;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong vu khi Baseball Bat");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "Ban can phai dat hon 2 gio choi de co the che tao vu khi");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao vu khi");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao vu khi");
		}

		if(listitem == 16) {
			if(PlayerInfo[playerid][pQuaBom] == 1) {
				SendClientMessage(playerid, COLOR_GREY, "Ban da co C4 (Bomb) truoc do roi - Ban khong the che tao them nua");
				return 1;
			}
			if(PlayerInfo[playerid][pMats] > vatlieu_wp_c4) {
				if(PlayerInfo[playerid][pCash] > cash_wp_c4) {
				    if(PlayerInfo[playerid][pBanve] < banve_wp_c4) {
				        SendClientMessage(playerid, COLOR_GREY, "Ban khong du ban ve de co the che tao Bomb");
						return 1;
					}
					if(PlayerInfo[playerid][pConnectHours] > 4) {
						PlayerInfo[playerid][pMats] -= vatlieu_wp_c4;
						PlayerInfo[playerid][pCash] -= cash_wp_c4;
						PlayerInfo[playerid][pBanve] -= banve_wp_c4;
						PlayerInfo[playerid][pQuaBom] = 1;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong 1 qua Bomb");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "Ban can phai dat hon 2 gio choi de co the che tao Bomb");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao Bomb");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao Bomb");
		}

		if(listitem == 17) {
			if(PlayerInfo[playerid][pQuaBom] == 1) {
				SendClientMessage(playerid, COLOR_GREY, "Ban da co C4 (Bomb) truoc do roi - Ban khong the che tao them nua");
				return 1;
			}
			if(PlayerInfo[playerid][pMats] > vatlieu_wp_khoaks) {
				if(PlayerInfo[playerid][pCash] > cash_wp_khoaks) {
				    if(PlayerInfo[playerid][pBanve] < banve_wp_khoaks) {
				        SendClientMessage(playerid, COLOR_GREY, "Ban khong du ban ve de co the che tao Khoa Be Ket Sat");
						return 1;
					}
					if(PlayerInfo[playerid][pConnectHours] > 2) {
						PlayerInfo[playerid][pMats] -= vatlieu_wp_khoaks;
						PlayerInfo[playerid][pCash] -= cash_wp_khoaks;
						PlayerInfo[playerid][pBanve] -= banve_wp_khoaks;
						PlayerInfo[playerid][pKhoaBeKetSat] = 1;
						SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che tao thanh cong 1 qua Khoa Be Ket Sat");
						return 1;
					}else return SendClientMessage(playerid, COLOR_GREY, "Ban can phai dat hon 2 gio choi de co the che tao Khoa Be Ket Sat");
				}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du tien de co the che tao Khoa Be Ket Sat");
			}else return SendClientMessage(playerid, COLOR_GREY, "Ban khong du vat lieu de co the che tao Khoa Be Ket Sat");
		}
	}
	return 1;
}

stock ShowCheTaoSung(playerid) {
	new name[1280];
	new str[2460], str1[1280], str2[1280], str3[1280], str4[1280], str5[1280], str6[1280], str7[1280], str8[1280], str9[1280], str10[1280], str11[1280], str12[1280]
	, str13[1280], str14[1280], str15[1280], str16[1280], str17[1280], str18[1280], str19[1280];
    format(str1, sizeof(str), "Ten vu khi\tVat lieu\tTien\tBan Ve\tTinh Trang");
    format(str2, sizeof(str), "9MM\t%s\t%s$\t%s\t%s", number_format(vatlieu_wp_9mm), number_format(cash_wp_9mm), number_format(banve_wp_9mm), "Co The Che Tao");
    format(str3, sizeof(str), "Silenced 9MM\t%s\t%s$\t%s\t%s", number_format(vatlieu_wp_s9mm), number_format(cash_wp_s9mm), number_format(banve_wp_s9mm), "Co The Che Tao");
    format(str4, sizeof(str), "Desert Eagle\t%s\t%s$\t%s\t%s", number_format(vatlieu_wp_deagle), number_format(cash_wp_deagle), number_format(banve_wp_deagle), "Co The Che Tao");
    format(str5, sizeof(str), "Shotgun\t%s\t%s$\t%s\t%s", number_format(vatlieu_wp_shotgun), number_format(cash_wp_shotgun), number_format(banve_wp_shotgun), "Co The Che Tao");
    format(str6, sizeof(str), "MP5\t%s\t%s$\t%s\t%s", number_format(vatlieu_wp_mp5), number_format(cash_wp_mp5), number_format(banve_wp_mp5), "Co The Che Tao");
    format(str7, sizeof(str), "Uzi\t%s\t%s$\t%s\t%s", number_format(vatlieu_wp_uzi), number_format(cash_wp_uzi), number_format(banve_wp_uzi), "Co The Che Tao");
    format(str8, sizeof(str), "Tec-9\t%s\t%s$\t%s\t%s", number_format(vatlieu_wp_tec9), number_format(cash_wp_tec9), number_format(banve_wp_tec9), "Co The Che Tao");
    format(str9, sizeof(str), "AK-47\t%s\t%s$\t%s\t%s", number_format(vatlieu_wp_ak47), number_format(cash_wp_ak47), number_format(banve_wp_ak47), "Co The Che Tao");
    format(str10, sizeof(str), "M4a1\t%s\t%s$\t%s\t%s", number_format(vatlieu_wp_m4a1), number_format(cash_wp_m4a1), number_format(banve_wp_m4a1), "Co The Che Tao");
    format(str11, sizeof(str), "Rifle\t%s\t%s$\t%s\t%s", number_format(vatlieu_wp_rifle), number_format(cash_wp_rifle), number_format(banve_wp_rifle), "Co The Che Tao");
    format(str12, sizeof(str), "Sniper Rifle\t%s\t%s$\t%s\t%s", number_format(vatlieu_wp_sniper), number_format(cash_wp_sniper), number_format(banve_wp_sniper), "Co The Che Tao");
    format(str13, sizeof(str), "Spas-12\t%s\t%s$\t%s\t%s", number_format(vatlieu_wp_spas12), number_format(cash_wp_spas12), number_format(banve_wp_spas12), "Co The Che Tao");
	format(str14, sizeof(str), "Katana\t%s\t%s$\t%s\t%s", number_format(vatlieu_wp_katana), number_format(cash_wp_katana), number_format(banve_wp_katana), "Co The Che Tao");
    format(str15, sizeof(str), "Pool Cue\t%s\t%s$\t%s\t%s", number_format(vatlieu_wp_pool), number_format(cash_wp_pool), number_format(banve_wp_pool), "Co The Che Tao");
    format(str16, sizeof(str), "Shovel\t%s\t%s$\t%s\t%s", number_format(vatlieu_wp_shovel), number_format(cash_wp_shovel), number_format(banve_wp_shovel), "Co The Che Tao");
    format(str17, sizeof(str), "Baseball Bat\t%s$\t%s\t%s\t%s", number_format(vatlieu_wp_bat), number_format(cash_wp_bat), number_format(banve_wp_bat), "Co The Che Tao");
    format(str18, sizeof(str), "C4 (Bomb)\t%s\t%s$\t%s\t%s", number_format(vatlieu_wp_c4), number_format(cash_wp_c4), number_format(banve_wp_c4), "Co The Che Tao");
    format(str19, sizeof(str), "Khoa Be Ket Sat\t%s\t%s$\t%s\t%s", number_format(vatlieu_wp_khoaks), number_format(cash_wp_khoaks), number_format(banve_wp_khoaks), "Co The Che Tao");
    format(str, sizeof(str), "%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s", str1,str2,str3,str4,str5,str6,str7,str8,str9,str10,str11,str12,str13,str14,str15,str16,str17,str18,str19);
    format(name, sizeof(name), "CHE TAO VU KHI");
	ShowPlayerDialog(playerid, DIALOG_CREATE_WEAPON, DIALOG_STYLE_TABLIST_HEADERS, name, str, "Che Tao", "Huy Bo");
	return 1;
}

stock ShowCheTaoDan(playerid) {
	new name[1280];
	new str[2460], str1[1280], str2[1280], str3[1280], str4[1280], str5[1280], str6[1280], str7[1280], str8[1280], str9[1280], str10[1280], str11[1280], str12[1280]
	, str13[1280];
    format(str1, sizeof(str), "Ten\tVat Lieu\tTien\tTinh Trang");
    format(str2, sizeof(str), "Ammo 9MM\t%s\t%s$\t%s", number_format(vatlieu_9mm), number_format(cash_9mm), "Co The Che Tao");
    format(str3, sizeof(str), "Ammo Silenced 9MM\t%s\t%s$\t%s", number_format(vatlieu_s9mm), number_format(cash_s9mm), "Co The Che Tao");
    format(str4, sizeof(str), "Ammo Desert Eagle\t%s\t%s$\t%s", number_format(vatlieu_deagle), number_format(cash_deagle), "Co The Che Tao");
    format(str5, sizeof(str), "Ammo Shotgun\t%s\t%s$\t%s", number_format(vatlieu_shotgun), number_format(cash_shotgun), "Co The Che Tao");
    format(str6, sizeof(str), "Ammo MP5\t%s\t%s$\t%s", number_format(vatlieu_mp5), number_format(cash_mp5), "Co The Che Tao");
    format(str7, sizeof(str), "Ammo Uzi\t%s\t%s$\t%s", number_format(vatlieu_uzi), number_format(cash_uzi), "Co The Che Tao");
    format(str8, sizeof(str), "Ammo Tec-9\t%s\t%s$\t%s", number_format(vatlieu_tec9), number_format(cash_tec9), "Co The Che Tao");
    format(str9, sizeof(str), "Ammo AK-47\t%s\t%s$\t%s", number_format(vatlieu_ak47), number_format(cash_ak47), "Co The Che Tao");
    format(str10, sizeof(str), "Ammo M4a1\t%s\t%s$\t%s", number_format(vatlieu_m4a1), number_format(cash_m4a1), "Co The Che Tao");
    format(str11, sizeof(str), "Ammo Rifle\t%s\t%s$\t%s", number_format(vatlieu_rifle), number_format(cash_rifle), "Co The Che tao");
    format(str12, sizeof(str), "Ammo Sniper Rifle\t%s\t%s$\t%s", number_format(vatlieu_sniper), number_format(cash_sniper), "Co The Che Tao");
    format(str13, sizeof(str), "Ammo Spas-12\t%s\t%s$\t%s", number_format(vatlieu_spas12), number_format(cash_spas12), "Co The Che Tao");
    format(str, sizeof(str), "%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s", str1,str2,str3,str4,str5,str6,str7,str8,str9,str10,str11,str12,str13);
    format(name, sizeof(name), "CHE TAO DAN");
	ShowPlayerDialog(playerid, DIALOG_AMMO_WEAPON, DIALOG_STYLE_TABLIST_HEADERS, name, str, "Che Tao", "Huy Bo");
	return 1;
}

CMD:thaydan(playerid, params[])
{
	if(HungerPlayerInfo[playerid][hgInEvent] != 0) return SendClientMessageEx(playerid, COLOR_GREY, "Ban khong the thay dan khi dang o trong su kien Hunger Games");
    if(isnull(params))
	{
        SendClientMessageEx(playerid, COLOR_GREY, "SU DUNG: /thaydan [ten sung]");
        SendClientMessageEx(playerid, COLOR_GREY, "TEN SUNG: 9mm, Sdpistol, Deagle, Uzi, Tec9");
        SendClientMessageEx(playerid, COLOR_GREY, "TEN SUNG: MP5, Shotgun, Spas 12, Ak47, M4");
        SendClientMessageEx(playerid, COLOR_GREY, "TEN SUNG: Rifle, Sniper");
        return 1;
    }
    if(strcmp(params, "9mm", true) == 0)
	{
        new weapon, ammosd;
        GetPlayerWeaponData(playerid, 2, weapon, ammosd);
        if(weapon == 22)
		{
	        if(PlayerInfo[playerid][p9mm] >= 1)
	        {
		        PlayerInfo[playerid][p9mm] -= 1;
		        GivePlayerAmmoEx(playerid, weapon, 17);
			    SetPlayerArmedWeapon(playerid, weapon);
			    GameTextForPlayer(playerid, "~y~THAY DAN", 3000, 4);
			    ApplyAnimation(playerid, "PYTHON", "python_reload", 4.0, 0, 0, 0, 0, 0, 1);
			    return 1;
		    }else SendClientMessage(playerid, COLOR_GREY, "Ban khong co bang dan cua vu khi nay de co the thay dan");
		}else SendClientMessage(playerid, COLOR_GREY, "Ban khong so huu vu khi nay de co the thay dan");
	}
	if(strcmp(params, "sdpistol", true) == 0)
	{
        new weapon, ammosd;
        GetPlayerWeaponData(playerid, 2, weapon, ammosd);
        if(weapon == 23)
		{
	        if(PlayerInfo[playerid][pSdpistol] >= 1)
	        {
		        PlayerInfo[playerid][pSdpistol] -= 1;
	            GivePlayerAmmoEx(playerid, weapon, 17);
			    SetPlayerArmedWeapon(playerid, weapon);
	            GameTextForPlayer(playerid, "~y~THAY DAN", 3000, 4);
	            ApplyAnimation(playerid, "PYTHON", "python_reload", 4.0, 0, 0, 0, 0, 0, 1);
	        }else SendClientMessage(playerid, COLOR_GREY, "Ban khong co bang dan cua vu khi nay de co the thay dan");
	    }else SendClientMessage(playerid, COLOR_GREY, "Ban khong so huu vu khi nay de co the thay dan");
	}
	if(strcmp(params, "shotgun", true) == 0)
	{
        new weapon, ammosd;
        GetPlayerWeaponData(playerid, 3, weapon, ammosd);
        if(weapon == 25)
		{
	        if(PlayerInfo[playerid][pShotgun] >= 1)
	        {
				PlayerInfo[playerid][pShotgun] -= 1;
	            GivePlayerAmmoEx(playerid, weapon, 7);
			    SetPlayerArmedWeapon(playerid, weapon);
	            GameTextForPlayer(playerid, "~y~THAY DAN", 3000, 4);
	            ApplyAnimation(playerid, "PYTHON", "python_reload", 4.0, 0, 0, 0, 0, 0, 1);
    		}else SendClientMessage(playerid, COLOR_GREY, "Ban khong co bang dan cua vu khi nay de co the thay dan");
    	}else SendClientMessage(playerid, COLOR_GREY, "Ban khong so huu vu khi nay de co the thay dan");
	}
	if(strcmp(params, "Uzi", true) == 0)
	{
        new weapon, ammosd;
	    GetPlayerWeaponData(playerid, 4, weapon, ammosd);
	    if(weapon == 28)
		{
	        if(PlayerInfo[playerid][pUzi] >= 1)
	        {
	            PlayerInfo[playerid][pUzi] -= 1;
	            GivePlayerAmmoEx(playerid, weapon, 50);
			    SetPlayerArmedWeapon(playerid, weapon);
	            GameTextForPlayer(playerid, "~y~THAY DAN", 3000, 4);
	            ApplyAnimation(playerid, "PYTHON", "python_reload", 4.0, 0, 0, 0, 0, 0, 1);
	        }else SendClientMessage(playerid, COLOR_GREY, "Ban khong co bang dan cua vu khi nay de co the thay dan");
    	}else SendClientMessage(playerid, COLOR_GREY, "Ban khong so huu vu khi nay de co the thay dan");
    }

	if(strcmp(params, "Tec9", true) == 0)
	{
        new weapon, ammosd;
	    GetPlayerWeaponData(playerid, 4, weapon, ammosd);
	    if(weapon == 32)
		{
	        if(PlayerInfo[playerid][pTec] >= 1)
	        {
        		PlayerInfo[playerid][pTec] -= 1;
	            GivePlayerAmmoEx(playerid, weapon, 50);
			    SetPlayerArmedWeapon(playerid, weapon);
	            GameTextForPlayer(playerid, "~y~THAY DAN", 3000, 4);
	            ApplyAnimation(playerid, "PYTHON", "python_reload", 4.0, 0, 0, 0, 0, 0, 1);
    		}else SendClientMessage(playerid, COLOR_GREY, "Ban khong co bang dan cua vu khi nay de co the thay dan");
    	}else SendClientMessage(playerid, COLOR_GREY, "Ban khong so huu vu khi nay de co the thay dan");
	}
		
	if(strcmp(params, "Mp5", true) == 0)
	{
        new weapon, ammosd;
	    GetPlayerWeaponData(playerid, 4, weapon, ammosd);
	    if(weapon == 29)
		{
	        if(PlayerInfo[playerid][pSMG] >= 1)
	        {
			 	PlayerInfo[playerid][pSMG] -= 1;
	            GivePlayerAmmoEx(playerid, weapon, 30);
			    SetPlayerArmedWeapon(playerid, weapon);
	            GameTextForPlayer(playerid, "~y~THAY DAN", 3000, 4);
	            ApplyAnimation(playerid, "PYTHON", "python_reload", 4.0, 0, 0, 0, 0, 0, 1);
    		}else SendClientMessage(playerid, COLOR_GREY, "Ban khong co bang dan cua vu khi nay de co the thay dan");
    	}else SendClientMessage(playerid, COLOR_GREY, "Ban khong so huu vu khi nay de co the thay dan");
	}

	if(strcmp(params, "Deagle", true) == 0)
	{
        new weapon, ammosd;
        GetPlayerWeaponData(playerid, 2, weapon, ammosd);
        if(weapon == 24)
		{
	        if(PlayerInfo[playerid][pDeagle] >= 1)
	        {
        		PlayerInfo[playerid][pDeagle] -= 1;
	            GivePlayerAmmoEx(playerid, weapon, 7);
			    SetPlayerArmedWeapon(playerid, weapon);
	            GameTextForPlayer(playerid, "~y~THAY DAN", 3000, 4);
	            ApplyAnimation(playerid, "PYTHON", "python_reload", 4.0, 0, 0, 0, 0, 0, 1);\
	        }else SendClientMessage(playerid, COLOR_GREY, "Ban khong co bang dan cua vu khi nay de co the thay dan");
    	}else SendClientMessage(playerid, COLOR_GREY, "Ban khong so huu vu khi nay de co the thay dan");
	}

	if(strcmp(params, "Rifle", true) == 0)
	{
        new weapon, ammosd;
		GetPlayerWeaponData(playerid, 6, weapon, ammosd);
		if(weapon == 33)
		{
	        if(PlayerInfo[playerid][pRifle] >= 1)
	        {
    			PlayerInfo[playerid][pRifle] -= 1;
	            GivePlayerAmmoEx(playerid, weapon, 7);
			    SetPlayerArmedWeapon(playerid, weapon);
	            GameTextForPlayer(playerid, "~y~THAY DAN", 3000, 4);
	            ApplyAnimation(playerid, "PYTHON", "python_reload", 4.0, 0, 0, 0, 0, 0, 1);
	        }else SendClientMessage(playerid, COLOR_GREY, "Ban khong co bang dan cua vu khi nay de co the thay dan");
    	}else SendClientMessage(playerid, COLOR_GREY, "Ban khong so huu vu khi nay de co the thay dan");
	}

	if(strcmp(params, "Ak47", true) == 0)
	{
        new weapon, ammosd;
		GetPlayerWeaponData(playerid, 5, weapon, ammosd);
		if(weapon == 30)
		{
	        if(PlayerInfo[playerid][pAka] >= 1)
	        {
    			PlayerInfo[playerid][pAka] -= 1;
	            GivePlayerAmmoEx(playerid, weapon, 30);
			    SetPlayerArmedWeapon(playerid, weapon);
	            GameTextForPlayer(playerid, "~y~THAY DAN", 3000, 4);
	            ApplyAnimation(playerid, "PYTHON", "python_reload", 4.0, 0, 0, 0, 0, 0, 1);
	        }else SendClientMessage(playerid, COLOR_GREY, "Ban khong co bang dan cua vu khi nay de co the thay dan");
    	}else SendClientMessage(playerid, COLOR_GREY, "Ban khong so huu vu khi nay de co the thay dan");
	}

	if(strcmp(params, "M4", true) == 0)
	{
        new weapon, ammosd;
		GetPlayerWeaponData(playerid, 5, weapon, ammosd);
		if(weapon == 31)
		{
	        if(PlayerInfo[playerid][pMbon] >= 1)
	        {
	        	PlayerInfo[playerid][pMbon] -= 1;
	            GivePlayerAmmoEx(playerid, weapon, 50);
			    SetPlayerArmedWeapon(playerid, weapon);
	            GameTextForPlayer(playerid, "~y~THAY DAN", 3000, 4);
	            ApplyAnimation(playerid, "PYTHON", "python_reload", 4.0, 0, 0, 0, 0, 0, 1);
    		}else SendClientMessage(playerid, COLOR_GREY, "Ban khong co bang dan cua vu khi nay de co the thay dan");
    	}else SendClientMessage(playerid, COLOR_GREY, "Ban khong so huu vu khi nay de co the thay dan");
	}

	if(strcmp(params, "Spas12", true) == 0)
	{
        new weapon, ammosd;
		GetPlayerWeaponData(playerid, 3, weapon, ammosd);
		if(weapon == 27)
		{
	        if(PlayerInfo[playerid][pSpas] >= 1)
	        {
	        	PlayerInfo[playerid][pSpas] -= 1;
	            GivePlayerAmmoEx(playerid, weapon, 7);
			    SetPlayerArmedWeapon(playerid, weapon);
	            GameTextForPlayer(playerid, "~y~THAY DAN", 3000, 4);
	            ApplyAnimation(playerid, "PYTHON", "python_reload", 4.0, 0, 0, 0, 0, 0, 1);
			}else SendClientMessage(playerid, COLOR_GREY, "Ban khong co bang dan cua vu khi nay de co the thay dan");
    	}else SendClientMessage(playerid, COLOR_GREY, "Ban khong so huu vu khi nay de co the thay dan");
	}
		
	if(strcmp(params, "Sniper", true) == 0)
	{
        new weapon, ammosd;
		GetPlayerWeaponData(playerid, 6, weapon, ammosd);
		if(weapon == 34)
		{
	        if(PlayerInfo[playerid][pSniper] >= 1)
	        {
	        	PlayerInfo[playerid][pSniper] -= 1;
	            GivePlayerAmmoEx(playerid, weapon, 7);
			    SetPlayerArmedWeapon(playerid, weapon);
	            GameTextForPlayer(playerid, "~y~THAY DAN", 3000, 4);
	            ApplyAnimation(playerid, "PYTHON", "python_reload", 4.0, 0, 0, 0, 0, 0, 1);
    		}else SendClientMessage(playerid, COLOR_GREY, "Ban khong co bang dan cua vu khi nay de co the thay dan");
    	}else SendClientMessage(playerid, COLOR_GREY, "Ban khong so huu vu khi nay de co the thay dan");
	}
	return 1;
}

CMD:bangdan(playerid, params[])
{
    new str[2460], str1[1280], str2[1280], str3[1280], str4[1280], str5[1280], str6[1280], str7[1280], str8[1280], str9[1280], str10[1280], str11[1280], str12[1280], name[1280];
    format(str1, sizeof(str), "{FFFB00}Bang Dan - Vu Khi 9mm: {00E5FF}%d/{FFFFFF}10", PlayerInfo[playerid][p9mm]);
    format(str2, sizeof(str), "{FFFB00}Bang Dan - Vu Khi Sdpistol: {00E5FF}%d/{FFFFFF}10", PlayerInfo[playerid][pSdpistol]);
    format(str3, sizeof(str), "{FFFB00}Bang Dan - Vu Khi Shotgun: {00E5FF}%d/{FFFFFF}10", PlayerInfo[playerid][pShotgun]);
    format(str4, sizeof(str), "{FFFB00}Bang Dan - Vu Khi Uzi: {00E5FF}%d/{FFFFFF}10", PlayerInfo[playerid][pUzi]);
    format(str5, sizeof(str), "{FFFB00}Bang Dan - Vu Khi Tec9: {00E5FF}%d/{FFFFFF}10", PlayerInfo[playerid][pTec]);
    format(str6, sizeof(str), "{FFFB00}Bang Dan - Vu Khi MP5: {00E5FF}%d/{FFFFFF}10", PlayerInfo[playerid][pSMG]);
    format(str7, sizeof(str), "{FFFB00}Bang Dan - Vu Khi Deagle: {00E5FF}%d/{FFFFFF}10" , PlayerInfo[playerid][pDeagle]);
    format(str8, sizeof(str), "{FFFB00}Bang Dan - Vu Khi Rifle: {00E5FF}%d/{FFFFFF}10", PlayerInfo[playerid][pRifle]);
    format(str9, sizeof(str), "{FFFB00}Bang Dan - Vu Khi Ak-47: {00E5FF}%d/{FFFFFF}10", PlayerInfo[playerid][pAka]);
    format(str10, sizeof(str), "{FFFB00}Bang Dan - Vu Khi M4: {00E5FF}%d/{FFFFFF}10", PlayerInfo[playerid][pMbon]);
    format(str11, sizeof(str), "{FFFB00}Bang Dan - Vu Khi Spas12: {00E5FF}%d/{FFFFFF}10" , PlayerInfo[playerid][pSpas]);
    format(str12, sizeof(str), "{FFFB00}Bang Dan - Vu Khi Sniper: {00E5FF}%d/{FFFFFF}10", PlayerInfo[playerid][pSniper]);
    format(str, sizeof(str), "%s\n\n%s\n\n%s\n\n%s\n\n%s\n\n%s\n\n%s\n\n%s\n\n%s\n\n%s\n\n%s\n\n%s", str1,str2,str3,str4,str5,str6,str7,str8,str9,str10,str11,str12);
    format(name, sizeof(name), "BANG DAN - %s",GetPlayerNameEx(playerid));
	ShowPlayerDialog(playerid, DIALOG_NOTHING, DIALOG_STYLE_MSGBOX, name, str, "Dong", "");
	return 1;
}
