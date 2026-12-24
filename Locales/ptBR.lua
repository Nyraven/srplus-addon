-- SR+ for Gargul: ptBR strings. Gargul_L falls back to the English key for anything missing here.
if (GetLocale() ~= "ptBR") then return; end
local L = Gargul_L;

L["!sr+|!srplus"] = "!sr+|!srplus";
L["%s (+%s)"] = "%s (+%s)";
L["%s (plus)"] = "%s (plus)";
L["%s (roll %s-%s)"] = "%s (rolagem %s-%s)";
L["%s is hard-reserved: %s"] = "%s é reservado: %s";
L["5. Soft reserves that grow each week a raider misses out, from sr.plus! Click below or use |c00A79EFF/gl sr+"] = "5. Soft reserves que crescem a cada semana em que um raider fica sem o item, do sr.plus! Clique abaixo ou use |c00A79EFF/gl sr+";
L["Are you sure you want to broadcast your SR+ data to everyone in your party/raid?"] = "Tem certeza de que deseja transmitir seus dados de SR+ para todos no grupo/raide?";
L["Are you sure you want to clear all existing SR+ data?"] = "Tem certeza de que deseja limpar todos os dados de SR+ existentes?";
L["Attempting to process incoming SR+ data from %s"] = "Tentando processar dados de SR+ recebidos de %s";
L["Clear SR+"] = "Limpar SR+";
L["Copy this export as-is and paste it on your sr.plus raid page to close the night"] = "Copie esta exportação como está e cole na página da sua raide no sr.plus para fechar a noite";
L["Couldn't process SR+ data received from %s"] = "Não foi possível processar os dados de SR+ recebidos de %s";
L["Create your raid on sr.plus and open it on the night. Click 'SR+ export', copy the data and paste it in the form below."] = "Crie sua raide no sr.plus e abra na noite da raide. Clique em 'SR+ export', copie os dados e cole no formulário abaixo.";
L["Export night"] = "Exportar noite";
L["Import SR+"] = "Importar SR+";
L["Invalid SR+ data provided"] = "Dados de SR+ inválidos";
L["Invalid data provided. Make sure to click the 'SR+ export' button on your sr.plus raid and paste the full contents here"] = "Dados inválidos. Clique no botão 'SR+ export' na sua raide do sr.plus e cole aqui o conteúdo completo";
L["No sr.plus URL available, import your SR+ reserves first!"] = "Nenhuma URL do sr.plus disponível, importe suas reservas de SR+ primeiro!";
L["One or more items could not be found. SR+ was cleared. Make sure you import items that exist for this game version!"] = "Um ou mais itens não foram encontrados. O SR+ foi limpo. Importe apenas itens que existam nesta versão do jogo!";
L["Players can whisper '%s' to you to double-check their reserves and roll ranges"] = "Os jogadores podem sussurrar '%s' para você para conferir suas reservas e faixas de rolagem";
L["Players tend to misspell their character names when reserving. Gargul will attempt to fix those when importing SR+ reserves"] = "Os jogadores costumam errar o nome do personagem ao reservar. O Gargul tentará corrigir ao importar reservas de SR+";
L["Reserve on sr.plus and type |c00A79EFF/gl sr+|r in-game to get started. A plus lifts a raider's whole roll on their item, 1-100 becomes 30-130, and Gargul handles the range for them."] = "Reserve no sr.plus e digite |c00A79EFF/gl sr+|r no jogo para começar. Um plus eleva toda a rolagem do jogador no item dele, 1-100 vira 30-130, e o Gargul cuida da faixa por ele.";
L["SR+"] = "SR+";
L["SR+ %s-%s"] = "SR+ %s-%s";
L["SR+ details of dropped loot are also announced in chat"] = "Os detalhes de SR+ do saque também são anunciados no chat";
L["SR+ details will also be included whenever you roll out an item"] = "Os detalhes de SR+ também serão incluídos sempre que você rolar um item";
L["SR+ reserves imported successfully"] = "Reservas de SR+ importadas com sucesso";
L["Show SR+ data on tooltips"] = "Mostrar dados de SR+ nas dicas";
L["Your plus on this item lifts your whole roll"] = "Seu plus neste item eleva toda a sua rolagem";

-- Chat lines follow the chat locale picked in Gargul, which may differ from the client locale.
if (Gargul.Settings:get("chatLocale") == "ptBR") then
    L.CHAT["%s (roll %d-%d)"] = "%s (rolagem %d-%d)";
    L.CHAT["I just imported SR+ reserves into Gargul. Whisper !sr+ to double-check your reserves and roll ranges!"] = "Acabei de importar as reservas de SR+ no Gargul. Sussurre !sr+ para conferir suas reservas e faixas de rolagem!";
end
