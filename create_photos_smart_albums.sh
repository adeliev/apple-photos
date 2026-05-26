#!/bin/bash
# Создание смарт-альбомов 01.YYYY … 12.YYYY в Apple Photos
# Условие: Date Captured is in the range MM/01/YYYY … MM/31/YYYY
# ⚠ Не трогайте мышь/клавиатуру во время работы!
set -euo pipefail

echo "Создание смарт-альбомов 2004‑2026"
echo "  Формат: 01.2004 … 12.2004 … 01.2026 … 12.2026"
echo "  Условие: Date Captured is in the range"
echo ""
echo "Требования:"
echo "  • Photos.app открыт в режиме Библиотека (Library)"
echo "  • Разрешение Accessibility (Управление компьютером)"
echo "  • Не трогать мышь/клавиатуру"
echo "  • ~25‑30 минут на всё"
echo ""
read -rp "Enter — начать (Ctrl+C — отмена) …"

osascript <<'ASCPT'

use scripting additions

property menuNewSmart : "New Smart Album…"

on pad(n)
    if n < 10 then return "0" & n
    return n as text
end pad

on lastDay(m, y)
    if m = 2 then
        if y mod 4 = 0 and (y mod 100 ≠ 0 or y mod 400 = 0) then return 29
        return 28
    else if m = 4 or m = 6 or m = 9 or m = 11 then
        return 30
    else
        return 31
    end if
end lastDay

on createSmartAlbum(name, fromDate, toDate)
    tell application "System Events"
        tell process "Photos"
            set frontmost to true
            delay 0.3

            click menu item menuNewSmart of menu "File" of menu bar 1
            delay 2

            set theSheet to sheet 1 of window 1

            -- name
            set focused of text field 1 of theSheet to true
            set value of text field 1 of theSheet to name
            delay 0.3

            -- find popups
            set allEl to entire contents of theSheet
            set popups to {}
            repeat with el in allEl
                try
                    if role of el is "AXPopUpButton" then
                        set end of popups to el
                    end if
                end try
            end repeat

            -- attribute popup → "Date Captured"
            if (count of popups) ≥ 1 then
                click item 1 of popups
                delay 0.5
                try
                    click menu item "Date Captured" of menu 1 of item 1 of popups
                on error
                    click menu item "Date" of menu 1 of item 1 of popups
                end try
                delay 0.5
            end if

            -- re-fetch popups after attribute change
            set allEl2 to entire contents of theSheet
            set popups2 to {}
            repeat with el in allEl2
                try
                    if role of el is "AXPopUpButton" then
                        set end of popups2 to el
                    end if
                end try
            end repeat

            -- operator popup → "is in the range"
            if (count of popups2) ≥ 2 then
                click item 2 of popups2
                delay 0.5
                try
                    click menu item "is in the range" of menu 1 of item 2 of popups2
                end try
                delay 2.5
            end if

            -- find date pickers (AXIncrementor)
            set allEl3 to entire contents of theSheet
            set incs to {}
            repeat with el in allEl3
                try
                    if role of el is "AXIncrementor" then
                        set end of incs to el
                    end if
                end try
            end repeat

            -- Focus first date field, type dates
            if (count of incs) ≥ 2 then
                set focused of item 1 of incs to true
                delay 0.3
                keystroke fromDate
                delay 0.2
                keystroke tab
                delay 0.3
                set focused of item 2 of incs to true
                delay 0.3
                keystroke toDate
                delay 0.2
            end if

            -- OK
            click button "OK" of theSheet
            delay 0.8
        end tell
    end tell
end createSmartAlbum

-- ── MAIN ────────────────────────────────────────────────────────

tell application "Photos" to activate
delay 2

-- Переключаемся в режим Library (Cmd+Opt+1), чтобы
-- смарт-альбомы создавались в корне, а не внутри
-- случайно выбранного альбома
tell application "System Events"
    tell process "Photos"
        keystroke "1" using {command down, option down}
        delay 1
    end tell
end tell

tell application "System Events"
    if not (exists process "Photos") then
        display dialog "Photos is not running." buttons {"OK"} default button 1
        return
    end if
end tell

set created to 0
set failed to 0

repeat with y from 2004 to 2026
    repeat with m from 1 to 12
        set an to my pad(m) & "." & y
        set ld to my lastDay(m, y)
        set fd to "01/" & my pad(m) & "/" & y
        set td to (ld as text) & "/" & my pad(m) & "/" & y

        try
            my createSmartAlbum(an, fd, td)
            set created to created + 1
        on error err
            set failed to failed + 1
        end try
    end repeat
end repeat

set msg to "✅ Готово!" & return & return & ¬
    "Создано смарт-альбомов: " & created & return & ¬
    "Ошибок: " & failed

display dialog msg buttons {"OK"} default button 1
return msg

ASCPT
echo ""
echo "Готово."