-- SR+ for Gargul: koKR strings. Gargul_L falls back to the English key for anything missing here.
if (GetLocale() ~= "koKR") then return; end
local L = Gargul_L;

L["!sr+|!srplus"] = "!sr+|!srplus";
L["%s (+%s)"] = "%s (+%s)";
L["%s (plus)"] = "%s (플러스)";
L["%s (roll %s-%s)"] = "%s (주사위 %s-%s)";
L["%s is hard-reserved: %s"] = "%s은(는) 하드 리저브되었습니다: %s";
L["5. Soft reserves that grow each week a raider misses out, from sr.plus! Click below or use |c00A79EFF/gl sr+"] = "5. 레이더가 아이템을 못 받은 주마다 커지는 소프트 예약, sr.plus 제공! 아래를 클릭하거나 |c00A79EFF/gl sr+ 를 사용하세요";
L["Are you sure you want to broadcast your SR+ data to everyone in your party/raid?"] = "SR+ 데이터를 파티/공격대 전원에게 전송할까요?";
L["Are you sure you want to clear all existing SR+ data?"] = "기존 SR+ 데이터를 모두 삭제할까요?";
L["Attempting to process incoming SR+ data from %s"] = "%s에게서 받은 SR+ 데이터를 처리하는 중";
L["Clear SR+"] = "SR+ 삭제";
L["Copy this export as-is and paste it on your sr.plus raid page to close the night"] = "이 내보내기를 그대로 복사해 sr.plus 공격대 페이지에 붙여넣으면 오늘 밤을 마감합니다";
L["Couldn't process SR+ data received from %s"] = "%s에게서 받은 SR+ 데이터를 처리할 수 없습니다";
L["Create your raid on sr.plus and open it on the night. Click 'SR+ export', copy the data and paste it in the form below."] = "sr.plus에서 공격대를 만들고 공격대 당일 열어 주세요. 'SR+ export'를 누르고 데이터를 복사해 아래 양식에 붙여넣으세요.";
L["Export night"] = "오늘 밤 내보내기";
L["Import SR+"] = "SR+ 가져오기";
L["Invalid SR+ data provided"] = "잘못된 SR+ 데이터입니다";
L["Invalid data provided. Make sure to click the 'SR+ export' button on your sr.plus raid and paste the full contents here"] = "잘못된 데이터입니다. sr.plus 공격대에서 'SR+ export' 버튼을 누르고 전체 내용을 여기에 붙여넣어 주세요";
L["No sr.plus URL available, import your SR+ reserves first!"] = "sr.plus URL이 없습니다. 먼저 SR+ 리저브를 가져오세요!";
L["One or more items could not be found. SR+ was cleared. Make sure you import items that exist for this game version!"] = "아이템을 하나 이상 찾을 수 없어 SR+를 초기화했습니다. 이 게임 버전에 존재하는 아이템만 가져오세요!";
L["Players can whisper '%s' to you to double-check their reserves and roll ranges"] = "플레이어가 '%s'을(를) 귓속말하면 자신의 리저브와 주사위 범위를 확인할 수 있습니다";
L["Players tend to misspell their character names when reserving. Gargul will attempt to fix those when importing SR+ reserves"] = "플레이어가 리저브할 때 캐릭터 이름을 잘못 쓰는 경우가 많습니다. SR+ 리저브를 가져올 때 Gargul이 수정을 시도합니다";
L["Reserve on sr.plus and type |c00A79EFF/gl sr+|r in-game to get started. A plus lifts a raider's whole roll on their item, 1-100 becomes 30-130, and Gargul handles the range for them."] = "sr.plus에서 리저브하고 게임 내에서 |c00A79EFF/gl sr+|r을 입력해 시작하세요. 플러스는 해당 아이템에 대한 주사위 전체를 올려 1-100이 30-130이 되며, 범위는 Gargul이 알아서 처리합니다.";
L["SR+"] = "SR+";
L["SR+ %s-%s"] = "SR+ %s-%s";
L["SR+ details of dropped loot are also announced in chat"] = "획득한 전리품의 SR+ 상세 정보도 채팅에 공지됩니다";
L["SR+ details will also be included whenever you roll out an item"] = "아이템 주사위를 시작할 때 SR+ 상세 정보도 포함됩니다";
L["SR+ reserves imported successfully"] = "SR+ 리저브를 가져왔습니다";
L["Show SR+ data on tooltips"] = "툴팁에 SR+ 데이터 표시";
L["Your plus on this item lifts your whole roll"] = "이 아이템의 플러스가 주사위 전체를 올려 줍니다";

-- Chat lines follow the chat locale picked in Gargul, which may differ from the client locale.
if (Gargul.Settings:get("chatLocale") == "koKR") then
    L.CHAT["%s (roll %d-%d)"] = "%s (주사위 %d-%d)";
    L.CHAT["I just imported SR+ reserves into Gargul. Whisper !sr+ to double-check your reserves and roll ranges!"] = "방금 SR+ 리저브를 Gargul에 가져왔습니다. !sr+ 를 귓속말해 리저브와 주사위 범위를 확인하세요!";
end
