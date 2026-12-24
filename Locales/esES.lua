-- SR+ for Gargul: esES strings. Gargul_L falls back to the English key for anything missing here.
if (GetLocale() ~= "esES" and GetLocale() ~= "esMX") then return; end
local L = Gargul_L;

L["!sr+|!srplus"] = "!sr+|!srplus";
L["%s (+%s)"] = "%s (+%s)";
L["%s (plus)"] = "%s (plus)";
L["%s (roll %s-%s)"] = "%s (tirada %s-%s)";
L["%s is hard-reserved: %s"] = "%s tiene reserva estricta: %s";
L["5. Soft reserves that grow each week a raider misses out, from sr.plus! Click below or use |c00A79EFF/gl sr+"] = "5. Reservas blandas que crecen cada semana que un raider se queda sin el objeto, de sr.plus. Haz clic abajo o usa |c00A79EFF/gl sr+";
L["Are you sure you want to broadcast your SR+ data to everyone in your party/raid?"] = "¿Seguro que quieres transmitir tus datos de SR+ a todos en tu grupo/banda?";
L["Are you sure you want to clear all existing SR+ data?"] = "¿Seguro que quieres borrar todos los datos de SR+ existentes?";
L["Attempting to process incoming SR+ data from %s"] = "Intentando procesar los datos de SR+ recibidos de %s";
L["Clear SR+"] = "Borrar SR+";
L["Copy this export as-is and paste it on your sr.plus raid page to close the night"] = "Copia esta exportación tal cual y pégala en la página de tu banda en sr.plus para cerrar la noche";
L["Couldn't process SR+ data received from %s"] = "No se pudieron procesar los datos de SR+ recibidos de %s";
L["Create your raid on sr.plus and open it on the night. Click 'SR+ export', copy the data and paste it in the form below."] = "Crea tu banda en sr.plus y ábrela la noche de la banda. Pulsa 'SR+ export', copia los datos y pégalos en el formulario de abajo.";
L["Export night"] = "Exportar noche";
L["Import SR+"] = "Importar SR+";
L["Invalid SR+ data provided"] = "Datos de SR+ no válidos";
L["Invalid data provided. Make sure to click the 'SR+ export' button on your sr.plus raid and paste the full contents here"] = "Datos no válidos. Asegúrate de pulsar el botón 'SR+ export' en tu banda de sr.plus y pegar aquí todo el contenido";
L["No sr.plus URL available, import your SR+ reserves first!"] = "No hay URL de sr.plus disponible, ¡importa primero tus reservas de SR+!";
L["One or more items could not be found. SR+ was cleared. Make sure you import items that exist for this game version!"] = "No se encontraron uno o más objetos. Se borró SR+. ¡Asegúrate de importar objetos que existan en esta versión del juego!";
L["Players can whisper '%s' to you to double-check their reserves and roll ranges"] = "Los jugadores pueden susurrarte '%s' para comprobar sus reservas y rangos de tirada";
L["Players tend to misspell their character names when reserving. Gargul will attempt to fix those when importing SR+ reserves"] = "Los jugadores suelen escribir mal el nombre de su personaje al reservar. Gargul intentará corregirlo al importar reservas de SR+";
L["Reserve on sr.plus and type |c00A79EFF/gl sr+|r in-game to get started. A plus lifts a raider's whole roll on their item, 1-100 becomes 30-130, and Gargul handles the range for them."] = "Reserva en sr.plus y escribe |c00A79EFF/gl sr+|r en el juego para empezar. Un plus eleva toda la tirada de un jugador en su objeto, 1-100 pasa a ser 30-130, y Gargul se encarga del rango por él.";
L["SR+"] = "SR+";
L["SR+ %s-%s"] = "SR+ %s-%s";
L["SR+ details of dropped loot are also announced in chat"] = "Los detalles de SR+ del botín caído también se anuncian en el chat";
L["SR+ details will also be included whenever you roll out an item"] = "Los detalles de SR+ también se incluirán al sortear un objeto";
L["SR+ reserves imported successfully"] = "Reservas de SR+ importadas correctamente";
L["Show SR+ data on tooltips"] = "Mostrar datos de SR+ en las descripciones";
L["Your plus on this item lifts your whole roll"] = "Tu plus en este objeto eleva toda tu tirada";

-- Chat lines follow the chat locale picked in Gargul, which may differ from the client locale.
if (Gargul.Settings:get("chatLocale") == "esES") then
    L.CHAT["%s (roll %d-%d)"] = "%s (tirada %d-%d)";
    L.CHAT["I just imported SR+ reserves into Gargul. Whisper !sr+ to double-check your reserves and roll ranges!"] = "Acabo de importar las reservas de SR+ en Gargul. ¡Susurra !sr+ para comprobar tus reservas y rangos de tirada!";
end
