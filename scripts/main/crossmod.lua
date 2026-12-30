--兼容某个懒狗作者，如果没有描述台词就暂时帮忙设置一下，先保证不崩溃再说
local tobiichi_mod_isopen = KnownModIndex:IsModEnabledAny("workshop-3837691372") --判断折纸模组是否开启
local function EnsureOrigamiDescribe()
    local characters = STRINGS.CHARACTERS
    local origami = characters and characters.TBO_TOBIICHI_ORIGAMI
    if type(origami) == "table" and origami.DESCRIBE == nil then
        origami.DESCRIBE = {}
    end
end
if tobiichi_mod_isopen then
	EnsureOrigamiDescribe()
	AddPrefabPostInit("tbo_tobiichi_origami", EnsureOrigamiDescribe)
end



--兼容六喰模组
--local mukuro_mod_idopen = KnownModIndex:IsModEnabledAny("")		--等上传了有工坊名再说