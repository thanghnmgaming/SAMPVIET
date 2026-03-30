#include <YSI\y_hooks>

#define 				MAX_PHIEN_TAIXIU                10000
#define  				MIN_TAIXIU 						200 // 200$
#define  				MAX_TAIXIU 						100000 // 100K$

#define 				THOIGIAN_TAIXIU					120

#define                 DIALOG_TAIXIU                   (9990)
#define                 DIALOG_LS_TAIXIU                (9991)
#define                 DIALOG_DANGKY_TAIXIU            (9992)
#define                 DIALOG_DATCUOC_TAI              (9993)
#define                 DIALOG_DATCUOC_XIU              (9994)
#define                 DIALOG_THEMTIEN_TAIXIU          (9995)


new LockTaiXiu = 0;
new HeThongTaiXiu = 0;
new Phientaixiu = 1;
new KetQuaTaiXiu = 0;
new TimeTaiXiu = THOIGIAN_TAIXIU;
new ChonTaiAll = 0;
new ChonXiuAll = 0;
new TienCuocTaiAll = 0;
new TienCuocTraAll = 0;
new TienCuocXiuAll = 0;
new IdTaiWin = -1;
new IdXiuWin = -1;
new TienIdTaiWin = -1;
new TienIdXiuWin = -1;
new ChonTaiXiu[MAX_PLAYERS];
new TimeChonTaiXiu[MAX_PLAYERS];
new TienCuocTaiXiu[MAX_PLAYERS];
new khoaDatCuocTX = 0;

// ---------------------------------------------------------------

new tx_Time[MAX_PHIEN_TAIXIU][1280];    
new tx_countMoney_Tai[MAX_PHIEN_TAIXIU]; 	
new tx_countMoney_Xiu[MAX_PHIEN_TAIXIU]; 	
new tx_Ketqua[MAX_PHIEN_TAIXIU][128];    	
new tx_NguoiWinner[MAX_PHIEN_TAIXIU][128];	
new tx_WinnerMoney[MAX_PHIEN_TAIXIU];	