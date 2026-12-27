-- T3-idcard 客户端：命令、键盘输入自定义身份、接收并显示卡片

AddTextEntry('T3ID_NAME', 'Enter first and last name')
AddTextEntry('T3ID_DOB', 'Enter date of birth (MM/DD/YYYY)')
AddTextEntry('T3ID_SEX', 'Enter sex (M/F)')
AddTextEntry('T3ID_HGT', 'Enter height (e.g. 5-10)')
AddTextEntry('T3ID_WGT', 'Enter weight in pounds (e.g. 165)')
AddTextEntry('T3ID_HAIR', 'Enter hair color (BLK/BRN/BLN/RED/GRY/WHI)')
AddTextEntry('T3ID_EYES', 'Enter eyes color (BRN/BLU/GRN/HAZ/GRY/BLK)')
AddTextEntry('T3ID_NUM', 'Enter ID number (1 letter + 7 digits, e.g. I1234568)')
AddTextEntry('T3ID_EXP', 'Enter expiration date (MM/DD/YYYY)')

local function chat(text)
    TriggerEvent('chat:addMessage', {
        args = { ('^3[T3-ID]^0 %s'):format(text) },
    })
end

-- 刷新过期日默认值（5 年后），仅在客户端用于输入框预填
local function defaultExpDate()
    local t = os.date('*t')
    local future = os.date('*t', os.time({ year = t.year + Config.expYears, month = t.month, day = t.day, hour = 12 }))
    return ('%02d/%02d/%04d'):format(future.month, future.day, future.year)
end

RegisterNetEvent('T3-idcard:client:notify')
AddEventHandler('T3-idcard:client:notify', function(payload)
    if type(payload) ~= 'table' then return end
    chat(tostring(payload.text or ''))
end)

local activeHeadshots = {}
local currentHeadshot = nil
local cardVisible = false

local function releaseHeadshot(handle)
    if not handle then return end
    if activeHeadshots[handle] then
        activeHeadshots[handle] = nil
        UnregisterPedheadshot(handle)
    end
end

-- 隐藏右下角卡片并释放当前头像贴图
local function hideCard()
    if not cardVisible then return end
    cardVisible = false
    releaseHeadshot(currentHeadshot)
    currentHeadshot = nil
    SendNUIMessage({ action = 'hide' })
end

-- 抓取指定玩家模型实体的透明底半身照（无背景色），返回 NUI 可直接加载的地址
local function captureHeadshot(ped)
    if not ped or ped == 0 or not DoesEntityExist(ped) then return nil end

    local handle = RegisterPedheadshotTransparent(ped)
    if not handle or handle == 0 then return nil end

    -- 只等待贴图就绪（透明头像下 IsPedheadshotValid 在部分版本可能不稳定，避免误判导致一直等到超时）
    local deadline = GetGameTimer() + 3000
    while not IsPedheadshotReady(handle) do
        if GetGameTimer() > deadline then
            UnregisterPedheadshot(handle)
            return nil
        end
        Wait(10)
    end

    local txd = GetPedheadshotTxdString(handle)
    if not txd or txd == '' then
        UnregisterPedheadshot(handle)
        return nil
    end

    activeHeadshots[handle] = true
    return handle, ('https://nui-img/%s/%s?t=%d'):format(txd, txd, GetGameTimer())
end

RegisterNetEvent('T3-idcard:client:display')
AddEventHandler('T3-idcard:client:display', function(payload)
    if type(payload) ~= 'table' then return end

    -- 由观看者本地抓取目标玩家的模型实体头像，保证贴图在本地存在
    local targetId = tonumber(payload.playerId)
    local targetPed = targetId and targetId > 0 and GetPlayerPed(targetId) or 0
    local handle, photo = captureHeadshot(targetPed)
    releaseHeadshot(currentHeadshot)
    currentHeadshot = handle
    if photo then
        payload.img = photo
    end

    cardVisible = true
    SendNUIMessage({
        action = 'show',
        data = payload,
    })
end)

-- 卡片持续显示在右下角，不自动关闭；按 Delete 键（Config.closeControl）才关闭
CreateThread(function()
    while true do
        if cardVisible then
            if IsControlJustPressed(0, Config.closeControl) then
                hideCard()
            end
            Wait(0)
        else
            Wait(200)
        end
    end
end)

-- 键盘输入，返回输入内容，第二个返回值表示是否取消
local function ask(title, maxLength, defaultText)
    DisplayOnscreenKeyboard(1, title, '', defaultText or '', '', '', '', maxLength or 30)

    local status = UpdateOnscreenKeyboard()
    while status == 0 do
        DisableAllControlActions(0)
        Wait(0)
        status = UpdateOnscreenKeyboard()
    end

    if status ~= 1 then return nil, true end

    local result = GetOnscreenKeyboardResult()
    if not result or result == '' then return nil, false end

    return result, false
end

local function askWithDefault(title, maxLength, defaultText)
    return ask(title, maxLength, defaultText)
end

-- 住址选择器：弹出 NUI 列表让玩家选择，返回 { id, address1, address2 }，取消返回 nil
local addressPicker = nil

RegisterNUICallback('addressPickerResult', function(data, cb)
    if addressPicker then
        addressPicker.result = data
        addressPicker.done = true
    end
    cb({ ok = true })
end)

local function pickAddress(current)
    local state = { done = false, result = nil }
    addressPicker = state

    SetNuiFocus(true, true)
    SendNUIMessage({
        action = 'openAddressPicker',
        groups = T3AddressGroups,
        current = {
            address1 = (current and current.address1) or '',
            address2 = (current and current.address2) or '',
        },
    })

    -- 120 秒超时保护，避免 NUI 异常时鼠标焦点被永久占用
    local deadline = GetGameTimer() + 120000
    while not state.done and GetGameTimer() < deadline do
        Wait(0)
    end

    if not state.done then
        SendNUIMessage({ action = 'closeAddressPicker' })
        SetNuiFocus(false, false)
        addressPicker = nil
        return nil
    end

    SetNuiFocus(false, false)
    addressPicker = nil

    local result = state.result
    if type(result) ~= 'table' or result.cancelled then return nil end

    local entry = T3AddressIndex[tostring(result.id or '')]
    if not entry then return nil end

    return entry
end

local function promptSet(identity)
    identity = identity or {}

    local existingName = ('%s %s'):format(identity.firstname or '', identity.lastname or ''):gsub('^%s+', ''):gsub('%s+$', '')

    local fullName, cancelled = askWithDefault('T3ID_NAME', 41, existingName)
    if cancelled then return chat('已取消') end
    if not fullName then return chat('名字不能为空') end

    local parts = {}
    for part in fullName:gmatch('%S+') do parts[#parts + 1] = part end
    if #parts < 2 then return chat('请同时输入名字和姓氏（空格分隔）') end

    local firstname = parts[1]
    local lastname = table.concat(parts, ' ', 2)

    local dob
    dob, cancelled = askWithDefault('T3ID_DOB', 10, identity.birthdate or '')
    if cancelled then return chat('已取消') end
    if not dob then return chat('出生日期不能为空') end

    local sex
    sex, cancelled = askWithDefault('T3ID_SEX', 1, identity.sex or Config.defaults.sex)
    if cancelled then return chat('已取消') end

    local height
    height, cancelled = askWithDefault('T3ID_HGT', 8, identity.height or Config.defaults.height)
    if cancelled then return chat('已取消') end

    local weight
    weight, cancelled = askWithDefault('T3ID_WGT', 3, (identity.weight or Config.defaults.weight):gsub('%s*lb$', ''))
    if cancelled then return chat('已取消') end

    local hair
    hair, cancelled = askWithDefault('T3ID_HAIR', 3, identity.hair or Config.defaults.hair)
    if cancelled then return chat('已取消') end

    local eyes
    eyes, cancelled = askWithDefault('T3ID_EYES', 3, identity.eyes or Config.defaults.eyes)
    if cancelled then return chat('已取消') end

    local address = pickAddress({
        address1 = identity.address1,
        address2 = identity.address2,
    })
    if not address then return chat('已取消') end

    local idNumber
    idNumber, cancelled = askWithDefault('T3ID_NUM', 8, identity.idNumber or '')
    if cancelled then return chat('已取消') end

    local expDate
    expDate, cancelled = askWithDefault('T3ID_EXP', 10, identity.expDate or defaultExpDate())
    if cancelled then return chat('已取消') end

    TriggerServerEvent('T3-idcard:server:set', firstname, lastname, dob, {
        sex = sex,
        height = height,
        weight = weight,
        hair = hair,
        eyes = eyes,
        addressId = address.id,
        idNumber = idNumber,
        expDate = expDate,
    })
end

RegisterNetEvent('T3-idcard:client:prefill')
AddEventHandler('T3-idcard:client:prefill', function(identity)
    if type(identity) ~= 'table' then return end
    promptSet(identity)
end)

RegisterCommand(Config.command, function(_, args)
    local sub = string.lower(args[1] or 'help')

    if sub == 'show' then
        TriggerServerEvent('T3-idcard:server:show')
    elseif sub == 'set' then
        if args[2] and args[3] then
            TriggerServerEvent('T3-idcard:server:set', args[2], args[3], args[4] or '')
        else
            TriggerServerEvent('T3-idcard:server:prefill')
        end
    elseif sub == 'type' then
        TriggerServerEvent('T3-idcard:server:type', args[2] or '')
    elseif sub == 'reset' then
        TriggerServerEvent('T3-idcard:server:reset')
    else
        chat(('用法：/%s show 出示 | /%s set 或 /%s 编辑设置（无参数会逐项询问，住址从列表选择；快速设置：/%s set 名 姓 MM/DD/YYYY） | /%s 出示身份证 | /%s 出示驾驶证 | /%s type dl|id 切换版式 | /%s reset 重置'):format(
            Config.command, Config.command, Config.setCommand, Config.command,
            Config.giveIdCommand, Config.giveLicenseCommand, Config.command, Config.command))
    end
end, false)

-- /setidcard：打开自定义身份证编辑器（也支持 /setidcard 名 姓 MM/DD/YYYY 快速设置）
RegisterCommand(Config.setCommand, function(_, args)
    if args[1] and args[2] then
        TriggerServerEvent('T3-idcard:server:set', args[1], args[2], args[3] or '')
    else
        TriggerServerEvent('T3-idcard:server:prefill')
    end
end, false)

-- /giveid：向附近玩家出示身份证（IDENTIFICATION CARD）
RegisterCommand(Config.giveIdCommand, function()
    TriggerServerEvent('T3-idcard:server:give', 'id')
end, false)

-- /givelicense：向附近玩家出示驾驶证（DRIVER LICENSE）
RegisterCommand(Config.giveLicenseCommand, function()
    TriggerServerEvent('T3-idcard:server:give', 'dl')
end, false)

-- ox_inventory 物品使用回调（物品定义 client.export = 'T3-idcard.use'）
-- 使用 id_card / driver_license 时向附近玩家出示对应卡片，物品不消耗
exports('use', function(data, slot)
    local name = type(slot) == 'table' and slot.name or (type(data) == 'table' and data.name)
    if not name then return end

    local kind
    if name == Config.oxItems.id then
        kind = 'id'
    elseif name == Config.oxItems.dl then
        kind = 'dl'
    end
    if not kind then return end

    TriggerServerEvent('T3-idcard:server:give', kind)
end)

CreateThread(function()
    Wait(500)
    TriggerEvent('chat:addSuggestion', '/' .. Config.command, 'T3 自定义身份证', {
        { name = 'action', help = 'show 出示 / set 设置 / type dl|id 切换版式 / reset 重置 / help 帮助' },
    })
    TriggerEvent('chat:addSuggestion', '/' .. Config.setCommand, '打开自定义身份证编辑器')
    TriggerEvent('chat:addSuggestion', '/' .. Config.giveIdCommand, '向附近玩家出示身份证（IDENTIFICATION CARD）')
    TriggerEvent('chat:addSuggestion', '/' .. Config.giveLicenseCommand, '向附近玩家出示驾驶证（DRIVER LICENSE）')
end)
