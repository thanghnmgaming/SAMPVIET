#pragma warning disable 238, 216
#pragma warning disable 208, 213, 201, 217, 219, 209, 235, 202
#pragma disablerecursion
#define SERVER_GM_TEXT "SAMPVIET.NET"

#include <a_samp>
#include <a_mysql>
#include <streamer>
#include <ZCMD>
#include <notify>
#include <sscanf2>
#include <foreach>
#include <YSI\y_timers>
#include <YSI\y_utils>
#include <YSI\y_ini>
#include <progress2>
#include <compat>
#include <DialogCenter>
#include <easyDialog>
#include <keypad>
#include <physics>

#if defined SOCKET_ENABLED
#include <socket>
#endif
#include "./includes/sf-pro.pwn"
main() {}
// main
#include "./includes/LoginRegister/Main.pwn"
//============================================================================ --- ============================================================================//
																				#include "./includes/Job/Main.pwn"
																				#include "./includes/Job/ThamTu.pwn"
																				#include "./includes/Job/LuatSu.pwn"
																				#include "./includes/Job/GaiDiem.pwn"
																				#include "./includes/Job/VeSi.pwn"
																				#include "./includes/Job/ThoSuaXe.pwn"
																				#include "./includes/Job/ThoThuCong.pwn"
																				#include "./includes/Job/BanVuKhi.pwn"
																				#include "./includes/Job/TaxiCompany.pwn"
																				#include "./includes/Job/GiaoVatLieu.pwn"
																				#include "./includes/Job/PizzaBoy.pwn"
																				#include "./includes/Job/Trucker.pwn"
																				#include "./includes/Job/BocVac.pwn"
																				#include "./includes/Job/Miner.pwn"
																				#include "./includes/Job/Loading.pwn"
																				#include "./includes/Job/TimDuong.pwn"
																				#include "./includes/Job/ContainerDelivery.pwn"
																				#include "./includes/Job/PetroJob.pwn"
																				#include "./includes/Job/chatgo.pwn"
																				#include "./includes/Job/raumuong.pwn"
																				#include "./includes/Job/haican.pwn"

																				//----------------
																				#include "./includes/System/Phone.pwn"
																				#include "./includes/System/Menu.pwn"
																				#include "./includes/System/Mechanic.pwn"
																				#include "./includes/System/Safezone.pwn"
																				#include "./includes/System/SpeedoMeter.pwn"
																				#include "./includes/System/Spec.pwn"
																				#include "./includes/System/HospitalPlayer.pwn"
																				#include "./includes/System/StoreRob.pwn"
																				#include "./includes/System/Fly.pwn"
																				#include "./includes/System/BOT.pwn"
																				#include "./includes/System/Faction.pwn"
																				#include "./includes/System/Bank.pwn"
																				#include "./includes/System/CuopNha.pwn"
																				#include "./includes/System/InventoryVehicle.pwn"
																				#include "./includes/System/thibanglai.pwn"
																				#include "./includes/System/Administrator.pwn"
																				#include "./includes/System/XepHang.pwn"
																				#include "./includes/System/DOC.pwn"
																				#include "./includes/System/HopQua.pwn"
																				#include "./includes/System/animlist.pwn"
																				#include "./includes/System/AntiHackWeapons.pwn"
																				#include "./includes/System/mask.pwn"
																				#include "./includes/System/chet.pwn"
																				#include "./includes/System/repfam.pwn"
																				#include "./includes/System/mapping.pwn"
																				#include "./includes/System/tromxe.pwn"
																				#include "./includes/System/MechanicMod.pwn"
																				#include "./includes/System/QuaTang.pwn"
																				
																				#include "./includes/Name/NamePlayer.pwn"
																				//#include "./includes/Name/discord.pwn"
	
																				
																				//----------------
																				#include "./includes/CuaHang/Main.pwn"
																				#include "./includes/CuaHang/Biz247.pwn"
																				
																				//----------------
																				#include "./includes/Event/BaiCao.pwn"
																				#include "./includes/Event/Capture.pwn"
																				//----------------
																				#include "./includes/Guild/GuildSafegang.pwn"

																				//----------------
																				#include "./includes/NhiemVu/Main.pwn"
																				#include "./includes/CuaHang/oocshop.pwn"
																				//----------------

																				#include "./includes/Food/food_main.pwn"
																				#include "./includes/Food/food_function.pwn"
																				#include "./includes/Food/food_cmd.pwn"
																				#include "./includes/Food/food_callback.pwn"
																				//----------------
													
																				#include "./includes/ATM/ATMDelivery.pwn"
																				//----------------
													
																				#include "./includes/Tet/lixi.pwn"
																				//-----------------																				
																			  
																		
																				//============= Tienich ==============
																				#include "./includes/tienich/Grab.pwn"
																				#include "./includes/tienich/biensoxe.pwn"
																				#include "./includes/tienich/quanly.pwn"
																				#include "./includes/tienich/tunhan.pwn"
																				#include "./includes/tienich/giaobao.pwn"
																				#include "./includes/tienich/gift.pwn"
																				#include "./includes/tienich/8ballpool.pwn"
																				#include "./includes/tienich/mauxe.pwn"
																				//============= TAIXIU ==============
																				#include "./includes/TX/taixiu_main.pwn"
																				#include "./includes/TX/taixiu_cmd.pwn"
																				#include "./includes/TX/taixiu_callback.pwn"
																				#include "./includes/TX/taixiu_function.pwn"
																				//============ rac ================
																				#include "./includes/Trash/trash_main.pwn"
																				#include "./includes/Trash/trash_layrac.pwn"
																				#include "./includes/Trash/trash_thuexe.pwn"


//============================================================================ --- ============================================================================//

public OnGameModeInit()
{
	g_mysql_Init();
	CreateVehicle(520, 2109.1763, 1503.0453, 32.2887, 82.2873, -1, -1, 60);
	return 1;
}

public OnGameModeExit()
{
    g_mysql_Exit();
	return 1;
}
