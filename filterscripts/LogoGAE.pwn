//tim new Text: roi add duoi no
new Text:TDE_Hud[3];

//tim OnPlayerLoad roi add ben duoi
	TextDrawShowForPlayer(playerid,TDE_Hud[0]);
	TextDrawShowForPlayer(playerid,TDE_Hud[1]);
	TextDrawShowForPlayer(playerid,TDE_Hud[2]);
	
//tim public LoadTextDraws roi add ben duoi
	TDE_Hud[0] = TextDrawCreate(8.600051, 427.633422, "GAE_________community");
	TextDrawLetterSize(TDE_Hud[0], 0.212666, 1.301332);
	TextDrawTextSize(TDE_Hud[0], 15.000000, 0.000000);
	TextDrawAlignment(TDE_Hud[0], 1);
	TextDrawColor(TDE_Hud[0], -1);
	TextDrawSetShadow(TDE_Hud[0], 0);
	TextDrawSetOutline(TDE_Hud[0], 1);
	TextDrawBackgroundColor(TDE_Hud[0], 255);
	TextDrawFont(TDE_Hud[0], 2);
	TextDrawSetProportional(TDE_Hud[0], 1);

	TDE_Hud[1] = TextDrawCreate(5.000003, 441.792541, "box");
	TextDrawLetterSize(TDE_Hud[1], 0.000000, -0.016666);
	TextDrawTextSize(TDE_Hud[1], 100.000000, 0.000000);
	TextDrawAlignment(TDE_Hud[1], 1);
	TextDrawColor(TDE_Hud[1], -1);
	TextDrawUseBox(TDE_Hud[1], 1);
	TextDrawBoxColor(TDE_Hud[1], -1824587521);
	TextDrawSetShadow(TDE_Hud[1], 0);
	TextDrawBackgroundColor(TDE_Hud[1], 255);
	TextDrawFont(TDE_Hud[1], 1);
	TextDrawSetProportional(TDE_Hud[1], 1);

	TDE_Hud[2] = TextDrawCreate(29.666660, 426.029785, "~r~]");
	TextDrawLetterSize(TDE_Hud[2], 0.400000, 1.600000);
	TextDrawAlignment(TDE_Hud[2], 1);
	TextDrawColor(TDE_Hud[2], -1);
	TextDrawSetShadow(TDE_Hud[2], 0);
	TextDrawBackgroundColor(TDE_Hud[2], 255);
	TextDrawFont(TDE_Hud[2], 0);
	TextDrawSetProportional(TDE_Hud[2], 1);
