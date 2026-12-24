---@type GL
local GL = _G.Gargul;

--- Gargul's DB refuses tables it doesn't know about, so SR+ data lives in its own saved
--- variable (SRPlusDB). Every other key is handed to Gargul's DB untouched, which is how the
--- night export reads the award history.
---@class SRPlusStore
GL.SRPlusStore = {
    _bound = false,
    SRPlus = {},
};

---@type SRPlusStore
local Store = GL.SRPlusStore;

local OWN_ROOT = "SRPlus";

---@param keyString string
---@return boolean
local function isOwnKey(keyString)
    return keyString == OWN_ROOT
        or GL:strStartsWith(keyString, OWN_ROOT .. ".");
end

--- Saved variables are only available once our own ADDON_LOADED fires, never at file scope
---
---@return nil
function Store:bind()
    if (self._bound) then
        return;
    end

    if (type(_G.SRPlusDB) ~= "table") then
        _G.SRPlusDB = {};
    end

    if (type(_G.SRPlusDB.SRPlus) ~= "table") then
        _G.SRPlusDB.SRPlus = {};
    end

    self.SRPlus = _G.SRPlusDB.SRPlus;
    self._bound = true;
end

---@param keyString string
---@return boolean
function Store:has(keyString)
    if (isOwnKey(keyString)) then
        return GL:tableGet(self, keyString) ~= nil;
    end

    return GL.DB:has(keyString);
end

---@param keyString string
---@param default any
---@return any
function Store:get(keyString, default)
    if (isOwnKey(keyString)) then
        return GL:tableGet(self, keyString, default);
    end

    return GL.DB:get(keyString, default);
end

---@param keyString string
---@param value any
---@param ignoreIfExists? boolean
---@return boolean
function Store:set(keyString, value, ignoreIfExists)
    if (not isOwnKey(keyString)) then
        return GL.DB:set(keyString, value, ignoreIfExists);
    end

    -- Replacing the root has to land in the saved variable as well, not just on this table
    if (keyString == OWN_ROOT) then
        if (ignoreIfExists and next(self.SRPlus or {}) ~= nil) then
            return false;
        end

        if (type(value) ~= "table") then
            value = {};
        end

        self.SRPlus = value;

        if (type(_G.SRPlusDB) == "table") then
            _G.SRPlusDB.SRPlus = value;
        end

        return true;
    end

    return GL:tableSet(self, keyString, value, ignoreIfExists);
end
