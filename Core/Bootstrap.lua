local addonName = ...;

---@type GL
local GL = _G.Gargul;

--- Gargul bootstraps on its own ADDON_LOADED, which fires before ours because we depend on it.
--- Everything we wire into Gargul still waits for our event: saved variables aren't loaded at file scope.
local Frame = CreateFrame("Frame");
Frame:RegisterEvent("ADDON_LOADED");
Frame:SetScript("OnEvent", function (self, event, loadedAddon)
    if (event ~= "ADDON_LOADED"
        or loadedAddon ~= addonName
    ) then
        return;
    end

    self:UnregisterEvent("ADDON_LOADED");

    if (type(GL) ~= "table"
        or not GL._initialized
    ) then
        print("|c00BE3333SR+ for Gargul|r: Gargul didn't finish loading, SR+ stays off this session");
        return;
    end

    GL.SRPlusStore:bind();
    GL.SRPlusComm:_init();

    if (not GL.SRPlusHooks:install()) then
        return;
    end

    GL.SRPlus:_init();
end);
