// add o stock
if(pCurWeap == 38 && PlayerInfo[playerid][pAdmin] == 0)
			{
			   Kick(playerid);
			}
			if(PlayerInfo[playerid][pHunger] <= 1 || PlayerInfo[playerid][pWater] <= 1)
			{
			    if(GetPlayerWeapon(playerid) != 0)
				{
					SetPlayerArmedWeapon(playerid, 0);
			    	SendClientMessage(i, COLOR_WHITE, "{FF0000}HE THONG{FFFFFF} Ban dang bi doi bung hoac khac nuoc, nen khong the cam sung");
			    }
			}
			if(pCurWeap != pCurrentWeapon{playerid})
			{
			    OnPlayerChangeWeapon(playerid, pCurWeap);
			    pCurrentWeapon{playerid} = pCurWeap;
			}
		    //anti an lol
			new drunknew = GetPlayerDrunkLevel(playerid);
			if (drunknew < 100)
			{ // go back up, keep cycling.
			    SetPlayerDrunkLevel(playerid, 2000);
			}
			else
			{

			    if (pDrunkLevelLast[playerid] != drunknew) {

			        new wfps = pDrunkLevelLast[playerid] - drunknew;

			        if ((wfps > 0) && (wfps < 200))
			            pFPS[playerid] = wfps;

			        pDrunkLevelLast[playerid] = drunknew;
			    }

			}

// tim 2 cai duoi 
//forward Float: player_get_speed(playerid);
//public Float: player_get_speed(playerid)

if (PlayerInfo[i][pHospital] == 0 && GetPVarInt(i, "Injured") != 1 && GetPVarInt(i, "IsFrozen") == 0 && GetPVarInt(i, "PlayerCuffed") == 0)
		{
			if (++PlayerInfo[i][pHungerTimer] >= 1200 && PlayerInfo[i][pHunger] > 0) // 20 minutes
			{
				PlayerInfo[i][pHungerTimer] = 0;
				PlayerInfo[i][pHunger] -= 6;
				PlayerInfo[i][pWater] -= 8;
				if (PlayerInfo[i][pHunger] < 0)
					PlayerInfo[i][pHunger] = 0;
				if(PlayerInfo[i][pWater] < 0)
				    PlayerInfo[i][pWater] = 0;
				SetPlayerProgressBarValue(i,HungerEx[i],PlayerInfo[i][pHunger]+8);
    			UpdatePlayerProgressBar(i,HungerEx[i]);
    			SetPlayerProgressBarValue(i,HungerEx2[i],PlayerInfo[i][pWater]+8);
    			UpdatePlayerProgressBar(i,HungerEx2[i]);
			}

// add o case 15 stock HospitalSpawn(playerid)
case 15: //TR - Bayside
			{
				if(PlayerInfo[playerid][pSHealth] > 0) {
					SetPlayerArmor(playerid, PlayerInfo[playerid][pSHealth]);
				}
				SetPlayerHealth(playerid, 50.0);
				DeletePVar(playerid, "MedicBill");
				GivePlayerCash(playerid, -500);
				for(new z; z < MAX_GROUPS; z++)
				{
					if(arrGroupData[z][g_iAllegiance] == 1)
					{
						if(arrGroupData[z][g_iGroupType] == 5)
						{
							new str[128], file[32], month, day, year;
							getdate(year,month,day);
							Tax += 500;
							format(str, sizeof(str), "%s has their medical fees, adding $500 to the vault.", GetPlayerNameEx(playerid));
							format(file, sizeof(file), "grouppay/%d/%d-%d-%d.log", z, month, day, year);
							Log(file, str);
							break;
						}
					}
				}
				Misc_Save();
				SendClientMessage(playerid, TEAM_CYAN_COLOR, "Hoa don benh vien $500. Chuc mot ngay tot lanh!");
				SetPlayerPos(playerid, -2486.7124,2234.5493,4.8438);
				SetPlayerFacingAngle(playerid, -90);
				PlayerInfo[playerid][pHospital] = 0;
				SetCameraBehindPlayer(playerid);
				TogglePlayerControllable(playerid, 1);
				PlayerInfo[playerid][pHunger] = 50;
				PlayerInfo[playerid][pWater] = 50;
				SetPlayerProgressBarValue(playerid,HungerEx[playerid],PlayerInfo[playerid][pHunger]+8);
        		UpdatePlayerProgressBar(playerid,HungerEx[playerid]);
        		SetPlayerProgressBarValue(playerid,HungerEx2[playerid],PlayerInfo[playerid][pWater]+8);
        		UpdatePlayerProgressBar(playerid,HungerEx2[playerid]);
	            PlayerInfodl[playerid][dlish] = 50;
	            SetPlayerHealth(playerid, 50);
		        if(!PlayerInfo[playerid][pInsurance])
		        {
			        SendClientMessage(playerid, TEAM_CYAN_COLOR, "Ban da bi tinh them tien vi khong co bao hiem!");
			        GameTextForPlayer( playerid, "~w~Ban da duoc suat vien, ~n~Vui long mua ~r~bao hiem ~b~de giam gia tien ra vien!", 5000, 6 );
                }
		        PlayerInfo[playerid][pHydration] = 100;
			}
	    }
	}

}

// add o dong\ nao cx dc if(GetPVarInt(playerid, "MedicBill") == 1 && PlayerInfo[playerid][pJailTime] == 0)

#if defined zombiemode
	    	if(zombieevent == 1 && GetPVarType(playerid, "pIsZombie"))
			{
				SpawnZombie(playerid);
  				return 1;
			}
			#endif
			SendClientMessage( playerid, TEAM_CYAN_COLOR, "Truoc khi ban xuat vien, nhan vien benh vien se tich thu toan bo vu khi cua ban." );
			PlayerInfo[playerid][pDuty] = 0;
			PlayerInfo[playerid][pVW] = 0;
			PlayerInfo[playerid][pInt] = 0;
			PlayerInfo[playerid][pHunger] = 50;
			PlayerInfo[playerid][pWater] = 50;
			SetPlayerProgressBarValue(playerid,HungerEx[playerid],PlayerInfo[playerid][pHunger]+8);
        	UpdatePlayerProgressBar(playerid,HungerEx[playerid]);
        	SetPlayerProgressBarValue(playerid,HungerEx2[playerid],PlayerInfo[playerid][pWater]+8);
        	UpdatePlayerProgressBar(playerid,HungerEx2[playerid]);

			//Tazer & Cuff reset
			PlayerInfo[playerid][pHasCuff] = 0;
			PlayerInfo[playerid][pHasTazer] = 0;

			// decrease fitness by 8
			if (PlayerInfo[playerid][pFitness] >= 6)
				PlayerInfo[playerid][pFitness] -= 6;
			else
				PlayerInfo[playerid][pFitness] = 0;

			SetPlayerVirtualWorld(playerid, 0);
			ResetPlayerWeapons(playerid);

			if( GetPVarInt( playerid, "EventToken" ) == 1 )
			{
				//SendClientMessage( playerid, COLOR_WHITE, "As you've just come from an event, your weapons have been refunded." );
			}
			else
			{
				ResetPlayerWeaponsEx(playerid);
			}

// add o stock SetPlayerSpawn(playerid) 
if(PlayerInfo[playerid][pCredits] >= ShopItems[19][sItemPrice])
			    {
			        GivePlayerCredits(playerid, -ShopItems[19][sItemPrice], 1);
			        printf("Price19: %d", ShopItems[19][sItemPrice]);
			    	SetPVarInt(playerid, "HospitalTimer", 5);
			    	SetPVarInt(playerid, "HealthCareActive", 1);
                    AmountSold[19]++;
					AmountMade[19] += ShopItems[19][sItemPrice];
			    	//ShopItems[19][sSold]++;
					//ShopItems[19][sMade] += ShopItems[19][sItemPrice];
					new szQuery[128];
				 	format(szQuery, sizeof(szQuery), "UPDATE `sales` SET `TotalSold19` = '%d', `AmountMade19` = '%d' WHERE `Month` > NOW() - INTERVAL 1 MONTH", AmountSold[19], AmountMade[19]);
					mysql_function_query(MainPipeline, szQuery, false, "OnQueryFinish", "i", SENDDATA_THREAD);

			    	format(string, sizeof(string), "[HC] [User: %s(%i)][IP: %s][Credits: %s][Nang cao][Price: %s]", GetPlayerNameEx(playerid), GetPlayerSQLId(playerid), GetPlayerIpEx(playerid), number_format(PlayerInfo[playerid][pCredits]), number_format(ShopItems[19][sItemPrice]));
					Log("logs/credits.log", string), print(string);
				}
				else
				{
				    SetPVarInt(playerid, "HospitalTimer", 10);
				    SendClientMessage(playerid, COLOR_CYAN, "Ban khong du credits de mua goi cham soc suc khoe nang cao.");
				}
			}
			SetTimerEx("OtherTimerEx", 1000, false, "ii", playerid, TYPE_HOSPITALTIMER);
		}
		new Float: x, Float: y, Float: z;
		GetPlayerPos(playerid, x, y, z);
		if(x == 0.0 && y == 0.0)
		{
  			SetPlayerInterior(playerid,0);
			SetPlayerPos(playerid, -2437.302490, 508.727020, -80.0); // sfvip
			SetPlayerFacingAngle(playerid, 359.4621);
			SetCameraBehindPlayer(playerid);
		}
		SetPlayerToTeamColor(playerid);
		SetPlayerProgressBarValue(playerid,HungerEx[playerid],PlayerInfo[playerid][pHunger]+8);
		UpdatePlayerProgressBar(playerid,HungerEx[playerid]);
		SetPlayerProgressBarValue(playerid,HungerEx2[playerid],PlayerInfo[playerid][pWater]+8);
		UpdatePlayerProgressBar(playerid,HungerEx2[playerid]);
		
		TextDrawShowForPlayer(playerid,TDE_Hunger[0]);
		TextDrawShowForPlayer(playerid,TDE_Hunger[1]);

		return 1;
	}
	return 1;
}

// add o case 17,18,19,24: cua stock UseItemBL(playerid,slot)

case 17,18,19,24:
	    {
	        if(PlayerInfo[playerid][pWater] < 100){
	            new s = PlayerInfo[playerid][pnameb][slot]-17;
	            PlayerInfo[playerid][pWater] += FoodInfo[s][fd_Water];
	            if(PlayerInfo[playerid][pWater] > 100) PlayerInfo[playerid][pWater] = 100;
        		SetPlayerProgressBarValue(playerid,HungerEx2[playerid],PlayerInfo[playerid][pWater]+8);
        		UpdatePlayerProgressBar(playerid,HungerEx2[playerid]);
        		if(GetPVarInt(playerid, "Injured") != 1 && !IsPlayerInAnyVehicle(playerid) && PlayerCuffed[playerid] == 0)
        		{
					ApplyAnimation(playerid, "FOOD", "EAT_Burger", 3.0, 0, 0, 0, 0, 0, 1);
				}
	            if(PlayerInfo[playerid][pnumberb][slot] > 1)
			 	{
				 	PlayerInfo[playerid][pnumberb][slot] -= 1;
				}
				else
				{
					PlayerInfo[playerid][pnameb][slot] = 0;
					PlayerInfo[playerid][pnumberb][slot] = 0;
				}
	        }
	    }
// add o CMD:setstat
case 57:
				{
					if (amount <= 0)
					{
						amount = 1;
						PlayerInfo[playerid][pHungerTimer] = 1799;
					} else if (amount > 100)
					{
						amount = 100;
					}

					PlayerInfo[playerid][pHungerDeathTimer] = 0;

					PlayerInfo[giveplayerid][pWater] = amount;
					format(string, sizeof(string), "   %s's water has been set to %i.", GetPlayerNameEx(giveplayerid), amount);
					SetPlayerProgressBarValue(giveplayerid,HungerEx2[giveplayerid],PlayerInfo[giveplayerid][pWater]+8);
        			UpdatePlayerProgressBar(giveplayerid,HungerEx2[giveplayerid]);
				}

/*add o case LOADMOTDDATA_THREAD: cua forward OnQueryFinish(resultid, extraid, handleid);
                                      public OnQueryFinish(resultid, extraid, handleid)*/

cache_get_field_content(row,  "Water", szResult, MainPipeline); PlayerInfo[extraid][pWater] = strval(szResult);

// add o stock g_mysql_SaveAccount(playerid)
SavePlayerInteger(query, GetPlayerSQLId(playerid), "Water", PlayerInfo[playerid][pWater]);

//add o for(new v = 0; v < MAX_PLAYERTOYS; v++

PlayerInfo[playerid][pWater] = 100;

// add o public OnPlayerEnterVehicle(playerid, vehicleid, ispassenger)

    if(PlayerInfo[playerid][pHunger] <= 1 || PlayerInfo[playerid][pWater]  <= 1)
    {
        if(ispassenger == 0)
	   	{
	        new Float:slx, Float:sly, Float:slz;
			GetPlayerPos(playerid, slx, sly, slz);
			SetPlayerPos(playerid, slx, sly, slz+1.3);
			PlayerPlaySound(playerid, 1130, slx, sly, slz+1.3);
			RemovePlayerFromVehicle(playerid);
			defer NOPCheck(playerid);
			SendClientMessage(playerid, COLOR_GRAD2, "{FF0000}HE THONG{FFFFFF} Ban dang bi doi bung hoac khac nuoc, nen khong the lai xe");
			return 1;
		}
    }
