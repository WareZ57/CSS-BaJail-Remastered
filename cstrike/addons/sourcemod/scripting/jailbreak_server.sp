#pragma semicolon 1
#pragma newdecls required

#include <sourcemod>

ConVar g_cvEnable;

public Plugin myinfo =
{
	name = "BaJail server config",
	author = "CSS-BaJail-Remastered",
	description = "Exécute cfg/jailbreak_server.cfg à chaque map, sans ligne à ajouter dans server.cfg",
	version = "1.0.2",
	url = "https://github.com/WareZ57/CSS-BaJail-Remastered"
};

public void OnPluginStart()
{
	g_cvEnable = CreateConVar("sm_jailbreak_server_cfg", "1", "1 = exécuter cfg/jailbreak_server.cfg à chaque map (réglages de partie du pack)", _, true, 0.0, true, 1.0);
}

public void OnConfigsExecuted()
{
	if (g_cvEnable.BoolValue)
	{
		ServerCommand("exec jailbreak_server.cfg");
	}
}
