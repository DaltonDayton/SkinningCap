-- Run from the addon root: lua5.1 tests/formula_test.lua
local ns = {}
assert(loadfile("Formula.lua"))("SkinningCap", ns)

local cases = {
    {1, 10}, {9, 10}, {10, 11}, {75, 17}, {99, 19},
    {100, 20}, {104, 20}, {105, 21}, {225, 45}, {300, 60}, {310, 62},
}
for _, case in ipairs(cases) do
    local skill, want = case[1], case[2]
    local got = ns.MaxSkinLevel(skill)
    assert(got == want, ("skill %d: want %d, got %s"):format(skill, want, tostring(got)))
end
print(#cases .. " cases passed")
