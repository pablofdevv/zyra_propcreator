# zyra_propcreator

Recurso para FiveM (Qbox) que permite colocar, mover, girar y eliminar props en el mundo desde un panel web integrado (NUI). Los props se guardan en MySQL, se agrupan en grupos activables y pueden tener caducidad y restricciones de acceso por jugador y zona.

## Características

- Panel NUI (`web/dist`) abierto con el comando `/propcreator` (configurable en `config.lua`, clave `command`).
- Colocación con gizmo para mover y rotar props (`modules/client/gizmo.lua`), con teclas registradas con `lib.addKeybind`.
- Grupos de props con activación y desactivación.
- Persistencia en MySQL: los props, grupos y accesos se sincronizan a los clientes al conectar.
- Accesos por jugador a grupos concretos, con zonas opcionales definidas como polígonos (`modules/server/player_access.lua`).
- Caducidad de props mediante `lib.cron`, con la expresión definida en `expiryCron`.
- Registro de acciones con `lib.logger` (`modules/server/logs.lua`).
- Idioma español o inglés según `locale` (`locales/es.json`, `locales/en.json`).

## Dependencias

Declaradas en `fxmanifest.lua` (`dependencies`):

- `ox_lib`
- `oxmysql`

Usadas por el código pero no declaradas en `dependencies`:

- `qbx_core`: se importa en `client_scripts` (`@qbx_core/modules/playerdata.lua`) y lo usa el bridge de `modules/bridge/`. Si no está iniciado, el bridge no carga.

## Requisitos previos

- Servidor FiveM con Qbox (`qbx_core`). El único bridge incluido es el de Qbox.
- Base de datos MySQL accesible por `oxmysql`.
- ACE configurados si se quieren niveles de permiso (ver Configuración).

## Instalación

1. Copia la carpeta `zyra_propcreator` en tu carpeta `resources`.
2. En `server.cfg`, asegura las dependencias antes del recurso:

```
ensure ox_lib
ensure oxmysql
ensure qbx_core
ensure zyra_propcreator
```

3. No hay archivo SQL que importar. Las tablas `ar_props`, `ar_prop_groups` y `ar_props_player_access` se crean automáticamente al iniciar (`createTables` en `modules/server/main.lua`).

## Configuración

Todo está en `config.lua`:

- `brand`, `version`: datos informativos.
- `expiryCron`: frecuencia de comprobación de props caducados (formato cron, por defecto `*/5 * * * *`).
- `locale`: `es` o `en`.
- `ace`: nombres de ACE por nivel (`[1] = 'mod'`, `[2] = 'admin'`, `[3] = 'superadmin'`). Los niveles son acumulativos.
- `allowEveryone` y `defaultEveryoneLevel`: si `allowEveryone` es `true`, cualquier jugador recibe el nivel `defaultEveryoneLevel`.
- `command`: nombre del comando para abrir el panel.

Nota de seguridad: con la configuración actual (`allowEveryone = true` y `defaultEveryoneLevel = 2`), cualquier jugador tiene nivel 2, es decir, puede añadir, mover y eliminar props y ver el mapa (`getPlayerLevel` en `modules/server/main.lua`). Para restringirlo, pon `allowEveryone = false`.

## Uso

- Escribe `/propcreator` en el chat (o el valor de `command`) para abrir el panel.
- Los eventos internos (prefijo `zyra_propmanager:`) están definidos en `modules/server/*.lua` y `modules/client/*.lua`.

## Estructura

```
zyra_propcreator/
├── config.lua              Configuración general
├── fxmanifest.lua
├── locales/                Textos en es.json y en.json
├── shared/locale.lua       Inicializa lib.locale
├── modules/
│   ├── bridge/             Bridge de Qbox (cliente y servidor)
│   ├── client/             Gizmo, gestor de props, traducciones y arranque
│   └── server/             Props, grupos, accesos, logs y arranque (tablas y cron)
└── web/dist/               Interfaz compilada (HTML, JS, CSS y fuentes)
```

## Limitaciones y estado

- No se ha probado en un servidor FiveM. La instalación no está verificada.
- El código fuente de la interfaz NUI no está incluido; solo está la versión compilada en `web/dist`.
- `qbx_core` no aparece en `dependencies` del manifiesto (ver Dependencias).
- Seguridad: ver la nota de `allowEveryone` en Configuración.

## Créditos

- Iconos: PrimeIcons (archivos `primeicons-*` incluidos en `web/dist/assets`).

## Licencia

El propietario todavía no ha definido la licencia de este recurso.
