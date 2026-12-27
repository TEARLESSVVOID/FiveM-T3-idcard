-- T3-idcard 服务端：自定义身份保存 / 出示给附近玩家

local KVP_PREFIX = 't3idcard:'
local cache = {}
local cooldownUntil = {}

local EYE_COLORS = { BRN = true, BLU = true, GRN = true, HAZ = true, GRY = true, BLK = true, MAR = true }
local HAIR_COLORS = { BLK = true, BRN = true, BLN = true, RED = true, GRY = true, WHI = true }

local function identifier(src)
    return GetPlayerIdentifierByType(src, 'license') or ('name:%s'):format(GetPlayerName(src) or src)
end

local function kvpKey(src)
    return KVP_PREFIX .. identifier(src)
end

local function trim(value)
    return (value:gsub('^%s+', ''):gsub('%s+$', ''))
end

local function cleanName(value)
    if type(value) ~= 'string' then return nil end

    value = trim(value)
    if value == '' or #value > 20 then return nil end
    if not value:match("^[%a%s'%-%.]+$") then return nil end

    return value
end

local function cleanLine(value, maxLen)
    if type(value) ~= 'string' then return nil end

    value = trim(value):gsub('%s+', ' ')
    if value == '' or #value > (maxLen or 40) then return nil end
    if not value:match("^[%w%s'%-,%.#&/]+$") then return nil end

    return value
end

local function validDate(value, minYear, maxYear)
    if type(value) ~= 'string' then return nil end

    local m, d, y = value:match('^(%d%d?)/(%d%d?)/(%d%d%d%d)$')
    if not m then return nil end

    m, d, y = tonumber(m), tonumber(d), tonumber(y)
    minYear = minYear or 1920
    maxYear = maxYear or (os.date('*t').year + 30)
    if m < 1 or m > 12 or y < minYear or y > maxYear then return nil end

    local roundtrip = os.date('*t', os.time({ year = y, month = m, day = d, hour = 12 }))
    if roundtrip.day ~= d or roundtrip.month ~= m or roundtrip.year ~= y then return nil end

    return ('%02d/%02d/%04d'):format(m, d, y)
end

local function validSex(value)
    if type(value) ~= 'string' then return nil end
    value = trim(value):upper()
    if value == 'M' or value == 'F' then return value end
    return nil
end

local function validHeight(value)
    if type(value) ~= 'string' then return nil end

    local feet, inches = value:match("^(%d)%s*['’]?%s*%-?%s*(%d%d?)%s*\"?$")
    if not feet then return nil end

    feet, inches = tonumber(feet), tonumber(inches)
    if feet < 3 or feet > 7 or inches > 11 then return nil end

    return ("%d'-%02d\""):format(feet, inches)
end

local function validWeight(value)
    if type(value) ~= 'string' then return nil end
    local num = value:match('^(%d%d?%d?)%s*%a*$')
    if not num then return nil end
    num = tonumber(num)
    if num < 50 or num > 500 then return nil end
    return ('%d lb'):format(num)
end

local function validEyes(value)
    if type(value) ~= 'string' then return nil end
    value = trim(value):upper()
    if EYE_COLORS[value] then return value end
    return nil
end

local function validHair(value)
    if type(value) ~= 'string' then return nil end
    value = trim(value):upper()
    if HAIR_COLORS[value] then return value end
    return nil
end

-- 加州证件号格式：1 位大写字母 + 7 位数字（例如 I1234568）
local function validIdNumber(value)
    if type(value) ~= 'string' then return nil end
    value = trim(value):upper()
    if not value:match('^[A-Z]%d%d%d%d%d%d%d$') then return nil end
    return value
end

local function formatDate(t)
    return ('%02d/%02d/%04d'):format(t.month, t.day, t.year)
end

local function defaultIdNumber(src, lastname)
    local letter = (lastname:sub(1, 1)):match('%a') or 'X'
    local digits = ((tonumber(src) or 0) * 7919 + 4821) % 10000000
    return ('%s%07d'):format(letter:upper(), digits)
end

-- 证件防伪串码（DD / Document Discriminator）：16 位大写字母数字，由证件号和出生日期决定
local DD_CHARS = '0123456789ABCDEFGHJKLMNPQRSTUVWXYZ'

local function defaultDd(idNumber, dob)
    local seed = ('%s|%s'):format(idNumber or '', dob or '')
    local len = #seed
    local hash = 2166136261
    local out = {}
    for i = 1, 16 do
        local byte = seed:byte(((i - 1) % len) + 1) or 0
        hash = (hash * 1103515245 + 12345 + byte * (i + 7)) % 2147483648
        local idx = (math.floor(hash / 65536) % #DD_CHARS) + 1
        out[#out + 1] = DD_CHARS:sub(idx, idx)
    end
    return table.concat(out)
end

local function addYears(t, years)
    return os.date('*t', os.time({ year = t.year + years, month = t.month, day = t.day, hour = 12 }))
end

local function defaultIdentity(src)
    local name = GetPlayerName(src) or 'CITIZEN'
    name = name:gsub('[^%a%s]', ''):gsub('^%s+', ''):gsub('%s+$', ''):sub(1, 20)
    if name == '' then name = 'CITIZEN' end

    local last = Config.defaults.lastname
    local today = os.date('*t')
    local idNumber = defaultIdNumber(src, last)

    return {
        firstname = name,
        lastname = last,
        birthdate = Config.defaults.birthdate,
        sex = Config.defaults.sex,
        height = Config.defaults.height,
        weight = Config.defaults.weight,
        hair = Config.defaults.hair,
        eyes = Config.defaults.eyes,
        address1 = Config.defaults.address1,
        address2 = Config.defaults.address2,
        idNumber = idNumber,
        dd = defaultDd(idNumber, Config.defaults.birthdate),
        cardType = Config.defaultCardType,
        issueDate = formatDate(today),
        expDate = formatDate(addYears(today, Config.expYears)),
    }
end

local function loadIdentity(src)
    if cache[src] then return cache[src] end

    local fallback = defaultIdentity(src)
    local raw = GetResourceKvpString(kvpKey(src))

    if raw and raw ~= '' then
        local ok, decoded = pcall(json.decode, raw)
        if ok and type(decoded) == 'table' then
            local identity = {
                firstname = decoded.firstname or fallback.firstname,
                lastname = decoded.lastname or fallback.lastname,
                birthdate = decoded.birthdate or fallback.birthdate,
                sex = decoded.sex or fallback.sex,
                height = decoded.height or fallback.height,
                weight = decoded.weight or fallback.weight,
                hair = decoded.hair or fallback.hair,
                eyes = decoded.eyes or fallback.eyes,
                address1 = decoded.address1 or fallback.address1,
                address2 = decoded.address2 or fallback.address2,
                idNumber = decoded.idNumber or fallback.idNumber,
                dd = decoded.dd or defaultDd(decoded.idNumber or fallback.idNumber, decoded.birthdate or fallback.birthdate),
                cardType = (decoded.cardType == 'id' or decoded.cardType == 'dl') and decoded.cardType or Config.defaultCardType,
                issueDate = decoded.issueDate or fallback.issueDate,
                expDate = decoded.expDate or fallback.expDate,
            }
            cache[src] = identity
            return identity
        end
    end

    cache[src] = fallback
    return fallback
end

local function saveIdentity(src, identity)
    cache[src] = identity
    SetResourceKvp(kvpKey(src), json.encode(identity))
end

local function notify(src, text)
    TriggerClientEvent('T3-idcard:client:notify', src, { text = text })
end

-- /idcard set：前三个参数是必需的姓名 / 出生日期，extras 为可选扩展字段
RegisterNetEvent('T3-idcard:server:set')
AddEventHandler('T3-idcard:server:set', function(firstname, lastname, birthdate, extras)
    local src = source
    local first = cleanName(firstname)
    local last = cleanName(lastname)
    local dob = validDate(birthdate, 1900, os.date('*t').year)

    if not first then return notify(src, '名字格式无效（仅限字母，最多 20 个字符）') end
    if not last then return notify(src, '姓氏格式无效（仅限字母，最多 20 个字符）') end
    if not dob then return notify(src, '出生日期格式无效（MM/DD/YYYY）') end

    local current = loadIdentity(src)
    local identity = {
        firstname = first,
        lastname = last,
        birthdate = dob,
        sex = current.sex,
        height = current.height,
        weight = current.weight,
        hair = current.hair,
        eyes = current.eyes,
        address1 = current.address1,
        address2 = current.address2,
        idNumber = current.idNumber,
        dd = current.dd,
        cardType = current.cardType or Config.defaultCardType,
        issueDate = formatDate(os.date('*t')),
        expDate = current.expDate,
    }

    if type(extras) == 'table' then
        if extras.sex ~= nil then
            local sex = validSex(extras.sex)
            if not sex then return notify(src, '性别格式无效（M 或 F）') end
            identity.sex = sex
        end

        if extras.height ~= nil then
            local height = validHeight(extras.height)
            if not height then return notify(src, "身高格式无效（例如 5'-10\"）") end
            identity.height = height
        end

        if extras.weight ~= nil then
            local weight = validWeight(extras.weight)
            if not weight then return notify(src, '体重格式无效（50-500 磅的数字，例如 165）') end
            identity.weight = weight
        end

        if extras.hair ~= nil then
            local hair = validHair(extras.hair)
            if not hair then return notify(src, '发色无效（BLK / BRN / BLN / RED / GRY / WHI）') end
            identity.hair = hair
        end

        if extras.eyes ~= nil then
            local eyes = validEyes(extras.eyes)
            if not eyes then return notify(src, '眼睛颜色无效（BRN / BLU / GRN / HAZ / GRY / BLK）') end
            identity.eyes = eyes
        end

        if extras.addressId ~= nil then
            local entry = T3AddressIndex[tostring(extras.addressId)]
            if not entry then return notify(src, '所选住址无效，请重新选择') end
            identity.address1 = entry.address1
            identity.address2 = entry.address2
        end

        if extras.address1 ~= nil then
            local address1 = cleanLine(extras.address1, 40)
            if not address1 then return notify(src, '街道地址格式无效（最多 40 个字符）') end
            identity.address1 = address1
        end

        if extras.address2 ~= nil then
            local address2 = cleanLine(extras.address2, 40)
            if not address2 then return notify(src, '城市 / 州 / 邮编格式无效（最多 40 个字符）') end
            identity.address2 = address2
        end

        if extras.idNumber ~= nil then
            local idNumber = validIdNumber(extras.idNumber)
            if not idNumber then return notify(src, '证件号格式无效（1 位字母 + 7 位数字，例如 I1234568）') end
            identity.idNumber = idNumber
        end

        if extras.expDate ~= nil then
            local expDate = validDate(extras.expDate, os.date('*t').year, os.date('*t').year + 30)
            if not expDate then return notify(src, '有效期格式无效（MM/DD/YYYY，且不能早于今年）') end
            identity.expDate = expDate
        end
    end

    if identity.idNumber == nil or identity.idNumber == '' then
        identity.idNumber = defaultIdNumber(src, last)
    end
    if identity.idNumber ~= current.idNumber or identity.birthdate ~= current.birthdate or identity.dd == nil then
        identity.dd = defaultDd(identity.idNumber, identity.birthdate)
    end

    saveIdentity(src, identity)
    notify(src, ('自定义身份证已保存：%s %s / %s / ID %s'):format(first, last, dob, identity.idNumber))
end)

-- 客户端打开设置流程前，先取当前身份作为输入框默认值
RegisterNetEvent('T3-idcard:server:prefill')
AddEventHandler('T3-idcard:server:prefill', function()
    local src = source
    TriggerClientEvent('T3-idcard:client:prefill', src, loadIdentity(src))
end)

RegisterNetEvent('T3-idcard:server:reset')
AddEventHandler('T3-idcard:server:reset', function()
    local src = source
    cache[src] = nil
    DeleteResourceKvp(kvpKey(src))
    notify(src, '已重置为默认身份')
end)

-- /idcard type dl|id：切换卡片版式（dl = DRIVER LICENSE，id = IDENTIFICATION CARD）
RegisterNetEvent('T3-idcard:server:type')
AddEventHandler('T3-idcard:server:type', function(kind)
    local src = source
    kind = type(kind) == 'string' and string.lower(trim(kind)) or ''

    if kind ~= 'dl' and kind ~= 'id' then
        return notify(src, '卡片类型无效：dl = 驾驶证（DRIVER LICENSE），id = 身份证（IDENTIFICATION CARD）')
    end

    local identity = loadIdentity(src)
    identity.cardType = kind
    saveIdentity(src, identity)
    notify(src, ('卡片类型已切换为：%s'):format(kind == 'id' and 'IDENTIFICATION CARD（身份证）' or 'DRIVER LICENSE（驾驶证）'))
end)

local function getNearbyPlayers(src, distance)
    local viewers = {}
    local ped = GetPlayerPed(src)
    if ped == 0 or not DoesEntityExist(ped) then return viewers end

    local coords = GetEntityCoords(ped)
    local bucket = GetPlayerRoutingBucket(src)

    for _, playerId in ipairs(GetPlayers()) do
        local target = tonumber(playerId)
        if target then
            if target == src then
                if Config.showToSelf then viewers[#viewers + 1] = target end
            elseif GetPlayerRoutingBucket(target) == bucket then
                local targetPed = GetPlayerPed(target)
                if targetPed ~= 0 and DoesEntityExist(targetPed) then
                    if #(GetEntityCoords(targetPed) - coords) <= distance then
                        viewers[#viewers + 1] = target
                    end
                end
            end
        end
    end

    return viewers
end

-- 向附近玩家出示卡片；forcedType 为 nil 时使用玩家保存的版式，'id' / 'dl' 强制指定版式
local function showIdentity(src, forcedType)
    if GetPlayerPed(src) == 0 then return end

    local now = GetGameTimer()
    if cooldownUntil[src] and now < cooldownUntil[src] then
        return notify(src, '操作太频繁，请稍后再试')
    end
    cooldownUntil[src] = now + Config.cooldown

    local identity = loadIdentity(src)
    local viewers = getNearbyPlayers(src, Config.showNearbyDistance)
    local cardType = forcedType or identity.cardType or Config.defaultCardType

    local payload = {
        firstname = identity.firstname,
        lastname = identity.lastname,
        dob = identity.birthdate,
        sex = identity.sex,
        height = identity.height,
        weight = identity.weight,
        hair = identity.hair,
        eyes = identity.eyes,
        address1 = identity.address1,
        address2 = identity.address2,
        idNumber = identity.idNumber,
        dd = identity.dd,
        cardType = cardType,
        issueDate = identity.issueDate,
        expDate = identity.expDate,
        playerId = src,
        duration = Config.displayDuration,
    }

    for _, target in ipairs(viewers) do
        TriggerClientEvent('T3-idcard:client:display', target, payload)
    end

    local label = cardType == 'id' and '身份证' or '驾驶证'
    local others = #viewers - (Config.showToSelf and 1 or 0)
    if others < 1 then
        if Config.showToSelf then
            notify(src, ('已显示你的%s'):format(label))
        else
            notify(src, ('附近 %.1f 米内没有其他玩家'):format(Config.showNearbyDistance))
        end
    else
        notify(src, ('已向附近 %d 名玩家出示%s'):format(others, label))
    end
end

RegisterNetEvent('T3-idcard:server:show')
AddEventHandler('T3-idcard:server:show', function()
    showIdentity(source, nil)
end)

-- /giveid（'id'）与 /givelicense（'dl'）
RegisterNetEvent('T3-idcard:server:give')
AddEventHandler('T3-idcard:server:give', function(kind)
    local src = source
    kind = type(kind) == 'string' and string.lower(trim(kind)) or ''

    if kind ~= 'id' and kind ~= 'dl' then kind = nil end
    showIdentity(src, kind)
end)

AddEventHandler('playerDropped', function()
    local src = source
    cache[src] = nil
    cooldownUntil[src] = nil
end)
