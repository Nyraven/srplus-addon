---@type GL
local GL = _G.Gargul;

---@type SRPlusStore
local DB = GL.SRPlusStore;

--- The small window helpers SR+ windows lean on. Gargul 9 rebuilt its interface on its own widget set
--- and no longer ships AceGUI or lib-st, so SR+ carries both libraries and these helpers itself.
--- Windows are registered per scope under InterfaceItems, prefixed by what they are, the way the
--- windows were written: "Frame.Window", "Label.Title", "Table.Characters".
---@class SRPlusUI
GL.SRPlusUI = {};

---@type SRPlusUI
local UI = GL.SRPlusUI;

--- Containers and raw frames file under Frame, labels of any kind under Label
local TYPES = {
    Frame = "Frame",
    Window = "Frame",
    SimpleGroup = "Frame",
    InlineGroup = "Frame",
    ScrollFrame = "Frame",
    InteractiveLabel = "Label",
};

---@param Item table
---@return string
function UI:typeOf(Item)
    if (type(Item) ~= "table") then
        return "Frame";
    end

    if (type(Item.GetCell) == "function") then
        return "Table";
    end

    if (type(Item.type) == "string") then
        return TYPES[Item.type] or Item.type;
    end

    return "Frame";
end

---@param scope table|string A window object, or a path under GL.Interface
---@return table|nil
local function scopeTable(scope)
    if (type(scope) == "table") then
        return scope;
    end

    return GL:tableGet(GL.Interface, scope);
end

---@param scope table|string
---@param identifier string
---@return any
function UI:get(scope, identifier)
    if (identifier == "Window") then
        identifier = "Frame.Window";
    end

    local Scope = scopeTable(scope);
    if (not Scope) then
        return nil, identifier;
    end

    return GL:tableGet(Scope, "InterfaceItems." .. identifier), identifier;
end

---@param scope table|string
---@param identifier string
---@param Item table
---@param prefixWithType? boolean Defaults to true
---@return boolean
function UI:set(scope, identifier, Item, prefixWithType)
    local Scope = scopeTable(scope);
    if (not Scope) then
        return false;
    end

    local path = "InterfaceItems";
    if (prefixWithType ~= false) then
        path = path .. "." .. self:typeOf(Item);
    end

    return GL:tableSet(Scope, path .. "." .. identifier, Item);
end

--- Hand an AceGUI widget back to its pool, or hide a plain frame
---
---@param Item table
---@return nil
function UI:release(Item)
    if (type(Item) ~= "table") then
        return;
    end

    if (type(Item.Release) == "function") then
        Item:Release();
        return;
    end

    if (type(Item.Hide) == "function") then
        Item:Hide();
    end
end

--- Where a window was left, in SetPoint order. The default wins until the window was moved once
---
---@param identifier string
---@param default? table
---@return ...
function UI:getPosition(identifier, default)
    local key = ("SRPlus.UI.%s.Position"):format(identifier);

    if (default ~= nil and not DB:get(key .. ".point")) then
        return unpack(default);
    end

    return DB:get(key .. ".point", "CENTER"),
        UIParent,
        DB:get(key .. ".relativePoint", "CENTER"),
        DB:get(key .. ".offsetX", 0),
        DB:get(key .. ".offsetY", 0);
end

---@param Item table An AceGUI widget or a frame
---@param identifier string
---@return boolean
function UI:storePosition(Item, identifier)
    local Frame = Item.frame or Item;
    if (type(Frame.GetPoint) ~= "function") then
        return false;
    end

    local point, _, relativePoint, offsetX, offsetY = Frame:GetPoint();
    if (not point) then
        return false;
    end

    local key = ("SRPlus.UI.%s.Position"):format(identifier);
    DB:set(key .. ".point", point);
    DB:set(key .. ".relativePoint", relativePoint);
    DB:set(key .. ".offsetX", offsetX);
    DB:set(key .. ".offsetY", offsetY);

    return true;
end

--- The way every SR+ window starts: title, flow layout, remembered position, closes with escape,
--- and the owner's close method runs when it goes
---
---@param Scope table
---@param Window table An AceGUI Frame
---@param identifier string
---@param width number
---@param height number
---@return nil
function UI:AceGUIDefaults(Scope, Window, identifier, width, height)
    Window:SetTitle("SR+");
    Window:SetLayout("Flow");
    Window:SetWidth(width);
    Window:SetHeight(height);
    Window:ClearAllPoints();
    Window:SetPoint(self:getPosition(identifier));

    Window:SetCallback("OnClose", function ()
        self:storePosition(Window, identifier);

        if (type(Scope.close) == "function") then
            Scope:close(Window);
        end
    end);

    self:set(Scope, identifier, Window, false);
end

--- A small broadcast button in a window corner
---
---@param Parent table An AceGUI container or a frame
---@param Details { onClick: function, tooltip: string, disabledTooltip: string, position: string, x: number, y: number }
---@return table Button
function UI:createShareButton(Parent, Details)
    Details = Details or {};
    local Frame = Parent.frame or Parent;

    local Button = CreateFrame("Button", nil, Frame);
    Button:SetSize(18, 18);
    Button:SetNormalTexture("Interface/Buttons/UI-GuildButton-PublicNote-Up");
    Button:SetPushedTexture("Interface/Buttons/UI-GuildButton-PublicNote-Down");
    Button:SetDisabledTexture("Interface/Buttons/UI-GuildButton-PublicNote-Disabled");
    Button:SetHighlightTexture("Interface/Buttons/UI-Common-MouseHilight", "ADD");
    Button:SetFrameLevel(Frame:GetFrameLevel() + 10);

    if (Details.position == "TOPCENTER") then
        Button:SetPoint("TOP", Frame, "TOP", Details.x or 0, Details.y or -7);
    else
        Button:SetPoint("TOPRIGHT", Frame, "TOPRIGHT", Details.x or -20, Details.y or -20);
    end

    Button:SetMotionScriptsWhileDisabled(true);
    Button:SetScript("OnEnter", function ()
        local text = Button:IsEnabled() and Details.tooltip or Details.disabledTooltip;
        if (not text) then
            return;
        end

        GameTooltip:SetOwner(Button, "ANCHOR_TOP");
        GameTooltip:AddLine(text);
        GameTooltip:Show();
    end);
    Button:SetScript("OnLeave", function ()
        GameTooltip:Hide();
    end);

    if (type(Details.onClick) == "function") then
        Button:SetScript("OnClick", Details.onClick);
    end

    return Button;
end

--- A yes/no question. Gargul 8 calls the callback OnYes, Gargul 9 calls it OnConfirm
---
---@param question string
---@param callback function
---@return nil
function UI:confirm(question, callback)
    GL.Interface.Dialogs.PopupDialog:open({
        question = question,
        OnYes = callback,
        OnConfirm = callback,
    });
end

--- A class color as r, g, b (0-1), from Gargul's hex table, grey for an unknown class
---
---@param class string|nil
---@return table { r, g, b }
function UI:classRGB(class)
    local hex = GL:classHexColor(class, GL.Data.Constants.disabledTextColor) or "FFFFFF";
    local r, g, b = hex:match("^(%x%x)(%x%x)(%x%x)$");

    return { (tonumber(r, 16) or 255) / 255, (tonumber(g, 16) or 255) / 255, (tonumber(b, 16) or 255) / 255, };
end

--- The same as a lib-st cell color
---
---@param class string|nil
---@return table { r, g, b, a }
function UI:classRGBA(class)
    local Color = self:classRGB(class);

    return { r = Color[1], g = Color[2], b = Color[3], a = 1, };
end
