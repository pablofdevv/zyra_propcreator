fx_version 'cerulean'
game 'gta5'
lua54 'yes'
use_experimental_fxv2_oal 'yes'

description 'Zyra Store - Prop Creator'
author 'Zyra Store'
version '1.2.0'

ox_lib 'locale'

dependencies {
    'ox_lib',
    'oxmysql',
}

shared_scripts {
    '@ox_lib/init.lua',
    'shared/locale.lua',
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'modules/bridge/server/*.lua',
	'modules/server/*.lua',
}

client_scripts {
    '@qbx_core/modules/playerdata.lua',
    'modules/bridge/client/*.lua',
	'modules/client/*.lua',
}

ui_page 'web/dist/index.html'

files {
    'config.lua',
    'locales/*.json',
	'web/dist/index.html',
	'web/dist/**/*',
}