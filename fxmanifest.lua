fx_version 'adamant'
game 'gta5'

shared_script 'cfg/cfg.lua'

client_scripts {
    "@vrp/client/Tunnel.lua",
	"@vrp/client/Proxy.lua",
    "@parea/area.lua",
    'client/client.lua'
}

server_scripts {
    '@vrp/lib/utils.lua',
    'server/server.lua'
}

