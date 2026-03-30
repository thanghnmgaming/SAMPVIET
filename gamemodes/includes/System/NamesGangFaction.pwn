#include <a_samp>
#include <ysi\y_hooks>

/*      Code Duoc Tao Boi:alexphuc
        Copy Vao Includes Roi Compile Khai Bao La Xong
	Code Co The Bi Loi Thi Tu Fix
*/
hook OnPlayerUpdate(playerid)
{

    	if(PlayerInfo[playerid][pFMember] < INVALID_FAMILY_ID)
        {
          new string[128];
          format(string, 128, "%s", FamilyInfo[playerid][FamilyName]);
          familylabel = Create3DTextLabel(string, 0x40FFFFFF, 30.0, 40.0, 0.0, 40.0, 0);
          Attach3DTextLabelToPlayer(familylabel, playerid, 0.0, 0.0, -0.5);
	}
	if(PlayerInfo[playerid][pDuty] == 1)
	{
	new string[128],iGroupID = PlayerInfo[playerid][pMember];
	format(string, 128, "%s", arrGroupData[iGroupID][g_szGroupName]);
	grouplabel = Create3DTextLabel(string, 0x40FFFFFF, 30.0, 40.0, 0.0, 40.0, 0);
        Attach3DTextLabelToPlayer(grouplabel, playerid, 0.0, 0.0, -0.5);
    	}
}