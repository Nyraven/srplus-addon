local L = Gargul_L;

---@type GL
local GL = _G.Gargul;

local AceComm = LibStub("AceComm-3.0");
local LibDeflate = LibStub("LibDeflate");

--- SR+ talks on its own addon prefix. Gargul warns about unknown actions on its channel, so a
--- raider running plain Gargul must never see our traffic. Two message types, tab separated:
---   R<tab>id<tab>updatedAt   whisper to the loot master asking for the night's data
---   D<tab>importString       the data, whispered back or broadcast to the group
---@class SRPlusComm
GL.SRPlusComm = {
    _initialized = false,
    prefix = "SRPlus",
};

---@type SRPlusComm
local Comm = GL.SRPlusComm;
AceComm:Embed(Comm);

local TYPE_REQUEST = "R";
local TYPE_DATA = "D";

---@return nil
function Comm:_init()
    if (self._initialized) then
        return;
    end

    self:RegisterComm(self.prefix, "OnCommReceived");
    self._initialized = true;
end

---@param text string
---@return string|nil
local function encode(text)
    local compressed = LibDeflate:CompressDeflate(text, { level = 5, });

    if (not compressed) then
        return;
    end

    return LibDeflate:EncodeForWoWAddonChannel(compressed);
end

---@param payload string
---@return string|nil
local function decode(payload)
    local decoded = LibDeflate:DecodeForWoWAddonChannel(payload);

    if (not decoded) then
        return;
    end

    return LibDeflate:DecompressDeflate(decoded);
end

---@param messageType string
---@param body string
---@param distribution string
---@param recipient string|nil
---@param priority string|nil
---@return boolean
function Comm:transmit(messageType, body, distribution, recipient, priority)
    if (GL:empty(distribution)) then
        return false;
    end

    local message = encode(messageType .. "\t" .. tostring(body or ""));
    if (not message) then
        return false;
    end

    self:SendCommMessage(self.prefix, message, distribution, recipient, priority or "BULK");
    return true;
end

--- Ask the loot master for the night's data, telling them what we already hold
---
---@param playerName string
---@param id string|nil
---@param updatedAt number|nil
---@return boolean
function Comm:requestData(playerName, id, updatedAt)
    if (GL:empty(playerName)) then
        return false;
    end

    return self:transmit(TYPE_REQUEST, tostring(id or "") .. "\t" .. tostring(updatedAt or 0), "WHISPER", playerName, "NORMAL");
end

--- Whisper the import string to one player
---
---@param playerName string
---@param importString string
---@return boolean
function Comm:sendData(playerName, importString)
    if (GL:empty(playerName) or GL:empty(importString)) then
        return false;
    end

    return self:transmit(TYPE_DATA, importString, "WHISPER", playerName);
end

--- Send the import string to everyone in the group
---
---@param importString string
---@return boolean
function Comm:broadcastData(importString)
    if (GL:empty(importString)) then
        return false;
    end

    local distribution;
    if (GL.User.isInRaid) then
        distribution = "RAID";
    elseif (GL.User.isInGroup) then
        distribution = "PARTY";
    end

    if (not distribution) then
        GL:warning(L["You need to be in a group to broadcast SR+ data"]);
        return false;
    end

    return self:transmit(TYPE_DATA, importString, distribution);
end

--- Who sent this? Same shape Gargul hands its own comm handlers
---
---@param sender string
---@return table
local function senderDetails(sender)
    local Sender = GL.Player:fromName(sender) or {};

    Sender.name = Sender.name or GL:formatPlayerName(sender);
    Sender.fqn = Sender.fqn or GL:formatPlayerName(sender, { includeRealm = "always", });
    Sender.isSelf = GL:playerNamesMatch(sender, GL.User.name)
        or (Sender.id ~= nil and GL:iEquals(Sender.id, GL.User.id))
        or false;

    return Sender;
end

---@param prefix string
---@param payload string
---@param distribution string
---@param sender string
---@return nil
function Comm:OnCommReceived(prefix, payload, distribution, sender)
    if (prefix ~= self.prefix
        or GL:empty(payload)
        or GL:empty(sender)
    ) then
        return;
    end

    local text = decode(payload);
    if (type(text) ~= "string") then
        return;
    end

    local messageType, body = strmatch(text, "^(%u)\t(.*)$");
    if (not messageType) then
        return;
    end

    local Sender = senderDetails(sender);

    if (messageType == TYPE_REQUEST) then
        if (Sender.isSelf) then
            return;
        end

        local id, updatedAt = strmatch(body, "^([^\t]*)\t?(.*)$");

        GL.SRPlus:replyToDataRequest({
            content = { id = id or "", updatedAt = tonumber(updatedAt) or 0, },
            senderFqn = sender, -- The name the game handed us is the one a whisper back has to use
            Sender = Sender,
            channel = distribution,
        });

        return;
    end

    if (messageType == TYPE_DATA) then
        GL.SRPlus:receiveBroadcast({
            content = body,
            senderFqn = sender,
            Sender = Sender,
            channel = distribution,
        });
    end
end
