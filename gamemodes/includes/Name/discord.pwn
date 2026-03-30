#include <YSI\y_hooks>
#include <discord-connector>
#include <discord-cmd>


///////////////////////////////////DISCORD//////////////////////////
#include <YSI\y_hooks>
#include <discord-connector>
#include <discord-cmd>


new //DCC_Channel:Login_Adm,
   // DCC_Channel:Logs_Chat,
    DCC_Channel:Logs_GiaoDich,
   // DCC_Channel:Logs_Family,
    DCC_Channel:Logs_Adv,
    DCC_Channel:Logs_Admin,
    DCC_Channel:Logs_GiveMoney,
    DCC_Channel:Logs_Setstat,
    DCC_Channel:Logs_Setxe,
    DCC_Channel:Logs_Setcredits,
    DCC_Channel:Logs_AdmBaoCao,
    DCC_Channel:Logs_Radio,
    DCC_Channel:Logs_Jail,
    DCC_Channel:Logs_Banned,
   // DCC_Channel:Tao_Family,
    DCC_Channel:Logs_ChiemDong,
    DCC_Channel:Logs_Banking,
    DCC_Channel:Logs_Setpass,
    DCC_Channel:Logs_Givegun,
    DCC_Channel:Logs_F1,
    DCC_Channel:Logs_RutTien;


hook OnGameModeInit()
{
	Logs_RutTien = DCC_FindChannelById("1249723339077849172");
    Logs_ChiemDong = DCC_FindChannelById("1249723391548592240");
    //Tao_Family = DCC_FindChannelById("1249723618116636704");
    Logs_Banned = DCC_FindChannelById("1249723464504447066");//
    Logs_Radio = DCC_FindChannelById("1249723480065441794");//
    Logs_Jail = DCC_FindChannelById("1249723534901641368");//
   // Logs_Chat = DCC_FindChannelById("956039486150701166");
   // Login_Adm = DCC_FindChannelById("955406656991277126");
    Logs_GiaoDich = DCC_FindChannelById("1249723642892517406");//
    //Logs_Family = DCC_FindChannelById("1249723618116636704");
    Logs_Adv = DCC_FindChannelById("1249723694549438475");//
    Logs_Admin = DCC_FindChannelById("1249723711372787804");//
    Logs_GiveMoney = DCC_FindChannelById("1249723767165423637");//
    Logs_Setstat = DCC_FindChannelById("1249723807359303831");//
    Logs_Setxe = DCC_FindChannelById("1249723850640588881");//
    Logs_Setcredits = DCC_FindChannelById("1249723870601019505");//
    Logs_AdmBaoCao = DCC_FindChannelById("1249723908609802260");
    DCC_SendChannelMessage(Logs_RutTien, "```BOT check logs rút tiền tổ chức đã kết nối thành công```");
    DCC_SendChannelMessage(Logs_ChiemDong, "```BOT check logs chiếm đóng Gangster đã kết nối thành công```");
   // DCC_SendChannelMessage(Tao_Family, "```BOT check logs tạo family đã kết nối thành công```");
    DCC_SendChannelMessage(Logs_Banned, "```BOT check logs banned đã kết nối thành công```");
    DCC_SendChannelMessage(Logs_Jail, "```BOT check logs jail đã kết nối thành công```");
    DCC_SendChannelMessage(Logs_F1, "```BOT check logs F1 đã kết nối thành công```");
    ////DCC_SendChannelMessage(Logs_Chat, "```BOT check logs chat đã kết nối thành công```");
    //DCC_SendChannelMessage(Logs_GiaoDich, "```BOT check giao dịch đã kết nối thành công```");
    //DCC_SendChannelMessage(Login_Adm, "```BOT check đăng nhập đã kết nối thành công```");
    //DCC_SendChannelMessage(Logs_Family, "```BOT check safe family đã kết nối thành công```");
    //DCC_SendChannelMessage(Logs_Adv, "```BOT check log advisors đã kết nối thành công```");
    //DCC_SendChannelMessage(Logs_Admin, "```BOT check log admin đã kết nối thành công```");
    //DCC_SendChannelMessage(Logs_GiveMoney, "```BOT check log givemoney đã kết nối thành công```");
    //DCC_SendChannelMessage(Logs_Setstat, "```BOT check log Setstat đã kết nối thành công```");
    //DCC_SendChannelMessage(Logs_Setxe, "```BOT check log SetCar đã kết nối thành công```");
    //DCC_SendChannelMessage(Logs_Setcredits, "```BOT check log Set credits đã kết nối thành công```");
    //DCC_SendChannelMessage(Logs_AdmBaoCao, "```BOT check log xét duyệt báo cáo admin đã kết nối thành công```");
    //DCC_SendChannelMessage(Logs_Radio, "```BOT check log radio đã kết nối thành công```");

    return 1;
}


public DCC_OnMessageCreate(DCC_Message:message)
{
    new DC_playerid;
    new DCC_Channel:channel;
    DCC_GetMessageChannel(message, channel);
    
    new DCC_User:author;
    DCC_GetMessageAuthor(message, author);
    new bool:isBot;
    DCC_IsUserBot(author, isBot);
    if(isBot){      
        return 1;
    }
    new str[256];
    new command[32], params[128];
    DCC_GetMessageContent(message, str); // Storing the entire message of the author in the variable str //
    sscanf(str, "s[32]s[128]", command, params);
    /*if(!strcmp(command, "&kick", true)){
        new playerID, _message[128], string[128];

        sscanf(params, "us[128]", playerID, _message); // Seperating the playerID and the message //
        format(string, sizeof(string), "AdmCmd: %s da bi duoi ra khoi may chu boi Admin, reason: %s", GetPlayerNameExt(playerID), _message);
        SendClientMessageToAllEx(COLOR_LIGHTRED, string);
        format(string, sizeof(string), "[KICK] Tai khoan **%s** da duoc duoi ra khoi may chu voi li do %s.", GetPlayerNameExt(playerID), _message);
        DCC_SendChannelMessage(channel, string);
        SetTimerEx("KickEx", 1000, 0, "i", playerID);
    }*/
    if(!strcmp(command, "/c", true))
    {
        if(channel == Logs_Adv)
        {
            new user_name[32 + 1],  string[128];
            DCC_GetUserName(author, user_name, 32);
            if(isnull(params)) return DCC_SendChannelMessage(channel, "Sử dụng lệnh:  **/C [nội dung]**");
            //format(string,sizeof(string), "{8a6cd1}[DISCORD] {aa1bb5}%s: {ffffff}%s",user_name, params);
            format(string,sizeof(string), "** [DISCORD] %s: %s",user_name, params);
            SendAdvisorMessage(COLOR_COMBINEDCHAT, string);
        }
    }
    if(!strcmp(command, "/a", true))
    {
        if(channel == Logs_Admin)
        {
            new user_name[32 + 1],  string[128];
            DCC_GetUserName(author, user_name, 32);
            if(isnull(params)) return DCC_SendChannelMessage(channel, "Sử dụng lệnh:  **/A [nội dung]**");
            //format(string,sizeof(string), "{8a6cd1}[DISCORD] {aa1bb5}%s: {ffffff}%s",user_name, params);
            format(string,sizeof(string), "* [DISCORD] %s: %s",user_name, params);
            SendAdminMessage(COLOR_YELLOW, string);
        }
    }

    if(!strcmp(command, "/admins", true))
    {
        if(channel == Logs_Admin)
        {
            new playerid;
            if(IsPlayerConnected(playerid))
            {
                DCC_SendChannelMessage(Logs_Admin, "```Danh Sách Admin Đang Online```");
                foreach(new i : Player)
                {
                    if(PlayerInfo[i][pAdmin] >= 2 && PlayerInfo[i][pAdmin] <= PlayerInfo[playerid][pAdmin])
                    {
                        new string[128], tdate[11], thour[9], i_timestamp[3];
                        getdate(i_timestamp[0], i_timestamp[1], i_timestamp[2]);
                        format(tdate, sizeof(tdate), "%d-%02d-%02d", i_timestamp[0], i_timestamp[1], i_timestamp[2]);
                        format(thour, sizeof(thour), "%02d:00:00", hour);
                        if(PlayerInfo[i][pAdmin] > 0)
                        {
                            format(string, sizeof(string), "Admin %s (ID: %d)", GetPlayerNameExt(i), i);
                        }
                        DCC_SendChannelMessage(Logs_Admin, string);
                    }
                }
            }
        }
    }
    if(!strcmp(command, "/advisors", true))
    {
        if(channel == Logs_Adv)
        {
            new string[128];
            DCC_SendChannelMessage(Logs_Adv, "```Danh Sách Advisors Đang Online```");
            foreach(new i: Player)
            {
                if(PlayerInfo[i][pHelper] >= 1)
                {
                    new tdate[11], thour[9], i_timestamp[3];
                    getdate(i_timestamp[0], i_timestamp[1], i_timestamp[2]);
                    format(tdate, sizeof(tdate), "%d-%02d-%02d", i_timestamp[0], i_timestamp[1], i_timestamp[2]);
                    format(thour, sizeof(thour), "%02d:00:00", hour);
                    if(PlayerInfo[i][pHelper] == 1)
                    {
                        format(string, sizeof(string), "** Helper: %s   (Trợ giúp giờ: %d | Trợ giúp ngày: %d)", GetPlayerNameEx(i), ReportHourCount[i], ReportCount[i]);
                    }
                    if(PlayerInfo[i][pHelper] == 2) {
                        if(GetPVarInt(i, "AdvisorDuty") == 1) {
                            format(string, sizeof(string), "** Junior Helper: %s (On Duty)  (Trợ giúp giờ: %d | Trợ giúp ngày: %d)", GetPlayerNameEx(i), ReportHourCount[i], ReportCount[i]);
                        }
                        else {
                            format(string, sizeof(string), "** Junior Helper: %s    (Trợ giúp giờ: %d | Trợ giúp ngày: %d)", GetPlayerNameEx(i), ReportHourCount[i], ReportCount[i]);
                        }
                    }
                    if(PlayerInfo[i][pHelper] == 3)
                    {
                        if(GetPVarInt(i, "AdvisorDuty") == 1) {
                            format(string, sizeof(string), "** Senior Helper: %s (On Duty)  (Trợ giúp giờ: %d | Trợ giúp ngày: %d)", GetPlayerNameEx(i), ReportHourCount[i], ReportCount[i]);
                        }
                        else {
                            format(string, sizeof(string), "** Senior Helper: %s    (Trợ giúp giờ: %d | Trợ giúp ngày: %d)", GetPlayerNameEx(i), ReportHourCount[i], ReportCount[i]);
                        }
                    }
                    if(PlayerInfo[i][pHelper] >= 4)
                    {
                        if(GetPVarInt(i, "AdvisorDuty") == 1) {
                            format(string, sizeof(string), "** Chief Helper: %s (On Duty)   (Trợ giúp giờ: %d | Trợ giúp ngày: %d)", GetPlayerNameEx(i), ReportHourCount[i], ReportCount[i]);
                        }
                        else {
                            format(string, sizeof(string), "** Chief Helper: %s (Trợ giúp giờ: %d | Trợ giúp ngày: %d)", GetPlayerNameEx(i), ReportHourCount[i], ReportCount[i]);
                        }
                    }
                    DCC_SendChannelMessage(Logs_Adv, string);
                }
            }
        }
    }
    if(!strcmp(command, "/xembaocao", true))
    {
        if(channel == Logs_AdmBaoCao)
        {
            new string[128];
            DCC_SendChannelMessage(Logs_AdmBaoCao, "```Danh Sách Báo Cáo```");
            for(new i = 999; i >= 0; i--)
            {
                if(Reports[i][BeingUsed] == 1 && Reports[i][ReportPriority] == 5)
                {
                    
                    format(string, sizeof(string), "%s (ID: %i) | RID: %i | Báo cáo: %s | Thời gian: %d Phút trước | Ưu tiên: %i", GetPlayerNameEx(Reports[i][ReportFrom]), Reports[i][ReportFrom], i, (Reports[i][Report]), Reports[i][TimeToExpire], Reports[i][ReportPriority]);
                    DCC_SendChannelMessage(Logs_AdmBaoCao, string);
                }
            }
            for(new i = 999; i >= 0; i--)
            {
                if(Reports[i][BeingUsed] == 1 && Reports[i][ReportPriority] == 4)
                {
                    
                    format(string, sizeof(string), "%s (ID: %i) | RID: %i | Báo cáo: %s | Thời gian: %d Phút trước | Ưu tiên: %i", GetPlayerNameEx(Reports[i][ReportFrom]), Reports[i][ReportFrom], i, (Reports[i][Report]), Reports[i][TimeToExpire], Reports[i][ReportPriority]);
                    DCC_SendChannelMessage(Logs_AdmBaoCao, string);
                }
            }
            for(new i = 999; i >= 0; i--)
            {
                if(Reports[i][BeingUsed] == 1 && Reports[i][ReportPriority] == 3)
                {
                    
                    format(string, sizeof(string), "%s (ID: %i) | RID: %i | Báo cáo: %s | Thời gian: %d Phút trước | Ưu tiên: %i", GetPlayerNameEx(Reports[i][ReportFrom]), Reports[i][ReportFrom], i, (Reports[i][Report]), Reports[i][TimeToExpire], Reports[i][ReportPriority]);
                    DCC_SendChannelMessage(Logs_AdmBaoCao, string);
                }
            }
            for(new i = 999; i >= 0; i--)
            {
                if(Reports[i][BeingUsed] == 1 && Reports[i][ReportPriority] == 2)
                {
                    
                    format(string, sizeof(string), "%s (ID: %i) | RID: %i | Báo cáo: %s | Thời gian: %d Phút trước | Ưu tiên: %i", GetPlayerNameEx(Reports[i][ReportFrom]), Reports[i][ReportFrom], i, (Reports[i][Report]), Reports[i][TimeToExpire], Reports[i][ReportPriority]);
                    DCC_SendChannelMessage(Logs_AdmBaoCao, string);
                }
            }
            for(new i = 999; i >= 0; i--)
            {
                if(Reports[i][BeingUsed] == 1 && Reports[i][ReportPriority] == 1)
                {
                    
                    format(string, sizeof(string), "%s (ID: %i) | RID: %i | Báo cáo: %s | Thời gian: %d Phút trước | Ưu tiên: %i", GetPlayerNameEx(Reports[i][ReportFrom]), Reports[i][ReportFrom], i, (Reports[i][Report]), Reports[i][TimeToExpire], Reports[i][ReportPriority]);
                    DCC_SendChannelMessage(Logs_AdmBaoCao, string);
                }
            }
            DCC_SendChannelMessage(Logs_AdmBaoCao, "```END```");   
        }
    }
    if(!strcmp(command, "/pr", true))
    {
        if(channel == Logs_Radio)
        {
            new user_name[32 + 1],  string[128];
            DCC_GetUserName(author, user_name, 32);
            if(isnull(params)) return DCC_SendChannelMessage(channel, "Sử dụng lệnh:  **/all [nội dung]**");
            format(string,sizeof(string), "{8a6cd1}[DISCORD] {aa1bb5}%s: {ffffff}%s",user_name, params);
            SendClientMessageToAllEx(COLOR_LIGHTBLUE, string);
        }
    }
    if(!strcmp(command, "/cpjailaccount", true))
    {
        if(channel == Logs_Jail)
        {
            new string[128], name[MAX_PLAYER_NAME], minutes, reason[64];
            if(sscanf(params, "s[24]ds[64]", name, minutes, reason)) return DCC_SendChannelMessage(Logs_Jail, "**SỬ DỤNG:** /cpjailaccount [player name] [checkpoint] [reason]");
            new tmpName[24], tmpPrisonedBy[24], tmpPrisonReason[64], query[512];
            format(tmpPrisonReason, 64, "[OOC][JAILACC] %s", reason);
            format(tmpPrisonedBy, 24, "%s", GetPlayerNameEx(DC_playerid));
            mysql_escape_string(name, tmpName);
            mysql_escape_string(tmpPrisonReason, tmpPrisonReason);
            SetPVarString(DC_playerid, "JailCPAccountDC", tmpName);
            SetPVarString(DC_playerid, "JailCPAccountReason", tmpPrisonReason);
            format(string, sizeof(string), "Đang cố gắng bỏ tù tài khoản %s trong %d checkpoint...", tmpName, minutes);
            DCC_SendChannelMessage(Logs_Jail, string);
            format(query,sizeof(query),"UPDATE `accounts` SET `PrisonReason` = '%s', `PrisonedBy` = '%s', `PrisonCP` = '1', `PrisonCPCount` = %d WHERE `PermBand` < 3 AND `Band` < 1 AND `Username` = '%s'", tmpPrisonReason, tmpPrisonedBy, minutes,  tmpName);
            mysql_function_query(MainPipeline, query, false, "JailCPAccountDC", "i", DC_playerid);
        }
    }
    if(!strcmp(command, "/setpass2", true))
    {
        if(channel == Logs_Setpass)
        {
            new string[128], accountName[20], password[64], query[512];
            if(sscanf(params, "s[20]s[64]", accountName, password))
                return DCC_SendChannelMessage(Logs_Setpass, "**SỬ DỤNG:** /setpass2 [player name] [new pin]");

            if(strlen(password) > 4 || !IsNumeric(password))
                return DCC_SendChannelMessage(Logs_Setpass, "The pin must be numbers, and must have 4 digits.");
  
            new passbuffer[129];
            WP_Hash(passbuffer, sizeof(passbuffer), password);
            format(string, sizeof(string), "Attempting to change %s's pin...", accountName);
            DCC_SendChannelMessage(Logs_Setpass, string);
            format(string, sizeof(string), "AdmCmd: %s's pin was changed by admin.", accountName);
            DCC_SendChannelMessage(Logs_Setpass, string);
            SetPVarInt(DC_playerid, "ChangePin", 1);
            new tmpName[24];
            mysql_escape_string(accountName, tmpName, MainPipeline);
            format(query,sizeof(query),"UPDATE `accounts` SET `Pin`='%s' WHERE `Username`='%s' AND `AdminLevel` < 2",passbuffer,tmpName);
            mysql_function_query(MainPipeline, query, false, "OnChangeUserPasswordDC", "i", DC_playerid);
            SetPVarString(DC_playerid, "OnChangeUserPasswordDC", tmpName);
        }
    }
    if(!strcmp(command, "/setpass", true))
    {
        if(channel == Logs_Setpass)
        {
            new string[128], accountName[20], password[64], query[512];
            if(sscanf(params, "s[20]s[64]", accountName, password)) return DCC_SendChannelMessage(Logs_Setpass, "**SỬ DỤNG:** /setpass [player name] [new password]");
            new passbuffer[129];
            WP_Hash(passbuffer, sizeof(passbuffer), password);
            format(string, sizeof(string), "Attempting to change %s's password...", accountName);
            DCC_SendChannelMessage(Logs_Setpass, string);
            format(string, sizeof(string), "AdmCmd: %s's password was changed by admin.", accountName);
            DCC_SendChannelMessage(Logs_Setpass, string);
            new tmpName[24];
            mysql_escape_string(accountName, tmpName, MainPipeline);
            format(query,sizeof(query),"UPDATE `accounts` SET `Key`='%s' WHERE `Username`='%s' AND `AdminLevel` < 2",passbuffer,tmpName);
            mysql_function_query(MainPipeline, query, false, "OnChangeUserPasswordDC", "i", DC_playerid);
            SetPVarString(DC_playerid, "OnChangeUserPasswordDC", tmpName);
        }
    }
    if(!strcmp(command, "/jailaccount", true))
    {
        if(channel == Logs_Jail)
        {
            new string[128], name[MAX_PLAYER_NAME], minutes, reason[64];
            if(sscanf(params, "s[24]ds[64]", name, minutes, reason)) return DCC_SendChannelMessage(Logs_Jail, "**SỬ DỤNG:** /jailaccount [player name] [time (minutes)] [reason]");
            new tmpName[24], tmpPrisonedBy[24], tmpPrisonReason[64], query[512];
            format(tmpPrisonReason, 64, "[OOC][JAILACC] %s", reason);
            format(tmpPrisonedBy, 24, "%s", GetPlayerNameEx(DC_playerid));
            mysql_escape_string(name, tmpName);
            mysql_escape_string(tmpPrisonReason, tmpPrisonReason);
            SetPVarString(DC_playerid, "OnJailAccountDC", tmpName);
            SetPVarString(DC_playerid, "OnJailAccountReason", tmpPrisonReason);
            format(string, sizeof(string), "Đang cố gắng bỏ tù tài khoản %s trong %d phútt...", tmpName, minutes);
            DCC_SendChannelMessage(Logs_Jail, string);
            format(query,sizeof(query),"UPDATE `accounts` SET `PrisonReason` = '%s', `PrisonedBy` = '%s', `JailTime` = %d WHERE `PermBand` < 3 AND `Band` < 1 AND `Username` = '%s'", tmpPrisonReason, tmpPrisonedBy, minutes*60, tmpName);
            mysql_function_query(MainPipeline, query, false, "OnJailAccountDC", "i", DC_playerid);
        }
    }
    if(!strcmp(command, "/banaccount", true))
    {
        if(channel == Logs_Banned)
        {
            new user_name[32 + 1];
            DCC_GetUserName(author, user_name, 32);
            new string[128], playername[MAX_PLAYER_NAME], reason[64];
            if(sscanf(params, "s[24]s[64]", playername, reason)) return DCC_SendChannelMessage(Logs_Banned, "**SỬ DỤNG**: /banaccount [player name] [reason]");
            new giveplayerid = ReturnUser(playername);
            if(IsPlayerConnected(giveplayerid))
            {
                new playerip[32];
                GetPlayerIp(giveplayerid, playerip, sizeof(playerip));
                format(string, sizeof(string), "AdmCmd: %s(IP:%s) was banned boi %s, ly do: %s", GetPlayerNameEx(giveplayerid), playerip, user_name, reason);
                Log("logs/ban.log", string);
                DCC_SendChannelMessage(Logs_Banned, "Người đó đang trực tuyến và đã bị cấm!");
                format(string, sizeof(string), "AdmCmd: %s was banned boi %s, ly do: %s", GetPlayerNameEx(giveplayerid), user_name, reason);
                SendClientMessageToAllEx(COLOR_LIGHTRED, string);
                PlayerInfo[giveplayerid][pBanned] = 1;
                new ip[32];
                GetPlayerIp(giveplayerid,ip,sizeof(ip));
                AddBan(DC_playerid, giveplayerid, reason);
                MySQLBan(GetPlayerSQLId(giveplayerid),ip,reason,1,user_name);
                format(string, sizeof(string), "Banned account (%s)", GetPlayerNameEx(giveplayerid));
                SystemBan(giveplayerid, string);
                SetTimerEx("KickEx", 1000, 0, "i", giveplayerid);
            }
            else
            {
                new query[128], tmpName[24];
                mysql_escape_string(playername, tmpName);
                format(query, sizeof(query), "UPDATE `accounts` SET `Band`=1 WHERE `Username`='%s' AND `AdminLevel` < 2 AND `PermBand` < 3", tmpName);
                mysql_function_query(MainPipeline, query, false, "OnBanPlayerDC", "i", DC_playerid);
                SetPVarString(DC_playerid, "OnBanPlayerDC", tmpName);
                SetPVarString(DC_playerid, "OnBanPlayerReason", reason);
                format(query,sizeof(query), "SELECT `id`, `IP` FROM `accounts` WHERE `Username`='%s'", tmpName);
                mysql_function_query(MainPipeline, query, true, "OnBanIP", "i", DC_playerid);
                format(string,sizeof(string),"Đang cố gắng banned %s...", tmpName);
                DCC_SendChannelMessage(Logs_Banned, string);
            }
        }
    }
    if(!strcmp(command, "/unbanip", true))
    {
        if(channel == Logs_Banned)
        {
            new user_name[32 + 1];
            DCC_GetUserName(author, user_name, 32);
            if(isnull(params)) return DCC_SendChannelMessage(Logs_Banned, "**SỬ DỤNG:** /unbanip [ip]");
            if(IsValidIP(params)) return DCC_SendChannelMessage(Logs_Banned, "Đây không phải 1 IP hợp lệ!");
            new string[128];
            RemoveBan(DC_playerid, params);
            format(string, 128, " %s đã mở khóa IP %s", user_name, params);
            DCC_SendChannelMessage(Logs_Banned,string);
            print(string);
        }
    }
    if(!strcmp(command, "/unban", true))
    {
        if(channel == Logs_Banned)
        {
            new string[128], query[256], tmpName[24];
            if(isnull(params)) return DCC_SendChannelMessage(Logs_Banned, "SU DUNG: /unban [player name]");
            mysql_escape_string(params, tmpName, MainPipeline);
            SetPVarString(DC_playerid, "OnUnbanPlayerDC", tmpName);
            format(query, sizeof(query), "UPDATE `accounts` SET `Band`=0, `Warnings`=0, `Disabled`=0 WHERE `Username`='%s' AND `PermBand` < 3", tmpName);
            format(string, sizeof(string), "Attempting to unban %s...", tmpName);
            DCC_SendChannelMessage(Logs_Banned, string);
            mysql_function_query(MainPipeline, query, false, "OnUnbanPlayerDC", "i", DC_playerid);
            format(query, sizeof(query), "SELECT `IP` FROM `accounts` WHERE `Username`='%s'", tmpName);
            mysql_function_query(MainPipeline, query, true, "OnUnbanIP", "i", DC_playerid);
        }
    }
    if(!strcmp(command, "/trogiup", true))
    {
    	if(channel == Logs_Setpass)
        {
            DCC_SendChannelMessage(Logs_Setpass, "```/setpass     /setpass2```");
        }
        if(channel == Logs_Banned)
        {
            DCC_SendChannelMessage(Logs_Banned, "```/banaccount```");
            DCC_SendChannelMessage(Logs_Banned, "```/unban     /unbanip```");
        }
        else if(channel == Logs_Jail)
        {
            DCC_SendChannelMessage(Logs_Jail, "```/jailaccount```");
        }
        else if(channel == Logs_Admin)
        {
            DCC_SendChannelMessage(Logs_Admin, "```/a     /admins```");
        }
        else if(channel == Logs_Adv)
        {
            DCC_SendChannelMessage(Logs_Adv, "```/c     /advisors```");
        }
        else if(channel == Logs_Radio)
        {
            DCC_SendChannelMessage(Logs_Radio, "```/pr```");
        }
        else if(channel == Logs_AdmBaoCao)
        {
            DCC_SendChannelMessage(Logs_AdmBaoCao, "```/xembaocao```");
        }
    }

    return 1;
}

/*hook OnPlayerText(playerid, text[])
{
    new dChat[267];
    format(dChat, sizeof(dChat), "* %s(%d) : %s", GetName(playerid), playerid, text);
    DCC_SendChannelMessage(Logs_Chat, dChat);
    return 1;
}*/

forward OnChangeUserPasswordDC(index);
public OnChangeUserPasswordDC(index)
{
	if(GetPVarType(index, "ChangePin"))
	{
	    new string[128], name[24];
		GetPVarString(index, "OnChangeUserPassword", name, 24);

		if(mysql_affected_rows(MainPipeline)) {
			format(string, sizeof(string), "Ban da thay doi thanh cong ma PIN %s's.", name);
			DCC_SendChannelMessage(Logs_Setpass, string);
		}
		else {
			format(string, sizeof(string), "Da co van de say ra cho viec thay doi PIN %s's.", name);
			DCC_SendChannelMessage(Logs_Setpass, string);
		}
		DeletePVar(index, "ChangePin");
		DeletePVar(index, "OnChangeUserPassword");
	}
	else
	{
		new string[128], name[24];
		GetPVarString(index, "OnChangeUserPassword", name, 24);

		if(mysql_affected_rows(MainPipeline)) {
			format(string, sizeof(string), "Ban da thay doi thanh cong mat khau %s's.", name);
			DCC_SendChannelMessage(Logs_Setpass, string);
		}
		else {
			format(string, sizeof(string), "Da co van de say ra cho viec thay doi mat khau %s's.", name);
			DCC_SendChannelMessage(Logs_Setpass, string);
		}
		DeletePVar(index, "OnChangeUserPassword");
	}
	return 1;
}

forward OnBanPlayerDC(index);
public OnBanPlayerDC(index)
{
    new string[128], name[24], reason[64];
    GetPVarString(index, "OnBanPlayerDC", name, 24);
    GetPVarString(index, "OnBanPlayerReason", reason, 64);
    if(IsPlayerConnected(index))
    {
        if(mysql_affected_rows(MainPipeline)) {
            format(string, 128, "AdmCmd: %s đã bị cấm tài khoản offline bởi Admin, lý do: %s", name, reason);
            DCC_SendChannelMessage(Logs_Banned, string);
            print(string);
        }
        else {
            format(string, sizeof(string), "Đã có vấn đề xảy ra khi cấm tài khoản %s's.", name);
            DCC_SendChannelMessage(Logs_Banned, string);
        }
        DeletePVar(index, "OnBanPlayerDC");
        DeletePVar(index, "OnBanPlayerReason");
    }
    return 1;
}

forward OnUnbanPlayerDC(index);
public OnUnbanPlayerDC(index)
{
    new string[128], name[24];
    GetPVarString(index, "OnUnbanPlayerDC", name, 24);
    if(mysql_affected_rows(MainPipeline)) {
        format(string, sizeof(string), "Đã bỏ cấm tài khoản %s's thành công.", name);
        DCC_SendChannelMessage(Logs_Banned, string);
        format(string, sizeof(string), "AdmCmd: %s da duoc bo cam boi Admin.", name);
        Log("logs/ban.log", string);
        format(string, sizeof(string), "AdmCmd: %s đã được bỏ cấm bởi Admin.", name);
        DCC_SendChannelMessage(Logs_Banned, string);
        print(string);
    }
    else {
        format(string, sizeof(string), "Đã có vấn đề xảy ra trong quá trình bỏ cấm tài khoản %s's .", name);
        DCC_SendChannelMessage(Logs_Banned, string);
    }
    DeletePVar(index, "OnUnbanPlayerDC");

    return 1;
}

forward OnJailAccountDC(index);
public OnJailAccountDC(index)
{
    new string[128], name[24], reason[64];
    GetPVarString(index, "OnJailAccountDC", name, 24);
    GetPVarString(index, "OnJailAccountReason", reason, 64);
    if(mysql_affected_rows(MainPipeline))
    {
        format(string, sizeof(string), "Bạn đã bỏ tù thành công người chơi %s's .", name);
        DCC_SendChannelMessage(Logs_Jail,string);
    }
    else
    {
        format(string, sizeof(string), "Đã có 1 vấn đề xảy ra khi bỏ tù %s's.", name);
        DCC_SendChannelMessage(Logs_Jail,string);
    }
    DeletePVar(index, "OnJailAccountDC");
    DeletePVar(index, "OnJailAccountReason");
    return 1;
}

forward JailCPAccountDC(index);
public JailCPAccountDC(index)
{
    new string[128], name[24], reason[64];
    GetPVarString(index, "JailCPAccountDC", name, 24);
    GetPVarString(index, "JailCPAccountReason", reason, 64);
    if(mysql_affected_rows(MainPipeline))
    {
        format(string, sizeof(string), "Bạn đã bỏ tù thành công người chơi %s's .", name);
        DCC_SendChannelMessage(Logs_Jail,string);
    }
    else
    {
        format(string, sizeof(string), "Đã có 1 vấn đề xảy ra khi bỏ tù %s's.", name);
        DCC_SendChannelMessage(Logs_Jail,string);
    }
    DeletePVar(index, "JailCPAccountDC");
    DeletePVar(index, "JailCPAccountReason");
    return 1;
}
/////////////////////////END DISCORD///////////////////////