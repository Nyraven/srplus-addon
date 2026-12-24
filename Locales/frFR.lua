-- SR+ for Gargul: frFR strings. Gargul_L falls back to the English key for anything missing here.
if (GetLocale() ~= "frFR") then return; end
local L = Gargul_L;

L["!sr+|!srplus"] = "!sr+|!srplus";
L["%s (+%s)"] = "%s (+%s)";
L["%s (plus)"] = "%s (plus)";
L["%s (roll %s-%s)"] = "%s (roll %s-%s)";
L["%s is hard-reserved: %s"] = "%s est hard-reserve : %s";
L["5. Soft reserves that grow each week a raider misses out, from sr.plus! Click below or use |c00A79EFF/gl sr+"] = "5. Des soft reserves qui grandissent chaque semaine où un raider repart sans son objet, via sr.plus ! Cliquez ci-dessous ou utilisez |c00A79EFF/gl sr+";
L["Are you sure you want to broadcast your SR+ data to everyone in your party/raid?"] = "Veux-tu vraiment diffuser tes données SR+ à tout ton groupe/raid ?";
L["Are you sure you want to clear all existing SR+ data?"] = "Veux-tu vraiment effacer toutes les données SR+ existantes ?";
L["Attempting to process incoming SR+ data from %s"] = "Tentative de traitement des données SR+ reçues de %s";
L["Clear SR+"] = "Effacer SR+";
L["Copy this export as-is and paste it on your sr.plus raid page to close the night"] = "Copie cet export tel quel et colle-le sur la page de ton raid sr.plus pour clôturer la soirée";
L["Couldn't process SR+ data received from %s"] = "Impossible de traiter les données SR+ reçues de %s";
L["Create your raid on sr.plus and open it on the night. Click 'SR+ export', copy the data and paste it in the form below."] = "Crée ton raid sur sr.plus et ouvre-le le soir même. Clique sur 'SR+ export', copie les données et colle-les dans le formulaire ci-dessous.";
L["Export night"] = "Exporter la soirée";
L["Import SR+"] = "Importer SR+";
L["Invalid SR+ data provided"] = "Données SR+ invalides";
L["Invalid data provided. Make sure to click the 'SR+ export' button on your sr.plus raid and paste the full contents here"] = "Données invalides. Clique sur le bouton 'SR+ export' de ton raid sr.plus et colle ici le contenu complet";
L["No sr.plus URL available, import your SR+ reserves first!"] = "Aucune URL sr.plus disponible, importe d'abord tes réserves SR+ !";
L["One or more items could not be found. SR+ was cleared. Make sure you import items that exist for this game version!"] = "Un ou plusieurs objets sont introuvables. SR+ a été effacé. Importe uniquement des objets qui existent dans cette version du jeu !";
L["Players can whisper '%s' to you to double-check their reserves and roll ranges"] = "Les joueurs peuvent te chuchoter '%s' pour vérifier leurs réserves et leurs plages de roll";
L["Players tend to misspell their character names when reserving. Gargul will attempt to fix those when importing SR+ reserves"] = "Les joueurs font souvent des fautes dans leur nom de personnage en réservant. Gargul tentera de les corriger à l'import des réserves SR+";
L["Reserve on sr.plus and type |c00A79EFF/gl sr+|r in-game to get started. A plus lifts a raider's whole roll on their item, 1-100 becomes 30-130, and Gargul handles the range for them."] = "Réserve sur sr.plus et tape |c00A79EFF/gl sr+|r en jeu pour commencer. Un plus relève tout le roll d'un joueur sur son objet, 1-100 devient 30-130, et Gargul gère la plage pour lui.";
L["SR+"] = "SR+";
L["SR+ %s-%s"] = "SR+ %s-%s";
L["SR+ details of dropped loot are also announced in chat"] = "Les détails SR+ du butin tombé sont aussi annoncés dans le chat";
L["SR+ details will also be included whenever you roll out an item"] = "Les détails SR+ sont aussi inclus à chaque mise au roll d'un objet";
L["SR+ reserves imported successfully"] = "Réserves SR+ importées avec succès";
L["Show SR+ data on tooltips"] = "Afficher les données SR+ dans les infobulles";
L["Your plus on this item lifts your whole roll"] = "Ton plus sur cet objet relève tout ton roll";

-- Chat lines follow the chat locale picked in Gargul, which may differ from the client locale.
if (Gargul.Settings:get("chatLocale") == "frFR") then
    L.CHAT["%s (roll %d-%d)"] = "%s (roll %d-%d)";
    L.CHAT["I just imported SR+ reserves into Gargul. Whisper !sr+ to double-check your reserves and roll ranges!"] = "Je viens d'importer les réserves SR+ dans Gargul. Chuchote !sr+ pour vérifier tes réserves et tes plages de roll !";
end
