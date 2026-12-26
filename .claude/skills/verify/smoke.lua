-- Loads the addon in toc order against a fake client and plays a player's session through it.
-- Run from the addon root: lua5.1 .claude/skills/verify/smoke.lua
-- It proves the addon's logic only. The fake frames copy the shape SkinningCap.lua expects, so a
-- change in the real client's professions window is invisible here.
local unpack = unpack or table.unpack

local frames, timers = {}, {}

local function newFontString()
    local fs = {}
    function fs:IsObjectType(kind) return kind == "FontString" end
    function fs:SetText(text) self.text = text end
    function fs:GetText() return self.text end
    function fs:SetPoint() end
    function fs:GetStringWidth() return self.text and #self.text * 6 or 0 end
    function fs:GetStringHeight() return 10 end
    return fs
end

function CreateFrame(_, _, parent)
    local f = {regions = {}, children = {}, scripts = {}, events = {}, shown = true, level = 1, parent = parent}
    function f:IsObjectType(kind) return kind == "Frame" end
    function f:GetRegions() return unpack(self.regions) end
    function f:GetChildren() return unpack(self.children) end
    function f:CreateFontString()
        local fs = newFontString()
        self.regions[#self.regions + 1] = fs
        return fs
    end
    function f:SetPoint() end
    function f:SetSize(w, h) self.width, self.height = w, h end
    function f:SetFrameLevel(level) self.level = level end
    function f:GetFrameLevel() return self.level end
    function f:SetScript(name, fn) self.scripts[name] = fn end
    function f:HookScript(name, fn)
        local old = self.scripts[name]
        self.scripts[name] = function(...)
            if old then old(...) end
            fn(...)
        end
    end
    function f:RegisterEvent(event) self.events[event] = true end
    function f:UnregisterEvent(event) self.events[event] = nil end
    function f:IsShown() return self.shown end
    function f:Show()
        self.shown = true
        if self.scripts.OnShow then self.scripts.OnShow(self) end
    end
    function f:Hide() self.shown = false end
    if parent then parent.children[#parent.children + 1] = f end
    frames[#frames + 1] = f
    return f
end

C_Timer = {After = function(_, fn) timers[#timers + 1] = fn end}

local function nextFrame()
    local due = timers
    timers = {}
    for _, fn in ipairs(due) do fn() end
end

local function fire(event, ...)
    for _, f in ipairs(frames) do
        if f.events[event] and f.scripts.OnEvent then f.scripts.OnEvent(f, event, ...) end
    end
    nextFrame()
end

local tooltip = {}
GameTooltip = {
    SetOwner = function(_, owner) tooltip = {owner = owner, lines = {}} end,
    SetText = function(_, text) tooltip.lines[#tooltip.lines + 1] = text end,
    AddDoubleLine = function(_, left, right) tooltip.lines[#tooltip.lines + 1] = left .. " | " .. right end,
    Show = function() tooltip.shown = true end,
}
function GameTooltip_Hide() tooltip.shown = false end

local skinning = {name = "Skinning", rank = 68, modifier = 5}
C_SkillInfo = {GetSkillLineInfoByID = function(id) return id == 393 and skinning or nil end}

-- a profession slot as the book builds it: the name sits in a nested frame, the bar is a child
local function newSlot(parent, professionName)
    local slot = CreateFrame("Frame", nil, parent)
    local header = CreateFrame("Frame", nil, slot)
    slot.name = header:CreateFontString()
    slot.name:SetText(professionName)
    slot.StatusBar = CreateFrame("StatusBar", nil, slot)
    slot.StatusBar:SetFrameLevel(5)
    return slot
end

local function labelOf(slot) return slot.StatusBar.children[1] end

local checks = 0
local function check(what, ok)
    assert(ok, "FAILED: " .. what)
    checks = checks + 1
    print("ok  " .. what)
end

local ns = {}
for _, file in ipairs({"Formula.lua", "SkinningCap.lua"}) do
    assert(loadfile(file))("SkinningCap", ns)
end

-- the professions window loads on demand, so the addon's own load comes first
fire("ADDON_LOADED", "SkinningCap")
check("loads before the professions window exists", true)

ProfessionsFrame = CreateFrame("Frame")
ProfessionsFrame.shown = false
local content = CreateFrame("Frame", nil, ProfessionsFrame)
ProfessionsFrame.BookPage = {ProfessionsContentFrame = content}
content.PrimaryProfession1 = newSlot(content, "Leatherworking")
content.PrimaryProfession2 = newSlot(content, "Skinning")
local other, slot = content.PrimaryProfession1, content.PrimaryProfession2

fire("ADDON_LOADED", "Blizzard_Professions")
check("draws nothing while the window is closed", labelOf(slot) == nil)

ProfessionsFrame:Show()
nextFrame()
local label = labelOf(slot)
check("opening the window shows Max Lv 17 for skill 68 with +5 from gear", label and label:IsShown() and label.text:GetText() == "Max Lv 17")
check("the other profession's bar has no readout", not labelOf(other):IsShown())
check("the readout sits above the bar and has a size, so it can be hovered",
    label:GetFrameLevel() > slot.StatusBar:GetFrameLevel() and label.width > 0 and label.height > 0)

skinning.rank = 100
fire("SKILL_LINES_CHANGED")
check("a skill-up with the window open updates the readout to Max Lv 21", label.text:GetText() == "Max Lv 21")

label.scripts.OnEnter(label)
check("hovering shows the tooltip on the readout", tooltip.shown and tooltip.owner == label)
check("the tooltip title is Max skinnable mob level", tooltip.lines[1] == "Max skinnable mob level")
check("the tooltip shows both formulas",
    tooltip.lines[2] == "Skill 1-99 | floor(skill / 10) + 10" and tooltip.lines[3] == "Skill 100+ | floor(skill / 5)")
check("the tooltip shows the player's own numbers", tooltip.lines[4] == "Your skill 105 | level 21")
label.scripts.OnLeave(label)
check("moving off hides the tooltip", not tooltip.shown)

ProfessionsFrame:Hide()
skinning.rank = 150
fire("SKILL_LINES_CHANGED")
check("a skill-up with the window closed leaves the readout alone", label.text:GetText() == "Max Lv 21")
ProfessionsFrame:Show()
nextFrame()
check("reopening the window shows the new level, Max Lv 31", label.text:GetText() == "Max Lv 31")

slot.name:SetText("Mining")
skinning = nil
fire("SKILL_LINES_CHANGED")
check("dropping Skinning hides the readout", not label:IsShown() and not labelOf(other):IsShown())

print(checks .. " checks passed")
