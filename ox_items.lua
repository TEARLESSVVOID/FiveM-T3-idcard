-- T3-idcard 的 ox_inventory 物品定义
-- 用法：把下面两项复制到 ox_inventory/data/items.lua 的 return { ... } 表内（不要新建第二个 return）
-- 然后把 ox_images/id_card.png 与 ox_images/driver_license.png 复制到 ox_inventory/web/images/
-- consume = 0 表示使用后不消耗物品；close = true 表示使用后自动关闭背包界面

['id_card'] = {
    label = 'Identification Card',
    weight = 10,
    stack = false,
    close = true,
    consume = 0,
    description = 'State of California Identification Card',
    client = {
        export = 'T3-idcard.use',
    },
},

['driver_license'] = {
    label = 'Driver License',
    weight = 10,
    stack = false,
    close = true,
    consume = 0,
    description = 'State of California Driver License',
    client = {
        export = 'T3-idcard.use',
    },
},
