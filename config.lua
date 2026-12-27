Config = {
    -- 命令名：/idcard show | set | reset | type | help
    command = 'idcard',

    -- /setidcard：打开自定义身份证编辑器（等同 /idcard set）
    setCommand = 'setidcard',

    -- /giveid：向附近玩家出示身份证（IDENTIFICATION CARD）
    giveIdCommand = 'giveid',

    -- /givelicense：向附近玩家出示驾驶证（DRIVER LICENSE）
    giveLicenseCommand = 'givelicense',

    -- 出示时附近玩家可见距离（米）
    showNearbyDistance = 5.0,

    -- 是否也显示给自己看（false = 只给附近其他玩家看）
    showToSelf = true,

    -- 关闭卡片的按键（默认 Delete 键，对应控制 178 INPUT_CELLPHONE_OPTION）
    -- 卡片会持续显示在右下角，不会自动关闭，按下该键后才关闭
    closeControl = 178,

    -- 出示冷却（毫秒）
    cooldown = 1000,

    -- 有效期年数（/idcard set 没填有效期时按今天 + N 年计算）
    expYears = 5,

    -- 默认卡片版式：'dl' = DRIVER LICENSE（驾驶证），'id' = IDENTIFICATION CARD（身份证）
    -- 玩家可用 /idcard type dl|id 单独切换
    defaultCardType = 'id',

    -- OX 背包（ox_inventory）物品名：使用物品即可向附近玩家出示对应卡片（不消耗物品）
    -- 物品定义见 ox_items.lua，图标见 ox_images/
    oxItems = {
        id = 'id_card',            -- 出示 IDENTIFICATION CARD（身份证）
        dl = 'driver_license',     -- 出示 DRIVER LICENSE（驾驶证）
    },

    -- 未设置自定义身份时的默认值（名字默认取玩家名）
    defaults = {
        lastname = 'RESIDENT',
        birthdate = '01/01/1990',
        sex = 'M',
        height = "5'-10\"",
        weight = '165 lb',
        hair = 'BRN',
        eyes = 'BRN',
        address1 = '101 W BROADWAY',
        address2 = 'SAN DIEGO, CA 92101',
    },
}