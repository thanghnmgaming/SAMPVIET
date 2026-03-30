// This is a comment
// uncomment the line below if you want to write a filterscript
//#define FILTERSCRIPT

#include <a_samp>
#include <zcmd>
#pragma tabsize 0

new Text:Textdraw0;
new Text:Textdraw1;
new Text:Textdraw2;
new Text:Textdraw3;
new Text:Textdraw4;
new Text:Textdraw5;
new Text:Textdraw6;
new Text:Textdraw7;
new Text:Textdraw8;
new Text:Textdraw9;
new Text:Textdraw10;
new Text:Textdraw11;
new Text:Textdraw12;
new Text:Textdraw13;
new Text:Textdraw14;
new Text:Textdraw15;
new Text:Textdraw16;
new Text:Textdraw17;
new Text:Textdraw18;
new Text:Textdraw19;
new Text:Textdraw20;
new Text:Textdraw21;
new Text:Textdraw22;
new Text:Textdraw23;
new Text:Textdraw24;
new Text:Textdraw25;
new Text:Textdraw26;
new Text:Textdraw27;
new Text:Textdraw28;
new Text:Textdraw29;
new Text:Textdraw30;

public OnGameModeInit()
{
print("\n--------------------------------------");
	print(" Thong tin Server");
	print("--------------------------------------\n");
Textdraw0 = TextDrawCreate(183.999954, 82.880004, "LD_SPAC:white");
TextDrawLetterSize(Textdraw0, 0.000000, 0.000000);
TextDrawTextSize(Textdraw0, 269.600006, 209.813339);
TextDrawAlignment(Textdraw0, 1);
TextDrawColor(Textdraw0, 255);
TextDrawSetShadow(Textdraw0, 0);
TextDrawSetOutline(Textdraw0, 0);
TextDrawFont(Textdraw0, 4);
TextDrawSetPreviewModel(Textdraw0, 19129);
TextDrawSetPreviewRot(Textdraw0, 0.000000, 0.000000, 0.000000, 0.000000);

Textdraw1 = TextDrawCreate(183.199996, 82.133331, "LD_SPAC:white");
TextDrawLetterSize(Textdraw1, 0.000000, 0.000000);
TextDrawTextSize(Textdraw1, 3.199996, 210.559997);
TextDrawAlignment(Textdraw1, 1);
TextDrawColor(Textdraw1, 16711935);
TextDrawSetShadow(Textdraw1, 0);
TextDrawSetOutline(Textdraw1, 0);
TextDrawFont(Textdraw1, 4);

Textdraw2 = TextDrawCreate(184.799987, 292.693328, "LD_SPAC:white");
TextDrawLetterSize(Textdraw2, 0.000000, 0.000000);
TextDrawTextSize(Textdraw2, 268.799987, -2.986663);
TextDrawAlignment(Textdraw2, 1);
TextDrawColor(Textdraw2, 16711935);
TextDrawSetShadow(Textdraw2, 0);
TextDrawSetOutline(Textdraw2, 0);
TextDrawFont(Textdraw2, 4);

Textdraw3 = TextDrawCreate(288.000000, 187.413330, "LD_SPAC:white");
TextDrawLetterSize(Textdraw3, 0.000000, 0.000000);
TextDrawTextSize(Textdraw3, -0.333335, 0.414794);
TextDrawAlignment(Textdraw3, 1);
TextDrawColor(Textdraw3, -1);
TextDrawUseBox(Textdraw3, true);
TextDrawBoxColor(Textdraw3, 255);
TextDrawSetShadow(Textdraw3, 0);
TextDrawSetOutline(Textdraw3, 0);
TextDrawFont(Textdraw3, 4);

Textdraw4 = TextDrawCreate(453.600006, 290.453308, "LD_SPAC:white");
TextDrawLetterSize(Textdraw4, 0.000000, 0.000000);
TextDrawTextSize(Textdraw4, -2.400024, -208.319976);
TextDrawAlignment(Textdraw4, 1);
TextDrawColor(Textdraw4, 16711935);
TextDrawSetShadow(Textdraw4, 0);
TextDrawSetOutline(Textdraw4, 0);
TextDrawFont(Textdraw4, 4);

Textdraw5 = TextDrawCreate(184.000000, 81.386672, "LD_SPAC:white");
TextDrawLetterSize(Textdraw5, 0.000000, 0.000000);
TextDrawTextSize(Textdraw5, 270.399993, 3.733322);
TextDrawAlignment(Textdraw5, 1);
TextDrawColor(Textdraw5, 16711935);
TextDrawSetShadow(Textdraw5, 0);
TextDrawSetOutline(Textdraw5, 0);
TextDrawFont(Textdraw5, 4);

Textdraw6 = TextDrawCreate(183.199981, 102.293296, "LD_SPAC:white");
TextDrawLetterSize(Textdraw6, 0.000000, 0.000000);
TextDrawTextSize(Textdraw6, 270.400024, 4.480003);
TextDrawAlignment(Textdraw6, 1);
TextDrawColor(Textdraw6, 16711935);
TextDrawSetShadow(Textdraw6, 0);
TextDrawSetOutline(Textdraw6, 0);
TextDrawFont(Textdraw6, 4);
TextDrawSetPreviewModel(Textdraw6, 1275);
TextDrawSetPreviewRot(Textdraw6, 0.000000, 0.000000, 0.000000, 1.000000);

Textdraw7 = TextDrawCreate(217.599990, 84.373367, "Thong Tin May Chu RolePlay");
TextDrawLetterSize(Textdraw7, 0.449999, 1.600000);
TextDrawAlignment(Textdraw7, 1);
TextDrawColor(Textdraw7, -6553345);
TextDrawSetShadow(Textdraw7, 0);
TextDrawSetOutline(Textdraw7, 1);
TextDrawBackgroundColor(Textdraw7, 51);
TextDrawFont(Textdraw7, 1);
TextDrawSetProportional(Textdraw7, 1);

Textdraw8 = TextDrawCreate(187.199996, 109.013313, "-Cam pham luat trong may chu nhu la CS,CR,KOS,DM,v.v");
TextDrawLetterSize(Textdraw8, 0.265999, 1.525333);
TextDrawAlignment(Textdraw8, 1);
TextDrawColor(Textdraw8, -1);
TextDrawSetShadow(Textdraw8, 0);
TextDrawSetOutline(Textdraw8, 1);
TextDrawBackgroundColor(Textdraw8, 51);
TextDrawFont(Textdraw8, 1);
TextDrawSetProportional(Textdraw8, 1);

Textdraw9 = TextDrawCreate(187.199951, 122.453315, "-Cac ban Hacking thi se bi khoa tai khoan tai may chu");
TextDrawLetterSize(Textdraw9, 0.275599, 1.659733);
TextDrawAlignment(Textdraw9, 1);
TextDrawColor(Textdraw9, -1);
TextDrawSetShadow(Textdraw9, 0);
TextDrawSetOutline(Textdraw9, 1);
TextDrawBackgroundColor(Textdraw9, 51);
TextDrawFont(Textdraw9, 1);
TextDrawSetProportional(Textdraw9, 1);

Textdraw10 = TextDrawCreate(187.199951, 136.639907, "-Cac ban tham gia hay giup do newbie thi se duoc giup lai");
TextDrawLetterSize(Textdraw10, 0.255599, 1.771733);
TextDrawAlignment(Textdraw10, 1);
TextDrawColor(Textdraw10, -1);
TextDrawSetShadow(Textdraw10, 0);
TextDrawSetOutline(Textdraw10, 1);
TextDrawBackgroundColor(Textdraw10, 51);
TextDrawFont(Textdraw10, 1);
TextDrawSetProportional(Textdraw10, 1);

Textdraw11 = TextDrawCreate(184.799987, 153.813339, "LD_SPAC:white");
TextDrawLetterSize(Textdraw11, 0.000000, 0.000000);
TextDrawTextSize(Textdraw11, 268.000000, 5.973327);
TextDrawAlignment(Textdraw11, 1);
TextDrawColor(Textdraw11, 16711935);
TextDrawSetShadow(Textdraw11, 0);
TextDrawSetOutline(Textdraw11, 0);
TextDrawFont(Textdraw11, 4);

Textdraw12 = TextDrawCreate(188.799896, 160.533218, "-May chu cap nhat he thong moi la cho cac ban tham gia");
TextDrawLetterSize(Textdraw12, 0.261999, 1.532799);
TextDrawAlignment(Textdraw12, 1);
TextDrawColor(Textdraw12, -1);
TextDrawSetShadow(Textdraw12, 0);
TextDrawSetOutline(Textdraw12, 1);
TextDrawBackgroundColor(Textdraw12, 51);
TextDrawFont(Textdraw12, 1);
TextDrawSetProportional(Textdraw12, 1);

Textdraw13 = TextDrawCreate(188.800003, 175.466674, "Cap nhat nhung chuc nang hap dan cho cac ban thu nghiem");
TextDrawLetterSize(Textdraw13, 0.253199, 1.413333);
TextDrawAlignment(Textdraw13, 1);
TextDrawColor(Textdraw13, -1);
TextDrawSetShadow(Textdraw13, 0);
TextDrawSetOutline(Textdraw13, 1);
TextDrawBackgroundColor(Textdraw13, 51);
TextDrawFont(Textdraw13, 1);
TextDrawSetProportional(Textdraw13, 1);

Textdraw14 = TextDrawCreate(188.800018, 190.399993, "-May chu se khong dong cua neu cac ban con tham gia ung ho may chu");
TextDrawLetterSize(Textdraw14, 0.208400, 1.517866);
TextDrawAlignment(Textdraw14, 1);
TextDrawColor(Textdraw14, -1);
TextDrawSetShadow(Textdraw14, 0);
TextDrawSetOutline(Textdraw14, 1);
TextDrawBackgroundColor(Textdraw14, 51);
TextDrawFont(Textdraw14, 1);
TextDrawSetProportional(Textdraw14, 1);

Textdraw15 = TextDrawCreate(187.999984, 204.586654, "cac ban tham gia lau dai va mai mai thi may chu cung se open mai mai");
TextDrawLetterSize(Textdraw15, 0.209199, 1.600000);
TextDrawAlignment(Textdraw15, 1);
TextDrawColor(Textdraw15, -1);
TextDrawSetShadow(Textdraw15, 0);
TextDrawSetOutline(Textdraw15, 1);
TextDrawBackgroundColor(Textdraw15, 51);
TextDrawFont(Textdraw15, 1);
TextDrawSetProportional(Textdraw15, 1);

Textdraw16 = TextDrawCreate(184.799987, 221.013336, "LD_SPAC:white");
TextDrawLetterSize(Textdraw16, 0.000000, 0.000000);
TextDrawTextSize(Textdraw16, 268.000000, 6.720001);
TextDrawAlignment(Textdraw16, 1);
TextDrawColor(Textdraw16, 16711935);
TextDrawSetShadow(Textdraw16, 0);
TextDrawSetOutline(Textdraw16, 0);
TextDrawFont(Textdraw16, 4);

Textdraw17 = TextDrawCreate(244.799987, 228.480041, "Administrator Team");
TextDrawLetterSize(Textdraw17, 0.449999, 1.600000);
TextDrawAlignment(Textdraw17, 1);
TextDrawColor(Textdraw17, 16777215);
TextDrawSetShadow(Textdraw17, 0);
TextDrawSetOutline(Textdraw17, 1);
TextDrawBackgroundColor(Textdraw17, 51);
TextDrawFont(Textdraw17, 1);
TextDrawSetProportional(Textdraw17, 1);

Textdraw18 = TextDrawCreate(191.999908, 242.666702, "(Scripter) Rick#Tayler");
TextDrawLetterSize(Textdraw18, 0.200200, 1.555199); //0.277200, 1.555199);
TextDrawAlignment(Textdraw18, 1);
TextDrawColor(Textdraw18, -16776961);
TextDrawSetShadow(Textdraw18, 0);
TextDrawSetOutline(Textdraw18, 1);
TextDrawBackgroundColor(Textdraw18, 51);
TextDrawFont(Textdraw18, 1);
TextDrawSetProportional(Textdraw18, 1);

Textdraw19 = TextDrawCreate(192.799926, 262.080047, "Quoc Thinh(Mapper)");
TextDrawLetterSize(Textdraw19, 0.200200, 1.555199);
TextDrawAlignment(Textdraw19, 1);
TextDrawColor(Textdraw19, -65281);
TextDrawSetShadow(Textdraw19, 0);
TextDrawSetOutline(Textdraw19, 1);
TextDrawBackgroundColor(Textdraw19, 51);
TextDrawFont(Textdraw19, 1);
TextDrawSetProportional(Textdraw19, 1);

Textdraw20 = TextDrawCreate(283.200195, 242.666717, "Kieu Manh(Support)");
TextDrawLetterSize(Textdraw20, 0.200200, 1.555199);
TextDrawAlignment(Textdraw20, 1);
TextDrawColor(Textdraw20, 8388863);
TextDrawSetShadow(Textdraw20, 0);
TextDrawSetOutline(Textdraw20, 1);
TextDrawBackgroundColor(Textdraw20, 51);
TextDrawFont(Textdraw20, 1);
TextDrawSetProportional(Textdraw20, 1);

Textdraw21 = TextDrawCreate(283.200012, 264.320068, "Phi Hung(Manager)");
TextDrawLetterSize(Textdraw21, 0.200200, 1.555199);
TextDrawAlignment(Textdraw21, 1);
TextDrawColor(Textdraw21, -5963521);
TextDrawSetShadow(Textdraw21, 0);
TextDrawSetOutline(Textdraw21, 1);
TextDrawBackgroundColor(Textdraw21, 51);
TextDrawFont(Textdraw21, 1);
TextDrawSetProportional(Textdraw21, 1);

Textdraw22 = TextDrawCreate(363.999908, 244.159957, "Pika(Owner)");
TextDrawLetterSize(Textdraw22, 0.200200, 1.555199);
TextDrawAlignment(Textdraw22, 1);
TextDrawColor(Textdraw22, -16711681);
TextDrawSetShadow(Textdraw22, 0);
TextDrawSetOutline(Textdraw22, 1);
TextDrawBackgroundColor(Textdraw22, 51);
TextDrawFont(Textdraw22, 1);
TextDrawSetProportional(Textdraw22, 1);

Textdraw23 = TextDrawCreate(364.000030, 262.080108, "Kuzan(Wedsite)");
TextDrawLetterSize(Textdraw23, 0.200200, 1.555199);
TextDrawAlignment(Textdraw23, 1);
TextDrawColor(Textdraw23, 65535);
TextDrawSetShadow(Textdraw23, 0);
TextDrawSetOutline(Textdraw23, 1);
TextDrawBackgroundColor(Textdraw23, 51);
TextDrawFont(Textdraw23, 1);
TextDrawSetProportional(Textdraw23, 1);

Textdraw24 = TextDrawCreate(186.399993, 244.906646, "LD_Pool:Ball");
TextDrawLetterSize(Textdraw24, 0.000000, 0.000000);
TextDrawTextSize(Textdraw24, 6.400009, 8.213333);
TextDrawAlignment(Textdraw24, 1);
TextDrawColor(Textdraw24, -16776961);
TextDrawSetShadow(Textdraw24, 0);
TextDrawSetOutline(Textdraw24, 0);
TextDrawFont(Textdraw24, 4);

Textdraw25 = TextDrawCreate(186.400009, 262.080017, "LD_Pool:Ball");
TextDrawLetterSize(Textdraw25, 0.000000, 0.000000);
TextDrawTextSize(Textdraw25, 5.600000, 8.959984);
TextDrawAlignment(Textdraw25, 1);
TextDrawColor(Textdraw25, -65281);
TextDrawSetShadow(Textdraw25, 0);
TextDrawSetOutline(Textdraw25, 0);
TextDrawFont(Textdraw25, 4);

Textdraw26 = TextDrawCreate(276.000000, 244.159988, "LD_Pool:Ball");
TextDrawLetterSize(Textdraw26, 0.000000, 0.000000);
TextDrawTextSize(Textdraw26, 5.600006, 7.466659);
TextDrawAlignment(Textdraw26, 1);
TextDrawColor(Textdraw26, 8388863);
TextDrawSetShadow(Textdraw26, 0);
TextDrawSetOutline(Textdraw26, 0);
TextDrawFont(Textdraw26, 4);

Textdraw27 = TextDrawCreate(276.799987, 266.559997, "LD_Pool:Ball");
TextDrawLetterSize(Textdraw27, 0.000000, 0.000000);
TextDrawTextSize(Textdraw27, 6.400024, 6.720001);
TextDrawAlignment(Textdraw27, 1);
TextDrawColor(Textdraw27, -5963521);
TextDrawSetShadow(Textdraw27, 0);
TextDrawSetOutline(Textdraw27, 0);
TextDrawFont(Textdraw27, 4);

Textdraw28 = TextDrawCreate(356.000000, 244.906677, "LD_Pool:Ball");
TextDrawLetterSize(Textdraw28, 0.000000, 0.000000);
TextDrawTextSize(Textdraw28, 6.400024, 6.719985);
TextDrawAlignment(Textdraw28, 1);
TextDrawColor(Textdraw28, -2147450625);
TextDrawSetShadow(Textdraw28, 0);
TextDrawSetOutline(Textdraw28, 0);
TextDrawFont(Textdraw28, 4);

Textdraw29 = TextDrawCreate(355.200012, 268.800018, "LD_Pool:Ball");
TextDrawLetterSize(Textdraw29, 0.000000, 0.000000);
TextDrawTextSize(Textdraw29, 7.200012, 5.973327);
TextDrawAlignment(Textdraw29, 1);
TextDrawColor(Textdraw29, 65535);
TextDrawSetShadow(Textdraw29, 0);
TextDrawSetOutline(Textdraw29, 0);
TextDrawFont(Textdraw29, 4);

Textdraw30 = TextDrawCreate(440.000000, 76.159866, "LD_BEAT:cross");
TextDrawLetterSize(Textdraw30, 0.000000, 0.000000);
TextDrawTextSize(Textdraw30, 24.799987, 18.666656);
TextDrawAlignment(Textdraw30, 1);
TextDrawColor(Textdraw30, -1);
TextDrawSetShadow(Textdraw30, 0);
TextDrawSetOutline(Textdraw30, 0);
TextDrawFont(Textdraw30, 4);
TextDrawSetSelectable(Textdraw30, true);
	return 1;
}

public OnGameModeExit()
{
	return 1;
}

public OnPlayerRequestClass(playerid, classid)
{
	return 1;
}

public OnPlayerConnect(playerid)
{
	return 1;
}

public OnPlayerDisconnect(playerid, reason)
{
	return 1;
}

public OnPlayerSpawn(playerid)
{
	return 1;
}

public OnPlayerDeath(playerid, killerid, reason)
{
	return 1;
}

public OnVehicleSpawn(vehicleid)
{
	return 1;
}

public OnVehicleDeath(vehicleid, killerid)
{
	return 1;
}

public OnPlayerText(playerid, text[])
{
	return 1;
}

public OnPlayerEnterVehicle(playerid, vehicleid, ispassenger)
{
	return 1;
}

public OnPlayerExitVehicle(playerid, vehicleid)
{
	return 1;
}

public OnPlayerStateChange(playerid, newstate, oldstate)
{
	return 1;
}

public OnPlayerEnterCheckpoint(playerid)
{
	return 1;
}

public OnPlayerLeaveCheckpoint(playerid)
{
	return 1;
}

public OnPlayerEnterRaceCheckpoint(playerid)
{
	return 1;
}

public OnPlayerLeaveRaceCheckpoint(playerid)
{
	return 1;
}

public OnRconCommand(cmd[])
{
	return 1;
}

public OnPlayerRequestSpawn(playerid)
{
	return 1;
}

public OnObjectMoved(objectid)
{
	return 1;
}

public OnPlayerObjectMoved(playerid, objectid)
{
	return 1;
}

public OnPlayerPickUpPickup(playerid, pickupid)
{
	return 1;
}

public OnVehicleMod(playerid, vehicleid, componentid)
{
	return 1;
}

public OnVehiclePaintjob(playerid, vehicleid, paintjobid)
{
	return 1;
}

public OnVehicleRespray(playerid, vehicleid, color1, color2)
{
	return 1;
}

public OnPlayerSelectedMenuRow(playerid, row)
{
	return 1;
}

public OnPlayerExitedMenu(playerid)
{
	return 1;
}

public OnPlayerInteriorChange(playerid, newinteriorid, oldinteriorid)
{
	return 1;
}

public OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
	return 1;
}

public OnRconLoginAttempt(ip[], password[], success)
{
	return 1;
}

public OnPlayerUpdate(playerid)
{
	return 1;
}

public OnPlayerStreamIn(playerid, forplayerid)
{
	return 1;
}

public OnPlayerStreamOut(playerid, forplayerid)
{
	return 1;
}

public OnVehicleStreamIn(vehicleid, forplayerid)
{
	return 1;
}

public OnVehicleStreamOut(vehicleid, forplayerid)
{
	return 1;
}

public OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
	return 1;
}

public OnPlayerClickPlayer(playerid, clickedplayerid, source)
{
	return 1;
}

CMD:thongtinmaychu(playerid, params[])
{
	   TextDrawShowForPlayer(playerid, Textdraw0);
       TextDrawShowForPlayer(playerid, Textdraw1);
       TextDrawShowForPlayer(playerid, Textdraw2);
       TextDrawShowForPlayer(playerid, Textdraw3);
       TextDrawShowForPlayer(playerid, Textdraw4);
       TextDrawShowForPlayer(playerid, Textdraw5);
       TextDrawShowForPlayer(playerid, Textdraw6);
       TextDrawShowForPlayer(playerid, Textdraw7);
       TextDrawShowForPlayer(playerid, Textdraw8);
       TextDrawShowForPlayer(playerid, Textdraw9);
       TextDrawShowForPlayer(playerid, Textdraw10);
       TextDrawShowForPlayer(playerid, Textdraw11);
       TextDrawShowForPlayer(playerid, Textdraw12);
       TextDrawShowForPlayer(playerid, Textdraw13);
       TextDrawShowForPlayer(playerid, Textdraw14);
       TextDrawShowForPlayer(playerid, Textdraw15);
       TextDrawShowForPlayer(playerid, Textdraw16);
       TextDrawShowForPlayer(playerid, Textdraw17);
       TextDrawShowForPlayer(playerid, Textdraw18);
       TextDrawShowForPlayer(playerid, Textdraw19);
       TextDrawShowForPlayer(playerid, Textdraw20);
       TextDrawShowForPlayer(playerid, Textdraw21);
       TextDrawShowForPlayer(playerid, Textdraw22);
       TextDrawShowForPlayer(playerid, Textdraw23);
       TextDrawShowForPlayer(playerid, Textdraw24);
       TextDrawShowForPlayer(playerid, Textdraw25);
       TextDrawShowForPlayer(playerid, Textdraw26);
       TextDrawShowForPlayer(playerid, Textdraw27);
       TextDrawShowForPlayer(playerid, Textdraw28);
       TextDrawShowForPlayer(playerid, Textdraw29);
       TextDrawShowForPlayer(playerid, Textdraw30);
       SelectTextDraw(playerid, 0x00FF00FF);
	   return 1;
}

public OnPlayerClickTextDraw(playerid, Text:clickedid)
{
    if(clickedid == Textdraw30)
    {
       SendClientMessage(playerid, 0xFFFFFFAA, "Ban da tat bang thong tin may chu");
       TextDrawHideForPlayer(playerid, Textdraw0);
       TextDrawHideForPlayer(playerid, Textdraw1);
       TextDrawHideForPlayer(playerid, Textdraw2);
       TextDrawHideForPlayer(playerid, Textdraw3);
       TextDrawHideForPlayer(playerid, Textdraw4);
       TextDrawHideForPlayer(playerid, Textdraw5);
       TextDrawHideForPlayer(playerid, Textdraw6);
       TextDrawHideForPlayer(playerid, Textdraw7);
       TextDrawHideForPlayer(playerid, Textdraw8);
       TextDrawHideForPlayer(playerid, Textdraw9);
       TextDrawHideForPlayer(playerid, Textdraw10);
       TextDrawHideForPlayer(playerid, Textdraw11);
       TextDrawHideForPlayer(playerid, Textdraw12);
       TextDrawHideForPlayer(playerid, Textdraw13);
       TextDrawHideForPlayer(playerid, Textdraw14);
       TextDrawHideForPlayer(playerid, Textdraw15);
       TextDrawHideForPlayer(playerid, Textdraw16);
       TextDrawHideForPlayer(playerid, Textdraw17);
       TextDrawHideForPlayer(playerid, Textdraw18);
       TextDrawHideForPlayer(playerid, Textdraw19);
       TextDrawHideForPlayer(playerid, Textdraw20);
       TextDrawHideForPlayer(playerid, Textdraw21);
       TextDrawHideForPlayer(playerid, Textdraw22);
       TextDrawHideForPlayer(playerid, Textdraw23);
       TextDrawHideForPlayer(playerid, Textdraw24);
       TextDrawHideForPlayer(playerid, Textdraw25);
       TextDrawHideForPlayer(playerid, Textdraw26);
       TextDrawHideForPlayer(playerid, Textdraw27);
       TextDrawHideForPlayer(playerid, Textdraw28);
       TextDrawHideForPlayer(playerid, Textdraw29);
       TextDrawHideForPlayer(playerid, Textdraw30);
         CancelSelectTextDraw(playerid);
    }
    return 1;
}
