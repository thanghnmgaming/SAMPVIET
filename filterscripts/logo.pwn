#include <a_samp>
new Text:TXTRANDOM;
new gspawn[MAX_PLAYERS];
new TRCL[21] =
{
      0xADFF2FFF, 0x90EE90FF, 0xFF4500FF,    
};
public OnGameModeInit()
{
    TXTRANDOM = TextDrawCreate(310.199890, 9.306651, "SAMPVIET Community");
    TextDrawLetterSize(TXTRANDOM, 0.449999, 1.600000);
    TextDrawAlignment(TXTRANDOM, 1);
    TextDrawColor(TXTRANDOM, 267387135);
    TextDrawSetShadow(TXTRANDOM, 3);
    TextDrawSetOutline(TXTRANDOM, 0);
    TextDrawBackgroundColor(TXTRANDOM, 51);
    TextDrawFont(TXTRANDOM, 3);
    TextDrawSetProportional(TXTRANDOM, 1);
    for(new i; i<MAX_PLAYERS;i++)
    {
    SetTimerEx("chaytd",900,1,"i",i);
    }
    return 1;
}
forward chaytd(playerid);
public chaytd(playerid)
{
    if(gspawn[playerid] == 1)
    {
        new rd = random(sizeof(TRCL));
        TextDrawColor(TXTRANDOM,TRCL[rd]);
        TextDrawShowForPlayer(playerid,TXTRANDOM);
    }
    return 1;
}
public OnPlayerConnect(playerid)
{
    gspawn[playerid] = 0;
    return 1;
}

public OnPlayerDisconnect(playerid, reason)
{
    gspawn[playerid] = 0;
    TextDrawHideForPlayer(playerid,TXTRANDOM);
    return 1;
}

public OnPlayerSpawn(playerid)
{
    gspawn[playerid] = 1;
    TextDrawShowForPlayer(playerid,TXTRANDOM);
    return 1;
}
