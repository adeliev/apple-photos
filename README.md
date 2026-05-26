# Apple Photos Smart Album Creator

Automatically create year folders and monthly smart albums in Apple Photos with date‑range conditions.

## Features

- Creates year folders (e.g. `2004` … `2026`) via AppleScript
- Creates 12 monthly smart albums per year (e.g. `01.2004` … `12.2026`)
- Each smart album filters by `Date Captured is in the range DD/MM/YYYY … DD/MM/YYYY`
- Skips albums that already exist (by name)
- Runs via UI scripting – no extra dependencies

## Requirements

- macOS with Apple Photos.app
- **Accessibility permission** must be granted to Terminal (or Script Editor)
  - _System Settings → Privacy & Security → Accessibility_
- Photos.app must be **open** before running
- **Do not touch the mouse or keyboard** while the script is running (it simulates clicks and keystrokes)

## Usage

```bash
# 1. Create year folders (2004‑2026)
./create_photos_folders.sh

# 2. Create monthly smart albums for all years (2004‑2026)
./create_photos_smart_albums.sh
```

To run for a single year, edit the `startYear` / `endYear` properties at the top of the AppleScript inside the `.sh` file.

## Limitations

- **Smart albums are created at the root level** – AppleScript cannot create or move smart albums into folders. Drag them manually after creation.
- **Date format is `DD/MM/YYYY`** – adjust the `fd` / `td` lines if your system locale uses a different format.
- **UI‑scripting is version‑sensitive** – if Apple updates Photos.app, the script may need adjustments.

## How it works

1. Folder creation uses native AppleScript (`make new folder named "YEAR"`)
2. Smart album creation uses `System Events` to:
   - Open `File → New Smart Album…`
   - Set the name
   - Select `Date Captured` and `is in the range`
   - Type the date range via keyboard navigation
   - Click OK

---

# Apple Photos — создание смарт‑альбомов

Автоматическое создание папок по годам и ежемесячных смарт‑альбомов в Apple Photos.

## Возможности

- Создаёт папки годов (например `2004` … `2026`)
- В каждой папке — 12 смарт‑альбомов (`01.2004` … `12.2026`)
- Условие фильтра: `Date Captured is in the range DD/MM/YYYY … DD/MM/YYYY`
- Пропускает уже существующие альбомы

## Требования

- macOS, Apple Photos
- **Разрешение Accessibility** для Terminal
  - _Настройки → Конфиденциальность → Специальные возможности_
- Photos.app **должен быть открыт** перед запуском
- **Не трогать мышь и клавиатуру** во время работы

## Использование

```bash
# 1. Создать папки годов
./create_photos_folders.sh

# 2. Создать смарт‑альбомы для всех лет
./create_photos_smart_albums.sh
```

Для одного года — измените `startYear` / `endYear` в начале AppleScript внутри `.sh` файла.

## Ограничения

- **Смарт‑альбомы создаются в корне** — AppleScript не умеет помещать их в папки. Перетащите вручную.
- **Формат даты `DD/MM/YYYY`** — если ваша системная локаль использует другой формат, поправьте строки `fd` / `td`.
- **Зависит от версии Photos** — при обновлении Photos скрипт может потребовать доработки.

## Файлы

| File | Description |
|------|-------------|
| `create_photos_folders.sh` | Creates year folders via native AppleScript |
| `create_photos_smart_albums.sh` | Creates monthly smart albums via UI scripting |
