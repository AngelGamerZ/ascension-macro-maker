local MM = _G.MacroMaker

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
    if name == "" then return nil, "Please enter a name." end
    if self:UTF8Length(name) > self.NAME_LIMIT then return nil, "The name may contain no more than 16 characters." end
    if body == "" then return nil, "The macro is empty." end
    local limit = (self.db and self.db.bodyLimit) or self.ASCENSION_BODY_LIMIT
    if string.len(body) > limit then return nil, "The body uses " .. string.len(body) .. " of " .. limit .. " bytes." end
    return true
end

function MM:SaveMacro(index, name, body, character)
    local valid, reason = self:ValidateMacro(name, body)
    if not valid then self:Print(reason) return end
    local request = { index = index, name = name, body = body, character = character }
    if InCombatLockdown and InCombatLockdown() then
        self.pendingSave = request
        self:Print("Save queued; it will run after combat ends.")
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
        self:Print("Save failed: " .. tostring(result))
        return
    end
    local macroIndex = type(result) == "number" and result or request.index
    if not macroIndex and GetMacroIndexByName then macroIndex = GetMacroIndexByName(request.name) end
    if not macroIndex or macroIndex == 0 then
        self:Print("The macro was saved but could not be selected again.")
        self:RefreshMacroList()
        return
    end
    local _, _, savedBody = GetMacroInfo(macroIndex)
    if savedBody and string.len(savedBody) < string.len(request.body) then
        self:Print("Warning: The client truncated the body to " .. string.len(savedBody) .. " bytes. Please update Ascension or use the 255-byte profile.")
    else
        self:Print(request.index and "Macro aktualisiert." or "Macro erstellt.")
    end
    self.selectedMacro = macroIndex
    self:RefreshMacroList()
end

function MM:RemoveMacro(index)
    if not index then return end
    if InCombatLockdown and InCombatLockdown() then self:Print("Macros cannot be deleted during combat.") return end
    local ok, reason = pcall(DeleteMacro, index)
    if not ok then self:Print("Delete failed: " .. tostring(reason)) return end
    self.selectedMacro = nil
    self:NewMacro()
    self:RefreshMacroList()
end

function MM:RequestRemoveMacro(index)
    if not index then self:Print("Please select a macro first.") return end
    StaticPopup_Show("MACROMAKER_CONFIRM_DELETE", GetMacroInfo(index), nil, index)
end

function MM:PickupMacroForActionBar(index)
    if not index then return end
    local macroName = GetMacroInfo(index)
    if not macroName then
        self:Print("The selected macro no longer exists.")
        self:RefreshMacroList()
        return
    end
    if InCombatLockdown and InCombatLockdown() then
        self:Print("Macros cannot be dragged to an action bar during combat.")
        return
    end
    if not PickupMacro then
        self:Print("This client does not support PickupMacro.")
        return
    end
    PickupMacro(index)
end
