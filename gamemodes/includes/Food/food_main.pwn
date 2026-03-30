#include <YSI\y_hooks>

#define 		MAX_FOOD				100			
#define         FASTFOOD_EDIT_THUCAN    9633

new PlayerText:TD_Hunger[MAX_PLAYERS][3];
new PlayerBar:PB_Hunger[MAX_PLAYERS][3];

new timeDoiDung[MAX_PLAYERS];
new timeUpdateHunger[MAX_PLAYERS];

enum E_SHOP_FOOD 
{
	Float:food_posX,
	Float:food_posY,
	Float:food_posZ,
	Float:food_rotZ,

	Text3D:foodLabel,
	foodObject,
};
new FoodInfo[MAX_FOOD][E_SHOP_FOOD];

enum E_THUCAN {
	food_tenthucan[128],
	food_giatien,
	food_hoiphuc,
	food_loai,	
};
new ThucAnInfo[][E_THUCAN] = {
	{"Nuoc Loc", 10, 3, 2},
	{"Nuoc Cam", 25, 5, 2},
	{"Ca Phe", 40, 10, 2},
	{"Banh Mi", 20, 5, 1},
	{"Com Tam", 55, 12, 1},
	{"Pho", 70, 20, 1}
};

stock saveFood() {
	new
		szFileStr[1024],
		File: fHandle = fopen("myFood.cfg", io_write);

	for(new iIndex; iIndex < MAX_FOOD; iIndex++)
	{
		format(szFileStr, sizeof(szFileStr), "%f|%f|%f|%f\r\n",
		FoodInfo[iIndex][food_posX],
		FoodInfo[iIndex][food_posY],
		FoodInfo[iIndex][food_posZ],
		FoodInfo[iIndex][food_rotZ]);
		fwrite(fHandle, szFileStr);
	}
 	return fclose(fHandle);
}

hook OnGameModeInit() {
	loadFood();
	return 1;
}

stock loadFood() {
    if(!fexist("myFood.cfg")) return 1;

	new szFileStr[128],
  		File: iFileHandle = fopen("myFood.cfg", io_read),
  		iIndex;

	while(iIndex < MAX_FOOD && fread(iFileHandle, szFileStr))
	{
		sscanf(szFileStr, "p<|>ffff",
		FoodInfo[iIndex][food_posX],
		FoodInfo[iIndex][food_posY],
		FoodInfo[iIndex][food_posZ],
		FoodInfo[iIndex][food_rotZ]);

        if(FoodInfo[iIndex][food_posX] != 0.0)
  		{
   			FoodInfo[iIndex][foodObject] = CreateDynamicObject(1340, FoodInfo[iIndex][food_posX], FoodInfo[iIndex][food_posY], FoodInfo[iIndex][food_posZ], 0.0, 0.0, FoodInfo[iIndex][food_rotZ], .worldid = 0, .streamdistance = 120.0);
   			
   			new string[1280];
   			format(string, sizeof(string), "{ffffff}QUAY BAN THUC AN (%d)\nNhan {ffff00}Y{FFFFFF} de mua thuc an", iIndex);
   			FoodInfo[iIndex][foodLabel] = CreateDynamic3DTextLabel(string, -1, FoodInfo[iIndex][food_posX], FoodInfo[iIndex][food_posY], FoodInfo[iIndex][food_posZ]+0.5,30.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, 0, 0, -1, 30.0);
  		}
  		++iIndex;
	}
 	return fclose(iFileHandle);
}