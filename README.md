# nocturne

Тихая тёмная тема для Arch Linux + niri: один движок красит waybar, niri, alacritty,
fuzzel, mako, helix, GTK и Obsidian из одной палитры. Семь тем, градиентные обои,
плавная смена через awww.

![nocturne](screenshots/screenshot.png)

## Возможности

- **7 палитр**: violet (по умолчанию), ember, fjord, sage, plum, clay, stone.
- **Один движок**: `nocturne apply <тема>` пересобирает все конфиги за ~0.2 с;
  waybar, niri, alacritty и mako подхватывают на лету.
- **Обои-градиенты**: `aurora` (многоцветный), `mesh`, `dusk`, `fog`, `veil` и
  `random` — случайный угол, цвета и позиции; плавная смена (awww, fade 0.6 с).
- **matugen**: палитра Material-3 из любого акцента или картинки.
- **Obsidian**: сниппет генерируется во все хранилища и включается сам.
- **Экономия**: бар 26 px, нет CPU/RAM-опросов, ни одного демона кроме awww.

## Требования

```
niri waybar alacritty fuzzel mako python-pillow python-numpy
```

Опционально: `awww` (или `swww`) для фейда обоев, `matugen` для M3-палитр,
`ttf-jetbrains-mono-nerd` (шрифт).

## Установка

```sh
git clone https://github.com/<you>/nocturne-dotfiles.git
cd nocturne-dotfiles
./install.sh
```

Скрипт:

1. проверяет зависимости;
2. делает бэкап текущих конфигов в `~/.config/nocturne-dotfiles-backup-<дата>/`;
3. копирует `config/*` в `~/.config/`, подставляя ваш `$HOME`;
4. кладёт `nocturne` в `~/.local/bin` и применяет тему.

После установки: перелогиньтесь в niri (или `niri msg action quit`, затем запустите
сессию снова). GTK-приложения подхватят цвета после перезапуска, Obsidian — за 1–2 с.

## Бинды

| Клавиши | Действие |
|---|---|
| `Mod+T` / `Mod+D` | терминал / лаунчер |
| `Mod+Q` | закрыть окно |
| `Mod+O` | обзор |
| `Mod+H/J/K/L` | фокус |
| `Mod+Ctrl+H/J/K/L` | перемещение окон |
| `Mod+U` / `Mod+I` | следующий / предыдущий воркспейс |
| `Mod+F` / `Mod+Shift+F` | максимизировать / fullscreen |
| `Super+Alt+L` | блокировка |
| `Mod+Shift+T` | меню тем |
| `Mod+Shift+Y` | следующая тема |
| `Mod+Shift+A` | свой акцент |
| `Mod+Shift+W` | меню обоев |
| `Mod+Shift+G` | следующий градиент |
| `Mod+Shift+N` | новый случайный градиент |
| `Mod+Shift+B` | палитра из обоев вкл/выкл |
| `Mod+Shift+Slash` | шпаргалка |

## Структура

```
config/
  niri/        config.kdl, nocturne.kdl
  waybar/      config.jsonc, style.css (генерируется)
  fuzzel/      fuzzel.ini
  mako/        config
  alacritty/   alacritty.toml, themes/nocturne.toml
  helix/       config.toml, themes/nocturne.toml
  gtk-3.0/     settings.ini, gtk.css
  gtk-4.0/     settings.ini, gtk.css
  nocturne/    bin/nocturne, templates/, themes/, README.md
screenshots/   превью
docs/          дизайн-страницы (Juice)
```

## Кастомизация

Палитра темы — 13 значений в `~/.config/nocturne/themes/<имя>.conf`
(`accent bg surface elevated border fg muted warm ok warn err info extra`).
Правки шаблонов — `~/.config/nocturne/templates/`, затем `nocturne reload`.
Сгенерированные файлы (`style.css`, `gtk.css`, `themes/nocturne.toml` и т.д.)
руками не правим — следующая смена темы их перезапишет.

```sh
nocturne menu · next · apply <тема>
nocturne accent 9999DD [--m3]
nocturne image ~/Pictures/w.jpg
nocturne gradient aurora|mesh|dusk|fog|veil|random|next
nocturne wallpaper menu|theme
nocturne follow on|off
```

## Лицензия

MIT. Шрифт, палитры и дизайн-страницы — на ваш вкус.
