#include <amxmodx>
#include <reapi>

#define PLUGIN "ClanWars Mix"
#define VERSION "1.0"
#define AUTHOR "jbengine"

enum _: {
    TEAM1 = 0,
    TEAM2,
    MAXTEAM
}
enum _: {
    ROUNDs = 0,
    ROUND,
    MAXROUND
}

enum _: CVARS {
	WARMUP_TIME,
    DEMO_NAME[64],
    SERVER_NAME[64],
    WARS,

    BD_SERVER,
    BD_USER,
    BD_PASS,
    DB_TABLE_MATCH,
    DB_TABLE_PLAYER,

	TEAM_NAME[MAXTEAM][64],
    FILES_MUSIC[MAXTEAM][128],
};
new g_ConfigData[CVARS];

enum _: PLAYER_DATA {
    NICK[64],
    STEAMID[64],
    TEAM,
    KILL[MAXROUND],
    DEATH[MAXROUND],
    ASSISTEAN[MAXROUND]
}
new g_PlayerData[32][PLAYER_DATA];

enum _: MATCH_DATA {
    ROUNDS,
    WINS[MAXTEAM],
    PAUSE[MAXTEAM]
}
new g_MatchData[MATCH_DATA];

new Array:g_aMatchInfo;

#define MENU_ID "MainMenu";
new g_iMenu;
