#include <a_samp>
#include <YSI\y_hooks>

new Text:TDE_TIME[1];

hook OnPlayerConnect(playerid)
{
    TDE_TIME[0] = TextDrawCreate(600.000000, 93.570343, "123456"); //605
	TextDrawLetterSize(TDE_TIME[0], 0.353666, 1.351111);
	TextDrawAlignment(TDE_TIME[0], 2);
	TextDrawColor(TDE_TIME[0], -1);
	TextDrawSetShadow(TDE_TIME[0], 0);
	TextDrawSetOutline(TDE_TIME[0], 1);
	TextDrawBackgroundColor(TDE_TIME[0], 255);
	TextDrawFont(TDE_TIME[0], 3);
	TextDrawSetProportional(TDE_TIME[0], 1);
	TextDrawShowForPlayer(playerid,TDE_TIME[0]);
	return 1;
}

task UpdateTime[1000]()
{
    new astring[128], year,month,day,hours,minutes,seconds;
    getdate(year, month, day), gettime(hours, minutes, seconds);
    format(astring, sizeof astring, "%s%d:%s%d", (hours < 10) ? ("0") : (""), hours, (minutes < 10) ? ("0") : (""), minutes, (seconds < 10) ? ("0") : (""), seconds);
    format(astring, sizeof(astring), "%d/%d/%d~n~%s", day,month,year,astring);
	TextDrawSetString(TDE_TIME[0], astring);
}
