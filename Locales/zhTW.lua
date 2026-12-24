-- SR+ for Gargul: zhTW strings. Gargul_L falls back to the English key for anything missing here.
if (GetLocale() ~= "zhTW") then return; end
local L = Gargul_L;

L["!sr+|!srplus"] = "!sr+|!srplus";
L["%s (+%s)"] = "%s (+%s)";
L["%s (plus)"] = "%s（加成）";
L["%s (roll %s-%s)"] = "%s (擲骰 %s-%s)";
L["%s is hard-reserved: %s"] = "%s 為硬預留：%s";
L["5. Soft reserves that grow each week a raider misses out, from sr.plus! Click below or use |c00A79EFF/gl sr+"] = "5. 來自 sr.plus 的軟預定：團員每錯過一週，預定就會增長！點擊下方或使用 |c00A79EFF/gl sr+";
L["Are you sure you want to broadcast your SR+ data to everyone in your party/raid?"] = "確定要將你的 SR+ 資料廣播給隊伍/團隊中的所有人嗎？";
L["Are you sure you want to clear all existing SR+ data?"] = "確定要清除所有現有的 SR+ 資料嗎？";
L["Attempting to process incoming SR+ data from %s"] = "正在處理來自 %s 的 SR+ 資料";
L["Clear SR+"] = "清除 SR+";
L["Copy this export as-is and paste it on your sr.plus raid page to close the night"] = "原樣複製此匯出內容並貼到你的 sr.plus 團隊頁面以結束今晚";
L["Couldn't process SR+ data received from %s"] = "無法處理來自 %s 的 SR+ 資料";
L["Create your raid on sr.plus and open it on the night. Click 'SR+ export', copy the data and paste it in the form below."] = "在 sr.plus 建立你的團隊並於當晚開啟。點擊「SR+ export」，複製資料並貼到下方表單。";
L["Export night"] = "匯出今晚";
L["Import SR+"] = "匯入 SR+";
L["Invalid SR+ data provided"] = "提供的 SR+ 資料無效";
L["Invalid data provided. Make sure to click the 'SR+ export' button on your sr.plus raid and paste the full contents here"] = "提供的資料無效。請在你的 sr.plus 團隊中點擊「SR+ export」按鈕並將完整內容貼到這裡";
L["No sr.plus URL available, import your SR+ reserves first!"] = "沒有可用的 sr.plus 連結，請先匯入你的 SR+ 預留！";
L["One or more items could not be found. SR+ was cleared. Make sure you import items that exist for this game version!"] = "找不到一個或多個物品。SR+ 已清除。請確保匯入的物品存在於此遊戲版本！";
L["Players can whisper '%s' to you to double-check their reserves and roll ranges"] = "玩家可以密語你「%s」來核對他們的預留和擲骰範圍";
L["Players tend to misspell their character names when reserving. Gargul will attempt to fix those when importing SR+ reserves"] = "玩家預留時常拼錯角色名稱。Gargul 會在匯入 SR+ 預留時嘗試修正";
L["Reserve on sr.plus and type |c00A79EFF/gl sr+|r in-game to get started. A plus lifts a raider's whole roll on their item, 1-100 becomes 30-130, and Gargul handles the range for them."] = "在 sr.plus 預留並在遊戲中輸入 |c00A79EFF/gl sr+|r 開始。加成會抬高玩家在該物品上的整個擲骰範圍，1-100 變為 30-130，範圍由 Gargul 自動處理。";
L["SR+"] = "SR+";
L["SR+ %s-%s"] = "SR+ %s-%s";
L["SR+ details of dropped loot are also announced in chat"] = "掉落戰利品的 SR+ 詳情也會在聊天中公布";
L["SR+ details will also be included whenever you roll out an item"] = "擲骰物品時也會附上 SR+ 詳情";
L["SR+ reserves imported successfully"] = "SR+ 預留匯入成功";
L["Show SR+ data on tooltips"] = "在提示中顯示 SR+ 資料";
L["Your plus on this item lifts your whole roll"] = "你在此物品上的加成會抬高整個擲骰範圍";

-- Chat lines follow the chat locale picked in Gargul, which may differ from the client locale.
if (Gargul.Settings:get("chatLocale") == "zhTW") then
    L.CHAT["%s (roll %d-%d)"] = "%s (擲骰 %d-%d)";
    L.CHAT["I just imported SR+ reserves into Gargul. Whisper !sr+ to double-check your reserves and roll ranges!"] = "我剛剛將 SR+ 預留匯入了 Gargul。密語 !sr+ 來核對你的預留和擲骰範圍！";
end
