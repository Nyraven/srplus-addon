-- SR+ for Gargul: itIT strings. Gargul_L falls back to the English key for anything missing here.
if (GetLocale() ~= "itIT") then return; end
local L = Gargul_L;

L["!sr+|!srplus"] = "!sr+|!srplus";
L["%s (+%s)"] = "%s (+%s)";
L["%s (plus)"] = "%s (plus)";
L["%s (roll %s-%s)"] = "%s (tiro %s-%s)";
L["%s is hard-reserved: %s"] = "%s è hard reserved: %s";
L["5. Soft reserves that grow each week a raider misses out, from sr.plus! Click below or use |c00A79EFF/gl sr+"] = "5. Soft reserve che crescono ogni settimana in cui un raider resta a mani vuote, da sr.plus! Clicca sotto o usa |c00A79EFF/gl sr+";
L["Are you sure you want to broadcast your SR+ data to everyone in your party/raid?"] = "Sei sicuro di voler trasmettere i tuoi dati SR+ a tutti nel gruppo/raid?";
L["Are you sure you want to clear all existing SR+ data?"] = "Sei sicuro di voler cancellare tutti i dati SR+ esistenti?";
L["Attempting to process incoming SR+ data from %s"] = "Tentativo di elaborare i dati SR+ in arrivo da %s";
L["Clear SR+"] = "Cancella SR+";
L["Copy this export as-is and paste it on your sr.plus raid page to close the night"] = "Copia questa esportazione così com'è e incollala nella pagina del tuo raid su sr.plus per chiudere la serata";
L["Couldn't process SR+ data received from %s"] = "Impossibile elaborare i dati SR+ ricevuti da %s";
L["Create your raid on sr.plus and open it on the night. Click 'SR+ export', copy the data and paste it in the form below."] = "Crea il tuo raid su sr.plus e aprilo la sera del raid. Clicca su 'SR+ export', copia i dati e incollali nel modulo qui sotto.";
L["Export night"] = "Esporta serata";
L["Import SR+"] = "Importa SR+";
L["Invalid SR+ data provided"] = "Dati SR+ non validi";
L["Invalid data provided. Make sure to click the 'SR+ export' button on your sr.plus raid and paste the full contents here"] = "Dati non validi. Assicurati di cliccare il pulsante 'SR+ export' nel tuo raid su sr.plus e di incollare qui il contenuto completo";
L["No sr.plus URL available, import your SR+ reserves first!"] = "Nessun URL sr.plus disponibile, importa prima le tue riserve SR+!";
L["One or more items could not be found. SR+ was cleared. Make sure you import items that exist for this game version!"] = "Uno o più oggetti non sono stati trovati. SR+ è stato cancellato. Assicurati di importare oggetti che esistono in questa versione del gioco!";
L["Players can whisper '%s' to you to double-check their reserves and roll ranges"] = "I giocatori possono sussurrarti '%s' per controllare le loro riserve e gli intervalli di tiro";
L["Players tend to misspell their character names when reserving. Gargul will attempt to fix those when importing SR+ reserves"] = "I giocatori spesso sbagliano a scrivere il nome del personaggio quando riservano. Gargul proverà a correggerli importando le riserve SR+";
L["Reserve on sr.plus and type |c00A79EFF/gl sr+|r in-game to get started. A plus lifts a raider's whole roll on their item, 1-100 becomes 30-130, and Gargul handles the range for them."] = "Riserva su sr.plus e digita |c00A79EFF/gl sr+|r in gioco per iniziare. Un plus alza l'intero tiro di un giocatore sul suo oggetto, 1-100 diventa 30-130, e Gargul gestisce l'intervallo per lui.";
L["SR+"] = "SR+";
L["SR+ %s-%s"] = "SR+ %s-%s";
L["SR+ details of dropped loot are also announced in chat"] = "I dettagli SR+ del bottino ottenuto vengono annunciati anche in chat";
L["SR+ details will also be included whenever you roll out an item"] = "I dettagli SR+ verranno inclusi anche quando tiri un oggetto";
L["SR+ reserves imported successfully"] = "Riserve SR+ importate con successo";
L["Show SR+ data on tooltips"] = "Mostra i dati SR+ nei tooltip";
L["Your plus on this item lifts your whole roll"] = "Il tuo plus su questo oggetto alza l'intero tiro";

-- Chat lines follow the chat locale picked in Gargul, which may differ from the client locale.
if (Gargul.Settings:get("chatLocale") == "itIT") then
    L.CHAT["%s (roll %d-%d)"] = "%s (tiro %d-%d)";
    L.CHAT["I just imported SR+ reserves into Gargul. Whisper !sr+ to double-check your reserves and roll ranges!"] = "Ho appena importato le riserve SR+ in Gargul. Sussurra !sr+ per controllare le tue riserve e gli intervalli di tiro!";
end
