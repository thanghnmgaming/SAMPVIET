CMD:luutaikhoan(playerid,params[]) return cmd_saveaccount(playerid,params);
CMD:saveaccount(playerid, params[]){
	if(gPlayerLogged{playerid} == 1)
	{
		if(GetPVarInt(playerid, "ManualSave") == 1)
		{
			SendClientMessageEx(playerid, COLOR_WHITE, "Hay doi 5p truoc khi luu thong tin tiep.");
			return 1;
		}
		SetPVarInt(playerid, "ManualSave", 1);
		OnPlayerStatsUpdate(playerid);
		SendClientMessageEx(playerid, COLOR_WHITE, "Ban da luu lai thong tin thanh cong, ban co the luu thong tin cua minh 5p mot lan.");
	}
	return 1;
}
