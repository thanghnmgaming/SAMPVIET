#include <YSI\y_hooks>

#define         Type_NguCoc1				(19837)
#define         Type_NguCoc2				(631)
#define         Type_BiNgo1					(802)
#define         Type_BiNgo2					(19320)

forward Float:GetDistanceBetweenPoints2(Float:x1, Float:y1, Float:z1, Float:x2, Float:y2, Float:z2);
stock Float:GetDistanceBetweenPoints2(Float:x1, Float:y1, Float:z1, Float:x2, Float:y2, Float:z2) {
    return floatsqroot(floatpower(x1 - x2, 2) + floatpower(y1 - y2, 2) + floatpower(z1 - z2, 2));
}
CreateCTfarm(i,Float:x,Float:y,Float:z)
{
    DATA_CT[i][ctobj] = CreateDynamicObject(19837, -2000, -2000-i, -10, 0.000000, 0.000000, 0.000000 ,.streamdistance = 30);
	DATA_CT[i][ct_text] = CreateDynamic3DTextLabel("",COLOR_YELLOW,-2000, -2000-i, -10, 7,.worldid = 1, .interiorid = 1);
	if(DATA_CT[i][ctow] > 0)
	{
	    SetDynamicObjectPos(DATA_CT[i][ctobj], x, y, z);
	    if(IsValidDynamic3DTextLabel(DATA_CT[i][ct_text]))
		{
			DestroyDynamic3DTextLabel(DATA_CT[i][ct_text]);
			DATA_CT[i][ct_text] = CreateDynamic3DTextLabel("",COLOR_YELLOW,x, y, z+1, 10,.worldid = 0, .interiorid = 0);
		}
		if(DATA_CT[i][cttt] == 4)
		{
		    DATA_CT[i][ctactor] = CreateActor(162, x, y, z+1, random(360));
		    ApplyActorAnimation(DATA_CT[i][ctactor], "BOMBER", "BOM_Plant", 4.1, 1, 0, 0, 0, 0);

		}
		if(DATA_CT[i][ctmodel] == Type_NguCoc2)
		{
		    Streamer_SetIntData(STREAMER_TYPE_OBJECT, DATA_CT[i][ctobj], E_STREAMER_MODEL_ID, DATA_CT[i][ctmodel]);
		}
		if(DATA_CT[i][ctmodel] == Type_NguCoc1)
		{
		    Streamer_SetIntData(STREAMER_TYPE_OBJECT, DATA_CT[i][ctobj], E_STREAMER_MODEL_ID, DATA_CT[i][ctmodel]);
		}
		if(DATA_CT[i][ctmodel] == 19833)
		{
		    Streamer_SetIntData(STREAMER_TYPE_OBJECT, DATA_CT[i][ctobj], E_STREAMER_MODEL_ID, DATA_CT[i][ctmodel]);
		    SetDynamicObjectMaterial(DATA_CT[i][ctobj], 0, 10101, "2notherbuildsfe", "ws_rooftarmac1", 0);
		}
		if(DATA_CT[i][ctmodel] == 19834)
		{
		    Streamer_SetIntData(STREAMER_TYPE_OBJECT, DATA_CT[i][ctobj], E_STREAMER_MODEL_ID, 19833);
		}
		if(DATA_CT[i][ctmodel] == Type_BiNgo1)
		{
		    Streamer_SetIntData(STREAMER_TYPE_OBJECT, DATA_CT[i][ctobj], E_STREAMER_MODEL_ID, Type_BiNgo1);
		}
		if(DATA_CT[i][ctmodel] == Type_BiNgo2)
		{
		    Streamer_SetIntData(STREAMER_TYPE_OBJECT, DATA_CT[i][ctobj], E_STREAMER_MODEL_ID, Type_BiNgo2);
		}
	}
}
stock Float:Angle2D(Float:PointA[], Float:PointB[])
{
	new bool:A_LS_B[2], Float:Dist[2], Float:Angle;

	for (new i = 0; i < 2; i++)
	{
	    A_LS_B[i] = PointA[i] < PointB[i];
	    Dist[i] = A_LS_B[i] ? PointB[i] - PointA[i] : PointA[i] - PointB[i];
	}

	Angle = atan2(Dist[1],Dist[0]);
	Angle = A_LS_B[0] ? 270.0 + Angle : 90.0 - Angle;
	Angle = A_LS_B[1] ? Angle : 180.0 - Angle;

	return Angle;
}
stock LoadCTFarms()
{
	printf("[LoadCTFarm] Loading data from database...");
	mysql_function_query(MainPipeline, "SELECT * FROM `CTFarm`", true, "OnLoadCTFarm", "");
}
stock SaveCTFarms()
{
	for(new i = 1; i < 1000; i++)
	{
		SaveCTFarm(i);
	}
	return 1;
}
stock SaveCTFarm(id)
{
    new string[1024];
    new Float:ct_x,Float:ct_y,Float:ct_z;
	GetDynamicObjectPos(DATA_CT[id][ctobj],ct_x,ct_y,ct_z);
	format(string, sizeof(string), "UPDATE `CTFarm` SET \
		`ctow`=%d, \
		`cttime`=%d, \
		`cttt`=%d, \
		`ctkg`=%d, \
		`ctx`=%f, \
		`cty`=%f, \
		`ctz`=%f, \
		`ctwater`=%d, \
		`Model`=%d, \
		`ctdoi`=%d \
		 WHERE `id` = %d",
		DATA_CT[id][ctow],
		DATA_CT[id][cttime],
		DATA_CT[id][cttt],
		DATA_CT[id][ctkg],
		ct_x,
		ct_y,
		ct_z,
		DATA_CT[id][ctwater],
		DATA_CT[id][ctmodel],
		DATA_CT[id][ctdoi],
		id+1
	);
	mysql_function_query(MainPipeline, string, false, "OnQueryFinish", "i", SENDDATA_THREAD);

	return 0;
}
stock GetZoneFarm(playerid)
{
    new Float:x, Float:y, Float:z;
	GetPlayerPos(playerid, x, y, z);
	if( x > -1214.9514 && x < -1137.2058 && y > -1220.1096 && y < -1152.0337 && z < 130)
	{
	   // SendClientMessageEx(playerid, COLOR_CYAN, "good");
        return 1;
	}
	else
	{
	    SendClientMessageEx(playerid, COLOR_CYAN, "Dia diem nay khong thich hop");
		return 0;
	}
}
GetPosCT(playerid)
{
	new a;
    new Float:x, Float:y, Float:z;
    for(new i = 1; i < 1000; i++)
	{
	    GetDynamicObjectPos(DATA_CT[i][ctobj],x,y,z);
    	if(IsPlayerInRangeOfPoint(playerid, 3, x,y,z))
    	{
    	    a = a + i;
    	}
	}
	if(a > 0)
	{
	    SendClientMessageEx(playerid, COLOR_CYAN, "Khoang cach trong cay qua gan");
		return 0;
	}
	if(a == 0) return 1;
	return 1;
}
stock GetCTFarm()
{
    for(new i = 1; i < 1000; i++)
	{
	    if(DATA_CT[i][ctow] == 0)
	    {
			return i;
	    }
	}
	return 0;
}
stock GetCT(playerid,type)
{
	new ct;
    for(new i = 1; i < 1000; i++)
	{
	    if(DATA_CT[i][ctow] == PlayerInfo[playerid][pId])
	    {
			if(type == 1)
			{
				if(DATA_CT[i][ctmodel] != 19833 && DATA_CT[i][ctmodel] != 19834) ct = ct + 1;
			}
			if(type == 2)
			{
				if(DATA_CT[i][ctmodel] == 19833 || DATA_CT[i][ctmodel] == 19834) ct = ct + 1;
			}
	    }
	}
	return ct;
}
stock CreatePFarm(playerid,slot,model)
{
    new ct = GetCTFarm(),Float:x, Float:y, Float:z;
    GetPlayerPos(playerid, x, y, z);
    if(ct == 0) return SendClientMessageEx(playerid, COLOR_CYAN, "khu dat nay da qua tai");
    else
    {
        if(PlayerInfo[playerid][pnumberb][slot] == 1)
        {
	        if(GetPosCT(playerid))
	    	{
	    	    DATA_CT[ct][ctow] = PlayerInfo[playerid][pId];
	    	    DATA_CT[ct][ctwater] = 10;
	    	    DATA_CT[ct][cttime] = 485;
	    	    DATA_CT[ct][ctkg] = 10;
	    	    DATA_CT[ct][ctdoi] = 50;
	    	    PlayerInfo[playerid][pnameb][slot] = 0;
            	PlayerInfo[playerid][pnumberb][slot] = 0;
	    	    SetDynamicObjectPos(DATA_CT[ct][ctobj], x+1, y, z-1);
	    	    SetDynamicObjectRot(DATA_CT[ct][ctobj], 0.0, 0.0, random(360));
	    	    if(model == 19833)
				{
				    DATA_CT[ct][cttt] = 6;
				    DATA_CT[ct][ctmodel] = 19833;
				    Streamer_SetIntData(STREAMER_TYPE_OBJECT, DATA_CT[ct][ctobj], E_STREAMER_MODEL_ID, 19833);
					SetDynamicObjectMaterial(DATA_CT[ct][ctobj], 0, 10101, "2notherbuildsfe", "ws_rooftarmac1", 0);
				}
				if(model == 19834)
				{
				    DATA_CT[ct][cttt] = 6;
				    DATA_CT[ct][ctmodel] = 19834;
				    Streamer_SetIntData(STREAMER_TYPE_OBJECT, DATA_CT[ct][ctobj], E_STREAMER_MODEL_ID, 19833);
				}
	    	    if(IsValidDynamic3DTextLabel(DATA_CT[ct][ct_text]))
				{
					DestroyDynamic3DTextLabel(DATA_CT[ct][ct_text]);
					DATA_CT[ct][ct_text] = CreateDynamic3DTextLabel("",COLOR_YELLOW,x+1, y, z, 10,.worldid = 0, .interiorid = 0);
				}
			}
    	}
    	if(PlayerInfo[playerid][pnumberb][slot] > 1)
        {
    	    if(GetPosCT(playerid))
    	    {
	    	    DATA_CT[ct][ctow] = PlayerInfo[playerid][pId];
	    	    DATA_CT[ct][ctwater] = 10;
	    	    DATA_CT[ct][cttime] = 485;
	    	    DATA_CT[ct][ctkg] = 10;
	    	    DATA_CT[ct][ctdoi] = 50;
	        	PlayerInfo[playerid][pnumberb][slot] -= 1;
	    	    SetDynamicObjectPos(DATA_CT[ct][ctobj], x+1, y, z-1);
	    	    SetDynamicObjectRot(DATA_CT[ct][ctobj], 0.0, 0.0, random(360));
	    	    if(model == 19833)
				{
				    DATA_CT[ct][cttt] = 6;
				    DATA_CT[ct][ctmodel] = 19833;
				    Streamer_SetIntData(STREAMER_TYPE_OBJECT, DATA_CT[ct][ctobj], E_STREAMER_MODEL_ID, 19833);
					SetDynamicObjectMaterial(DATA_CT[ct][ctobj], 0, 10101, "2notherbuildsfe", "ws_rooftarmac1", 0);
				}
				if(model == 19834)
				{
				    DATA_CT[ct][cttt] = 6;
				    DATA_CT[ct][ctmodel] = 19834;
				    Streamer_SetIntData(STREAMER_TYPE_OBJECT, DATA_CT[ct][ctobj], E_STREAMER_MODEL_ID, 19833);
				}
	    	    if(IsValidDynamic3DTextLabel(DATA_CT[ct][ct_text]))
				{
					DestroyDynamic3DTextLabel(DATA_CT[ct][ct_text]);
					DATA_CT[ct][ct_text] = CreateDynamic3DTextLabel("",COLOR_YELLOW,x+1, y, z, 10,.worldid = 0, .interiorid = 0);
				}
			}
        }
    }
	return 1;
}
stock CreateFarm(playerid,type)
{
    new Float:x, Float:y, Float:z,a;
	GetPlayerPos(playerid, x, y, z);
    if(type == Type_NguCoc1) a = CheckItemBL(playerid,5);
    if(type == Type_BiNgo1) a = CheckItemBL(playerid,14);
    new ct = GetCTFarm();
    if(ct == 0) return SendClientMessageEx(playerid, COLOR_CYAN, "khu dat nay da trong qua nhieu cay");
    if(a == 0) return SendClientMessageEx(playerid, COLOR_CYAN, "Ban da het hat giong, hay mua them hat giong tai npc");
    else if(PlayerInfo[playerid][pnumberb][a] == 1)
    {
        if(GetPosCT(playerid))
	    {
            PlayerInfo[playerid][pnameb][a] = 0;
            PlayerInfo[playerid][pnumberb][a] = 0;
            SetDynamicObjectPos(DATA_CT[ct][ctobj], x, y, z-1);
            DATA_CT[ct][ctow] = PlayerInfo[playerid][pId];
            DATA_CT[ct][cttime] = 420;//420
            DATA_CT[ct][cttt] = 1;
            DATA_CT[ct][ctwater] = 5;
            DATA_CT[ct][ctmodel] = type;
            ApplyAnimation(playerid, "BOMBER", "BOM_Plant", 4.1, 0, 1, 1, 0, 0, 1);
            Streamer_SetIntData(STREAMER_TYPE_OBJECT, DATA_CT[ct][ctobj], E_STREAMER_MODEL_ID, DATA_CT[ct][ctmodel]);
            if(IsValidDynamic3DTextLabel(DATA_CT[ct][ct_text]))
			{
				DestroyDynamic3DTextLabel(DATA_CT[ct][ct_text]);
				DATA_CT[ct][ct_text] = CreateDynamic3DTextLabel("",COLOR_YELLOW,x, y, z, 10,.worldid = 0, .interiorid = 0);
			}
			return 1;
        }
    }
    else if(PlayerInfo[playerid][pnumberb][a] > 1)
    {
        if(GetPosCT(playerid))
	    {
            PlayerInfo[playerid][pnumberb][a] -= 1;
            SetDynamicObjectPos(DATA_CT[ct][ctobj], x, y, z-1);
            DATA_CT[ct][ctow] = PlayerInfo[playerid][pId];
            DATA_CT[ct][cttime] = 420;
            DATA_CT[ct][cttt] = 1;
            DATA_CT[ct][ctwater] = 5;
            DATA_CT[ct][ctmodel] = type;
            ApplyAnimation(playerid, "BOMBER", "BOM_Plant", 4.1, 0, 1, 1, 0, 0, 1);
            CreateDynamicObject(DATA_CT[ct][ctmodel], x, y, z-1, 0.000000, 0.000000, 0.000000 ,.streamdistance = 30);
           	//Streamer_SetIntData(STREAMER_TYPE_OBJECT, DATA_CT[ct][ctobj], E_STREAMER_MODEL_ID, DATA_CT[ct][ctmodel]);
			if(!IsValidDynamic3DTextLabel(DATA_CT[ct][ct_text]))
			{
				DestroyDynamic3DTextLabel(DATA_CT[ct][ct_text]);
				DATA_CT[ct][ct_text] = CreateDynamic3DTextLabel("",COLOR_YELLOW,x, y, z, 10,.worldid = 0, .interiorid = 0);
			}
			return 1;
        }
    }
    return 1;
}

CMD:jobnd(playerid)
{
	SetPlayerSkin(playerid, 158);
	GiveItemBL(playerid,5,5,3000);
	return 1;
}

format_time(giay)
{
	new str[16];
	switch(giay)
	{
		case 0..59: format(str,64,"%d",giay);
		case 60..119: format(str,64,"1:%d",giay-60);
		case 120..179: format(str,64,"2:%d",giay-120);
		case 180..239: format(str,64,"3:%d",giay-180);
		case 240..299: format(str,64,"4:%d",giay-240);
		case 300..359: format(str,64,"5:%d",giay-300);
		case 360..419: format(str,64,"6:%d",giay-360);
		case 420..479: format(str,64,"7:%d",giay-420);
		case 480..539: format(str,64,"8:%d",giay-480);
		case 540..599: format(str,64,"9:%d",giay-540);
		case 600..659: format(str,64,"10:%d",giay-600);
		case 660..719: format(str,64,"11:%d",giay-660);
		case 720..779: format(str,64,"12:%d",giay-720);
		case 780..839: format(str,64,"13:%d",giay-780);
		case 840..899: format(str,64,"14:%d",giay-840);
		case 900..959: format(str,64,"15:%d",giay-900);
		case 1060..1119: format(str,64,"16:%d",giay-1060);
		case 1120..1179: format(str,64,"17:%d",giay-1120);
		case 1180..1239: format(str,64,"18:%d",giay-1180);
		case 1240..1299: format(str,64,"19:%d",giay-1240);
		case 1300..1359: format(str,64,"20:%d",giay-1300);
	}
	return str;
}
stock DestroyCT(i)
{
    for(new ct = 1; ct < 1000; ct++)
	{
	    if(DATA_CT[ct][cteat] == i)
	    {
	        DATA_CT[ct][cteat] = 0;
	    }
	}
	if(DATA_CT[i][cttt] == 4)
	{
	    DestroyActor(DATA_CT[i][ctactor]);
	}
    DATA_CT[i][ctow] = 0;
    DATA_CT[i][cttime] = 0;
    DATA_CT[i][cttt] = 0;
    DATA_CT[i][ctkg] = 0;
    DATA_CT[i][ctwater] = 0;
    DATA_CT[i][ctmodel] = 0;
    DATA_CT[i][ctdoi] = 0;
    DATA_CT[i][cteat] = 0;
    if(IsValidDynamicObject(DATA_CT[i][ctobj])) DestroyDynamicObject(DATA_CT[i][ctobj]);
	if(IsValidDynamic3DTextLabel(DATA_CT[i][ct_text])) DestroyDynamic3DTextLabel(DATA_CT[i][ct_text]);
	
	DATA_CT[i][ctobj] = CreateDynamicObject(19837, -2000, -2000-i, -10, 0.000000, 0.000000, 0.000000 ,.streamdistance = 30);
	
	DATA_CT[i][ct_text] = CreateDynamic3DTextLabel("",COLOR_YELLOW,-2000, -2000-i, -10, 7,.worldid = 1, .interiorid = 1);
}
CMD:tuoinuoc(playerid, params[])
{
    new Float:x, Float:y, Float:z;
	GetPlayerPos(playerid, x, y, z);
    if( x > -1214.9514 && x < -1137.2058 && y > -1220.1096 && y < -1152.0337 && z < 130)
    {
        if(IsPlayerInAnyVehicle(playerid)) return SendClientMessageEx(playerid, COLOR_GRAD1, "Ban khong the lam dieu nay khi dang ben trong xe");
		if(GetPlayerSkin(playerid) != 158) return SendClientMessageEx(playerid, COLOR_CYAN, "Ban can phai thay do nong dan");
        new Float:ct_x, Float:ct_y, Float:ct_z;
        for(new i = 1; i < 1000; i++)
        {
            GetDynamicObjectPos(DATA_CT[i][ctobj],ct_x,ct_y,ct_z);
        	if(DATA_CT[i][ctwater] != 0 && IsPlayerInRangeOfPoint(playerid, 2, ct_x,ct_y,ct_z) && DATA_CT[i][ctwater] != 10 && GetPVarInt(playerid,"binhnuoc") > 0)
			{
			    DATA_CT[i][ctwater] = 10;
			    ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.0, 0, 0, 0, 0, 0, 1);
			    return 1;
	    	}
	    }
	}
	return 1;
}
CMD:gieohat(playerid, params[])
{
	if(GetZoneFarm(playerid))
	{
	    new GioiHan;
	    switch(PlayerInfo[playerid][pFarmSkill])
		{
		    case 0..1000: GioiHan = 5;
		    case 1001..2500: GioiHan = 6;
		    default: GioiHan = 7;
		}
		if(GetCT(playerid,1) == GioiHan) return SendClientMessageEx(playerid, COLOR_CYAN, "Ban da dat gioi han cay trong cho phep");
	    else if(GetPlayerSkin(playerid) != 158)
		{
		    SendClientMessageEx(playerid, COLOR_CYAN, "Ban can phai thay do nong dan moi co the gieo hat");
		}
		else
		{
		    ShowPlayerDialog(playerid, Dialog_Farm2, DIALOG_STYLE_LIST, "{ff0000}Lua Chon Hat Giong","Ngu Coc\nBi Ngo", "Gieo", "Dong");
		    //CreateFarm(playerid);
		}
	}
	return 1;
}
task UDT_CT[1000]()
{
	new string[256], Float:ct_x, Float:ct_y, Float:ct_z, sct[64];
    for(new i = 1; i < 1000; i++)
    {
        switch(DATA_CT[i][cttt])
        {
			case 1: sct = "{1bd521}Dang phat trien";
			case 2: sct = "{d72222}Co the thu hoach";
			case 3: sct = "{b6901d}Dang bi sau pha hoai";
			case 4: sct = "{b6901d}Dang bi trom";
			case 5: sct = "{aff411}Duoc Bao Ve";
			case 6: sct = "{1bd521}Dang phat trien";
			case 7: sct = "{d72222}Lay Sua Bo";
			case 8: sct = "{df1b1b}Dang Bi ia Chay";
			case 9: sct = "{9e3eed}Lay Phan Bo";
			case 10: sct = "{d72222}Bo Sap Chet";
        }
        if(DATA_CT[i][ctow] > 0 && DATA_CT[i][cttime] == 0 && DATA_CT[i][cttt] < 6)
        {
            if(DATA_CT[i][cttt] == 5 || DATA_CT[i][ctmodel] == Type_NguCoc2)
            {
                GetDynamicObjectPos(DATA_CT[i][ctobj],ct_x,ct_y,ct_z);
                SetDynamicObjectPos(DATA_CT[i][ctobj],ct_x,ct_y,ct_z+0.5);
            }
            if(DATA_CT[i][cttt] == 4)
            {
                DestroyActor(DATA_CT[i][ctactor]);
            }
            DATA_CT[i][cttt] = 2;
            DATA_CT[i][cttime] = 120;
            if(DATA_CT[i][ctmodel] == Type_NguCoc1)
            {
                DATA_CT[i][ctmodel] = Type_NguCoc2;
            }
            if(DATA_CT[i][ctmodel] == Type_BiNgo1)
            {
                DATA_CT[i][ctmodel] = Type_BiNgo2;
                GetDynamicObjectPos(DATA_CT[i][ctobj],ct_x,ct_y,ct_z);
                SetDynamicObjectPos(DATA_CT[i][ctobj],ct_x,ct_y,ct_z+0.4);
            }
            Streamer_SetIntData(STREAMER_TYPE_OBJECT, DATA_CT[i][ctobj], E_STREAMER_MODEL_ID, DATA_CT[i][ctmodel]);
        }

		if(DATA_CT[i][ctow] > 0 && DATA_CT[i][cttime] > 0)
    	{
    	    DATA_CT[i][cttime] -= 1;
    	    if(DATA_CT[i][cttt] == 1) DATA_CT[i][ctkg] = DATA_CT[i][ctkg] + random(2)+1;
    	    if(DATA_CT[i][cttt] == 3) DATA_CT[i][ctkg] = DATA_CT[i][ctkg] + 1;
    	    if(DATA_CT[i][cttt] == 4 && DATA_CT[i][ctkg] > 0) DATA_CT[i][ctkg] = DATA_CT[i][ctkg] - 1;
    	    if(DATA_CT[i][cttt] == 5) DATA_CT[i][ctkg] = DATA_CT[i][ctkg] + 2;
    	    if(DATA_CT[i][ctmodel] == Type_NguCoc1 || DATA_CT[i][ctmodel] == Type_NguCoc2)
            {
    	    	format(string,256,"{e9e55b}Ngu Coc\n%s\n{ffffff}Time: {e9e55b}%s\n{ffffff}San luong: {e9e55b}%d gam\n{ffffff}Nuoc: {e9e55b}[%d/10]",sct,format_time(DATA_CT[i][cttime]),DATA_CT[i][ctkg],DATA_CT[i][ctwater]);
    	    }
    	    if(DATA_CT[i][ctmodel] == Type_BiNgo1 || DATA_CT[i][ctmodel] == Type_BiNgo2)
            {
                format(string,256,"{e9e55b}Bi Ngo\n%s\n{ffffff}Time: {e9e55b}%s\n{ffffff}Nuoc: {e9e55b}[%d/10]",sct,format_time(DATA_CT[i][cttime]),DATA_CT[i][ctwater]);
            }
		}
		if(DATA_CT[i][cttt] == 6 || DATA_CT[i][cttt] == 7 || DATA_CT[i][cttt] == 8 || DATA_CT[i][cttt] == 9 || DATA_CT[i][cttt] == 10)
        {
		    if(DATA_CT[i][ctdoi] > 0)
		    {
		        DATA_CT[i][ctdoi] -= 1;
		        if(DATA_CT[i][ctdoi] == 0)
				{
					DestroyCT(i);
				}
		    }
            if(DATA_CT[i][ctmodel] == 19834) format(string,256,"{e9e55b}Bo Sua Ha Lan\n{ffffff}Kg: {e9e55b}%d\n%s\n{ffffff}Doi: {e9e55b}%d/100\n{ffffff}Nuoc: {e9e55b}[%d/10]",DATA_CT[i][ctkg],sct,DATA_CT[i][ctdoi],DATA_CT[i][ctwater]);
            if(DATA_CT[i][ctmodel] == 19833) format(string,256,"{e9e55b}Bo Kope\n{ffffff}Kg: {e9e55b}%d\n%s\n{ffffff}Doi: {e9e55b}%d/100\n{ffffff}Nuoc: {e9e55b}[%d/10]",DATA_CT[i][ctkg],sct,DATA_CT[i][ctdoi],DATA_CT[i][ctwater]);
        }
    	if(DATA_CT[i][cttt] < 5 && DATA_CT[i][cttt] != 2 && DATA_CT[i][cttt] == 1)
    	{
			if(DATA_CT[i][cttime] == 300 || DATA_CT[i][cttime] == 200)
			{
				switch(random(4))
				{
			    	case 0: DATA_CT[i][cttt] = 3;
			    	case 1: DATA_CT[i][cttt] = 4;
			    	case 2: DATA_CT[i][cttt] = 3;
			    	case 3: DATA_CT[i][cttt] = 4;
				}
			}
			if(DATA_CT[i][cttt] == 4)
			{
				GetDynamicObjectPos(DATA_CT[i][ctobj],ct_x,ct_y,ct_z);
				DATA_CT[i][ctactor] = CreateActor(162, ct_x,ct_y,ct_z+1, random(360));
				ApplyActorAnimation(DATA_CT[i][ctactor], "BOMBER", "BOM_Plant", 4.1, 1, 0, 0, 0, 0);
			}
    	}
    	if(DATA_CT[i][cttt] == 6 || DATA_CT[i][cttt] == 7 || DATA_CT[i][cttt] == 8 || DATA_CT[i][cttt] == 9)
		{
		    if(DATA_CT[i][cttime] <= 300)
		    {
		        DATA_CT[i][cttt] = 10;
		    }
		    if(DATA_CT[i][ctdoi] >= 99)
		    {
				if(DATA_CT[i][ctmodel] == 19833 && DATA_CT[i][ctkg] == 10)
				{
					DATA_CT[i][ctkg] = 20;
					DATA_CT[i][ctdoi] -= 50;
					DATA_CT[i][cttt] = 9;
				}
				else if(DATA_CT[i][ctmodel] == 19833 && DATA_CT[i][ctkg] == 20)
				{
					DATA_CT[i][ctkg] = 30;
					DATA_CT[i][ctdoi] -= 50;
					DATA_CT[i][cttt] = 8;
				}
				else if(DATA_CT[i][ctmodel] == 19833 && DATA_CT[i][ctkg] == 30)
				{
					DATA_CT[i][ctkg] = 40;
					DATA_CT[i][ctdoi] -= 50;
					DATA_CT[i][cttt] = 9;
				}
				else if(DATA_CT[i][ctmodel] == 19834 && DATA_CT[i][ctkg] == 10)
				{
					DATA_CT[i][ctkg] = 13;
					DATA_CT[i][ctdoi] -= 50;
					DATA_CT[i][cttt] = 7;
				}
				else if(DATA_CT[i][ctmodel] == 19834 && DATA_CT[i][ctkg] == 13)
				{
					DATA_CT[i][ctkg] = 15;
					DATA_CT[i][ctdoi] -= 50;
					DATA_CT[i][cttt] = 8;
				}
				else if(DATA_CT[i][ctmodel] == 19834 && DATA_CT[i][ctkg] == 15)
				{
					DATA_CT[i][ctkg] = 20;
					DATA_CT[i][ctdoi] -= 50;
					DATA_CT[i][cttt] = 7;
				}
		    }
		    if(DATA_CT[i][ctdoi] < 100 && DATA_CT[i][cttime] > 300)
		    {
 	        	new Float:pos[3],Float:ppos[3];
		        for(new ct = 1; ct < 1000; ct++)
	    		{
	    	    	if(DATA_CT[i][ctow] == DATA_CT[ct][ctow] && DATA_CT[ct][cttt] < 6 && DATA_CT[ct][ctkg] >= 10 && DATA_CT[i][cteat] == 0 && ct != i && DATA_CT[i][cteat] == 0 && DATA_CT[ct][ctmodel] != Type_BiNgo1 && DATA_CT[ct][ctmodel] != Type_BiNgo2)
	    	    	{
							DATA_CT[i][cteat] = ct;
							break;
	    	        }
	    	    }
	    	    new ab = DATA_CT[i][cteat];
	    	    GetDynamicObjectPos(DATA_CT[i][ctobj],pos[0],pos[1],pos[2]);
	    	    GetDynamicObjectPos(DATA_CT[ab][ctobj],ppos[0],ppos[1],ppos[2]);
	    	    if(GetDistanceBetweenPoints2(pos[0],pos[1],pos[2],ppos[0],ppos[1],ppos[2]) <= 1.7 && ab != 0 && DATA_CT[i][cttt] > 5)
	    	    {
	    	        if(IsDynamicObjectMoving(DATA_CT[i][ctobj]))
	    	        {
	    	    		StopDynamicObject(DATA_CT[i][ctobj]);
	    	    		if(IsValidDynamic3DTextLabel(DATA_CT[i][ct_text])) DestroyDynamic3DTextLabel(DATA_CT[i][ct_text]);
						DATA_CT[i][ct_text] = CreateDynamic3DTextLabel("",COLOR_YELLOW,pos[0],pos[1],pos[2]+1, 10,.worldid = 0, .interiorid = 0);
		            }
		            if(DATA_CT[ab][ctkg] >= 10)
		            {
		                DATA_CT[ab][ctkg] =  DATA_CT[ab][ctkg] - Random(2,5);
	          			DATA_CT[i][ctdoi] =  DATA_CT[i][ctdoi] + 2;//Random(1,3);
	          			if(DATA_CT[i][ctdoi] > 100) DATA_CT[i][ctdoi] = 100;
		            }
		            if(DATA_CT[ab][ctkg] < 10)
		            {
		                DATA_CT[i][cteat] = 0;
		            }
				}
	    	    if(GetDistanceBetweenPoints2(pos[0],pos[1],pos[2],ppos[0],ppos[1],ppos[2]) > 1.7 && ab != 0 && DATA_CT[i][cttt] > 5)
	    	    {
	    	        if(!IsDynamicObjectMoving(DATA_CT[i][ctobj])) {
    	    	        new Float:Angle = Angle2D(ppos, pos);
    	    	        SetDynamicObjectRot(DATA_CT[i][ctobj],0.0,0.0,Angle);
    	    	    	MoveDynamicObject(DATA_CT[i][ctobj],ppos[0],ppos[1],ppos[2],1,0.0,0.0,Angle);
    	    	    	if(IsValidDynamic3DTextLabel(DATA_CT[i][ct_text])) DestroyDynamic3DTextLabel(DATA_CT[i][ct_text]);
						DATA_CT[i][ct_text] = CreateDynamic3DTextLabel("",COLOR_YELLOW,-2000, -2000-i, -10, 7,.worldid = 1, .interiorid = 1);
		            }
				}
		    }
		}
    	if(DATA_CT[i][cttime] == 10 || DATA_CT[i][cttime] == 20 || DATA_CT[i][cttime] == 40 || DATA_CT[i][cttime] == 60 || DATA_CT[i][cttime] == 80 || DATA_CT[i][cttime] == 160 || DATA_CT[i][cttime] == 200 || DATA_CT[i][cttime] == 400 || DATA_CT[i][cttime] == 600 || DATA_CT[i][cttime] == 800 || DATA_CT[i][cttime] == 900)
    	{
	        if(DATA_CT[i][ctwater] > 0)
		    {
		        DATA_CT[i][ctwater] -= 1;
		    }
    	}
    	if(DATA_CT[i][ctow] > 0 && DATA_CT[i][cttime] > 0)
    	{
    	    UpdateDynamic3DTextLabelText(DATA_CT[i][ct_text],COLOR_YELLOW,string);
    	}
    	if(DATA_CT[i][ctow] > 0 && DATA_CT[i][ctwater] == 0)
    	{
    	    DestroyCT(i);
    	}
    	if(DATA_CT[i][ctow] > 0 && DATA_CT[i][cttt] == 10 && DATA_CT[i][cttime] == 0)
    	{
    	    DestroyCT(i);
    	}
    	if(DATA_CT[i][ctow] > 0 && DATA_CT[i][cttt] == 2 && DATA_CT[i][cttime] == 0)
    	{
    	    DestroyCT(i);
    	}
    }
    foreach(new playerid: Player)
	{
	    if(IsPlayerInRangeOfPoint(playerid, 200.0, -1145.4336,-1200.6641,129.2188))
		{
		    if(GetPVarInt(playerid,"MFarm") == 0) SetPVarInt(playerid,"MFarm",1);
			if(GetPVarInt(playerid,"MFarm") > 1)	SetPVarInt(playerid,"MFarm",GetPVarInt(playerid,"MFarm")-1);
			if(GetPVarInt(playerid,"MFarm") == 1)
			{
				PlayAudioStreamForPlayerEx(playerid,"http://sa-mp.pro/farm.mp3");
				SetPVarInt(playerid,"MFarm",600);
			}
		}
		if(!IsPlayerInRangeOfPoint(playerid, 200.0, -1145.4336,-1200.6641,129.2188))
		{
		    if(GetPVarInt(playerid,"MFarm") > 0)
		    {
		        StopAudioStreamForPlayerEx(playerid);
		        DeletePVar(playerid,"MFarm");
		    }
		}
	    if(GetPVarInt(playerid,"binhnuoc") > 0)
	    {
	        SetPVarInt(playerid,"binhnuoc",GetPVarInt(playerid,"binhnuoc")-1);
	        if(GetPVarInt(playerid,"binhnuoc") == 1)
	        {
	            DeletePVar(playerid,"binhnuoc");
	            RemovePlayerAttachedObject(playerid, 9);
	        }
	    }
	    if(GetPVarInt(playerid,"trusau") > 0)
	    {
	        SetPVarInt(playerid,"trusau",GetPVarInt(playerid,"trusau")-1);
	        if(GetPVarInt(playerid,"trusau") == 1)
	        {
	            DeletePVar(playerid,"trusau");
	            RemovePlayerAttachedObject(playerid, 9);
	            if(GetPVarInt(playerid,"binhnuoc") > 1) SetPlayerAttachedObject(playerid,9,19621,6,0,0,0,-10,-4,84,1.4,1.5,1.5);
	        }
     	}
     	for(new i = 1; i < 1000; i++)
        {
            if(DATA_CT[i][ctow] > 0 && DATA_CT[i][ctow] == PlayerInfo[playerid][pId])
            {
	    		GetDynamicObjectPos(DATA_CT[i][ctobj],ct_x,ct_y,ct_z);
	    		if(IsPlayerInRangeOfPoint(playerid, 2, ct_x,ct_y,ct_z)) GameTextForPlayer(playerid, "~r~!", 1200, 6);

	        }
	        if(DATA_CT[i][ctow] > 0 && DATA_CT[i][ctow] != PlayerInfo[playerid][pId])
            {
                GetDynamicObjectPos(DATA_CT[i][ctobj],ct_x,ct_y,ct_z);
	    		if(IsPlayerInRangeOfPoint(playerid, 2, ct_x,ct_y,ct_z)) GameTextForPlayer(playerid, "~w~!", 1200, 6);
            }
	    }
	}
}
hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    /*if(newkeys & KEY_SECONDARY_ATTACK)
    {
  		if(IsPlayerInRangeOfPoint(playerid, 200, -1173.42, -1185.10, 129.21))
  		{
        	cmd_balo(playerid,"");
		}
    }*/
    if(newkeys & KEY_FIRE)
	{
	    new Float:ppos[3],Float:pos[3];
		GetPlayerPos(playerid, ppos[0], ppos[1], ppos[2]);
	    if( ppos[0] > -1214.9514 && ppos[0] < -1137.2058 && ppos[1] > -1220.1096 && ppos[1] < -1152.0337 && ppos[2] < 130)
	    {
	    	for(new i = 1; i < 1000; i++)
		    {
		        GetDynamicObjectPos(DATA_CT[i][ctobj],pos[0],pos[1],pos[2]);
		        if(DATA_CT[i][cttt] == 4 && IsPlayerInRangeOfPoint(playerid, 1.5, pos[0],pos[1],pos[2]))
		        {
		            DATA_CT[i][cttt] = 1;
		            new Float:Angle = Angle2D(ppos, pos);
		            SetPlayerFacingAngle(playerid,Angle);
		            ApplyAnimation(playerid, "GYMNASIUM", "GYMshadowbox", 4.0, 0, 0, 0, 0, 0, 1);
		            new Float:Ang = Angle2D(pos, ppos);
		            SetActorFacingAngle(DATA_CT[i][ctactor],Ang);
		            ApplyActorAnimation(DATA_CT[i][ctactor], "GYMNASIUM", "gym_shadowbox", 4.1, 0, 0, 0, 0, 0);
	    	    	SetTimerEx("DeleteNPC", 3500, 0, "dd", playerid,i);
		    	    return 1;
		        }
		    }
  		}
	}
    if(newkeys & KEY_YES)
	{
	    if(IsPlayerInRangeOfPoint(playerid, 3.0, -1072.0260,-1259.2959,129.2188))
	    {
		    if(IsPlayerInAnyVehicle(playerid)) return SendClientMessageEx(playerid, COLOR_GRAD1, "Ban khong the lam dieu nay khi dang ben trong xe");
			if(GetPlayerSkin(playerid) != 158) return SendClientMessageEx(playerid, COLOR_CYAN, "Ban can phai thay do nong dan");
			else if(GetPVarInt(playerid,"binhnuoc") < 1)
			{
			    SetPlayerAttachedObject(playerid,9,19621,6,0,0,0,-10,-4,84,1.4,1.5,1.5);
			    SetPVarInt(playerid,"binhnuoc",120);
			    SendClientMessageEx(playerid, COLOR_CYAN, "Sau 2 phut binh nuoc se tu dong bien mat");
			    return 1;
			}
		}
	    new Float:x, Float:y, Float:z;
		GetPlayerPos(playerid, x, y, z);
	    if( x > -1214.9514 && x < -1137.2058 && y > -1220.1096 && y < -1152.0337 && z < 130)
	    {
	        if(IsPlayerInAnyVehicle(playerid)) return SendClientMessageEx(playerid, COLOR_GRAD1, "Ban khong the lam dieu nay khi dang ben trong xe");
			if(GetPlayerSkin(playerid) != 158) return SendClientMessageEx(playerid, COLOR_CYAN, "Ban can phai thay do nong dan");
	        new Float:ct_x, Float:ct_y, Float:ct_z;
	        for(new i = 1; i < 1000; i++)
            {
                GetDynamicObjectPos(DATA_CT[i][ctobj],ct_x,ct_y,ct_z);
		    	if(DATA_CT[i][cttt] == 2 && IsPlayerInRangeOfPoint(playerid, 2, ct_x,ct_y,ct_z) && DATA_CT[i][ctow] > 0 && DATA_CT[i][ctow] == PlayerInfo[playerid][pId])
		    	{
		    	    PlayerInfo[playerid][pFarmSkill] += 1;
		    	    if(DATA_CT[i][ctmodel] == Type_NguCoc2) GiveItemBL(playerid,8,DATA_CT[i][ctkg],0);
		    	    if(DATA_CT[i][ctmodel] == Type_BiNgo2) GiveItemBL(playerid,15,DATA_CT[i][ctkg],0);
                    DestroyCT(i);
		    	    ApplyAnimation(playerid, "BOMBER", "BOM_Plant", 4.1, 0, 1, 1, 0, 0, 1);
		    	    return 1;
		    	}
		    	if(DATA_CT[i][cttt] == 7 && IsPlayerInRangeOfPoint(playerid, 2, ct_x,ct_y,ct_z) && DATA_CT[i][ctow] > 0 && DATA_CT[i][ctow] == PlayerInfo[playerid][pId])
		    	{
		    	    PlayerInfo[playerid][pFarmSkill] += 1;
		    	    DATA_CT[i][cttt] = 6;
		    	    GiveItemBL(playerid,11,1,0);
		    	    ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.0, 0, 0, 0, 0, 0, 1);
		    	    return 1;
		    	}
		    	if(DATA_CT[i][cttt] == 9 && IsPlayerInRangeOfPoint(playerid, 2, ct_x,ct_y,ct_z) && DATA_CT[i][ctow] > 0 && DATA_CT[i][ctow] == PlayerInfo[playerid][pId])
		    	{
		    	    PlayerInfo[playerid][pFarmSkill] += 1;
		    	    DATA_CT[i][cttt] = 6;
		    	    GiveItemBL(playerid,7,1,0);
		    	    ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.0, 0, 0, 0, 0, 0, 1);
		    	    return 1;
		    	}
		    	if(DATA_CT[i][cttt] == 10 && IsPlayerInRangeOfPoint(playerid, 2, ct_x,ct_y,ct_z) && DATA_CT[i][ctow] > 0 && DATA_CT[i][ctow] == PlayerInfo[playerid][pId])
		    	{
		    	    PlayerInfo[playerid][pFarmSkill] += 1;
		    	    GiveItemBL(playerid,13,DATA_CT[i][ctkg],0);
		    	    ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.0, 0, 0, 0, 0, 0, 1);
		    	    DestroyCT(i);
		    	    return 1;
		    	}
		    }
		}
	}
	return 1;
}
hook OnGameModeInit()
{
	
	CreateDynamic3DTextLabel("{ffffff}Bam {d11515}[ Y ] {ffffff}de lay binh nuoc",COLOR_YELLOW,-1072.0260,-1259.2959,129.2188, 15,.worldid = 0, .interiorid = 0);
	
    CreateDynamicObject(11461, -1069.451904, -1259.613525, 119.417510, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19621, -1070.958740, -1259.679321, 129.088821, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19922, -1070.712158, -1259.197631, 128.200408, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(19621, -1070.958740, -1259.158813, 129.078796, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19621, -1070.958740, -1258.558959, 129.088806, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(12921, -1136.123901, -1201.425659, 128.938537, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(3276, -1136.158447, -1214.666625, 129.038787, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(3276, -1136.158447, -1188.085449, 129.038787, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(3276, -1136.158447, -1176.455322, 129.038787, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(3276, -1136.158447, -1164.844970, 129.038787, 0.000000, 0.000000, 90.000000);

	return 1;
}
forward DeleteNPC(playerid,i);
public DeleteNPC(playerid,i)
{
	DestroyActor(DATA_CT[i][ctactor]);
	return 1;
}
forward OnLoadCTFarm();
public OnLoadCTFarm()
{
    new i, rows, fields, tmp[128], Float:pos[3];
	cache_get_data(rows, fields, MainPipeline);
	while(i < rows)
	{
	    cache_get_field_content(i, "ctow", tmp, MainPipeline);  DATA_CT[i][ctow] = strval(tmp);
	    cache_get_field_content(i, "cttime", tmp, MainPipeline);  DATA_CT[i][cttime] = strval(tmp);
	    cache_get_field_content(i, "cttt", tmp, MainPipeline);  DATA_CT[i][cttt] = strval(tmp);
	    cache_get_field_content(i, "ctkg", tmp, MainPipeline);  DATA_CT[i][ctkg] = strval(tmp);
	    cache_get_field_content(i, "ctwater", tmp, MainPipeline);  DATA_CT[i][ctwater] = strval(tmp);
	    cache_get_field_content(i, "ctx", tmp, MainPipeline); pos[0] = floatstr(tmp);
		cache_get_field_content(i, "cty", tmp, MainPipeline); pos[1] = floatstr(tmp);
		cache_get_field_content(i, "ctz", tmp, MainPipeline); pos[2] = floatstr(tmp);
		cache_get_field_content(i, "Model", tmp, MainPipeline); DATA_CT[i][ctmodel] = strval(tmp);
		cache_get_field_content(i, "ctdoi", tmp, MainPipeline); DATA_CT[i][ctdoi] = strval(tmp);
	    CreateCTfarm(i,pos[0],pos[1],pos[2]);
		i++;
	}
}
