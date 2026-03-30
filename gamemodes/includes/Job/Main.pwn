#include <YSI\y_hooks>

#define			TIMVIECLAM_MAIN					(5080)
#define			TIMVIECLAM						(5081)
#define			DIALOG_NGHIVIEC					(5082)

new pSLBocvac;

new ActorJob[100];
new ActorHospital;
new ActorHospital_1;

GetDate_V(&day, &month, &year)
{
   getdate(year, month, day);
}

forward ResetCongViec(playerid);
public ResetCongViec(playerid)
{
	new d, m, y;
	GetDate_V(d, m, y);
	if(d != PlayerInfo[playerid][pDays])
	{
		PlayerInfo[playerid][pDays] = d;
		PlayerInfo[playerid][pSLDaoda] = 0;
		PlayerInfo[playerid][pSLPizza] = 0;
		PlayerInfo[playerid][pSLBocvac] = 0;
	}
	return 1;
}

stock LoadJob() {
	LoadPizza();
	TruckerLoading();
	LoadVatLieu();
	LoadBocVac();
    
	ActorJob[1] = CreateActor(113, 1173.1362,1346.7794,10.9219,359.9508);
	CreateDynamic3DTextLabel("{ffffff}Luat Su{FFFFFF}\nNhan {ffff00}Y{FFFFFF} de xem them ve cong viec", -1, 1173.1362,1346.7794,10.9219+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	ApplyActorAnimation(ActorJob[1], "PED", "IDLE_CHAT", 4.1, 1, 0, 0, 0, 0);

	ActorJob[2] = CreateActor(85, 2230.1211,-1762.9600,13.5625,85.1856);
	CreateDynamic3DTextLabel("Gai Diem{FFFFFF}\nNhan {ffff00}Y{FFFFFF} de xem them ve cong viec", -1, 2230.1211,-1762.9600,13.5625+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	ApplyActorAnimation(ActorJob[2], "PED", "IDLE_CHAT", 4.1, 1, 0, 0, 0, 0);

	ActorJob[3] = CreateActor(101, 2123.0515,-1195.8335,23.9299,359.5369);
	CreateDynamic3DTextLabel("[CONG VIEC]\nBuon Thuoc Phien{FFFFFF}\nNhan {ffff00}Y{FFFFFF} de xem them ve cong viec", -1, 2123.0515,-1195.8335,23.9299+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	ApplyActorAnimation(ActorJob[3], "DEALER", "DEALER_DEAL", 4.1, 1, 0, 0, 0, 0);

	ActorJob[4] = CreateActor(122, 2197.3997,-1972.7932,13.5585,180.1207);
	CreateDynamic3DTextLabel("[CONG VIEC]\nTho Thu Cong{FFFFFF}\nNhan {ffff00}Y{FFFFFF} de xem them ve cong viec", -1, 2197.3997,-1972.7932,13.5585+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	ApplyActorAnimation(ActorJob[4], "GRAFFITI", "graffiti_Chkout", 4.1, 1, 0, 0, 0, 0);

	ActorJob[5] = CreateActor(240, 1752.4961,-1911.8734,13.5673,274.0562);
	CreateDynamic3DTextLabel("Cong Viec Taxi{FFFFFF}\nNhan {ffff00}Y{FFFFFF} de xem them ve cong viec", -1, 1752.4961,-1911.8734,13.5673+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	ApplyActorAnimation(ActorJob[5], "PED", "IDLE_CHAT", 4.1, 1, 0, 0, 0, 0);

	ActorJob[6] = CreateActor(292, 2539.8425,-1718.5444,13.5228,90.9286);
	CreateDynamic3DTextLabel("Ngoc Vy\nCong Viec Giao Vat Lieu{FFFFFF}\nNhan {ffff00}Y{FFFFFF} de xem them ve cong viec", -1, 2539.8425,-1718.5444,13.5228+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	ApplyActorAnimation(ActorJob[6], "COP_AMBIENT", "Coplook_watch", 4.1, 1, 0, 0, 0, 0);

	ActorJob[7] = CreateActor(155,2105.0181,-1809.2477,13.5547,90.1360);
	CreateDynamic3DTextLabel("{FFFFFF}Pizza Boy\nNhan {ffff00}Y{FFFFFF} de xem them ve cong viec", -1, 2105.0181,-1809.2477,13.5547+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	ApplyActorAnimation(ActorJob[7], "PED", "IDLE", 4.1, 1, 0, 0, 0, 0);

	ActorJob[8] = CreateActor(60,2523.8079,-2142.7188,13.5896,267.4105);
	CreateDynamic3DTextLabel("Cong Viec Trucker{FFFFFF}\nNhan {ffff00}Y{FFFFFF} de xem them ve cong viec", -1, 2523.8079,-2142.7188,13.5896+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	ApplyActorAnimation(ActorJob[8], "GANGS", "prtial_gngtlkE", 4.1, 1, 0, 0, 0, 0);

	ActorJob[9] = CreateActor(27,817.3691,857.3801,12.7891,189.2172);
	CreateDynamic3DTextLabel("{ffffff}Cong Viec Dao Da{FFFFFF}\nNhan {ffff00}Y{FFFFFF} de xem them ve cong viec", -1, 817.3691,857.3801,12.7891+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	ApplyActorAnimation(ActorJob[9], "PED", "IDLE_CHAT", 4.1, 1, 0, 0, 0, 0);

	ActorJob[10] = CreateActor(29,2025.8757,-1987.1749,13.5469,355.9104);
	CreateDynamic3DTextLabel("Bac Bo\nCong Viec Boc Vac{FFFFFF}\nNhan {ffff00}Y{FFFFFF} de xem them ve cong viec", -1, 2025.8757,-1987.1749,13.5469+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	ApplyActorAnimation(ActorJob[10], "POLICE", "CopTraf_Come", 4.1, 1, 0, 0, 0, 0);

	ActorJob[11] = CreateActor(100,-2237.0339,128.5852,1035.4141,355.2381);
	CreateDynamic3DTextLabel("{ffffff}Nguoi Che Tao Vu Khi{FFFFFF}\nNhan {ffff00}Y{FFFFFF} de che tao vu khi", -1, -2237.0339,128.5852,1035.4141+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
   ApplyActorAnimation(ActorJob[11], "PED", "IDLE_CHAT", 4.1, 1, 0, 0, 0, 0);

	ActorJob[12] = CreateActor(101,1468.6722,-1699.3707,14.0469,268.4332);
	CreateDynamic3DTextLabel("{ffffff}Nguoi Thu Mua Khoang San{FFFFFF}\nNhan {ffff00}Y{FFFFFF} de giao dich khoang san", -1, 1468.6722,-1699.3707,14.0469+1.2, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
   ApplyActorAnimation(ActorJob[12], "PED", "IDLE_CHAT", 4.1, 1, 0, 0, 0, 0);

	ActorJob[14] = CreateActor(6,2761.0894,-2564.1475,13.6328,1.2207);
	CreateDynamic3DTextLabel("{ffffff}Cong Viec Dau Dau Mo{FFFFFF}\nNhan {ffff00}Y{FFFFFF} de xem them ve cong viec", -1, 2761.0894,-2564.1475,13.6328+1.2, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
   ApplyActorAnimation(ActorJob[14], "PED", "IDLE_CHAT", 4.1, 1, 0, 0, 0, 0);

   ActorJob[15] = CreateActor(5,1468.6317,-1687.9624,14.0469,269.0601);
   CreateDynamic3DTextLabel("{ffffff}Nguoi Thu Mua Dau Mo\nNhan {ffff00}Y{ffffff} de ban dau mo", -1, 1468.6317,-1687.9624,14.0469+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
   ApplyActorAnimation(ActorJob[15], "PED", "IDLE_CHAT", 4.1, 1, 0, 0, 0, 0);

   ActorJob[17] = CreateActor(29,-2072.3179,-2499.2393,30.6250,56.2775);
   CreateDynamic3DTextLabel("{ffffff}Nguoi Rua Tien Ban\nNhan {ffff00}Y{ffffff} de rua tien ban", -1, -2072.3179,-2499.2393,30.6250+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
   ApplyActorAnimation(ActorJob[17], "PED", "IDLE_CHAT", 4.1, 1, 0, 0, 0, 0);

	CreateDynamic3DTextLabel("Khu vuc cap cuu\nSu dung /capcuu de dua benh nhan vao benh vien", TEAM_CYAN_COLOR, 2025.2550,-1404.5339,17.2099+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	CreateDynamicPickup(1240, 23, 2025.2550,-1404.5339,17.2099, -1);

	CreateDynamic3DTextLabel("Khu vuc cap cuu\nSu dung /capcuu de dua benh nhan vao benh vien", TEAM_CYAN_COLOR, 1143.9921,-1326.5767,13.6003+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	CreateDynamicPickup(1240, 23, 1143.9921,-1326.5767,13.6003, -1);
	
	CreateDynamic3DTextLabel("Khu vuc cap cuu\nSu dung /capcuu de dua benh nhan vao benh vien", TEAM_CYAN_COLOR, 1873.2766,414.8959,19.2872+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	CreateDynamicPickup(1240, 23, 1873.2766,414.8959,19.2872, -1);

	ActorHospital = CreateActor(274, -26.2527,153.6319,999.0569,89.9650);
	CreateDynamic3DTextLabel("{ffffff}Nhan Vien Benh Vien{FFFFFF}\n Nhan {ff0000}Y{FFFFFF} de tra tien vien phi",-1,-26.0572, 153.6393, 999.0569+1.5,30.0);

	ActorHospital_1 = CreateActor(275, -26.2527,149.5962,999.0569,89.9650);
	CreateDynamic3DTextLabel("{ffffff}Nhan Vien Benh Vien{FFFFFF}\nNhan {ff0000}Y{FFFFFF} de dang ky bao hiem",-1,-26.2542, 149.6746, 999.0569+1.5,30.0);
	
	ActorJob[18] = CreateActor(11,2941.1841,-1773.3141,1191.5032,181.9022);
	CreateDynamic3DTextLabel("{ffffff}Nhan Vien Ngan Hang\nNhan {ffff00}/guitien{FFFFFF} de su dung ngan hang hoac /dienthoai.", -1, 2941.1841,-1773.3141,1191.5032+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	ApplyActorAnimation(ActorJob[18], "FOOD", "FF_Sit_Eat3", 4.1, 1, 0, 0, 0, 0);	
	
	ActorJob[19] = CreateActor(294,1174.2036,1354.5511,10.9219,87.4759);
	CreateDynamic3DTextLabel("{ffffff}Ve Si\n{ffffff}Nhan {ffff00}Y{FFFFFF} de xem them ve cong viec", -1, 1174.2036,1354.5511,10.9219+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	ApplyActorAnimation(ActorJob[19], "PED", "IDLE", 4.1, 1, 0, 0, 0, 0);

	ActorJob[20] = CreateActor(16,2072.2065,-1828.2133,13.5469,266.3661);
 	CreateDynamic3DTextLabel("{FFFFFF}Tho Sua Xe\nNhan {ffff00}Y{ffffff} de thi bang lai",COLOR_WHITE,2072.2065,-1828.2133,13.5469+1.5,10.0);

	ActorJob[21] = CreateActor(16,1110.8666,-1796.3992,16.5938,93.1407);
 	CreateDynamic3DTextLabel("{FFFFFF}Nhan Vien Dien Luc\nNhan {ffff00}Y{ffffff} de xem them ve cong viec",COLOR_WHITE,1110.8666,-1796.3992,16.5938+1.5,10.0);

	ActorJob[23] = CreateActor(288,-501.1556,296.4418,2001.5667,181.9218);
	CreateDynamic3DTextLabel("Nhan Vien Hanh Chinh{FFFFFF}\nNhan {ffff00}Y{FFFFFF} de tuong tac", -1, -501.1556,296.4418,2001.5667+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	ApplyActorAnimation(ActorJob[23], "PED", "IDLE_CHAT", 4.1, 1, 0, 0, 0, 0);
	
	ActorJob[24] = CreateActor(171,1919.1516,-1773.6960,13.5828,189.9410);
	CreateDynamic3DTextLabel("Nhan Vien Ban Hang{FFFFFF}\nNhan {ffff00}Y{FFFFFF} de mua hang", -1, 1919.1516,-1773.6960,13.5828+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	ApplyActorAnimation(ActorJob[24], "PED", "IDLE", 4.1, 1, 0, 0, 0, 0);

	ActorJob[25] = CreateActor(171,1243.3894,-1372.0879,14.2682,92.3528);
	CreateDynamic3DTextLabel("{ffffff}Nhan Vien Ban Hang{FFFFFF}\nNhan {ffff00}Y{FFFFFF} de mua hang", -1, 1243.3894,-1372.0879,14.2682+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	ApplyActorAnimation(ActorJob[25], "PED", "IDLE", 4.1, 1, 0, 0, 0, 0);

	ActorJob[26] = CreateActor(171,1839.1986,-1874.5249,13.5455,0.1089);
	CreateDynamic3DTextLabel("{ffffff}Nhan Vien Ban Hang{FFFFFF}\nNhan {ffff00}Y{FFFFFF} de mua hang", -1, 1839.1986,-1874.5249,13.5455+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	ApplyActorAnimation(ActorJob[26], "PED", "IDLE", 4.1, 1, 0, 0, 0, 0);

	ActorJob[27] = CreateActor(5,1513.5862,-1693.5968,14.0469,179.2916);
	ApplyActorAnimation(ActorJob[27], "PED", "IDLE_CHAT", 4.1, 1, 0, 0, 0, 0);

	ActorJob[28] = CreateActor(15,1816.1255,-1557.4066,13.5052,271.3889);
	ApplyActorAnimation(ActorJob[28], "PED", "IDLE_CHAT", 4.1, 1, 0, 0, 0, 0);

	ActorJob[29] = CreateActor(21,1816.7284,-1556.9042,13.5156,256.3379);
	ApplyActorAnimation(ActorJob[29], "PED", "IDLE_CHAT", 4.1, 1, 0, 0, 0, 0);

	ActorJob[30] = CreateActor(29,1977.6155,-1446.7001,13.5643,264.7980);
	ApplyActorAnimation(ActorJob[30], "PED", "IDLE_CHAT", 4.1, 1, 0, 0, 0, 0);

	ActorJob[31] = CreateActor(170,2422.7817,-2105.0432,13.5538,94.9697);
	ApplyActorAnimation(ActorJob[31], "PED", "IDLE_CHAT", 4.1, 1, 0, 0, 0, 0);

	ActorJob[32] = CreateActor(11,887.4067,2009.6858,-15.3484,91.2886);
	CreateDynamic3DTextLabel("{ffffff}Nhan Vien Ban Hang\nNhan {ffff00}Y{ffffff} de mua hang", -1, 887.4067,2009.6858,-15.3484+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	ApplyActorAnimation(ActorJob[32], "PED", "IDLE", 4.1, 1, 0, 0, 0, 0);

	ActorJob[33] = CreateActor(8,2793.6917,-2396.9734,13.6322,177.5441);
	CreateDynamic3DTextLabel("Tai Xe Container{FFFFFF}\nNhan {ffff00}Y{FFFFFF} de xem them ve cong viec", -1, 2793.6917,-2396.9734,13.6322+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	ApplyActorAnimation(ActorJob[33], "PED", "IDLE_CHAT", 4.1, 1, 0, 0, 0, 0);

	ActorJob[34] = CreateActor(29,2542.2092,-1363.9985,31.4491,95.9075);
	CreateDynamic3DTextLabel("Nguoi Thu Mua Can Sa{FFFFFF}\nNhan {ffff00}Y{FFFFFF} de ban can sa", -1, 2542.2092,-1363.9985,31.4491+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	ApplyActorAnimation(ActorJob[34], "PED", "IDLE_CHAT", 4.1, 1, 0, 0, 0, 0);

	ActorJob[36] = CreateActor(155,374.5446,-116.7312,1001.4922,180.6187);
	CreateDynamic3DTextLabel("{FFFFFF}Nhan Vien Ban Do An\nNhan {ffff00}Y{FFFFFF} de mua thuc an", -1, 374.5446,-116.7312,1001.4922+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	ApplyActorAnimation(ActorJob[36], "PED", "IDLE_CHAT", 4.1, 1, 0, 0, 0, 0);
	
	ActorJob[37] = CreateActor(2,1144.2479,-1521.2213,15.7969,21.0534);
	CreateDynamic3DTextLabel("{FFFFFF}Giao Bao\nBan phai co xe {ffff00}DAP{FFFFFF} roi /laybao moi co the giao bao nhe", -1, 1144.2479,-1521.2213,15.7969+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	ApplyActorAnimation(ActorJob[36], "PED", "IDLE_CHAT", 4.1, 1, 0, 0, 0, 0);
	
	ActorJob[38] = CreateActor(2,-71.5911,-1139.6660,1.0781,328.0717);
	CreateDynamic3DTextLabel("{FFFFFF}Nhan Vien Moi Truong{ffff00}-\nNeu ban muon nhan cong viec su dung phim{FFFFFF}[Y]", -1, -71.5911,-1139.6660,1.0781+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	ApplyActorAnimation(ActorJob[36], "PED", "IDLE_CHAT", 4.1, 1, 0, 0, 0, 0);
	
	ActorJob[39] = CreateActor(29,1805.9819,-1571.1152,13.4704,208.1756);
	CreateDynamic3DTextLabel("{FFFFFF}Rick'SHOP{ffff00}-\n/shopcredits{FFFFFF} de mua sam nhe", -1, 1805.9819,-1571.1152,13.4704+1.5, 30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1);
	ApplyActorAnimation(ActorJob[36], "PED", "IDLE_CHAT", 4.1, 1, 0, 0, 0, 0);
	

	// Paintball Arena
 	CreateDynamic3DTextLabel("Phong Tap Ban Arena\n\nSu dung /thamgiaarena de vao Arena",COLOR_YELLOW,214.6325,-41.5861,1002.0234+0.5,6.0);
 	CreateDynamicPickup(348, 23, 214.6325,-41.5861,1002.0234, -1);

 	CreateDynamic3DTextLabel("VIP Gara\n\nSu dung /travel de ra ngoai",COLOR_YELLOW, -4430.2520,905.0702,987.0803+0.5,30.0);
 	CreateDynamicPickup(1316, 23, -4430.2520,905.0702,987.0803, -1);

 	CreateDynamic3DTextLabel("VIP Gara\n\nSu dung /travel de ra ngoai",COLOR_YELLOW, -4424.3433,1006.9039,986.7688+0.5,30.0);
 	CreateDynamicPickup(1316, 23, -4424.3433,1006.9039,986.7688, -1);

 	// Can sa
 	CreateDynamic3DTextLabel("{ffffff}Khu Vuc Che Bien Can Sa\nNhan {ffff00}Y{ffffff} de che bien can sa",COLOR_YELLOW, -1112.0500,-1673.7257,76.3672+0.5, 10.0);
   CreateDynamicPickup(1279, 23, -1112.0500, -1673.7257, 76.3672, -1);

 	// Container
 	CreateDynamic3DTextLabel("{ffffff}Khu Vuc Lay Hang Container\n\nNhan {ffff00}/giaohang{ffffff} de lay hang",COLOR_WHITE,2769.0081,-2456.1147,13.6432+0.5,30.0);
 	CreateDynamicPickup(1271, 23, 2769.0081, -2456.1147, 13.6432, -1);
	return 1;
}

task UpdatePosActor[5000]() {
	for(new i = 0; i < 29; i++) {
		new Float:Pos[4];
		GetActorPos(ActorJob[i], Pos[0], Pos[1], Pos[2]);
		GetActorFacingAngle(ActorJob[i], Pos[3]);
		
		SetActorPos(ActorJob[i], Pos[0], Pos[1], Pos[2]);
		SetActorFacingAngle(ActorJob[i], Pos[3]);
	}

    SetActorVirtualWorld(ActorJob[11], 1);
    SetActorVirtualWorld(ActorJob[12], 0);
    SetActorVirtualWorld(ActorJob[13], 0);
    SetActorVirtualWorld(ActorJob[14], 0);
    SetActorVirtualWorld(ActorJob[15], 0);
    SetActorVirtualWorld(ActorJob[16], 0);
    SetActorVirtualWorld(ActorJob[17], 0);
    SetActorVirtualWorld(ActorJob[20], 0);
    SetActorVirtualWorld(ActorJob[36], 1);

	SetActorPos(ActorHospital, -26.2527,153.6319,999.0569);
    SetActorFacingAngle(ActorHospital, 89.9650);
    ApplyActorAnimation(ActorHospital, "PED", "IDLE_CHAT", 4.1, 1, 0, 0, 0, 0);
    
    SetActorPos(ActorHospital_1, -26.2527,149.5962,999.0569);
    SetActorFacingAngle(ActorHospital_1, 89.9650);
    ApplyActorAnimation(ActorHospital_1, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0);
}

CMD:timvieclam(playerid, params[]) {
	new name[1280];
	new str[2460], str1[1280], str2[1280], str3[1280], str4[1280], str5[1280], str6[1280], str7[1280], str8[1280], str9[1280], str10[1280], str11[1280], str12[1280]
	, str13[1280], str14[1280], str15[1280], str16[1280], str17[1280], str18[1280], str19[1280], str20[1280], str21[1280], str22[1280], str23[1280];
    format(str1, sizeof(str), "Ten Cong Viec\tTrang Thai\tCap Do\tThe Loai");
    format(str2, sizeof(str), "Cau Ca\tHoat Dong\tCap Do: 1\tDanh cho [AFK]");
    format(str3, sizeof(str), "Luat Su\tHoat Dong\tCap Do: 1\tHop Phap");
    format(str4, sizeof(str), "Gai Diem\tHoat Dong\tCap Do: 1\tBat Hop Phap");
    format(str5, sizeof(str), "Ve Si\tHoat Dong\tCap Do: 1\tHop Phap");
    format(str6, sizeof(str), "Tho Thu Cong\tHoat Dong\tCap Do: 1\tHop Phap");
    format(str7, sizeof(str), "Ban Vu Khi\tHoat Dong\tCap Do: 5\tBat Hop Phap");
    format(str8, sizeof(str), "{FFFFFF}============\t============\t{FFFFFF}============");
    format(str9, sizeof(str), "Tai Xe Taxi\tHoat Dong\tCap Do: 1\tHop Phap");
    format(str10, sizeof(str), "Giao Vat Lieu\tHoat Dong\tCap Do: 1\tHop Phap");
    format(str11, sizeof(str), "Pizza Boy\tHoat Dong\tCap Do: 1\tHop Phap");
    format(str12, sizeof(str), "Trucker\tHoat Dong\tCap Do: 1\tHop Phap{FFFFFF}");
    format(str13, sizeof(str), "Nong Dan\tHoat Dong\tCap Do: 3\tHop Phap");
    format(str14, sizeof(str), "Boc Vac\tHoat Dong\tCap Do: 1\tHop Phap");
    format(str15, sizeof(str), "Phuc Vu\tKhong Hoat Dong\tCap Do: 1\tHop Phap");
    format(str16, sizeof(str), "Hai Can Sa\tHoat Dong\tCap Do: 1\tBat Hop Phap");
    format(str17, sizeof(str), "Dao Da\tHoat Dong\tCap Do: 1\tHop Phap");
    format(str18, sizeof(str), "Tho Moc\tHoat Dong\tCap Do: 3\tHop Phap");
    format(str19, sizeof(str), "Don Rac\tHoat Dong\tCap Do: 1\tHop Phap");
    format(str20, sizeof(str), "Container\tKhong Hoat Dong\tCap Do: 3\tHop Phap");
    format(str21, sizeof(str), "Khai Thac Dau Mo\tHoat Dong\tCap Do: 3\tHop Phap");
    format(str22, sizeof(str), "Tho Sua Dien\tKhong Hoat Dong\tCap Do: 1\tHop Phap");
    format(str23, sizeof(str), "Giao Bao\tHoat Dong\tCap Do: 1\tHop Phap");
    format(str, sizeof(str), "%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s", str1,str2,str3,str4,str5,str6,str7,str8,str9,str10,str11,str12,str13,str14,str15,str16,str17,str18,str19,str20,str21,str22,str23);
    format(name, sizeof(name), "{ffffff}TIM VIEC LAM");
	ShowPlayerDialog(playerid, TIMVIECLAM, DIALOG_STYLE_TABLIST_HEADERS, name, str, "Tim Viec", "Thoat");
	return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[]) {
	if(dialogid == TIMVIECLAM && response == 1)
	{
	   if(listitem == 0) {
            return 1;
		}
		if(listitem == 1) { //Luat Su
			PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
			SetPlayerCheckpoint(playerid, 1380.3706,-1753.3416,13.5469, 3.0);
            CP[playerid] = 252000;
			return 1;
		}
	    if(listitem == 2) { //Gai Diem
			PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
			SetPlayerCheckpoint(playerid, 2230.3130,-1763.2295,13.5625, 3.0);
            CP[playerid] = 252000;
            return 1;
		}
		if(listitem == 3) { // Ve Si
			PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
			SetPlayerCheckpoint(playerid, 1380.3706,-1753.3416,13.5469, 3.0);
            CP[playerid] = 252000;
            return 1;
		}
		if(listitem == 4) // Tho Thu Cong
	    {
			PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
			SetPlayerCheckpoint(playerid, 2197.3997,-1972.7932,13.5585, 3.0);
            CP[playerid] = 252000;
            return 1;
		}

      if(listitem == 5) // Ban Vu Khi
	    {
			PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
			SetPlayerCheckpoint(playerid, 1366.3181,-1279.7191,13.5469, 3.0);
            CP[playerid] = 252000;
            return 1;
		}

		if(listitem == 6) {
            return 1;
		}

		if(listitem == 7) {// Tai Xe Taxi
			PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
			SetPlayerCheckpoint(playerid, 1752.4961,-1911.8734,13.5673, 3.0);
            CP[playerid] = 252000;
            return 1;
		}
		if(listitem == 8) // Giao Vat Lieu
	    {
			PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
			SetPlayerCheckpoint(playerid, 2539.8425,-1718.5444,13.5228, 3.0);
            CP[playerid] = 252000;
            return 1;
		}
		if(listitem == 9) // Pizza Boy
	    {
		    PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
		    SetPlayerCheckpoint(playerid, 2105.0181,-1809.2477,13.5547, 3.0);
            CP[playerid] = 252000;
            return 1;
		}
		if(listitem == 10) // Trucker
	    {
			PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
			SetPlayerCheckpoint(playerid, 2533.1677,-2123.2764,13.5469, 3.0);
            CP[playerid] = 252000;
            return 1;
		}
		if(listitem == 11) // Nong Dan
	    {
			PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
			SetPlayerCheckpoint(playerid, 221.0456,1124.9519,13.1747, 3.0);
            CP[playerid] = 252000;
            return 1;
		}
		if(listitem == 12) // Boc Vac
	    {
			PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
			SetPlayerCheckpoint(playerid, 2025.8757,-1987.1749,13.5469, 3.0);
            CP[playerid] = 252000;
            return 1;
		}
		if(listitem == 13) // Phuc Vu
	    {
            return 1;
		}
		if(listitem == 14) // Can sa
	    {
			PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
			SetPlayerCheckpoint(playerid, -752.0267,-155.4852,66.7585, 3.0);
            CP[playerid] = 252000;
            return 1;
		}
		if(listitem == 15) // Dao Da
	    {
			PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
			SetPlayerCheckpoint(playerid, 823.7701,857.7700,12.0791, 3.0);
            CP[playerid] = 252000;
            return 1;
		}
		if(listitem == 16) // Tho Moc
	    {
			PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
			SetPlayerCheckpoint(playerid, 317.8037,-652.4544,6.8091, 3.0);
            CP[playerid] = 252000;
            return 1;
		}
		if(listitem == 17) // Don Rac
	    {
			PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
			SetPlayerCheckpoint(playerid, -71.08, -1140.36, 1.07, 3.0);
            CP[playerid] = 252000;
            return 1;
		}
		if(listitem == 18) // Container
	    {
			PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
			SetPlayerCheckpoint(playerid, 2793.7351, -2400.4170, 13.6322, 3.0);
            CP[playerid] = 252000;
            return 1;
		}
		if(listitem == 19) // Dau Mo
	    {
			PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
			SetPlayerCheckpoint(playerid, 2762.1550, -2564.5239, 13.6328, 3.0);
            CP[playerid] = 252000;
            return 1;
		}
		if(listitem == 20) // Tho Sua Dien
	    {
			PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
			SetPlayerCheckpoint(playerid, 1097.9240, -1795.0780, 13.6048, 3.0);
            CP[playerid] = 252000;
            return 1;
		}
		if(listitem == 21) // Giao Bao
	    {
			PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
			SetPlayerCheckpoint(playerid, 1144.2479,-1521.2213,15.7969, 3.0);
            CP[playerid] = 252000;
            return 1;
		}
	}

	if(dialogid == DIALOG_NGHIVIEC && response == 1) {
		new congviec = strval(inputtext);
		if(congviec < 0  && congviec > 2) {
			SendClientMessage(playerid, COLOR_GREY, "Ban chi co the nghi cong viec (1) va (2)");
			return 1;
		}

		if(PlayerInfo[playerid][pDonateRank] == 0) {
			if(congviec == 1) {
				if(PlayerInfo[playerid][pJob] != 0) {
					new string[1280];
					format(string, sizeof(string), "[{ff0000}!{ffffff}] Ban da nghi cong viec %s{ffffff} thanh cong", GetJobName(PlayerInfo[playerid][pJob]));
					SendClientMessage(playerid, COLOR_WHITE, string);
					PlayerInfo[playerid][pJob] = 0;
					return 1;
				}	
			}
			else return SendClientMessage(playerid, COLOR_WHITE, "Ban chua nhan cong viec thu 2");
		}
		else {
			if(congviec == 1) {
				new string[1280];
					format(string, sizeof(string), "[{ff0000}!{ffffff}] Ban da nghi cong viec %s{ffffff} thanh cong", GetJobName(PlayerInfo[playerid][pJob]));
					SendClientMessage(playerid, COLOR_WHITE, string);
				PlayerInfo[playerid][pJob] = 0;
			}

			if(congviec == 2) {
				new string[1280];
					format(string, sizeof(string), "[{ff0000}!{ffffff}] Ban da nghi cong viec %s{ffffff} thanh cong", GetJobName(PlayerInfo[playerid][pJob]));
					SendClientMessage(playerid, COLOR_WHITE, string);
				PlayerInfo[playerid][pJob2] = 0;
			}
		}
	}
	return 1;
}

stock ShowNghiViec(playerid) {
	new string[1280];
	format(string, sizeof(string), "{ffffff}[{ff0000}-{ffffff}] Vui long nhap cong viec ban muon nghi vao o duoi:\n{ffffff}[{ff0000}-{ffffff}] Cong viec 1: %s\n{ffffff}[{ff0000}-{ffffff}] Cong viec 2: %s", GetJobName(PlayerInfo[playerid][pJob]), GetJobName(PlayerInfo[playerid][pJob2]));
	ShowPlayerDialog(playerid, DIALOG_NGHIVIEC, DIALOG_STYLE_INPUT, "NGHI VIEC", string, "Nghi Viec", "Huy Bo");
	return 1;
}

stock ActorPos(playerid, actorid, Float:radius = 5.0)
{
    new Float:x, Float:y, Float:z;
    if (GetActorPos(actorid, x, y, z))
        return IsPlayerInRangeOfPoint(playerid, radius, x, y, z);
    return 0;
}
