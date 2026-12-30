GLOBAL.setmetatable(env, { __index = function(t, k) return GLOBAL.rawget(GLOBAL, k) end }) --GLOBAL相关照抄

local require = GLOBAL.require
local STRINGS = GLOBAL.STRINGS
local TUNING = GLOBAL.TUNING

GLOBAL.YOSHINO_API = env  --皮肤API

PrefabFiles = {                 --预制物（命名绝对不能大写）
    "yoshino",                  --四糸乃
    "yoshinon",                 --四糸奈
    "yoshino_crystals",         --灵结晶和反灵结晶
    "yoshino_zadkiel",          --天使·冰结傀儡
    "yoshino_atkspike",         --冰结傀儡攻击时的冰刺
    "yoshino_elyonban",         --神威灵装·四番
    "yoshino_elfz",             --神威灵装·四番(反转形态)
    "yoshino_sirvon",           --冰结傀儡·冻铠（简称 "冰铠" ）
    "yoshino_snowshield",       --冰雪护盾
    "yoshino_fan",              --折扇
    "yoshino_reiryokuice",      --魔力冰锥
    "yoshino_witchhat",         --魔女帽
    "yoshino_whitehat",         --宽檐帽
    "yoshino_luckysachet",      --幸运香囊
    "yoshino_forgethairpin",    --必忘我发夹(浅忆)
	"yoshino_icebomb",			--冰暴炸弹
	"yoshinon_icebox",			--超级巨大四糸奈
	"yoshino_foods",            --四糸乃的料理
	"yoshino_buff",				--buff相关
}

Assets = {
    Asset("ANIM", "anim/yoshino.zip"),               --人物动画
    Asset("ANIM", "anim/ghost_yoshino_build.zip"),   --幽灵动画

    Asset("IMAGE", "images/names_gold_yoshino.tex"), --人物英文名字
    Asset("ATLAS", "images/names_gold_yoshino.xml"),

    Asset("IMAGE", "images/names_yoshino.tex"), --人物中文名字
    Asset("ATLAS", "images/names_yoshino.xml"),

    Asset("IMAGE", "images/saveslot_portraits/yoshino.tex"), --存档图片
    Asset("ATLAS", "images/saveslot_portraits/yoshino.xml"),

    Asset("IMAGE", "images/selectscreen_portraits/yoshino.tex"), --选人界面图片
    Asset("ATLAS", "images/selectscreen_portraits/yoshino.xml"),

    Asset("IMAGE", "images/selectscreen_portraits/yoshino_silho.tex"), -- 选人未解锁界面
    Asset("ATLAS", "images/selectscreen_portraits/yoshino_silho.xml"),

    Asset("IMAGE", "images/map_icons/map_yoshino.tex"), --地图图标
    Asset("ATLAS", "images/map_icons/map_yoshino.xml"),

    Asset("IMAGE", "images/avatars/avatar_yoshino.tex"), --人物头像
    Asset("ATLAS", "images/avatars/avatar_yoshino.xml"),

    Asset("IMAGE", "images/avatars/avatar_ghost_yoshino.tex"), --幽灵头像
    Asset("ATLAS", "images/avatars/avatar_ghost_yoshino.xml"),

    Asset("IMAGE", "images/avatars/self_inspect_yoshino.tex"), --自检头像
    Asset("ATLAS", "images/avatars/self_inspect_yoshino.xml"),

    Asset("IMAGE", "bigportraits/yoshino_none.tex"), --人物大图（椭圆）
    Asset("ATLAS", "bigportraits/yoshino_none.xml"), --基础默认皮肤

    Asset("ATLAS", "bigportraits/yoshino_skin1.xml"),   --皮肤大图
    Asset("IMAGE", "bigportraits/yoshino_skin1.tex"),
    Asset("ATLAS", "bigportraits/yoshino_skin2.xml"),
    Asset("IMAGE", "bigportraits/yoshino_skin2.tex"),
    Asset("ATLAS", "bigportraits/yoshino_skin3.xml"),
    Asset("IMAGE", "bigportraits/yoshino_skin3.tex"),
    Asset("ATLAS", "bigportraits/yoshino_skin4.xml"),
    Asset("IMAGE", "bigportraits/yoshino_skin4.tex"),
    Asset("ATLAS", "bigportraits/yoshino_skin5.xml"),
    Asset("IMAGE", "bigportraits/yoshino_skin5.tex"),

    Asset("IMAGE", "images/inventoryimages/yoshinon.tex"), --四糸乃的手偶：四糸奈
    Asset("ATLAS", "images/inventoryimages/yoshinon.xml"),

    Asset("ANIM", "anim/wilsonzadkiel.zip"),         --四糸乃骑乘冰结傀儡时的人物动画
    Asset("ANIM", "anim/yoshino_zadkiel.zip"),       --冰结傀儡动画
    Asset("ANIM", "anim/zadkiel_icespike.zip"),      --冰刺动画

    Asset("ANIM", "anim/yoshino_badge.zip"),         --四糸乃的新增属性——灵力值
    Asset("ATLAS", "images/inventoryimages/decrease_reiryoku.xml"),
    Asset("IMAGE", "images/inventoryimages/decrease_reiryoku.tex"),

    Asset("ANIM", "anim/yoshino_crystals.zip"),   --灵结晶和反灵结晶
    Asset("ATLAS", "images/inventoryimages/yoshino_crystal.xml"),
    Asset("IMAGE", "images/inventoryimages/yoshino_crystal.tex"),
    Asset("ATLAS", "images/inventoryimages/yoshino_anticrystal.xml"),
    Asset("IMAGE", "images/inventoryimages/yoshino_anticrystal.tex"),

    Asset("ANIM", "anim/yoshino_ELyonban.zip"),   --神威灵装·四番
    Asset("ATLAS", "images/inventoryimages/yoshino_ELyonban.xml"),
    Asset("IMAGE", "images/inventoryimages/yoshino_ELyonban.tex"),
    Asset("ANIM", "anim/yoshino_fanzhuan.zip"), --神威灵装·四番（反转）
    Asset("ATLAS", "images/inventoryimages/yoshino_elfz.xml"),
    Asset("IMAGE", "images/inventoryimages/yoshino_elfz.tex"),

    Asset("ANIM", "anim/yoshino_sirvon.zip"),     --冰结傀儡·冻铠
    Asset("ATLAS", "images/inventoryimages/yoshino_sirvon.xml"),
    Asset("IMAGE", "images/inventoryimages/yoshino_sirvon.tex"),

    Asset("ANIM", "anim/yoshino_snowshield.zip"), --冰雪护盾
    Asset("ATLAS", "images/inventoryimages/yoshino_snowshield.xml"),
    Asset("IMAGE", "images/inventoryimages/yoshino_snowshield.tex"),

    Asset("ANIM", "anim/yoshino_fan.zip"),        --折扇
    Asset("ATLAS", "images/inventoryimages/yoshino_fan.xml"),
    Asset("IMAGE", "images/inventoryimages/yoshino_fan.tex"),
    Asset("ANIM", "anim/yoshino_reiryokuice.zip"),  --冰锥动画

    Asset("ANIM", "anim/yoshino_witchhat.zip"),   --魔女帽
    Asset("ATLAS", "images/inventoryimages/yoshino_witchhat.xml"),
    Asset("IMAGE", "images/inventoryimages/yoshino_witchhat.tex"),

    Asset("ANIM", "anim/yoshino_whitehat.zip"),   --宽檐帽
    Asset("ATLAS", "images/inventoryimages/yoshino_whitehat.xml"),
    Asset("IMAGE", "images/inventoryimages/yoshino_whitehat.tex"),

    Asset("ANIM", "anim/yoshino_backpack.zip"),   --幸运香囊
    Asset("ATLAS", "images/inventoryimages/yoshino_luckbag.xml"),
    Asset("IMAGE", "images/inventoryimages/yoshino_luckbag.tex"),

	Asset("IMAGE", "images/inventoryimages/yoshinon_icebox.tex"),	--超级巨大四糸奈
	Asset("ATLAS", "images/inventoryimages/yoshinon_icebox.xml"),

    Asset("ANIM", "anim/yoshino_dishes.zip"),     --料理
    Asset("ATLAS", "images/inventoryimages/yoshino_milkcoco.xml"), --牛奶可可
    Asset("IMAGE", "images/inventoryimages/yoshino_milkcoco.tex"),
    Asset("ATLAS", "images/inventoryimages/yoshino_oyakodon.xml"), --亲子丼
    Asset("IMAGE", "images/inventoryimages/yoshino_oyakodon.tex"),
    Asset("ATLAS", "images/inventoryimages/yoshino_lemonslush.xml"), --柠檬冰沙
    Asset("IMAGE", "images/inventoryimages/yoshino_lemonslush.tex"),
	Asset("ATLAS", "images/inventoryimages/yoshino_flowerpanfish.xml"), --花香煎鱼
    Asset("IMAGE", "images/inventoryimages/yoshino_flowerpanfish.tex"),

    Asset("ATLAS", "images/inventoryimages/yoshino_dir.xml"), --辅助游玩的一个按钮图片，没什么用
    Asset("IMAGE", "images/inventoryimages/yoshino_dir.tex"),
    Asset("ATLAS", "images/inventoryimages/bluecharge.xml"), --宝石转换配方贴图
    Asset("IMAGE", "images/inventoryimages/bluecharge.tex"),

}

modimport("scripts/main/string_yoshino") --常量加载
modimport("scripts/main/tuning_yoshino") --常量加载


--修复人物大图显示,使用人物默认皮肤
GLOBAL.PREFAB_SKINS["yoshino"] = { "yoshino_none" }

AddMinimapAtlas("images/map_icons/map_yoshino.xml")         --注册小地图图标
AddMinimapAtlas("images/inventoryimages/yoshinon_icebox.xml")
AddMinimapAtlas("images/inventoryimages/yoshino_zadkiel.xml")

AddModCharacter("yoshino", "FEMALE")                        --注册添加角色，性别为女

AddReplicableComponent("spiritual_energy")                  --注册组件副本
AddReplicableComponent("yoshinon_upgrade")

modimport("scripts/widgets/yoshino_containers")				--注册和四糸乃有关的容器
modimport("scripts/stategraphs/SGwilsonzadkiel.lua")		--人物状态机更改
modimport("scripts/stategraphs/SGwilsonzadkiel_client.lua")	--人物状态机更改
modimport("scripts/stategraphs/SGyoshino_zadkiel.lua")		--导入冰结傀儡的stategraph
modimport("scripts/main/hook_yoshino")						--hook之类的内容加载，要在合成配方的加载之前
modimport("scripts/main/hook_yoshino_container")
modimport("scripts/main/actions_yoshino")					--人物的一些动作和RPC
modimport("scripts/main/recipe_yoshino")					--导入四糸乃的相关合成配方

modimport("scripts/util/yoshino_skins.lua")					--导入皮肤调用器
modimport("scripts/skins_data/yoshino_item_skins.lua")		--导入物品数据

modimport("scripts/main/crossmod.lua")						--加载一些模组联动或兼容修复内容


--新版本官方改了动作失败语音文本的回调逻辑，现在必须要手动给每个角色补充
if not rawget(_G, "_YOSHINO_ACTIONFAIL_HOOKED") then
    rawset(_G, "_YOSHINO_ACTIONFAIL_HOOKED", true)
	local _G_GetActionFailString = rawget(_G, "GetActionFailString")
	local function MergeActionFail(target_tbl, source_actionfail)
	    if type(target_tbl) ~= "table" or type(source_actionfail) ~= "table" then
	        return
	    end
	    if type(target_tbl.ACTIONFAIL) ~= "table" then
	        target_tbl.ACTIONFAIL = {}
	    end
	    for action_id, fail_def in pairs(source_actionfail) do
	        if target_tbl.ACTIONFAIL[action_id] == nil then
	            target_tbl.ACTIONFAIL[action_id] = fail_def
	        end
	    end
	end

	local function NewGetActionFailString(inst, action, reason)
	    local character =
	        type(inst) == "string"
	        and inst
	        or (inst ~= nil and inst.prefab or nil)

	    if type(inst) ~= "string" and inst.components ~= nil and inst.components.talker ~= nil
	        and inst.components.talker.speechproxy ~= nil then
	        character = inst.components.talker.speechproxy
	    end

	    if character ~= nil then
	        local char_tbl = STRINGS.CHARACTERS[string.upper(character)]
	        local generic = STRINGS.CHARACTERS.GENERIC
	        if type(char_tbl) == "table" and type(generic) == "table" then
	            MergeActionFail(char_tbl, generic.ACTIONFAIL)
	        end
	    end

	    -- 原样交给官方实现
	    return _G_GetActionFailString(inst, action, reason)
	end

	rawset(_G, "GetActionFailString", NewGetActionFailString)
end


