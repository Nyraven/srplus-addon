-- SR+ for Gargul: zhCN strings. Gargul_L falls back to the English key for anything missing here.
if (GetLocale() ~= "zhCN") then return; end
local L = Gargul_L;

L["!sr+|!srplus"] = "!sr+|!srplus";
L["%s (+%s)"] = "%s (+%s)";
L["%s (plus)"] = "%s（加成）";
L["%s (roll %s-%s)"] = "%s (Roll点 %s-%s)";
L["%s is hard-reserved: %s"] = "%s 已被硬预定：%s";
L["5. Soft reserves that grow each week a raider misses out, from sr.plus! Click below or use |c00A79EFF/gl sr+"] = "5. 来自 sr.plus 的软预定：团员每错过一周，预定就会增长！点击下方或使用 |c00A79EFF/gl sr+";
L["Are you sure you want to broadcast your SR+ data to everyone in your party/raid?"] = "确定要将你的 SR+ 数据广播给小队/团队中的所有人吗？";
L["Are you sure you want to clear all existing SR+ data?"] = "确定要清除所有现有的 SR+ 数据吗？";
L["Attempting to process incoming SR+ data from %s"] = "正在处理来自 %s 的 SR+ 数据";
L["Clear SR+"] = "清除 SR+";
L["Copy this export as-is and paste it on your sr.plus raid page to close the night"] = "原样复制此导出内容并粘贴到你的 sr.plus 团队页面以结束今晚";
L["Couldn't process SR+ data received from %s"] = "无法处理来自 %s 的 SR+ 数据";
L["Create your raid on sr.plus and open it on the night. Click 'SR+ export', copy the data and paste it in the form below."] = "在 sr.plus 创建你的团队并在当晚打开。点击“SR+ export”，复制数据并粘贴到下方表单。";
L["Export night"] = "导出今晚";
L["Import SR+"] = "导入 SR+";
L["Invalid SR+ data provided"] = "提供的 SR+ 数据无效";
L["Invalid data provided. Make sure to click the 'SR+ export' button on your sr.plus raid and paste the full contents here"] = "提供的数据无效。请在你的 sr.plus 团队中点击“SR+ export”按钮并将完整内容粘贴到这里";
L["No sr.plus URL available, import your SR+ reserves first!"] = "没有可用的 sr.plus 链接，请先导入你的 SR+ 预定！";
L["One or more items could not be found. SR+ was cleared. Make sure you import items that exist for this game version!"] = "找不到一个或多个物品。SR+ 已清除。请确保导入的物品存在于当前游戏版本！";
L["Players can whisper '%s' to you to double-check their reserves and roll ranges"] = "玩家可以密语你“%s”来核对他们的预定和Roll点范围";
L["Players tend to misspell their character names when reserving. Gargul will attempt to fix those when importing SR+ reserves"] = "玩家预定时经常拼错角色名。Gargul 会在导入 SR+ 预定时尝试修正";
L["Reserve on sr.plus and type |c00A79EFF/gl sr+|r in-game to get started. A plus lifts a raider's whole roll on their item, 1-100 becomes 30-130, and Gargul handles the range for them."] = "在 sr.plus 预定并在游戏中输入 |c00A79EFF/gl sr+|r 开始。加成会抬高玩家在该物品上的整个Roll点范围，1-100 变为 30-130，范围由 Gargul 自动处理。";
L["SR+"] = "SR+";
L["SR+ %s-%s"] = "SR+ %s-%s";
L["SR+ details of dropped loot are also announced in chat"] = "掉落战利品的 SR+ 详情也会在聊天中公布";
L["SR+ details will also be included whenever you roll out an item"] = "每次Roll点物品时也会附带 SR+ 详情";
L["SR+ reserves imported successfully"] = "SR+ 预定导入成功";
L["Show SR+ data on tooltips"] = "在鼠标提示中显示 SR+ 数据";
L["Your plus on this item lifts your whole roll"] = "你在此物品上的加成会抬高整个Roll点范围";

-- Chat lines follow the chat locale picked in Gargul, which may differ from the client locale.
if (Gargul.Settings:get("chatLocale") == "zhCN") then
    L.CHAT["%s (roll %d-%d)"] = "%s (Roll点 %d-%d)";
    L.CHAT["I just imported SR+ reserves into Gargul. Whisper !sr+ to double-check your reserves and roll ranges!"] = "我刚刚将 SR+ 预定导入了 Gargul。密语 !sr+ 来核对你的预定和Roll点范围！";
end
