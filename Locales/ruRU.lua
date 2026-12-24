-- SR+ for Gargul: ruRU strings. Gargul_L falls back to the English key for anything missing here.
if (GetLocale() ~= "ruRU") then return; end
local L = Gargul_L;

L["!sr+|!srplus"] = "!sr+|!srplus";
L["%s (+%s)"] = "%s (+%s)";
L["%s (plus)"] = "%s (плюс)";
L["%s (roll %s-%s)"] = "%s (ролл %s-%s)";
L["%s is hard-reserved: %s"] = "%s в хард-резерве: %s";
L["5. Soft reserves that grow each week a raider misses out, from sr.plus! Click below or use |c00A79EFF/gl sr+"] = "5. Софт-резервы, растущие с каждой неделей, когда рейдер остаётся без предмета, с sr.plus! Нажмите ниже или введите |c00A79EFF/gl sr+";
L["Are you sure you want to broadcast your SR+ data to everyone in your party/raid?"] = "Точно отправить данные SR+ всем в группе/рейде?";
L["Are you sure you want to clear all existing SR+ data?"] = "Точно удалить все существующие данные SR+?";
L["Attempting to process incoming SR+ data from %s"] = "Обработка входящих данных SR+ от %s";
L["Clear SR+"] = "Очистить SR+";
L["Copy this export as-is and paste it on your sr.plus raid page to close the night"] = "Скопируй этот экспорт как есть и вставь на странице рейда на sr.plus, чтобы закрыть вечер";
L["Couldn't process SR+ data received from %s"] = "Не удалось обработать данные SR+ от %s";
L["Create your raid on sr.plus and open it on the night. Click 'SR+ export', copy the data and paste it in the form below."] = "Создай рейд на sr.plus и открой его в вечер рейда. Нажми 'SR+ export', скопируй данные и вставь их в поле ниже.";
L["Export night"] = "Экспорт вечера";
L["Import SR+"] = "Импорт SR+";
L["Invalid SR+ data provided"] = "Неверные данные SR+";
L["Invalid data provided. Make sure to click the 'SR+ export' button on your sr.plus raid and paste the full contents here"] = "Неверные данные. Нажми кнопку 'SR+ export' в своём рейде на sr.plus и вставь сюда всё содержимое";
L["No sr.plus URL available, import your SR+ reserves first!"] = "Нет ссылки sr.plus, сначала импортируй свои резервы SR+!";
L["One or more items could not be found. SR+ was cleared. Make sure you import items that exist for this game version!"] = "Один или несколько предметов не найдены. SR+ очищен. Импортируй только предметы, существующие в этой версии игры!";
L["Players can whisper '%s' to you to double-check their reserves and roll ranges"] = "Игроки могут написать тебе '%s', чтобы проверить свои резервы и диапазоны роллов";
L["Players tend to misspell their character names when reserving. Gargul will attempt to fix those when importing SR+ reserves"] = "Игроки часто ошибаются в имени персонажа при резерве. Gargul попробует исправить это при импорте резервов SR+";
L["Reserve on sr.plus and type |c00A79EFF/gl sr+|r in-game to get started. A plus lifts a raider's whole roll on their item, 1-100 becomes 30-130, and Gargul handles the range for them."] = "Зарезервируй на sr.plus и введи в игре |c00A79EFF/gl sr+|r, чтобы начать. Плюс поднимает весь ролл игрока на его предмет: 1-100 становится 30-130, а диапазон Gargul подставит сам.";
L["SR+"] = "SR+";
L["SR+ %s-%s"] = "SR+ %s-%s";
L["SR+ details of dropped loot are also announced in chat"] = "Данные SR+ выпавшей добычи также объявляются в чате";
L["SR+ details will also be included whenever you roll out an item"] = "Данные SR+ также добавляются при розыгрыше предмета";
L["SR+ reserves imported successfully"] = "Резервы SR+ импортированы";
L["Show SR+ data on tooltips"] = "Показывать данные SR+ в подсказках";
L["Your plus on this item lifts your whole roll"] = "Твой плюс на этот предмет поднимает весь твой ролл";

-- Chat lines follow the chat locale picked in Gargul, which may differ from the client locale.
if (Gargul.Settings:get("chatLocale") == "ruRU") then
    L.CHAT["%s (roll %d-%d)"] = "%s (ролл %d-%d)";
    L.CHAT["I just imported SR+ reserves into Gargul. Whisper !sr+ to double-check your reserves and roll ranges!"] = "Я только что импортировал резервы SR+ в Gargul. Напиши !sr+, чтобы проверить свои резервы и диапазоны роллов!";
end
