-- SR+ for Gargul: deDE strings. Gargul_L falls back to the English key for anything missing here.
if (GetLocale() ~= "deDE") then return; end
local L = Gargul_L;

L["!sr+|!srplus"] = "!sr+|!srplus";
L["%s (+%s)"] = "%s (+%s)";
L["%s (plus)"] = "%s (plus)";
L["%s (roll %s-%s)"] = "%s (Wurf %s-%s)";
L["%s is hard-reserved: %s"] = "%s ist hart reserviert: %s";
L["5. Soft reserves that grow each week a raider misses out, from sr.plus! Click below or use |c00A79EFF/gl sr+"] = "5. Soft Reserves, die jede Woche wachsen, in der ein Raider leer ausgeht, von sr.plus! Klicke unten oder nutze |c00A79EFF/gl sr+";
L["Are you sure you want to broadcast your SR+ data to everyone in your party/raid?"] = "Bist du sicher, dass du deine SR+-Daten an alle in deiner Gruppe/deinem Schlachtzug senden willst?";
L["Are you sure you want to clear all existing SR+ data?"] = "Bist du sicher, dass du alle vorhandenen SR+-Daten löschen willst?";
L["Attempting to process incoming SR+ data from %s"] = "Versuche, eingehende SR+-Daten von %s zu verarbeiten";
L["Clear SR+"] = "SR+ löschen";
L["Copy this export as-is and paste it on your sr.plus raid page to close the night"] = "Kopiere diesen Export unverändert und füge ihn auf deiner sr.plus-Raidseite ein, um den Abend abzuschließen";
L["Couldn't process SR+ data received from %s"] = "SR+-Daten von %s konnten nicht verarbeitet werden";
L["Create your raid on sr.plus and open it on the night. Click 'SR+ export', copy the data and paste it in the form below."] = "Erstelle deinen Raid auf sr.plus und öffne ihn am Raidabend. Klicke auf 'SR+ export', kopiere die Daten und füge sie unten ein.";
L["Export night"] = "Abend exportieren";
L["Import SR+"] = "SR+ importieren";
L["Invalid SR+ data provided"] = "Ungültige SR+-Daten angegeben";
L["Invalid data provided. Make sure to click the 'SR+ export' button on your sr.plus raid and paste the full contents here"] = "Ungültige Daten. Klicke in deinem sr.plus-Raid auf 'SR+ export' und füge den vollständigen Inhalt hier ein";
L["No sr.plus URL available, import your SR+ reserves first!"] = "Keine sr.plus-URL verfügbar, importiere zuerst deine SR+-Reserves!";
L["One or more items could not be found. SR+ was cleared. Make sure you import items that exist for this game version!"] = "Ein oder mehrere Gegenstände wurden nicht gefunden. SR+ wurde geleert. Importiere nur Gegenstände, die es in dieser Spielversion gibt!";
L["Players can whisper '%s' to you to double-check their reserves and roll ranges"] = "Spieler können dir '%s' flüstern, um ihre Reserves und Wurfbereiche zu prüfen";
L["Players tend to misspell their character names when reserving. Gargul will attempt to fix those when importing SR+ reserves"] = "Spieler vertippen sich beim Reservieren oft bei ihrem Charakternamen. Gargul versucht, das beim SR+-Import zu korrigieren";
L["Reserve on sr.plus and type |c00A79EFF/gl sr+|r in-game to get started. A plus lifts a raider's whole roll on their item, 1-100 becomes 30-130, and Gargul handles the range for them."] = "Reserviere auf sr.plus und tippe im Spiel |c00A79EFF/gl sr+|r, um loszulegen. Ein Plus hebt den ganzen Wurf eines Spielers auf seinen Gegenstand an, aus 1-100 wird 30-130, und Gargul übernimmt den Bereich für ihn.";
L["SR+"] = "SR+";
L["SR+ %s-%s"] = "SR+ %s-%s";
L["SR+ details of dropped loot are also announced in chat"] = "SR+-Details gedroppter Beute werden ebenfalls im Chat angekündigt";
L["SR+ details will also be included whenever you roll out an item"] = "SR+-Details werden auch beim Auswürfeln eines Gegenstands angehängt";
L["SR+ reserves imported successfully"] = "SR+-Reserves erfolgreich importiert";
L["Show SR+ data on tooltips"] = "SR+-Daten in Tooltips zeigen";
L["Your plus on this item lifts your whole roll"] = "Dein Plus auf diesen Gegenstand hebt deinen ganzen Wurf an";

-- Chat lines follow the chat locale picked in Gargul, which may differ from the client locale.
if (Gargul.Settings:get("chatLocale") == "deDE") then
    L.CHAT["%s (roll %d-%d)"] = "%s (Wurf %d-%d)";
    L.CHAT["I just imported SR+ reserves into Gargul. Whisper !sr+ to double-check your reserves and roll ranges!"] = "Ich habe gerade SR+-Reserves in Gargul importiert. Flüstere !sr+, um deine Reserves und Wurfbereiche zu prüfen!";
end
