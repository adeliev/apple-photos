#!/bin/bash
# Создание папок годов 2004–2026 в Apple Photos
osascript <<'ASCPT'
use scripting additions
set created to 0
set existed to 0
repeat with y from 2004 to 2026
    set fn to y as text
    tell application "Photos"
        try
            set hits to (every folder whose name is fn)
            if (count of hits) > 0 then
                set existed to existed + 1
            else
                make new folder named fn
                set created to created + 1
            end if
        on error
            make new folder named fn
            set created to created + 1
        end try
    end tell
end repeat
set msg to "✅ Готово!" & return & return & ¬
    "Создано папок: " & created & return & ¬
    "Уже существовало: " & existed
display dialog msg buttons {"OK"} default button 1
return msg
ASCPT