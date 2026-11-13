return {

    brand = 'Zyra Store',
    version = '1.2.0',

    -- --- Expiry cron ---------------------------------------------------------
    -- How often to check for and remove expired props.
    -- Uses standard cron syntax.
    -- Examples: '*/5 * * * *' = every 5 minutes, '*/1 * * * *' = every minute
    expiryCron = '*/5 * * * *',

    -- --- Locale ---------------------------------------------------------------
    locale = 'es',

    -- --- Permission levels ----------------------------------------------------
    -- Levels are cumulative - each level includes all levels below it.
    --   1 (toggleGroups) – enable / disable prop groups
    --   2 (manage)       – add, move and delete props; view the map
    --   3 (playerAccess) – view and edit the player access list
    ace = {
        [1] = 'mod',
        [2] = 'admin',
        [3] = 'superadmin',
    },

    -- --- Public access --------------------------------------------------------
    -- When true, any player can open /propcreator and manage props without ACE.
    allowEveryone = true,
    defaultEveryoneLevel = 2,

    command = 'propcreator',
}
