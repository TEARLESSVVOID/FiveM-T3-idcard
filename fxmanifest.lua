fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'T3'
version '2.1.0'
description 'T3 ID Card - standalone custom ID card with ox_inventory item support (/idcard, /setidcard, /giveid, /givelicense)'

ui_page 'ui/index.html'

shared_scripts {
    'config.lua',
    'addresses.lua',
}

client_scripts {
    'client/main.lua',
}

server_scripts {
    'server/main.lua',
}

files {
    'ui/index.html',
    'ui/style.css',
    'ui/script.js',
    'ui/img/id_background.jpeg',
}
