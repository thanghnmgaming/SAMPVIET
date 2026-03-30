#include <YSI\y_hooks>

#define SZ: sizeof 
#define FRtime:!%1(%2) forward %1(%2); public %1(%2)
enum oil_info {
	o_health,
	o_respawn, 
	Text3D:o_name,
	// 
	o_occupyid,
}
#define THOIGIANDOI 2
new const Float: Pst_Oil[][] = {
{2757.6926,-3336.6191,-0.5155,276.9236},
{2820.4033,-3329.0039,-1.1385,276.9236}, 
{2687.2280,-3347.2883,-1.0598,6.9765}, 
{2820.4033,-3329.0039,-1.1385,276.9236}, 
{2890.9082,-3316.6716,-1.3733,230.1738}
};
new ThoiGianDoiDau[MAX_PLAYERS];
new OilInfo[SZ: Pst_Oil][oil_info];
task UpdateGiaDau[1200000](){
	new str[300];
	new giadau = Random(3000,9000);
	giadauhientai = giadau;
	format(str,sizeof(str),"{cea809}[PETROLIUM]{FFFFFF}: Gia dau hien tai la VND%d", giadauhientai);
	SendClientMessageToAll(-1, str);
}
new daumo[1];
new PetroBoat[MAX_PLAYERS];

stock ShowBanDau(playerid) {
	if(IsPlayerInRangeOfPoint(playerid, 5.0, 1468.6317,-1687.9624,14.0469))//1928.8793,-1772.1338,13.5469
	{
		new s[128];
		format(s,sizeof(s),"{FFFFFF}[{ff0000}!{ffffff}] Gia Dau Hien Tai: VND%d\n{FFFFFF}[{ff0000}!{ffffff}] So Dau Hien Co: {cea809}%d", giadauhientai, PlayerInfo[playerid][pDauSach]);
		return ShowPlayerDialog(playerid, DIALOG_BANDAU, DIALOG_STYLE_INPUT,"SELL PETROLIUM",s,"Ban Dau","Huy Bo");
	} else SendClientMessageEx(playerid, COLOR_GREY, "Ban khong o cay xang de co the ban dau");
	return 1;
}

stock ShowDauMo(playerid) {
 	new name[15000];
 		format(name, sizeof(name), "{ffff00}=>{FFFFFF} Thue Thuyen\n{ffff00}=>{FFFFFF} Tra Thuyen\n{ffff00}=>{FFFFFF} Vi Tri Khai Thac");
 	ShowPlayerDialog(playerid, DIALOG_DAUMO, DIALOG_STYLE_LIST, "PETROLIUM JOB", name, "Chon", "Huy Bo");
 	return 1;
}

stock TraThuyen(playerid) {
	if(GetPVarInt(playerid, "DaThueThuyen") == 1)
	{
		DeletePVar(playerid, "DaThueThuyen");
		DestroyVehicle(PetroBoat[playerid]);
	}
	return 1;
}

stock ThueThuyen(playerid) {
	if(GetPVarInt(playerid, "DaThueThuyen") == 0)
	{
		PetroBoat[playerid] = CreateVehicle(453, 2754.9290,-2591.2788,-0.4220, 1, 1, 1000, 0);
		PutPlayerInVehicle(playerid, PetroBoat[playerid] ,0);

		SetPVarInt(playerid, "DaThueThuyen", 1);
		PlayerInfo[playerid][pCash] -= 1350;
		SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da thue Thuyen thanh cong voi gia 1.350VND");
		return 1;
	}else SendClientMessage(playerid, COLOR_GREY, "Ban da thue phuong tien truoc do roi - Vui long tra xe de co the thue phuong tien khac");
	return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys) {
 	if(PRESSED(KEY_YES)){
 		if(ActorPos(playerid, ActorJob[15])) return ShowBanDau(playerid);
 	}
 	if(PRESSED(KEY_YES)){
 		if(ActorPos(playerid, ActorJob[14])) return ShowDauMo(playerid);
 	}
 	return 1;
}

CMD:vitrikhaithac(playerid, params[])
{
	SetPlayerCheckpoint(playerid, 2722.7664,-3304.6663,-1.0548, 5.0);
	SendClientMessageEx(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Vi tri khai thac dau da duoc hien thi tren ban do ( Cham do tren Radar )");
	return 1;
}

CMD:xemdau(playerid,params[])
{
	new string[128];
	format(string, 128, "[{ff0000}-{ffffff}] Dau Sach: %dL", PlayerInfo[playerid][pDauSach]);
	SendClientMessage(playerid, COLOR_WHITE, string);
	format(string, 128, "[{ff0000}-{ffffff}] Dau Tho: %dL", PlayerInfo[playerid][pDau]);
	SendClientMessage(playerid, COLOR_WHITE, string);
	return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
	new str[3000];
	if(dialogid == DIALOG_BANDAU){
		if(response){
			if(strval(inputtext) >= 1){
			    if(Businesses[2][GasPumpGallons][0] > 1000 && Businesses[2][GasPumpGallons][1] > 1000) return SendClientMessageEx(playerid, -1,"Cay xang nay hien tai da du dau");
				if(PlayerInfo[playerid][pDauSach] < strval(inputtext)) return SendClientMessage(playerid, COLOR_GREY,"Ban khong co du so luong dau vua nhap de co the ban");
				new Float: dausang=strval(inputtext);
				switch(random(2))
				{
				    case 0:{
						Businesses[2][GasPumpGallons][0] += dausang;
						format(str,sizeof(str),"Gia Xang: VND%.2f\nGia Ban: VND%.2f\nXang A93: %.3f\nXang co san: %.2f/%.2f A93", Businesses[2][bGasPrice], Businesses[2][GasPumpSalePrice][0], Businesses[2][GasPumpSaleGallons][0], Businesses[2][GasPumpGallons][0], Businesses[2][GasPumpCapacity][0]);
						UpdateDynamic3DTextLabelText(Businesses[2][GasPumpSaleTextID][0], COLOR_YELLOW, str);
					}
				    case 1:{
						Businesses[2][GasPumpGallons][1] += dausang;
						format(str,sizeof(str),"Gia Xang: VND%.2f\nGia Ban: VND%.2f\nXang A93: %.3f\nXang Co San: %.2f/%.2f A93", Businesses[2][bGasPrice], Businesses[2][GasPumpSalePrice][1], Businesses[2][GasPumpSaleGallons][1], Businesses[2][GasPumpGallons][1], Businesses[2][GasPumpCapacity][1]);
						UpdateDynamic3DTextLabelText(Businesses[2][GasPumpSaleTextID][1], COLOR_YELLOW, str);
					}
				}
				PlayerInfo[playerid][pCash] += strval(inputtext)*giadauhientai;
				PlayerInfo[playerid][pDauSach] -= strval(inputtext);
				SaveBusiness(2);
				format(str,sizeof(str),"[{ff0000}!{ffffff}] Ban da ban thanh cong %.2f lit dau va nhan duoc VND%d",dausang,strval(inputtext)*giadauhientai);
				SendClientMessageEx(playerid,-1,str);
			}
			else SendClientMessage(playerid, COLOR_GREY, "Ban chi co the ban 1L dau tro len");		}
		else
		{

		}
	}
	if(dialogid == DIALOG_DAUMO && response == 1){
		if(listitem == 0) {
			ThueThuyen(playerid);
		}
		if(listitem == 1) {
			TraThuyen(playerid);
		}
		if(listitem == 2) {
			SetPlayerCheckpoint(playerid, 2722.7664,-3304.6663,-1.0548, 5.0);
			SendClientMessageEx(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Vi tri khai thac dau da duoc hien thi tren ban do ( Cham do tren Radar )");
		}
	}
	return 1;
}
hook OnGameModeInit() { 
	giadauhientai = 30;
	for(new i = 0 ; i < SZ: Pst_Oil; i ++) {
		// Create
		OilInfo[i][o_name] = CreateDynamic3DTextLabel("...", -1, Pst_Oil[i][0],Pst_Oil[i][1],Pst_Oil[i][2]+2, 12);
		CreateDynamicObject(3474, Pst_Oil[i][0],Pst_Oil[i][1],Pst_Oil[i][2]-3.5,0,0,0);
		//
		OilInfo[i][o_health] = 100;
		OilInfo[i][o_occupyid] = INVALID_PLAYER_ID;
		UpdateOilInfo(i);
	}
	daumo[0] = CreateDynamicCP(2625.9536,-2192.4880,16.9531, 1, .streamdistance = 2);
	return 1;
}

public OnPlayerEnterDynamicCP(playerid, checkpointid)
{
	if(checkpointid == daumo[0])
	{
		if(GetPVarInt(playerid,"DangDoiDau") == 0)
		{
			if(PlayerInfo[playerid][pDau] < 1) return SendClientMessage(playerid, COLOR_GREY, "Ban khong co dau tho de co the che bien");
			if(PlayerInfo[playerid][pDauSach] == 20)
			{
				SendClientMessage(playerid, COLOR_GREY,"Ban chi co the mang toi da 20ML Dau");
				return 1;
			}
			ThoiGianDoiDau[playerid] = SetTimerEx("OnPlayerDoiDau", THOIGIANDOI*1000,1,"i",playerid);
			TogglePlayerControllable(playerid, 0);
			SetPVarInt(playerid, "DangDoiDau",1);
		}
	}
	return 1;
}
forward OnPlayerDoiDau(playerid);
public OnPlayerDoiDau(playerid){
	if(GetPVarInt(playerid, "DangDoiDau") == 1){
		if(PlayerInfo[playerid][pDau] >= 1){
			if(PlayerInfo[playerid][pDauSach] == 20 && PlayerInfo[playerid][pDonateRank] < 1)
			{
				SetPVarInt(playerid, "DangDoiDau",-1);
				TogglePlayerControllable(playerid, 1);
				SendClientMessage(playerid, COLOR_GREY,"Ban chi co the mang toi da 20ML Dau");
				return 1;
			}
			else if(PlayerInfo[playerid][pDauSach] >= 50 && PlayerInfo[playerid][pDonateRank] > 1)
			{
				SetPVarInt(playerid, "DangDoiDau",-1);
				TogglePlayerControllable(playerid, 1);
				SendClientMessage(playerid, COLOR_GREY,"Neu co VIP ban chi co the mang toi da 50ML Dau");
				return 1;
			}
			new str[128];
			format(str, sizeof(str),"So Dau Sach Hien Tai Cua Ban La: ~y~%dML",PlayerInfo[playerid][pDauSach]);
			PlayerInfo[playerid][pDau] --;
			PlayerInfo[playerid][pDauSach] ++;
		}
		else{
			SetPVarInt(playerid, "DangDoiDau",-1);
			TogglePlayerControllable(playerid, 1);
			SendClientMessage(playerid, COLOR_WHITE, "[{ff0000}!{ffffff}] Ban da che bien dau tho thanh dau sach thanh cong (( /xemdau ))");
		}
	}
	return 1;
}
hook OnPlayerConnect(playerid) {
	SetPVarInt(playerid, "OccupyID", -1);
	return 1;
}

hook OnPlayerDisconnect(playerid, reason) {
	if(GetPVarInt(playerid, "OccupyID") != -1) {
		new i = GetPVarInt(playerid, "OccupyID");
		KillTimer(GetPVarInt(playerid, "PlayerOccupy"));
		SetPVarInt(playerid, "OccupyID", -1);
		OilInfo[i][o_respawn] = gettime() + 10;
		OilInfo[i][o_occupyid] = INVALID_PLAYER_ID;		
		UpdateOilInfo(i);
	}
	DeletePVar(playerid, "DangDoiDau");
	return 1;
}

hook OnPlayerDeath(playerid) {
	if(GetPVarInt(playerid, "OccupyID") != -1) {
		new i = GetPVarInt(playerid, "OccupyID");
		OilInfo[i][o_respawn] = gettime() + 10;
		OilInfo[i][o_occupyid] = INVALID_PLAYER_ID;		
		KillTimer(GetPVarInt(playerid, "PlayerOccupy"));
		SetPVarInt(playerid, "OccupyID", -1);
		UpdateOilInfo(i);
	}	
	return 1;
}


UpdateOilInfo(i) {
	new string[128];
	format(string, 128, "{1AC3E7}Khu Vuc Khai Thac Dau\n{FFFFFF}Trang Thai: %d%%\nNguoi Khai Thac: {e52b0a}%s", OilInfo[i][o_health], GetoNameEx(OilInfo[i][o_occupyid]));
	UpdateDynamic3DTextLabelText(OilInfo[i][o_name], -1, string);
}

SetOilRespawn(i, s) {
	OilInfo[i][o_health] = 100;
	OilInfo[i][o_respawn] = gettime() + s;
	OilInfo[i][o_occupyid] = INVALID_PLAYER_ID;
}

stock GetoNameEx(i) {
	new name[32];
	if(i == INVALID_PLAYER_ID) name = "Nobody";
	else GetPlayerName(i, name, 64);
	return name;
}

stock CheckRangeOil(playerid) {
	for(new i = 0; i < SZ: Pst_Oil; i ++) {
		if(IsPlayerInRangeOfPoint(playerid, 6, Pst_Oil[i][0],Pst_Oil[i][1],Pst_Oil[i][2])) {
			return i;
		}
	}
	return -1;
}

FRtime:!StartOccupy(playerid, i) {
	new ran = 1+random(15);
	if(IsPlayerInRangeOfPoint(playerid, 10, Pst_Oil[i][0],Pst_Oil[i][1],Pst_Oil[i][2])) {
		if(OilInfo[i][o_health] - ran > 0) {
			OilInfo[i][o_health] -= ran; 
		}
		else { // <
			SetOilRespawn(i, 30); // 90 giay khai thac 
			KillTimer(GetPVarInt(playerid, "PlayerOccupy"));
			printf("PVariable :%d", GetPVarInt(playerid, "PlayerOccupy"));

			new str[128], rand = 1 + random(3); // 1 dầu
			GiveDau(playerid, rand);
			format(str, 128, "[{ff0000}!{ffffff}] Ban da khai thac duoc %dL dau tho - Hay den vi tri tren ban do de che bien dau ( Cham do tren Radar )", rand);
			SendClientMessage(playerid, COLOR_WHITE, str);
			SetPlayerCheckpoint(playerid, 2624.7546,-2202.6233,13.5469, 5.0);
			SetPVarInt(playerid, "OccupyID", -1); 
		}
	}
	else {
		OilInfo[i][o_respawn] = gettime() + 60;
		OilInfo[i][o_occupyid] = INVALID_PLAYER_ID;
		KillTimer(GetPVarInt(playerid, "PlayerOccupy"));
		SetPVarInt(playerid, "OccupyID", -1); 
		SendClientMessage(playerid, -1, "Ban da khong khai thac thanh cong vi di qua xa khu vuc khai thac");
	}
	UpdateOilInfo(i);
	return 1;
}

CMD:khaithac(playerid) {
	if(GetPVarInt(playerid, "OccupyID") != -1) return 1;
	new i = CheckRangeOil(playerid);
	if(PlayerInfo[playerid][pDau] >= 20) return SendClientMessage(playerid, -1, "Ban da khai thac du so luong dau hay di ban truoc khi khai thac tiep tuc");
	if(i == -1) {
		SendClientMessage(playerid, COLOR_GREY, "Ban khong the khai thac dau o khu vuc nay");
	}
	else {
		new str[128];
		if(OilInfo[i][o_occupyid] != INVALID_PLAYER_ID) {
			format(str, 128, "Khu vuc nay dang duoc khai thac boi nguoi choi %s - Hay tim khu vuc khac", GetoNameEx(OilInfo[i][o_occupyid]));
			SendClientMessage(playerid, COLOR_GREY, str);
		}
		else {
			if(OilInfo[i][o_respawn] > gettime()) {
				format(str, 128, "Ban can phai doi %d giay nua moi co the khai thac dau o khu vuc nay", OilInfo[i][o_respawn] - gettime());
				SendClientMessage(playerid, -1, str);
			}
			else {
				OilInfo[i][o_occupyid] = playerid;
				SetPVarInt(playerid, "OccupyID", i);
				SendClientMessage(playerid, COLOR_LIGHTBLUE, "* Ban hien dang khai thac khu vuc nay - Vui long khong di xa qua 10.0M");
				SetPVarInt(playerid, "PlayerOccupy", SetTimerEx("StartOccupy", 5000, true, "dd", playerid, i));
				//printf("PVariable :%d", GetPVarInt(playerid, "PlayerOccupy"));
				UpdateOilInfo(i);
			}
		}
	}
	return 1;
}  
forward GiveDau(playerid,value);
public GiveDau(playerid,value){
	new query[128];
	PlayerInfo[playerid][pDau] += value;
	format(query, sizeof(query), "UPDATE accounts SET `Dau` =%d WHERE `id` = %d", PlayerInfo[playerid][pDau], GetPlayerSQLId(playerid));
	mysql_function_query(MainPipeline, query, false, "OnQueryFinish", "ii", SENDDATA_THREAD, playerid);
	return 1;
}
