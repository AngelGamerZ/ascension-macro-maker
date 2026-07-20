local MM = _G.MacroMaker
local L = MM.L

function MM:GetMacroRows()
    local rows = {}
    local globalCount, characterCount = GetNumMacros()
    for index = 1, globalCount do
        local name, icon, body = GetMacroInfo(index)
        if name then table.insert(rows, { index = index, name = name, icon = icon, body = body or "", scope = "global" }) end
    end
    for index = 37, 36 + characterCount do
        local name, icon, body = GetMacroInfo(index)
        if name then table.insert(rows, { index = index, name = name, icon = icon, body = body or "", scope = "character" }) end
    end
    return rows, globalCount, characterCount
end

function MM:ValidateMacro(name, body)
    name = name or ""
    body = body or ""
    if name == "" then return nil, L.ERROR_NAME_REQUIRED end
    if self:UTF8Length(name) > self.NAME_LIMIT then return nil, L.ERROR_NAME_TOO_LONG end
    if body == "" then return nil, L.ERROR_BODY_EMPTY end
    local limit = (self.db and self.db.bodyLimit) or self.ASCENSION_BODY_LIMIT
    if string.len(body) > limit then return nil, self:Format("ERROR_BODY_TOO_LONG_FMT", string.len(body), limit) end
    return true
end

function MM:SaveMacro(index, name, body, character)
    local valid, reason = self:ValidateMacro(name, body)
    if not valid then self:Print(reason) return end
    local request = { index = index, name = name, body = body, character = character }
    if InCombatLockdown and InCombatLockdown() then
        self.pendingSave = request
        self:Print(L.STATUS_SAVE_QUEUED)
        return
    end
    self:CommitMacro(request)
end

function MM:GetDefaultMacroIconIndex()
    if self.defaultMacroIconIndex then return self.defaultMacroIconIndex end

    local iconCount = GetNumMacroIcons and GetNumMacroIcons() or 0
    local fallback = iconCount > 0 and 1 or 1
    for iconIndex = 1, iconCount do
        local texture = GetMacroIconInfo and GetMacroIconInfo(iconIndex)
        if texture and string.find(string.lower(texture), "inv_misc_questionmark", 1, true) then
            self.defaultMacroIconIndex = iconIndex
            return iconIndex
        end
    end

    self.defaultMacroIconIndex = fallback
    return fallback
end

function MM:CommitMacro(request)
    local ok, result
    if request.index then
        ok, result = pcall(EditMacro, request.index, request.name, nil, request.body)
    else
        local iconIndex = self:GetDefaultMacroIconIndex()
        ok, result = pcall(CreateMacro, request.name, iconIndex, request.body, request.character and true or nil)
    end
    if not ok then
        self:Print(self:Format("ERROR_SAVE_FAILED_FMT", tostring(result)))
        return
    end
    local macroIndex = type(result) == "number" and result or request.index
    if not macroIndex and GetMacroIndexByName then macroIndex = GetMacroIndexByName(request.name) end
    if not macroIndex or macroIndex == 0 then
        self:Print(L.WARN_MACRO_RESELECT)
        self:RefreshMacroList()
        return
    end
    local _, _, savedBody = GetMacroInfo(macroIndex)
    if savedBody and string.len(savedBody) < string.len(request.body) then
        self:Print(self:Format("WARN_BODY_TRUNCATED_FMT", string.len(savedBody)))
    else
        self:Print(request.index and L.STATUS_MACRO_UPDATED or L.STATUS_MACRO_CREATED)
    end
    self.selectedMacro = macroIndex
    self:RefreshMacroList()
end

function MM:RemoveMacro(index)
    if not index then return end
    if InCombatLockdown and InCombatLockdown() then self:Print(L.ERROR_DELETE_COMBAT) return end
    local ok, reason = pcall(DeleteMacro, index)
    if not ok then self:Print(self:Format("ERROR_DELETE_FAILED_FMT", tostring(reason))) return end
    self.selectedMacro = nil
    self:NewMacro()
    self:RefreshMacroList()
end

function MM:RequestRemoveMacro(index)
    if not index then self:Print(L.ERROR_SELECT_MACRO) return end
    StaticPopup_Show("MACROMAKER_CONFIRM_DELETE", GetMacroInfo(index), nil, index)
end

function MM:PickupMacroForActionBar(index)
    if not index then return end
    local macroName = GetMacroInfo(index)
    if not macroName then
        self:Print(L.ERROR_MACRO_MISSING)
        self:RefreshMacroList()
        return
    end
    if InCombatLockdown and InCombatLockdown() then
        self:Print(L.ERROR_DRAG_COMBAT)
        return
    end
    if not PickupMacro then
        self:Print(L.ERROR_PICKUP_UNSUPPORTED)
        return
    end
    PickupMacro(index)
end
