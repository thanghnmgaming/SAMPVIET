//Giao Trai Cay
new DaLayTraiCay[MAX_PLAYERS];

//Giao Trai Cay
CMD:laytraicay(playerid, params[])
{
	if(PlayerInfo[playerid][pSLGiaoTraiCay] != 30)
	{
	    if (IsPlayerInRangeOfPoint(playerid,3.0,-2513.2788,-35.8120,25.6172))
		{
		    if(PlayerInfo[playerid][pCash] >= 0)
		    {
		        if(DaLayTraiCay[playerid] == 0)
		        {
			        ApplyAnimation(playerid, "BOMBER", "BOM_Plant",4.0,0,0,0,0,0,1);
					SetPlayerAttachedObject(playerid, ATTACH_INDEX1, 1271, 1, 0, -0.333999, 0, 0, 0, 0, 0.656, 0.562999, 0.703999, 0xFF00FF00);

					new str[1280];
					format(str, sizeof(str), "%s da lay mot thung trai cay.", GetPlayerNameEx(playerid));
					ProxDetector(30.0, playerid, str, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
				    SendClientMessage(playerid,COLOR_YELLOW,"Ban hay giao den dia diem duoc danh dau tren Radar Map");

				    PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
					SetPlayerCheckpoint(playerid, -1790.3539,1429.1788,7.1875, 3.0);
		            SetPVarInt(playerid, "GiaoTraiCay_", 1);

		            DaLayTraiCay[playerid] = 1;
	            }else SendClientMessage(playerid,COLOR_GREY, "Ban khong the lay tiep tuc, hay giao thung hang nay xong roi tiep tuc cong viec.");
		        //____________________________________________________________________--
		    }else SendClientMessage(playerid,COLOR_GREY, "Ban khong du $ de lay mot thung trai cay.");
		}else SendClientMessage(playerid,COLOR_GREY, "Ban khong o noi lay trai cay.");
	}else SendClientMessage(playerid,COLOR_GREY, "Ban da dat gioi han giao trai cay trong hom nay 30 lan.");
	return 1;
}

CMD:killcheckpoint
	SetPVarInt(playerid, "GiaoTraiCay_", 0);
    DeletePVar(playerid, "GiaoTraiCay_");
    DaLayTraiCay[playerid] = 0;
    
hook OnPlayerDisconnect
SetPVarInt(playerid, "GiaoTraiCay_", 0);
    DeletePVar(playerid, "GiaoTraiCay_");
	DaLayTraiCay[playerid] = 0;

hook OnPlayerDeath
SetPVarInt(playerid, "GiaoTraiCay_", 0);
    DeletePVar(playerid, "GiaoTraiCay_");
	DaLayTraiCay[playerid] = 0;

hook OnPlayerEnterCheckpoint
if(GetPVarInt(playerid, "GiaoTraiCay_") == 1)
    {
        if(IsPlayerInRangeOfPoint(playerid, 5.0,-1790.3539,1429.1788,7.1875))
		{
	        DisablePlayerCheckpoint(playerid);

	        SetPVarInt(playerid, "GiaoTraiCay_", 0);
	        DeletePVar(playerid, "GiaoTraiCay_");

	        DaLayTraiCay[playerid] = 0;

			ApplyAnimation(playerid, "BOMBER", "BOM_Plant",4.0,0,0,0,0,0,1);
	        RemovePlayerAttachedObject(playerid, ATTACH_INDEX1);
			SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

			new money = 25000+random(1);
			PlayerInfo[playerid][pCash] += money;

			PlayerInfo[playerid][pSLGiaoTraiCay] += 1;

			new string[1280];
			format(string, sizeof(string), "Ban da giao thanh cong mot thung trai cay , va nhan duoc %d", money);
			SendClientMessage(playerid, COLOR_YELLOW, string);
	        return 1;
		}else SendClientMessage(playerid,COLOR_YELLOW, " loi cong viec rui . bug nua admin banned ");
    }
    
case LOADUSERDATA_THREAD:
cache_get_field_content(row,  "SLGiaoTraiCay", szResult, MainPipeline); PlayerInfo[extraid][pSLGiaoTraiCay] = strval(szResult);

stock g_mysql_SaveAccount
SavePlayerInteger(query, GetPlayerSQLId(playerid), "SLGiaoTraiCay", PlayerInfo[playerid][pSLGiaoTraiCay]);

pSLGiaoTraiCay,

// GIAO TRAI CAY
 	CreateDynamicPickup(1239, 23, -2520.9775,-22.5278,25.6172); // XIN VIEC GIAO TRAI CAY
 	CreateDynamicPickup(1239, 23, -2513.2788,-35.8120,25.6172); // LAY TRAI CAY
 
 // GIAO TRAI CAY
	CreateDynamic3DTextLabel("{00ff00}CONG VIEC GIAO TRAI CAY{FFFFFF}\nNeu ban muon nhan cong viec nay su dung {00ffff}/xinviec{ffffff}\nSu dung {00ffff}/laytraicay{ffffff} de bat dau cong viec.",COLOR_YELLOW,-2520.9775,-22.5278,25.6172,30.0); // XIN VIEC
	CreateDynamic3DTextLabel("Su dung {00ffff}/laytraicay{ffffff} de bat dau cong viec.",COLOR_YELLOW,-2513.2788,-35.8120,25.6172,30.0); // XIN VIEC
	
if(dialogid == CONGVIEC_7)
	{
		if(response)
		{
			if(PlayerInfo[playerid][pJob] == 0 || PlayerInfo[playerid][pJob] == 0)
			{
			    PlayerInfo[playerid][pJob] = 26;
			    SendClientMessage(playerid, COLOR_LIGHTGREEN, "Ban da nhan duoc cong viec (( Giao Trai Cay )).");
			    return 1;
			}else SendClientMessage(playerid, -1, "Ban hien tai dang nhan mot cong viec nao do, vui long (( /quitjob )) de nhan cong viec nay.");
		}
	}
	
else if (IsPlayerInRangeOfPoint(playerid,3.0, -2520.9775,-22.5278,25.6172)) {
			new str[2460], str1[1280], str2[1280], str3[1280], str4[1280], name[1280];
		    format(str1, sizeof(str), "Chao ban (( %s )) , gioi thieu cong viec.", GetPlayerNameEx(playerid));
		    format(str2, sizeof(str), "   + TEN CONG VIEC : Giao Trai Cay.");
		    format(str3, sizeof(str), "   + Muc luong : Tuy Thuoc Sieng Nang.");
		    format(str4, sizeof(str), "-> Neu ban muon nhan cong viec nay, vui long nhan dong y.");
		    format(str, sizeof(str), "%s\n\n%s\n\n%s\n\n%s", str1,str2,str3,str4);
		    format(name, sizeof(name), "HE THONG XIN VIEC");
			ShowPlayerDialog(playerid, CONGVIEC_7, DIALOG_STYLE_MSGBOX, name, str, "Dong y", "Huy Bo");
		}

#define     	ATTACHMENT_INDEX    				(4)
#define     	ATTACH_INDEX    					(3)
#define         ATTACH_INDEX1                       (7)
#define         CONGVIEC_7                     (6044)
