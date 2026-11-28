local _, ns = ...

local SKINNING = 393
local SLOTS = {"PrimaryProfession1", "PrimaryProfession2"}
local labels = {}

local function showsText(frame, text)
    for _, region in ipairs({frame:GetRegions()}) do
        if region:IsObjectType("FontString") and region:GetText() == text then return true end
    end
    for _, child in ipairs({frame:GetChildren()}) do
        if showsText(child, text) then return true end
    end
    return false
end

local function showTooltip(self)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText("Max skinnable mob level")
    GameTooltip:AddDoubleLine("Skill 1-99", "floor(skill / 10) + 10", 1, 1, 1, 1, 1, 1)
    GameTooltip:AddDoubleLine("Skill 100+", "floor(skill / 5)", 1, 1, 1, 1, 1, 1)
    GameTooltip:AddDoubleLine("Your skill " .. self.skill, "level " .. ns.MaxSkinLevel(self.skill))
    GameTooltip:Show()
end

-- a FontString cannot take mouse events, so the text sits in a frame sized to it
local function createLabel(bar)
    local label = CreateFrame("Frame", nil, bar)
    label:SetPoint("RIGHT", bar, "RIGHT", -8, 0)
    -- above the bar's own rank overlay, which would otherwise swallow the hover
    label:SetFrameLevel(bar:GetFrameLevel() + 10)
    label.text = label:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    label.text:SetPoint("RIGHT")
    label:SetScript("OnEnter", showTooltip)
    label:SetScript("OnLeave", GameTooltip_Hide)
    return label
end

local function update()
    local info = C_SkillInfo.GetSkillLineInfoByID(SKINNING)
    local content = ProfessionsFrame.BookPage.ProfessionsContentFrame
    for _, key in ipairs(SLOTS) do
        local slot = content[key]
        local label = labels[key]
        if not label then
            label = createLabel(slot.StatusBar)
            labels[key] = label
        end
        -- the slot has no documented skill id, so match on the profession name it displays
        if info and showsText(slot, info.name) then
            -- gear and racial bonuses count toward what you can skin
            label.skill = info.rank + (info.modifier or 0)
            label.text:SetText(("Max Lv %d"):format(ns.MaxSkinLevel(label.skill)))
            label:SetSize(label.text:GetStringWidth(), label.text:GetStringHeight())
            label:Show()
        else
            label:Hide()
        end
    end
end

-- the book fills its slots after showing, so read them a frame later
local function refresh()
    C_Timer.After(0, function()
        if ProfessionsFrame:IsShown() then update() end
    end)
end

local loader = CreateFrame("Frame")
loader:RegisterEvent("ADDON_LOADED")
loader:SetScript("OnEvent", function(self, event)
    if event == "SKILL_LINES_CHANGED" then return refresh() end
    -- the professions window loads on demand
    if not ProfessionsFrame then return end
    self:UnregisterEvent("ADDON_LOADED")
    self:RegisterEvent("SKILL_LINES_CHANGED")
    ProfessionsFrame:HookScript("OnShow", refresh)
    refresh()
end)
