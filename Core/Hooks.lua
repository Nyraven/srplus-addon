local L = Gargul_L;

---@type GL
local GL = _G.Gargul;

---@type Constants
local Constants = GL.Data.Constants;

---@type SRPlus
local SRPlus = GL.SRPlus;

--- Everything that attaches SR+ to a running Gargul lives here. Gargul's methods are replaced by
--- wrappers that call the original and add the SR+ behavior around it, so no Gargul code is copied
--- and a Gargul update that keeps these names keeps working. Every wrapper fails closed: an error
--- in our half never stops the original from running.
---@class SRPlusHooks
GL.SRPlusHooks = {
    _installed = false,
};

---@type SRPlusHooks
local Hooks = GL.SRPlusHooks;

--- Without these there is no SR+, so a missing one stops the install
local REQUIRED = {
    "CommMessage.new",
    "RollOff.start",
    "RollOff.postStartMessage",
    "RollOff.processRoll",
    "RollOff.buildSortedRollData",
    "RollOff.award",
    "SoftRes.idIsReserved",
    "SoftRes.playerReserveAmountsByItemID",
    "Commands.call",
};

--- Query methods on SoftRes that count when either side says yes
local EITHER = {
    "idIsReserved",
    "linkIsReserved",
    "IDIsHardReserved",
    "linkIsHardReserved",
    "itemIDIsReservedByPlayer",
    "itemIsReservedByMe",
    "itemLinkIsReservedByMe",
};

--- Methods that return reserve details: an SR+ night takes precedence over a softres import
local PREFER = {
    "playerReserveAmountsByItemID",
    "playerReserveAmountsByItemLink",
    "playerReservesOnItem",
    "getDetailsForPlayer",
    "tooltipLines",
};

local SR_NOTE_COLOR = "|c00F48CBA";

---@param path string
---@return boolean
local function isFunction(path)
    return type(GL:tableGet(GL, path)) == "function";
end

--- Wrap a method so our code runs around the original without ever breaking it
---
---@param Owner table
---@param method string
---@param before function|nil Receives (Owner, ...), may return replacement arguments
---@param after function|nil Receives (Owner, Results, ...)
---@return boolean
local function wrap(Owner, method, before, after)
    local original = Owner[method];

    if (type(original) ~= "function") then
        return false;
    end

    Owner[method] = function (self, ...)
        if (before) then
            pcall(before, self, ...);
        end

        local Results = { original(self, ...) };

        if (after) then
            pcall(after, self, Results, ...);
        end

        return unpack(Results);
    end;

    return true;
end

---@return boolean
function Hooks:install()
    if (self._installed) then
        return true;
    end

    local Missing = {};
    for _, path in ipairs(REQUIRED) do
        if (not isFunction(path)) then
            tinsert(Missing, path);
        end
    end

    if (not GL:empty(Missing)) then
        GL:warning(("SR+ can't attach to this version of Gargul (missing %s). Update both addons."):format(table.concat(Missing, ", ")));
        return false;
    end

    self:injectSettings();
    self:injectCommands();
    self:registerTooltip();
    self:hookRollStartPayload();
    self:hookRollStart();
    self:hookStartAnnouncement();
    self:hookProcessRoll();
    self:hookSortedRollData();
    self:hookRollerUI();
    self:hookAward();
    self:hookAwardHistory();
    self:hookSoftRes();
    self:hookMasterLooterDialog();
    self:hookImporter();
    self:hookBonusFeatures();

    self._installed = true;
    return true;
end

--[[ SETTINGS AND COMMANDS ]]

--- Settings:get falls back to the defaults table at call time, so adding ours there is enough
---
---@return nil
function Hooks:injectSettings()
    GL.Data.DefaultSettings.SRPlus = GL.Data.DefaultSettings.SRPlus or {
        enableTooltips = true,
        enableWhisperCommand = true,
        fixPlayerNames = true,
        hideInfoOfPeopleNotInGroup = true,
    };

    if (self:injectSettingsPage()) then
        return;
    end

    -- Gargul 8: a section in the old settings overview, drawn by Interface/Settings.lua
    local Sections = GL:tableGet(GL, "Interface.Settings.Overview.Sections");
    if (type(Sections) ~= "table") then
        return;
    end

    local afterIndex;
    for index, Entry in ipairs(Sections) do
        if (Entry[2] == "SRPlus") then
            return;
        end

        if (Entry[2] == "SoftRes") then
            afterIndex = index;
        end
    end

    tinsert(Sections, (afterIndex or #Sections) + 1, { L["SR+"], "SRPlus", });
end

---@return nil
function Hooks:injectCommands()
    local Commands = GL.Commands;

    if (type(Commands.CommandDescriptions) == "table") then
        Commands.CommandDescriptions.srplus = "Open either the SR+ import window if there's no data available or open the SR+ overview";
    end

    if (type(Commands.ShorthandDictionary) == "table") then
        Commands.ShorthandDictionary["sr+"] = "srplus";
        Commands.ShorthandDictionary.srp = "srplus";
    end

    if (type(Commands.Dictionary) == "table") then
        Commands.Dictionary.srplus = function () SRPlus:draw(); end;
    end
end

--- Gargul 9 settings are page definitions in a sidebar. SR+ becomes a page under reserves
---
---@return boolean handled False on Gargul 8, which has no page definitions
function Hooks:injectSettingsPage()
    local SettingsWindow = GL:tableGet(GL, "Interface.SettingsWindow");
    local Sections = SettingsWindow and SettingsWindow.Sections;

    if (type(Sections) ~= "table") then
        return false;
    end

    local Page = {
        id = "srplus",
        title = L["SR+"],
        description = L["Reserve on sr.plus and type |c00A79EFF/gl sr+|r in-game to get started. A plus lifts a raider's whole roll on their item, 1-100 becomes 30-130, and Gargul handles the range for them."],
        keywords = "sr+ srplus sr.plus plus soft reserve",
        Actions = {
            {
                text = L["SR+"],
                onClick = function ()
                    GL.Settings:close();
                    GL.Commands:call("srplus");
                end,
            },
        },
        Groups = {
            {
                title = L["SR+"],
                Settings = {
                    {
                        id = "SRPlus.enableTooltips",
                        type = "checkbox",
                        label = L["Show SR+ data on tooltips"],
                    },
                    {
                        id = "SRPlus.hideInfoOfPeopleNotInGroup",
                        type = "checkbox",
                        label = L["Show players in group only"],
                        description = L["When in a group you only see players who are there with you on item tooltips and dropped loot announcements"],
                    },
                    {
                        id = "SRPlus.enableWhisperCommand",
                        type = "checkbox",
                        label = L["Whisper command"],
                        description = (L["Players can whisper '%s' to you to double-check their reserves and roll ranges"]):format(
                            ("|cff%s!sr+|r"):format(GL:classHexColor("rogue"))
                        ),
                        keywords = "!sr+ !srplus",
                    },
                    {
                        id = "SRPlus.fixPlayerNames",
                        type = "checkbox",
                        label = L["Fix character names"],
                        description = L["Players tend to misspell their character names when reserving. Gargul will attempt to fix those when importing SR+ reserves"],
                    },
                },
            },
        },
    };

    local Home;
    for _, Section in ipairs(Sections) do
        for _, Existing in ipairs(Section.Pages or {}) do
            if (Existing.id == Page.id) then
                return true;
            end
        end

        if (Section.id == "reserves") then
            Home = Section;
        end
    end

    Home = Home or Sections[#Sections];
    if (not Home) then
        return false;
    end

    Home.Pages = Home.Pages or {};
    local afterIndex = #Home.Pages;
    for index, Existing in ipairs(Home.Pages) do
        if (Existing.id == "softRes") then
            afterIndex = index;
        end
    end
    tinsert(Home.Pages, afterIndex + 1, Page);

    if (type(SettingsWindow.SectionRoutes) == "table") then
        SettingsWindow.SectionRoutes.SRPlus = Page.id;
    end

    return true;
end

--- Gargul 9 builds item tooltips from registered providers. On Gargul 8 the SoftRes.tooltipLines
--- override in hookSoftRes does the same job
---
---@return nil
function Hooks:registerTooltip()
    local ItemTooltip = GL.ItemTooltip;

    if (type(ItemTooltip) ~= "table" or type(ItemTooltip.register) ~= "function") then
        return;
    end

    ItemTooltip:register("SRPlus", 190, function (Tooltip, itemLink)
        if (not SRPlus:available()
            or not GL.Settings:get("SRPlus.enableTooltips", true)
        ) then
            return;
        end

        local itemID = GL:getItemIDFromLink(itemLink);

        if (SRPlus:IDIsHardReserved(itemID)) then
            local Section = Tooltip:section(L["This item is hard-reserved"], { style = "danger", keepEmpty = true, });
            local note = SRPlus:getHardReserveNoteByID(itemID);

            if (note) then
                Section:text((L["Note: %s"]):format(note), "note");
            end

            return;
        end

        local Entries = SRPlus:playerReserveAmountsByItemID(itemID, nil, true);
        if (GL:empty(Entries)) then
            return;
        end

        local Section = Tooltip:section(L["Reserved by"], { detail = "SR+", });
        for _, entry in ipairs(Entries) do
            Section:text(entry);
        end
    end);
end

--[[ ROLL OFFS ]]

--- A roll start carries which SR+ night the loot master runs, so raiders can fetch it if theirs is stale.
--- Plain Gargul ignores the extra field.
---
---@return nil
function Hooks:hookRollStartPayload()
    local originalNew = GL.CommMessage.new;

    GL.CommMessage.new = function (Args, ...)
        if (type(Args) == "table"
            and Args.action == Constants.Comm.Actions.startRollOff
            and type(Args.content) == "table"
            and Args.content.sp == nil
        ) then
            pcall(function ()
                Args.content.sp = SRPlus:payloadForStart();
            end);
        end

        return originalNew(Args, ...);
    end;
end

--- Before the roll off starts: sync our data and swap the MS bracket for an SR+ one when we hold a plus
---
---@return nil
function Hooks:hookRollStart()
    wrap(GL.RollOff, "start", function (_, CommMessage)
        local content = type(CommMessage) == "table" and CommMessage.content or nil;

        if (type(content) ~= "table") then
            return;
        end

        SRPlus:syncFromStart(content.sp);

        if (not SRPlus:available()
            or type(content.item) ~= "string"
        ) then
            return;
        end

        local itemID = tonumber(strmatch(content.item, "item:(%d+)"));
        if (not itemID) then
            return;
        end

        -- Never touch the table the loot master's settings handed us
        local SupportedRolls = GL:cloneTable(content.SupportedRolls or {});
        SRPlus:applyToSupportedRolls(SupportedRolls, itemID);
        content.SupportedRolls = SupportedRolls;
    end);
end

--- Gargul classifies a roll by matching its range against the bracket settings. An SR+ range is
--- unique per player and item, so the matching bracket is lent to that table for the one call.
---
---@return nil
function Hooks:hookProcessRoll()
    local RollOff = GL.RollOff;
    local original = RollOff.processRoll;

    RollOff.processRoll = function (self, message, ...)
        if (not SRPlus:available()
            or not RollOff.listeningForRolls
            or type(message) ~= "string"
        ) then
            return original(self, message, ...);
        end

        local Brackets = GL.Settings:get("RollTracking.Brackets", {});
        local Injected = {};

        if (type(Brackets) == "table") then
            pcall(function ()
                local itemID = self.CurrentRollOff and self.CurrentRollOff.itemID;

                for roller, _, low, high in string.gmatch(message, RollOff.rollPattern) do
                    low, high = tonumber(low) or 0, tonumber(high) or 0;

                    local known = false;
                    for _, Bracket in pairs(Brackets) do
                        if (Bracket[2] == low and Bracket[3] == high) then
                            known = true;
                            break;
                        end
                    end

                    if (not known) then
                        local rollerName = GL:groupMemberIdentity(GL:formatPlayerName(roller));
                        local Bracket = SRPlus:classifyRoll(rollerName, itemID, low, high);

                        if (type(Bracket) == "table") then
                            tinsert(Brackets, Bracket);
                            tinsert(Injected, Bracket);
                        end
                    end
                end
            end);
        end

        local Results = { pcall(original, self, message, ...) };

        for _, Bracket in ipairs(Injected) do
            for index = #Brackets, 1, -1 do
                if (Brackets[index] == Bracket) then
                    tremove(Brackets, index);
                    break;
                end
            end
        end

        if (not Results[1]) then
            error(Results[2], 0);
        end

        return unpack(Results, 2);
    end;
end

--- The loot master's roll list tags SR+ rolls with their range (SR+ 30-130). The SoftRes proxy already
--- marked these rows as reserved, so its plain SR tag makes way for ours when there is a range to show.
---
---@return nil
function Hooks:hookSortedRollData()
    wrap(GL.RollOff, "buildSortedRollData", nil, function (self, Results)
        local Rows = Results[1];

        if (not SRPlus:available()
            or type(Rows) ~= "table"
        ) then
            return;
        end

        local itemID = self.CurrentRollOff and self.CurrentRollOff.itemID;

        for _, Row in pairs(Rows) do
            if (type(Row) == "table" and Row.player) then
                local note = SRPlus:rollNoteFor(strlower(GL:disambiguateName(Row.player)), itemID);

                if (note) then
                    local Notes = {};
                    local hasRange = strfind(note, "%d+%-%d+") ~= nil;
                    local hadSRNote = false;

                    for _, existing in ipairs(Row.rollNotes or {}) do
                        if (GL:strStartsWith(existing, SR_NOTE_COLOR)) then
                            hadSRNote = true;

                            if (not hasRange) then
                                tinsert(Notes, existing);
                            end
                        else
                            tinsert(Notes, existing);
                        end
                    end

                    if (hasRange or not hadSRNote) then
                        tinsert(Notes, 1, note);
                    end

                    Row.rollNotes = Notes;
                end
            end
        end
    end);
end

--- Stock Gargul only gives bad luck protection buttons a tooltip. The SR+ button gets one too, so a
--- raider can see the lifted range before they click.
---
---@return nil
function Hooks:hookRollerUI()
    if (not GL.RollerUI or type(GL.RollerUI.draw) ~= "function") then
        return;
    end

    wrap(GL.RollerUI, "draw", nil, function (self, _, _, _, _, _, SupportedRolls)
        if (type(SupportedRolls) ~= "table" or type(self.RollButtons) ~= "table") then
            return;
        end

        for index, Button in ipairs(self.RollButtons) do
            local Bracket = SupportedRolls[index];

            -- Gargul 9 buttons are widgets with getText and tooltip, Gargul 8 buttons are plain frames
            local text = type(Button.getText) == "function" and Button:getText()
                or type(Button.GetText) == "function" and Button:GetText()
                or nil;

            if (type(Bracket) == "table"
                and Bracket[1] == SRPlus.identifier
                and text == SRPlus.identifier
            ) then
                local low, high = math.floor(tonumber(Bracket[2]) or 0), math.floor(tonumber(Bracket[3]) or 0);

                if (type(Button.tooltip) == "function") then
                    Button:tooltip({ (L["%s Roll: %s-%s"]):format(SRPlus.identifier, low, high), L["Your plus on this item lifts your whole roll"], });
                    return;
                end

                local existingOnEnter, existingOnLeave = Button:GetScript("OnEnter"), Button:GetScript("OnLeave");

                Button:SetScript("OnEnter", function ()
                    if (existingOnEnter) then
                        existingOnEnter(Button);
                    end

                    GameTooltip:SetOwner(Button, "ANCHOR_TOP");
                    GameTooltip:SetText((L["%s Roll: %s-%s"]):format(SRPlus.identifier, low, high));
                    GameTooltip:AddLine(L["Your plus on this item lifts your whole roll"], 1, 1, 1, true);
                    GameTooltip:Show();
                end);
                Button:SetScript("OnLeave", function ()
                    GameTooltip:Hide();
                    if (existingOnLeave) then
                        existingOnLeave(Button);
                    end
                end);
            end
        end
    end);
end

--[[ AWARDING ]]

--- The Award button looks the winning roll type up in the bracket settings, where SR+ never lives, so an
--- SR+ win would reach the history with an empty roll type. The bracket is rebuilt from the winner's roll.
---
---@return nil
function Hooks:hookAward()
    local RollOff = GL.RollOff;
    local original = RollOff.award;

    RollOff.award = function (self, roller, itemLink, RollBracket, ...)
        pcall(function ()
            if (not SRPlus:available()
                or GL:empty(roller)
                or (type(RollBracket) == "table" and not GL:empty(RollBracket[1]))
            ) then
                return;
            end

            local Current = type(self.CurrentRollOff) == "table" and self.CurrentRollOff or {};
            local Rolls = type(Current.Rolls) == "table" and Current.Rolls or {};

            -- The winner's latest roll decides; anything but an SR+ roll is left to Gargul
            for index = #Rolls, 1, -1 do
                local Roll = Rolls[index];

                if (type(Roll) == "table"
                    and Roll.player
                    and GL:playerNamesMatch(GL:stripRealm(Roll.player), GL:stripRealm(roller))
                ) then
                    if (GL:iEquals(Roll.classification, SRPlus.identifier)) then
                        RollBracket = SRPlus:rollBracketFor(Roll.player, Current.itemID)
                            or { SRPlus.identifier, Roll.min, Roll.max, 2, false, false, };
                    end

                    return;
                end
            end
        end);

        return original(self, roller, itemLink, RollBracket, ...);
    end;
end

--- Every award made while an SR+ night is loaded carries that night's id, so the export knows which
--- awards belong to it even after a later import
---
---@return nil
function Hooks:hookAwardHistory()
    GL.Events:register("SRPlusItemAwardedListener", "GL.ITEM_AWARDED", function (_, AwardEntry)
        if (type(AwardEntry) ~= "table"
            or not GL:empty(AwardEntry.srplusID)
            or not SRPlus:available()
        ) then
            return;
        end

        local id = GL.SRPlusStore:get("SRPlus.MetaData.id");
        if (GL:empty(id)) then
            return;
        end

        AwardEntry.srplusID = id;

        local checksum = AwardEntry.checksum;
        if (type(checksum) == "string"
            and not strfind(checksum, ".", 1, true)
            and GL.DB:get("AwardHistory." .. checksum)
        ) then
            GL.DB:set("AwardHistory." .. checksum .. ".srplusID", id);
        end
    end);
end

--[[ ROLL START ANNOUNCEMENT ]]

--- Gargul's start message tells the raid to /roll for MS, which is wrong for anyone holding a plus on the item.
--- Right after the reserved-by line, each plus holder gets their own range spelled out: "Name /roll 30-130"
---
---@return nil
function Hooks:hookStartAnnouncement()
    wrap(GL.RollOff, "postStartMessage", nil, function (_, _, itemLink)
        if (not SRPlus:available()
            or not GL.Settings:get("MasterLooting.announceRollStart")
            or not GL.Settings:get("SoftRes.announceInfoWhenRolling")
            or type(itemLink) ~= "string"
        ) then
            return;
        end

        local itemID = GL:getItemIDFromLink(itemLink);
        if (not GL:higherThanZero(itemID)) then
            return;
        end

        local Seen, Holders = {}, {};
        for _, playerName in pairs(SRPlus:byItemID(itemID)) do
            if (not Seen[playerName]) then
                Seen[playerName] = true;

                local low, high = SRPlus:rangeFor(playerName, itemID);
                if (low) then
                    tinsert(Holders, { name = GL:capitalize(playerName), low = low, high = high, });
                end
            end
        end

        if (GL:empty(Holders)) then
            return;
        end

        table.sort(Holders, function (a, b)
            if (a.low ~= b.low) then
                return a.low > b.low;
            end

            return a.name < b.name;
        end);

        -- Chat messages cap at 255 characters, so long lists go out in more than one line
        local prefix = L["Plus rolls:"] .. " ";
        local Parts, length = {}, #prefix;
        local flush = function ()
            if (not GL:empty(Parts)) then
                GL:sendChatMessage(prefix .. table.concat(Parts, ", "), "GROUP");
            end

            Parts, length = {}, #prefix;
        end;

        for _, Holder in ipairs(Holders) do
            local part = ("%s /roll %d-%d"):format(Holder.name, Holder.low, Holder.high);

            if (length + #part + 2 > 240) then
                flush();
            end

            tinsert(Parts, part);
            length = length + #part + 2;
        end

        flush();
    end);
end

--[[ SOFT RESERVE QUERIES ]]

--- Dropped loot announcements, loot highlighting, tooltips, the award history's SR flag and the roll
--- list all ask GL.SoftRes. While an SR+ night is loaded those answers include our reserves.
---
---@return nil
function Hooks:hookSoftRes()
    local SoftRes = GL.SoftRes;

    for _, method in ipairs(EITHER) do
        local original = SoftRes[method];

        if (type(original) == "function"
            and type(SRPlus[method]) == "function"
        ) then
            SoftRes[method] = function (self, ...)
                local result = original(self, ...);

                if (result or not SRPlus:available()) then
                    return result;
                end

                local ok, ours = pcall(SRPlus[method], SRPlus, ...);
                return ok and ours or result;
            end;
        end
    end

    for _, method in ipairs(PREFER) do
        local original = SoftRes[method];

        if (type(original) == "function"
            and type(SRPlus[method]) == "function"
        ) then
            SoftRes[method] = function (self, ...)
                if (SRPlus:available()) then
                    local ok, ours = pcall(SRPlus[method], SRPlus, ...);

                    if (ok) then
                        return ours;
                    end
                end

                return original(self, ...);
            end;
        end
    end
end

--[[ WINDOWS ]]

---@param Window table
---@param text string
---@return table|nil
local function findPanelButton(Window, text)
    if (type(Window) ~= "table" or type(Window.GetChildren) ~= "function") then
        return;
    end

    for _, Child in ipairs({ Window:GetChildren() }) do
        if (type(Child.GetObjectType) == "function"
            and Child:GetObjectType() == "Button"
            and type(Child.GetText) == "function"
            and Child:GetText() == text
        ) then
            return Child;
        end
    end
end

---@param Window table
---@param pixels number
---@return nil
local function grow(Window, pixels)
    if (type(Window.GetHeight) == "function" and type(Window.SetHeight) == "function") then
        Window:SetHeight(Window:GetHeight() + pixels);
    end
end

--- Gargul 9 windows: a Body stack that takes UI widgets
---
---@param Window table
---@return boolean
local function isNewWindow(Window)
    return type(Window) == "table"
        and type(Window.Body) == "table"
        and type(GL.UI) == "table"
        and type(GL.UI.Button) == "function";
end

--- The "you are master looter" popup gets an Import SR+ / Clear SR+ button
---
---@return nil
function Hooks:hookMasterLooterDialog()
    local Dialog = GL:tableGet(GL, "Interface.MasterLooterDialog");

    if (type(Dialog) ~= "table") then
        return;
    end

    -- Gargul 9 builds the window once
    if (type(Dialog.window) == "function") then
        wrap(Dialog, "window", nil, function (_, Results)
            local Window = Results[1];

            if (not isNewWindow(Window) or Window.srplusDecorated) then
                return;
            end

            Window.srplusDecorated = true;

            local Button = GL.UI.Button(Window.Body):text(SRPlus:available() and L["Clear SR+"] or L["Import SR+"]);
            Button:onClick(function ()
                if (SRPlus:available()) then
                    SRPlus:clear();
                    Button:text(L["Import SR+"]);
                    return;
                end

                SRPlus:draw();
            end);

            GL.Events:register("SRPlusMasterLooterImportedListener", "GL.SRPLUS_IMPORTED", function ()
                Button:text(L["Clear SR+"]);
            end);
            GL.Events:register("SRPlusMasterLooterClearedListener", "GL.SRPLUS_CLEARED", function ()
                Button:text(L["Import SR+"]);
            end);
        end);

        return;
    end

    -- Gargul 8 draws it fresh every time
    if (type(Dialog.draw) ~= "function") then
        return;
    end

    wrap(Dialog, "draw", nil, function ()
        Hooks:decorateMasterLooterDialog(Dialog);
    end);
end

--- Gargul 8: the button goes right after the Softres one in the AceGUI window
---
---@param Dialog table
---@return nil
function Hooks:decorateMasterLooterDialog(Dialog)
    local Window = GL.SRPlusUI:get(Dialog, "Window");

    if (type(Window) ~= "table"
        or Window.srplusDecorated
        or type(Window.AddChild) ~= "function"
    ) then
        return;
    end

    Window.srplusDecorated = true;

    local AceGUI = LibStub("AceGUI-3.0");

    local Button = AceGUI:Create("Button");
    Button:SetText(SRPlus:available() and L["Clear SR+"] or L["Import SR+"]);
    Button:SetHeight(20);
    Button:SetWidth(124);
    Button:SetCallback("OnClick", function ()
        if (SRPlus:available()) then
            SRPlus:clear();
            Button:SetText(L["Import SR+"]);
            return;
        end

        SRPlus:draw();
    end);

    local Before;
    for index, Child in ipairs(Window.children or {}) do
        local text = Child.text and type(Child.text.GetText) == "function" and Child.text:GetText() or nil;

        if (text == L["Clear Softres"] or text == L["Import Softres"]) then
            Before = Window.children[index + 1];
            break;
        end
    end

    Window:AddChild(Button, Before);
    Window:SetHeight(190);
    Window:DoLayout();

    GL.Events:register("SRPlusMasterLooterImportedListener", "GL.SRPLUS_IMPORTED", function ()
        Button:SetText(L["Clear SR+"]);
    end);
end

--- The "what would you like to import?" window gets an SR+ button under Plus Ones
---
---@return nil
function Hooks:hookImporter()
    local Importer = GL:tableGet(GL, "Interface.Importer");

    if (type(Importer) ~= "table" or type(Importer.build) ~= "function") then
        return;
    end

    wrap(Importer, "build", nil, function (_, Results)
        local Window = Results[1];

        if (type(Window) ~= "table" or Window.srplusDecorated) then
            return;
        end

        -- Gargul 9
        if (isNewWindow(Window)) then
            Window.srplusDecorated = true;

            GL.UI.Button(Window.Body):text(L["SR+"]):onClick(function ()
                Importer:close();
                GL.Commands:call("srplus");
            end);

            return;
        end

        -- Gargul 8
        local Anchor = findPanelButton(Window, L["Plus Ones"]);
        if (not Anchor or type(GL.Interface.dynamicPanelButton) ~= "function") then
            return;
        end

        Window.srplusDecorated = true;

        local Button = GL.Interface:dynamicPanelButton(Window, L["SR+"]);
        Button:SetPoint("TOPLEFT", Anchor, "TOPLEFT", 0, -26);
        Button:SetPoint("TOPRIGHT", Anchor, "TOPRIGHT", 0, 0);
        Button:SetScript("OnClick", function ()
            GL.Commands:call("srplus");
        end);

        grow(Window, 26);
    end);
end

--- The bonus features window mentions SR+ at the bottom
---
---@return nil
function Hooks:hookBonusFeatures()
    local BonusFeatures = GL:tableGet(GL, "Interface.BonusFeatures");

    if (type(BonusFeatures) ~= "table" or type(BonusFeatures.build) ~= "function") then
        return;
    end

    wrap(BonusFeatures, "build", nil, function (_, Results)
        local Window = Results[1];

        if (type(Window) ~= "table" or Window.srplusDecorated) then
            return;
        end

        -- Gargul 9
        if (isNewWindow(Window)) then
            Window.srplusDecorated = true;

            if (type(GL.UI.Text) == "function") then
                GL.UI.Text(Window.Body):text(L["Soft reserves that grow each week a raider misses out, from sr.plus"]):color("muted"):fitHeight();
            end

            GL.UI.Button(Window.Body):text(L["SR+"]):onClick(function ()
                BonusFeatures:close();
                GL.Commands:call("srplus");
            end);

            return;
        end

        -- Gargul 8
        local Anchor = findPanelButton(Window, L["Auto Roll"]);
        if (not Anchor
            or type(GL.Interface.createFontString) ~= "function"
            or type(GL.Interface.dynamicPanelButton) ~= "function"
        ) then
            return;
        end

        Window.srplusDecorated = true;

        local Label = GL.Interface:createFontString(Window, L["5. Soft reserves that grow each week a raider misses out, from sr.plus! Click below or use |c00A79EFF/gl sr+"]);
        Label:SetPoint("TOPLEFT", Anchor, "BOTTOMLEFT", 0, -18);
        Label:SetPoint("TOPRIGHT", Anchor, "BOTTOMRIGHT");

        local Button = GL.Interface:dynamicPanelButton(Window, L["SR+"]);
        Button:SetPoint("TOPLEFT", Label, "BOTTOMLEFT", 0, -10);
        Button:SetPoint("TOPRIGHT", Label, "BOTTOMRIGHT", 0, 0);
        Button:SetScript("OnClick", function ()
            GL.Commands:call("srplus");
        end);

        grow(Window, 80);
    end);
end
