-- T3-idcard 专属住址库：美国加利福尼亚州圣地亚哥（San Diego, CA）及周边真实街道与真实邮编
-- 供 /setidcard、/idcard set 编辑器直接选择住址，无需手动输入
-- 每个分组对应一个街区 / 城市与邮编，streets 中为真实街道（门牌号为符合该街道区段的示例门牌）

T3Addresses = {
    {
        area = 'DOWNTOWN / GASLAMP QUARTER',
        city = 'SAN DIEGO, CA',
        zip = '92101',
        streets = {
            '101 W BROADWAY', '750 B ST', '202 C ST', '330 PARK BLVD', '1401 BROADWAY',
            '1230 KETTNER BLVD', '500 W HARBOR DR', '1140 N HARBOR DR', '1492 N HARBOR DR',
            '450 5TH AVE', '625 6TH AVE', '301 MARKET ST', '705 J ST', '800 G ST',
            '355 10TH AVE', '1330 ISLAND AVE', '600 W BROADWAY', '950 4TH AVE', '550 14TH ST',
        },
    },
    {
        area = 'LITTLE ITALY',
        city = 'SAN DIEGO, CA',
        zip = '92101',
        streets = {
            '501 W DATE ST', '1640 INDIA ST', '755 W FIR ST', '1201 KETTNER BLVD', '2100 KETTNER BLVD',
            '1620 COLUMBIA ST', '619 W CEDAR ST', '801 W BEECH ST', '1420 W HAWTHORN ST',
            '915 W GRAPE ST', '1136 UNION ST', '1515 STATE ST', '1380 W LAUREL ST', '625 W JUNIPER ST',
        },
    },
    {
        area = 'BANKERS HILL / MISSION HILLS',
        city = 'SAN DIEGO, CA',
        zip = '92103',
        streets = {
            '2700 5TH AVE', '220 W LAUREL ST', '1855 1ST AVE', '2415 4TH AVE', '1420 W LEWIS ST',
            '830 FORT STOCKTON DR', '4025 6TH AVE', '1020 UNIVERSITY AVE', '3812 PARK BLVD',
            '1440 CLEVELAND AVE', '1701 W WASHINGTON ST', '3545 5TH AVE', '4270 GOLDFINCH ST',
            '1111 ROBINSON AVE',
        },
    },
    {
        area = 'HILLCREST',
        city = 'SAN DIEGO, CA',
        zip = '92103',
        streets = {
            '1040 UNIVERSITY AVE', '3955 4TH AVE', '3737 5TH AVE', '1425 UNIVERSITY AVE',
            '3823 NORMAL ST', '4019 GOLDFINCH ST', '1630 VERMONT ST', '3935 PARK BLVD',
            '1245 CLEVELAND AVE', '3725 6TH AVE', '4321 PARK BLVD', '1680 UNIVERSITY AVE',
        },
    },
    {
        area = 'NORTH PARK',
        city = 'SAN DIEGO, CA',
        zip = '92104',
        streets = {
            '3002 EL CAJON BLVD', '3020 UNIVERSITY AVE', '3829 30TH ST', '2120 EL CAJON BLVD',
            '4055 30TH ST', '3145 UNIVERSITY AVE', '3301 EL CAJON BLVD', '2525 POLK AVE',
            '3920 KANSAS ST', '2835 HOWARD AVE', '3250 TEXAS ST', '2812 LANDIS ST',
            '3720 32ND ST', '4115 OHIO ST', '2310 UNIVERSITY AVE', '3565 LOUISIANA ST',
        },
    },
    {
        area = 'SOUTH PARK / GOLDEN HILL',
        city = 'SAN DIEGO, CA',
        zip = '92102',
        streets = {
            '1502 30TH ST', '1920 FERN ST', '1620 30TH ST', '1105 BEECH ST', '2435 JUNIPER ST',
            '1320 KALMIA ST', '2825 BROADWAY', '2145 C ST', '2502 MARKET ST', '1910 DATE ST',
            '3115 31ST ST', '1455 PALM AVE', '1625 GRAPE ST', '2201 LAUREL ST',
        },
    },
    {
        area = 'BARRIO LOGAN / LOGAN HEIGHTS',
        city = 'SAN DIEGO, CA',
        zip = '92113',
        streets = {
            '1901 LOGAN AVE', '2100 NATIONAL AVE', '1725 IMPERIAL AVE', '2302 COMMERCIAL AVE',
            '1601 NEWTON AVE', '1802 EVANS ST', '2125 MAIN ST', '1501 BEARDSLEY ST',
            '2205 SIGSBEE ST', '2450 CROSBY ST', '1730 KEARNEY AVE', '2601 28TH ST',
            '3102 33RD ST', '1210 CESAR E CHAVEZ PKWY', '2855 HARBOR DR',
        },
    },
    {
        area = 'CITY HEIGHTS',
        city = 'SAN DIEGO, CA',
        zip = '92105',
        streets = {
            '4105 UNIVERSITY AVE', '4302 EL CAJON BLVD', '3801 EUCLID AVE', '4602 FAIRMOUNT AVE',
            '3510 MARLBOROUGH AVE', '3955 35TH ST', '4021 39TH ST', '4125 43RD ST',
            '4350 46TH ST', '4712 49TH ST', '5055 52ND ST', '5401 54TH ST',
            '5465 55TH ST', '4955 51ST ST', '3711 CHAMOUNE AVE', '3102 ORANGE AVE',
        },
    },
    {
        area = 'NORMAL HEIGHTS / KENSINGTON',
        city = 'SAN DIEGO, CA',
        zip = '92116',
        streets = {
            '3450 ADAMS AVE', '4512 ADAMS AVE', '3302 EL CAJON BLVD', '3625 MEADE AVE',
            '3850 MONROE AVE', '4132 35TH ST', '4435 40TH ST', '4715 45TH ST',
            '4920 49TH ST', '3205 MANSFIELD ST', '4020 MARLBOROUGH AVE', '4555 BANCROFT ST',
            '5120 KENSINGTON DR', '4635 EDGEWARE RD', '4242 ALTADENA AVE', '4815 PARK BLVD',
        },
    },
    {
        area = 'MISSION VALLEY',
        city = 'SAN DIEGO, CA',
        zip = '92108',
        streets = {
            '7007 FRIARS RD', '1640 CAMINO DEL RIO N', '875 HOTEL CIRCLE S', '900 HOTEL CIRCLE N',
            '1155 FRAZEE RD', '2333 MISSION CENTER RD', '7610 HAZARD CENTER DR',
            '1550 HOTEL CIRCLE S', '6735 FRIARS RD', '1550 CAMINO DEL RIO N',
            '525 CAMINO DE LA REINA', '905 CAMINO DE LA REINA',
        },
    },
    {
        area = 'MISSION BEACH / PACIFIC BEACH',
        city = 'SAN DIEGO, CA',
        zip = '92109',
        streets = {
            '3105 MISSION BLVD', '3702 OCEAN FRONT WALK', '800 JAMAICA RD', '920 KINGSTON RD',
            '1105 MALIBU DR', '1601 PACIFIC BEACH DR', '1045 BAYARD ST', '1125 CASS ST',
            '1210 DAWES ST', '850 FANUEL ST', '4115 GARNET AVE', '1401 GARNET AVE',
            '920 GRAND AVE', '2215 INGRAHAM ST', '1245 LAMONT ST', '1510 REED AVE',
            '1035 THOMAS AVE', '2101 HORNBLEND ST', '3003 MISSION BLVD',
        },
    },
    {
        area = 'OCEAN BEACH',
        city = 'SAN DIEGO, CA',
        zip = '92107',
        streets = {
            '4803 NEWPORT AVE', '4956 VOLTAIRE ST', '5020 CABLE ST', '4865 NIAGARA AVE',
            '4614 BACON ST', '2010 ABBOTT ST', '4650 SARATOGA AVE', '1735 BRIGHTON AVE',
            '1220 CAPE MAY AVE', '4455 DEL MONTE AVE', '1875 SUNSET CLIFFS BLVD',
            '4725 SANTA MONICA AVE', '1702 FROUDE ST', '5150 WEST POINT LOMA BLVD',
        },
    },
    {
        area = 'POINT LOMA',
        city = 'SAN DIEGO, CA',
        zip = '92106',
        streets = {
            '2850 ROSECRANS ST', '3425 CHATSWORTH BLVD', '3702 CATALINA BLVD', '2401 TALBOT ST',
            '2902 CANON ST', '1820 GARRISON ST', '3302 DECATUR RD', '2610 SHAFTER ST',
            '1350 SCOTT ST', '2865 SHELTER ISLAND DR', '3215 LOWELL ST', '2285 WORDEN ST',
        },
    },
    {
        area = 'LA JOLLA',
        city = 'SAN DIEGO, CA',
        zip = '92037',
        streets = {
            '1100 PROSPECT ST', '7855 GIRARD AVE', '7600 GIRARD AVE', '7702 HERSCHEL AVE',
            '1162 IVANHOE AVE', '1010 WALL ST', '7525 PEARL ST', '1155 FAY AVE',
            '7712 SILVERADO ST', '4760 TORREY PINES RD', '5363 LA JOLLA BLVD',
            '4302 CALUMET AVE', '7301 DRAPER AVE', '8885 VILLA LA JOLLA DR', '9500 GILMAN DR',
            '3855 REGENTS RD', '1250 EADS AVE',
        },
    },
    {
        area = 'CLAIREMONT',
        city = 'SAN DIEGO, CA',
        zip = '92117',
        streets = {
            '4150 CLAIREMONT DR', '5705 CLAIREMONT MESA BLVD', '3550 CLAIREMONT MESA BLVD',
            '3605 BALBOA AVE', '4625 GENESEE AVE', '5105 MORENA BLVD', '4615 MOUNT ACADIA BLVD',
            '5035 MOUNT AGUILAR DR', '4315 MOUNT ALIFAN DR', '4555 MOUNT ARARAT DR',
            '3775 MOUNT EVEREST BLVD', '4365 MOUNT HENRY AVE', '4815 MOUNT LAURENCE DR',
            '3755 SHAWNEE RD', '5020 BURGENER BLVD', '3430 ASHFORD ST',
        },
    },
    {
        area = 'MIRA MESA',
        city = 'SAN DIEGO, CA',
        zip = '92126',
        streets = {
            '8290 MIRA MESA BLVD', '10730 MIRA MESA BLVD', '9550 MIRAMAR RD', '9985 CAMINO RUIZ',
            '10775 CAMINO SANTA FE', '7905 BLACK MOUNTAIN RD', '10945 WESTONHILL DR',
            '10605 CAPRICORN WAY', '9750 FLANDERS DR', '11145 GOLD COAST DR', '10115 PARKDALE AVE',
            '10845 REAGAN RD', '8605 RICKERT RD', '11435 WHITE BIRCH DR', '7050 ACTIVITY RD',
        },
    },
    {
        area = 'RANCHO PENASQUITOS',
        city = 'SAN DIEGO, CA',
        zip = '92129',
        streets = {
            '12555 RANCHO PENASQUITOS BLVD', '13135 BLACK MOUNTAIN RD', '12755 RANCHO PENASQUITOS BLVD',
            '9315 TWIN TRAILS DR', '13395 CAMINO DEL SUR', '8505 PASEO MONTRIL',
            '12245 SALMON RIVER RD', '11555 PENASQUITOS DR', '12025 TED WILLIAMS PKWY',
            '9015 CANYONSIDE DR',
        },
    },
    {
        area = 'CARMEL VALLEY',
        city = 'SAN DIEGO, CA',
        zip = '92130',
        streets = {
            '3850 VALLEY CENTRE DR', '12525 EL CAMINO REAL', '12635 EL CAMINO REAL',
            '12750 CARMEL VALLEY RD', '3525 DEL MAR HEIGHTS RD', '12395 HIGH BLUFF DR',
        },
    },
    {
        area = 'SORRENTO VALLEY',
        city = 'SAN DIEGO, CA',
        zip = '92121',
        streets = {
            '5535 SORRENTO VALLEY BLVD', '9380 MIRA MESA BLVD', '10195 LUSK BLVD',
            '10300 PACIFIC HEIGHTS BLVD', '10755 OBERLIN DR', '6175 BARNES CANYON RD',
            '3750 CARROLL CANYON RD',
        },
    },
    {
        area = 'COLLEGE AREA / SDSU',
        city = 'SAN DIEGO, CA',
        zip = '92115',
        streets = {
            '5500 CAMPANILE DR', '6155 MONTEZUMA RD', '5805 COLLEGE AVE', '6102 EL CAJON BLVD',
            '4715 UNIVERSITY AVE', '5555 HARDY AVE', '5125 LINDO PASEO', '6355 60TH ST',
            '6630 66TH ST', '7045 70TH ST', '7255 72ND ST', '7455 74TH ST',
            '5905 58TH ST', '4555 55TH ST',
        },
    },
    {
        area = 'ALLIED GARDENS / DEL CERRO',
        city = 'SAN DIEGO, CA',
        zip = '92120',
        streets = {
            '6615 WARING RD', '7320 NAVAJO RD', '5130 ZION AVE', '7800 MISSION GORGE RD',
            '6180 DEL CERRO BLVD', '5995 PARK RIDGE BLVD', '6465 ALVARADO RD',
            '4920 LAKE MURRAY BLVD', '6505 JACKSON DR', '5710 GOLFCREST DR',
        },
    },
    {
        area = 'SAN CARLOS',
        city = 'SAN DIEGO, CA',
        zip = '92119',
        streets = {
            '7205 LAKE MURRAY BLVD', '6950 NAVAJO RD', '6205 JACKSON DR',
            '8125 WANDERMERE DR', '5905 GOLFCREST DR',
        },
    },
    {
        area = 'TIERRASANTA',
        city = 'SAN DIEGO, CA',
        zip = '92124',
        streets = {
            '10665 TIERRASANTA BLVD', '10999 SANTO RD', '5630 CLAIREMONT MESA BLVD',
            '11275 RUEDA DR', '3905 PORTOFINO DR', '10825 ANTIGUA BLVD',
        },
    },
    {
        area = 'SCRIPPS RANCH',
        city = 'SAN DIEGO, CA',
        zip = '92131',
        streets = {
            '10555 SCRIPPS RANCH BLVD', '9915 SCRIPPS POWAY PKWY', '10510 MIRA MESA BLVD',
            '12925 POMERADO RD', '10935 SPRING CANYON RD', '11635 CYPRESS CANYON RD',
            '10755 STONEBRIDGE PKWY', '10135 WILLOW CREEK RD',
        },
    },
    {
        area = 'RANCHO BERNARDO',
        city = 'SAN DIEGO, CA',
        zip = '92128',
        streets = {
            '16885 BERNARDO CENTER DR', '16465 BERNARDO HEIGHTS PKWY', '11835 RANCHO BERNARDO RD',
            '12405 CAMINO DEL NORTE', '17135 WEST BERNARDO DR', '15505 POMERADO RD',
        },
    },
    {
        area = '4S RANCH / DEL SUR',
        city = 'SAN DIEGO, CA',
        zip = '92127',
        streets = {
            '10455 CAMINO DEL NORTE', '16835 DOVE CREEK RD', '16425 RANCHO BERNARDO RD',
            '15345 CAMINO DEL SUR', '15605 CAMINO DEL SUR', '10725 CAMINO DEL SUR',
        },
    },
    {
        area = 'LINDA VISTA',
        city = 'SAN DIEGO, CA',
        zip = '92111',
        streets = {
            '6905 LINDA VISTA RD', '6650 COMSTOCK ST', '7210 ULRIC ST', '6525 FULTON ST',
            '6935 TAIT ST', '4655 WESTINGHOUSE ST', '6505 KELLY ST', '5405 GENESEE AVE',
            '5515 MISSILE RD', '7085 LINDA VISTA RD',
        },
    },
    {
        area = 'PARADISE HILLS / SKYLINE',
        city = 'SAN DIEGO, CA',
        zip = '92139',
        streets = {
            '6125 PARADISE VALLEY RD', '2255 REO DR', '6525 BRIARWOOD RD', '6650 CUMBERLAND ST',
            '2475 SKYLINE DR', '6155 WOODMAN ST', '6535 PARADISE VALLEY RD', '6985 PARADISE VALLEY RD',
        },
    },
    {
        area = 'ENCANTO',
        city = 'SAN DIEGO, CA',
        zip = '92114',
        streets = {
            '6005 EUCLID AVE', '6205 IMPERIAL AVE', '6105 MARKET ST', '6055 60TH ST',
            '6205 61ST ST', '6505 65TH ST', '6905 69TH ST', '7105 71ST ST',
            '7305 73RD ST', '7505 75TH ST', '7705 77TH ST', '7905 79TH ST',
        },
    },
    {
        area = 'SAN YSIDRO',
        city = 'SAN DIEGO, CA',
        zip = '92173',
        streets = {
            '4305 CAMINO DE LA PLAZA', '401 W SAN YSIDRO BLVD', '2055 BEYER BLVD',
            '3755 WILLOW RD', '715 E SAN YSIDRO BLVD',
        },
    },
    {
        area = 'OTAY MESA',
        city = 'SAN DIEGO, CA',
        zip = '92154',
        streets = {
            '9505 OTAY MESA RD', '9755 OTAY MESA RD', '7805 OTAY VALLEY RD', '2405 BEYER BLVD',
            '9155 PALM AVE', '6905 DAIRY MART RD', '7550 SIEMPRE VIVA RD', '7205 AIRWAY RD',
        },
    },
    {
        area = 'PUBLIC / LANDMARKS',
        city = 'SAN DIEGO, CA',
        zip = '92101',
        streets = {
            '1600 PACIFIC HWY', '1549 EL PRADO', '1350 EL PRADO', '1450 EL PRADO',
            '1649 EL PRADO', '2920 ZOO DR', '100 PARK BLVD',
        },
    },
    {
        area = 'BALBOA PARK / HILLCREST MEDICAL',
        city = 'SAN DIEGO, CA',
        zip = '92103',
        streets = {
            '200 W ARBOR DR', '4077 3RD AVE', '4060 4TH AVE',
        },
    },
    {
        area = 'KEARNY MESA / HOSPITALS',
        city = 'SAN DIEGO, CA',
        zip = '92123',
        streets = {
            '3020 CHILDRENS WAY', '7901 FROST ST', '8001 FROST ST',
        },
    },
    {
        area = 'CORONADO',
        city = 'CORONADO, CA',
        zip = '92118',
        streets = {
            '1000 OCEAN BLVD', '1100 ORANGE AVE', '800 D AVE', '900 G AVE',
            '501 ORANGE AVE', '1125 LOMA AVE', '950 C AVE',
        },
    },
    {
        area = 'CHULA VISTA',
        city = 'CHULA VISTA, CA',
        zip = '91910',
        streets = {
            '101 BROADWAY', '355 E H ST', '555 TELEGRAPH CANYON RD', '1150 BROADWAY',
            '565 BROADWAY',
        },
    },
    {
        area = 'CHULA VISTA / WEST',
        city = 'CHULA VISTA, CA',
        zip = '91911',
        streets = {
            '1550 MELROSE AVE', '1145 OLEANDER AVE', '3365 MAIN ST',
        },
    },
    {
        area = 'CHULA VISTA / EASTLAKE',
        city = 'CHULA VISTA, CA',
        zip = '91913',
        streets = {
            '765 OTAY LAKES RD', '890 EASTLAKE PKWY', '2015 BIRCH RD',
        },
    },
    {
        area = 'LA MESA',
        city = 'LA MESA, CA',
        zip = '91941',
        streets = {
            '8138 LA MESA BLVD', '4200 AVOCADO BLVD', '7877 PARKWAY DR',
        },
    },
    {
        area = 'LA MESA / GROSSMONT',
        city = 'LA MESA, CA',
        zip = '91942',
        streets = {
            '5500 GROSSMONT CENTER DR', '8555 FLETCHER PKWY', '7400 LA MESA BLVD',
        },
    },
    {
        area = 'EL CAJON',
        city = 'EL CAJON, CA',
        zip = '92020',
        streets = {
            '200 E MAIN ST', '300 N MAGNOLIA AVE', '444 W MAIN ST', '275 W DOUGLAS AVE',
            '715 N JOHNSON AVE',
        },
    },
    {
        area = 'SANTEE',
        city = 'SANTEE, CA',
        zip = '92071',
        streets = {
            '9800 MISSION GORGE RD', '9535 CARLTON HILLS BLVD', '8950 MAST BLVD',
            '8700 CUYAMACA ST',
        },
    },
    {
        area = 'POWAY',
        city = 'POWAY, CA',
        zip = '92064',
        streets = {
            '13000 POWAY RD', '13385 POWAY RD', '12600 STOWE DR', '14100 ESPOLA RD',
        },
    },
    {
        area = 'DEL MAR',
        city = 'DEL MAR, CA',
        zip = '92014',
        streets = {
            '1555 CAMINO DEL MAR', '2670 VIA DE LA VALLE',
        },
    },
    {
        area = 'SOLANA BEACH',
        city = 'SOLANA BEACH, CA',
        zip = '92075',
        streets = {
            '437 S HIGHWAY 101', '505 S HIGHWAY 101', '106 S SIERRA AVE',
        },
    },
    {
        area = 'ENCINITAS',
        city = 'ENCINITAS, CA',
        zip = '92024',
        streets = {
            '960 N COAST HIGHWAY 101', '1450 S COAST HIGHWAY 101',
        },
    },
    {
        area = 'CARLSBAD',
        city = 'CARLSBAD, CA',
        zip = '92008',
        streets = {
            '2905 ROOSEVELT ST', '2930 CARLSBAD VILLAGE DR', '300 GRAND AVE',
            '400 STATE ST', '600 OAK AVE', '700 PINE AVE',
        },
    },
    {
        area = 'OCEANSIDE',
        city = 'OCEANSIDE, CA',
        zip = '92054',
        streets = {
            '300 N COAST HIGHWAY', '1717 MISSION AVE', '2210 VISTA WAY',
            '102 N PACIFIC ST', '301 MISSION AVE',
        },
    },
    {
        area = 'OCEANSIDE / EAST',
        city = 'OCEANSIDE, CA',
        zip = '92056',
        streets = {
            '3530 COLLEGE BLVD', '4750 OCEANSIDE BLVD', '2210 EL CAMINO REAL',
            '4120 OCEANSIDE BLVD',
        },
    },
    {
        area = 'ESCONDIDO',
        city = 'ESCONDIDO, CA',
        zip = '92025',
        streets = {
            '201 N BROADWAY', '235 E GRAND AVE', '334 W MISSION AVE', '555 W GRAND AVE',
        },
    },
    {
        area = 'ESCONDIDO / NORTH',
        city = 'ESCONDIDO, CA',
        zip = '92026',
        streets = {
            '298 E EL NORTE PKWY', '1265 E EL NORTE PKWY',
        },
    },
    {
        area = 'ESCONDIDO / EAST',
        city = 'ESCONDIDO, CA',
        zip = '92027',
        streets = {
            '1330 E VALLEY PKWY', '2333 E VALLEY PKWY',
        },
    },
}

-- 自动生成扁平索引与分组数据（id = "组号-条目号"）
T3AddressIndex = {}
T3AddressGroups = {}

for gi, group in ipairs(T3Addresses) do
    local entries = {}
    for si, street in ipairs(group.streets) do
        local id = ('%d-%d'):format(gi, si)
        local entry = {
            id = id,
            area = group.area,
            address1 = street,
            address2 = ('%s %s'):format(group.city, group.zip),
        }
        entries[#entries + 1] = entry
        T3AddressIndex[id] = entry
    end

    T3AddressGroups[#T3AddressGroups + 1] = {
        index = gi,
        area = group.area,
        city = group.city,
        zip = group.zip,
        entries = entries,
    }
end
