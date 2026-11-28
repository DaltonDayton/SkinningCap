local _, ns = ...

-- Classic skinning rule: a mob needs level * 5 skill, except below level 20 where it needs (level - 10) * 10.
function ns.MaxSkinLevel(skill)
    if skill < 100 then return math.floor(skill / 10) + 10 end
    return math.floor(skill / 5)
end
