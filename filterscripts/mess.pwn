#include <a_samp>
#define CURRENT_MESSAGES 7 /*
This the the amount of messages you have. This number must be the exact number at ALL times!
*/
#define MESSAGE_COLOR 0xFCC500 /*
This is the color you want your random messages to be
*/
#define MESSAGE_INTERVAL 120 /*
This is the amount of seconds between each randomly sent message.
*/
new RM[CURRENT_MESSAGES][128];
forward SendRandomMessage();
public OnFilterScriptInit()
{
        print("\n------------------------------------------");
        print(" Load BotSystem ... [Thanh cong] ");
        print("--------------------------------------------\n");
        AddRandomMessage("[SAMPVIET] fb.com/phihung101 (rick) moi thac mac lien he!");
        AddRandomMessage("[SAMPVIET] Luat server da de ra pham luat se bi Jail/Prison 15 den 30 phut!");
        AddRandomMessage("[SAMPVIET] Su dung hack/cheat tai may chu se bi khoa tai khoan vinh vien!");
        AddRandomMessage("[SAMPVIET] Tham gia Discord: dsc.gg/sampviet24");
        AddRandomMessage("[Youtube] Youtube.com/@SAMPVIETCommunity");
        AddRandomMessage("[Fanpage] fb.com/sampviet24");
        AddRandomMessage("[Group] fb.com/groups/sampviet.net");
        SetTimer("SendRandomMessage", MESSAGE_INTERVAL * 4000, 1);
        return 1;
}

public SendRandomMessage()
{
        static lastmessage = 0;
        new rand = random(CURRENT_MESSAGES);
        while(rand == lastmessage && CURRENT_MESSAGES != 1)     { rand = random(CURRENT_MESSAGES);  }
        lastmessage = rand;
        SendClientMessageToAll(MESSAGE_COLOR, RM[lastmessage]);
}

stock AddRandomMessage(text[])
{
        for(new m; m < CURRENT_MESSAGES; m++)
        {
            if(!strlen(RM[m]))
                {
                        strmid(RM[m], text, 0, 127);
                        return 1;
                }
        }
        return 0;
}
