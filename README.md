<!-- ░▒▓█ DOTFILES :: NETRUNNER █▓▒░ -->

# `> dotfiles.deck`

### `// cyberpunk · netrunner · cachyos · niri //`

```
//: N E T R U N N E R   N O D E
   bg #0a0e14   ·   fg #e6f1ff
   magenta #ff2cf1   ·   cyan #00f0ff   ·   amber #f9f871
```

Dotfiles del setup **cyberpunk-netrunner** para [CachyOS](https://cachyos.org)
(Arch-based) corriendo [niri](https://github.com/YaLTeR/niri) — un compositor
Wayland con workspaces scrollables horizontales. Todo el stack está acoplado a
una sola paleta neón sobre fondo casi-negro, sin compromisos.

![desktop](docs/screenshot-desktop.png)

> Los screenshots vendrán después. Por ahora, los archivos hablan.

---

## `>> STACK`

| capa            | software                                                      |
| --------------- | ------------------------------------------------------------- |
| compositor      | [niri](https://github.com/YaLTeR/niri) (Wayland, scrollable)  |
| shell / panel   | [noctalia](https://noctalia.dev) (Quickshell-based)           |
| terminal        | [alacritty](https://alacritty.org)                            |
| prompt          | [starship](https://starship.rs)                               |
| shell login     | [fish](https://fishshell.com) + `cachyos-fish-config`         |
| editor          | [micro](https://micro-editor.github.io)                       |
| monitor         | [btop](https://github.com/aristocratos/btop)                  |
| fetch           | [fastfetch](https://github.com/fastfetch-cli/fastfetch)       |
| fuentes         | JetBrainsMono Nerd Font · Adwaita Sans                        |
| cursor          | capitaine-cursors                                             |

---

## `>> PALETA — netrunner`

Una sola paleta vive en `noctalia/colors.json` (Material You tokens) y se
replica en cada app. Hex codes oficiales:

| token      | hex       | rol                                          |
| ---------- | --------- | -------------------------------------------- |
| surface    | `#0a0e14` | fondo principal (near-black con tinte azul)  |
| surfaceVar | `#13182a` | fondo elevado (barras, paneles)              |
| hover      | `#1f2740` | hover / selección                            |
| onSurface  | `#e6f1ff` | texto principal (cool white)                 |
| onSurfVar  | `#7a88a1` | texto muted                                  |
| outline    | `#3b4a6b` | bordes / divisores                           |
| primary    | `#ff2cf1` | magenta neón — acento principal              |
| secondary  | `#00f0ff` | cyan neón — acento secundario                |
| tertiary   | `#f9f871` | amber — highlights, búsqueda, warnings       |
| error      | `#ff3864` | rojo neón — errores, críticos                |
| accent g   | `#36f9a4` | verde neón (git/diff/free meters)            |

Las dos primarias (magenta + cyan) aparecen como **gradientes diagonales** en
los focus-rings de niri, en el cursor de alacritty, en los chevrons de starship
y en los meters de btop. La amber se reserva para info crítica (warnings,
search highlights). Todo va sobre `#0a0e14` para que el contraste sea brutal.

---

## `>> HARDWARE TARGET`

Pensado para un setup **triple monitor**: dos paneles primarios (1080p + 1440p
alto refresh) más una TV secundaria por HDMI usada como dashboard de media.
Los outputs en `config/niri/cfg/display.kdl` están nombrados `DP-1`, `DP-2` y
`HDMI-A-1` — ajústalos con `niri msg outputs` antes de cargar.

Funciona perfectamente en single-monitor: solo deja activo `DP-1` o renombra
el output que quieras usar.

---

## `>> INSTALACIÓN`

### Opción A — copia manual

```fish
git clone https://github.com/PandaAkiraNakai/dotfiles.git ~/dotfiles
cd ~/dotfiles
cp -r config/* ~/.config/
```

### Opción B — symlinks con stow

```fish
sudo pacman -S stow
git clone https://github.com/PandaAkiraNakai/dotfiles.git ~/dotfiles
cd ~/dotfiles
# stow espera una capa de "package" — ajusta según tu layout:
stow -t ~/.config config
```

### Dependencias mínimas

Sobre Arch / CachyOS:

```fish
sudo pacman -S niri alacritty starship fish micro btop fastfetch \
               ttf-jetbrains-mono-nerd capitaine-cursors qt6-wayland
# noctalia: ver https://noctalia.dev (necesita quickshell)
```

Después del primer login, en niri ejecuta `qs -c noctalia-shell` (el
`autostart.kdl` ya lo lanza solo) y abre el panel de noctalia para que regenere
los paths a wallpapers / avatar.

---

## `>> NOTAS POR APP`

**niri** — Workspaces scrollables horizontales, layout modular en
`config/niri/cfg/*.kdl`. Keybinds con `Mod=Super`: `Mod+Return` abre alacritty,
`Mod+A` el launcher de noctalia, `Mod+M` salta al workspace `media`. Presets
de monitores con `Mod+C` / `Mod+Shift+C` / `Mod+CTRL+C` que también mueven el
audio sink. Regla `gamescope` para forzar fullscreen+focus cuando Proton no
negocia bien. Focus-ring con gradiente magenta→cyan.

**noctalia** — Bar arriba con opacity 0.78, dock flotante abajo en auto-hide,
control-center a la derecha. Esquema de colores predefinido `Netrunner`
(`colorSchemes.predefinedScheme`), fuente fija JetBrainsMono Nerd Font. Plugin
`polkit-agent` activado vía `plugins.json` (se baja solo desde
`noctalia-dev/noctalia-plugins`).

**alacritty** — Opacity 0.88 con blur, título de ventana `//: NETRUNNER`,
JetBrainsMono Nerd Font 12pt, 110x32, cursor magenta beam parpadeante. Paleta
completa cyberpunk en `[colors.normal]` / `[colors.bright]`.

**starship** — Prompt en dos líneas con caja angular (`╭─` / `╰─`), os-icon,
user@host, path con substituciones para `Documentos`/`Descargas`/`Imágenes`,
git status compacto, languages a la derecha. Palette `netrunner` propia.

**fish** — `config.fish` mínimo: hereda de `cachyos-fish-config`, exporta
`ANDROID_HOME`, `JAVA_HOME`, `FLUTTER_HOME` para dev mobile, y lanza
`starship`. Sin aliases personales — el repo es para la estética, no para
forzar workflow ajeno.

**micro** — Solo carga el colorscheme `netrunner` (incluido en
`config/micro/colorschemes/netrunner.micro`). Mapea todos los token classes
(identifiers, constants, symbols, diff, gutter) a la paleta.

**btop** — Tema `netrunner` con gradientes cyan→magenta→red para CPU/temp,
green→yellow→red para used memory, magenta→yellow→cyan para network. Boxes:
proc + cpu + mem + net. `theme_background = False` para terminal transparente.

**fastfetch** — Logo ASCII `panda` con tag `N E T R U N N E R` en magenta+cyan
+amber. Layout `╭─ //: N E T R U N N E R   N O D E ─╮` arriba, módulos
agrupados por separadores. Logo alternativo `logo-netrunner.txt` con escudo
ASCII si prefieres algo menos animal.

---

## `>> ESTRUCTURA`

```
config/
├── alacritty/alacritty.toml
├── btop/
│   ├── btop.conf
│   └── themes/netrunner.theme
├── fastfetch/
│   ├── config.jsonc
│   ├── logo.txt
│   └── logo-netrunner.txt
├── fish/config.fish
├── micro/
│   ├── settings.json
│   └── colorschemes/netrunner.micro
├── niri/
│   ├── config.kdl
│   └── cfg/
│       ├── animation.kdl    autostart.kdl   display.kdl
│       ├── input.kdl        keybinds.kdl    layout.kdl
│       ├── misc.kdl         rules.kdl       workspaces.kdl
├── noctalia/
│   ├── colors.json          colorschemes/Netrunner.json
│   ├── plugins.json         settings.json
└── starship.toml
```

---

## `>> LICENCIA`

MIT — ver [`LICENSE`](./LICENSE).

Usa, modifica, remixea. Si te sirvió, una estrella es suficiente; un fork con
tus colores es mejor.

```
//: END OF FILE
```

<!-- profile-excerpt -->
Configuración completa del deck en estética **cyberpunk-netrunner** sobre **CachyOS + niri (Wayland scrollable WM)**: `noctalia` (Quickshell), `alacritty`, `starship`, `fish`, `micro`, `btop`, `fastfetch`. Paleta cyan/magenta/amber sobre negro profundo, colorscheme custom propagada a todos los rigs. `// install · plug-in · burn`
<!-- /profile-excerpt -->
