#include <amxmodx>
#include <reapi>

#define PLUGIN "MatchMaking"
#define VERSION "0.1"
#define AUTHOR "jbengine"

enum _: ePlayerData {
    USERNAME[MAX_NAME_LENGTH],
	AUTHID[MAX_AUTHID_LENGTH],
	ANOTHERINFO[512],
    KILLS,
    DEATHS,
    ASSISTEANS,
    
    PASSWORD
} new g_ClanWarData[MAX_PLAYERS+1][cwData]

new g_iRouns = 0,
    g_iWinsBlue = 0,
    g_iWinsRed = 0,
    g_bWarmup = false,
    g_bMatch = false,


enum _: eTimes {
    WARMUP,
    ROUND,
    PAUSE,
    ROUNDSTART,
    NEXTROUND,
    BOMB
}
new Trie:g_tTimes;