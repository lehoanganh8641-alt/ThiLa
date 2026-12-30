-- deobf by kiendz novahub :https://discord.gg/NsFtNFMvBf
local function __tfor_prep(f, s, v)
    if type(f) ~= "function" then
        local mt = getmetatable(f)
        if type(mt) == "table" then
            if type(mt.__iter) == "function" then
                return mt.__iter(f)
            elseif mt.__call ~= nil then
                return f, s, v
            end
        end
        if type(f) == "table" then
            return next, f, nil
        end
    end
    return f, s, v
end
local function __imul32(a, b)
    a = bit32.band(a, 0xFFFFFFFF)
    b = bit32.band(b, 0xFFFFFFFF)
    local al, ah = bit32.band(a, 0xFFFF), bit32.rshift(a, 16)
    local bl, bh = bit32.band(b, 0xFFFF), bit32.rshift(b, 16)
    return bit32.band(al * bl + bit32.lshift(bit32.band(al * bh + ah * bl, 0xFFFF), 16), 0xFFFFFFFF)
end

Helper_Coins_134 = function(__up)
    return function()
        local r2
        r2 = __up[1][1]()
        if r2 ~= 4 then
            if r2 ~= 3 then
                if r2 ~= 2 then
                    return __up[2][1].Get("Coins")
                else
                    return __up[2][1].Get("TechCoins")
                end
            else
                return __up[2][1].Get("VoidCoins")
            end
        else
            return __up[2][1].Get("FantasyCoins")
        end
    end
end

EnvCheck_Fn_138 = function(__up)
    return function()
        local _for_idx, _for_lim, _for_step = {}, {}, {}
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r5, r6, r7, r9, r11, r12, r14, r17
        local _pc = 5100203
        while _pc do
            if _pc == 5100203 then
                r2 = task.wait(1)
                if r2 then
                    _pc = 5100004
                else
                    break
                end
            elseif _pc == 5100004 then
                r2 = getgenv()
                if r2.isCollectingRelics then
                    _pc = 5100176
                else
                    _pc = 5100136
                end
            elseif _pc == 5100008 then
                r2 = task.wait
                r2(1)
                _pc = 5100203
            elseif _pc == 5100010 then
                r6 = r6.Goals
                if r6 then
                    _pc = 5100157
                else
                    _pc = 5100165
                end
            elseif _pc == 5100017 then
                r12 = r9.UID
                r14 = 0
                _for_idx[2], _for_lim[2], _for_step[2] = 1 - 1, 8 + 0, 1 + 0
                _pc = 5100022
            elseif _pc == 5100022 then
                _for_idx[2] += _for_step[2]
                if (if _for_step[2] <= 0 then _for_idx[2] >= _for_lim[2] else _for_idx[2] <= _for_lim[2]) then
                    r2 = _for_idx[2]
                    _pc = 5100026
                else
                    _pc = 5100120
                end
            elseif _pc == 5100023 then
                r5 = r3.Type
                if r5 then
                    _pc = 5100096
                else
                    _pc = 5100123
                end
            elseif _pc == 5100026 then
                if teleportMutex then
                    _pc = 5100029
                else
                    _pc = 5100050
                end
            elseif _pc == 5100029 then
                r2 = tick()
                if r2 - teleportMutexTime < 10 then
                    _pc = 5100061
                else
                    _pc = 5100050
                end
            elseif _pc == 5100037 then
                r5 = pairs
                r5, r6, r7 = r5(r4)
                _tfor_fn[3], _tfor_st[3], _tfor_var[3] = __tfor_prep(r5, r6, r7)
                _pc = 5100059
            elseif _pc == 5100041 then
                r3 = true
                _pc = 5100092
            elseif _pc == 5100043 then
                r14 = 0
                _for_idx[2] += _for_step[2]
                if (if _for_step[2] <= 0 then _for_idx[2] >= _for_lim[2] else _for_idx[2] <= _for_lim[2]) then
                    r2 = _for_idx[2]
                    _pc = 5100026
                else
                    _pc = 5100120
                end
            elseif _pc == 5100045 then
                r14 = r14 + 1
                if 3 <= r14 then
                    _pc = 5100120
                else
                    _pc = 5100022
                end
            elseif _pc == 5100050 then
                r2 = (__up[4][1][r9.Type])(r9, r11)
                task.wait(2)
                r3 = __up[2][1].Get
                r4 = r3()
                if r4 then
                    _pc = 5100094
                else
                    _pc = 5100120
                end
            elseif _pc == 5100059 then
                r3 = false
                local _tv1, _tv2 = _tfor_fn[3](_tfor_st[3], _tfor_var[3])
                _tfor_var[3] = _tv1
                if _tfor_var[3] ~= nil then
                    r5, r6 = _tv1, _tv2
                    _pc = 5100071
                else
                    _pc = 5100092
                end
            elseif _pc == 5100061 then
                r2 = task.wait
                r2(1)
                _for_idx[2] += _for_step[2]
                if (if _for_step[2] <= 0 then _for_idx[2] >= _for_lim[2] else _for_idx[2] <= _for_lim[2]) then
                    r2 = _for_idx[2]
                    _pc = 5100026
                else
                    _pc = 5100120
                end
            elseif _pc == 5100069 then
                if r2 ~= true then
                    _pc = 5100045
                else
                    _pc = 5100043
                end
            elseif _pc == 5100071 then
                if r6.UID ~= r12 then
                    _pc = 5100059
                else
                    _pc = 5100041
                end
            elseif _pc == 5100079 then
                r3 = __up[5][1](r9)
                if r3 then
                    _pc = 5100069
                else
                    _pc = 5100120
                end
            elseif _pc == 5100092 then
                if r3 then
                    _pc = 5100079
                else
                    _pc = 5100120
                end
            elseif _pc == 5100094 then
                r4 = r4.Goals
                if r4 then
                    _pc = 5100037
                else
                    _pc = 5100120
                end
            elseif _pc == 5100096 then
                if __up[3][1][r5] then
                    _pc = 5100123
                else
                    _pc = 5100106
                end
            elseif _pc == 5100099 then
                r5 = __up[5][1](r3)
                if r5 then
                    _pc = 5100102
                else
                    _pc = 5100123
                end
            elseif _pc == 5100102 then
                r9 = r3
                r11 = r2
                _pc = 5100118
            elseif _pc == 5100106 then
                if __up[4][1][r5] then
                    _pc = 5100099
                else
                    _pc = 5100123
                end
            elseif _pc == 5100109 then
                r2 = getgenv()
                if r2.Config.AutoUsePartyBox then
                    __up[1][1]()
                end
                _pc = 5100203
            elseif _pc == 5100114 then
                r2 = pairs
                r2, r3, r4 = r2(r6)
                _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
                _pc = 5100123
            elseif _pc == 5100118 then
                if r9 then
                    _pc = 5100017
                else
                    _pc = 5100109
                end
            elseif _pc == 5100120 then
                _pc = 5100203
            elseif _pc == 5100123 then
                r9 = r17
                r11 = r17
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 5100023
                else
                    _pc = 5100118
                end
            elseif _pc == 5100131 then
                r2 = getgenv()
                if r2.Config.AutoUsePartyBox then
                    _pc = 5100146
                else
                    _pc = 5100170
                end
            elseif _pc == 5100136 then
                r2 = getgenv()
                if r2.Config.AutoRank.Enable then
                    _pc = 5100170
                else
                    _pc = 5100131
                end
            elseif _pc == 5100146 then
                __up[1][1]()
                _pc = 5100203
            elseif _pc == 5100150 then
                r2 = tick()
                if r2 - teleportMutexTime < 10 then
                    _pc = 5100008
                else
                    _pc = 5100173
                end
            elseif _pc == 5100157 then
                r3 = next(r6)
                if r3 == r17 then
                    _pc = 5100165
                else
                    _pc = 5100114
                end
            elseif _pc == 5100165 then
                r2 = getgenv()
                if r2.Config.AutoUsePartyBox then
                    __up[1][1]()
                end
                _pc = 5100203
            elseif _pc == 5100170 then
                if teleportMutex then
                    _pc = 5100150
                else
                    _pc = 5100173
                end
            elseif _pc == 5100173 then
                r2 = __up[2][1].Get
                r6 = r2()
                if r6 then
                    _pc = 5100010
                else
                    _pc = 5100165
                end
            elseif _pc == 5100176 then
                r2 = task.wait
                r2(1)
                _pc = 5100203
            else
                break
            end
        end
    end
end

Play_3 = function()
    return
end

fn_177 = function(__up)
    return function()
        local r3, r5, r7, r9
        r3 = __up[1][1].GetNextZone
        r3, r5 = r3()
        if r3 then
            r3 = __up[2][1]()
            r7 = r3 ~= r9
            if r7 then
                return r5.ZoneNumber > r3
            else
                return r7
            end
        else
            return true
        end
    end
end

Play = function()
    return
end

fn_259 = function(__up)
    return function()
        task.wait(1)
        __up[1][1]()
    end
end

Crypto_Fn_1707 = function(__up)
    return function(arg1)
        local _C2 = { nil }
        local r1, r4
        _C2[1] = __up[3][1]
        if not (_C2[1] ~= 213743006) then
            _C2[1] = bit32.bxor(__up[3][1], 71560065)
            __up[3][1] = _C2[1]
        end
        r1 = r1(1053)
        __up[1][1] = false
        r4 = fn_259({ __up[2] })
        _C2[1] = bit32.bxor(76441168, bit32.bxor(arg1, 131825155))
        task.spawn(r4)
        __up[4][1] = bit32.bxor(arg1, 172074988)
    end
end

Crypto_Fn_205 = function(__up)
    return function()
        local _C2 = { nil }
        local _C4 = { nil }
        local r6, r7, r9, r10
        _C2[1] = __up[1][1]
        if _C2[1] then
            return
        else
            _C2[1] = __up[2][1]()
            local _pc2 = -1
            while _pc2 do
                if _pc2 == -1 then
                    if _C2[1] <= 0 then
                        _C2[1] = __up[3][1]()
                        if _C2[1] <= 0 then
                            return
                        end
                    end
                    _C2[1] = true
                    __up[1][1] = _C2[1]
                    __up[4][1] = false
                    _C2[1] = 3941956912 - 3672776976
                    _C4[1] = 490291044
                    r6 = Crypto_Fn_1707({ __up[1], __up[5], _C2, _C4 })
                    r7 = getgenv()
                    if not r7.Config.TimeTrials.Enable then
                        __up[1][1] = false
                        return
                    end
                    r7 = 0
                    _pc2 = 19100131
                elseif _pc2 == 19100053 then
                    if not __up[4][1] then
                        __up[8][1]()
                        __up[4][1] = true
                    end
                    __up[9][1]()
                    _C2[1] = bit32.bxor(_C2[1], 2059349832 - 2019195577)
                    r6(393779337)
                    return
                elseif _pc2 == 19100058 then
                    r9 = getgenv()
                    if r9.Config.TimeTrials.Enable then
                        _pc2 = 19100077
                    else
                        _pc2 = 19100053
                    end
                elseif _pc2 == 19100077 then
                    r9 = __up[2][1]()
                    if 0 < r9 then
                        _pc2 = 19100081
                    else
                        _pc2 = 19100053
                    end
                elseif _pc2 == 19100081 then
                    r9 = __up[7][1](false)
                    if r9 then
                        r7 = 0
                    else
                        r7 = r7 + 1
                        if 3 <= r7 then
                            __up[5][1]()
                            r9 = task.wait
                            r9(300)
                            r7 = 0
                        end
                    end
                    r9 = task.wait
                    r9(1)
                    _pc2 = 19100058
                elseif _pc2 == 19100125 then
                    r9 = __up[6][1]()
                    if r9 < 5 then
                        _pc2 = 19100129
                    else
                        _pc2 = 19100058
                    end
                elseif _pc2 == 19100129 then
                    r9 = __up[7][1](true)
                    if r9 then
                        r7 = 0
                    else
                        r7 = r7 + 1
                        if 3 <= r7 then
                            __up[5][1]()
                            r9 = task.wait
                            r9(300)
                            r7 = 0
                        end
                    end
                    r9 = task.wait
                    r10 = 1
                    r9(r10)
                    _pc2 = 19100131
                elseif _pc2 == 19100131 then
                    r9 = getgenv()
                    if r9.Config.TimeTrials.Enable then
                        _pc2 = 19100125
                    else
                        _pc2 = 19100058
                    end
                else
                    break
                end
            end
        end
    end
end

fn_207 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r6, r8, r9, r11
        r2 = __up[1][1]()
        r3 = __up[2][1](r2)
        r6 = __up[3][1]
        r4 = __up[2][1](r6)
        if r3 ~= r4 then
            __up[3][1] = r2
            return true
        else
            r8 = __up[4][1]()
            r9 = {}
            r2 = ipairs
            r2, r3, r4 = r2(r8)
            _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
            _tfor_var[1] = _tv1
            if _tfor_var[1] ~= nil then
                r2, r3 = _tv1, _tv2
                local _pc3 = 19100044
                while _pc3 do
                    if _pc3 == 19100044 then
                        while true do
                            r6 = r3.id .. ":" .. r3.tier
                            if not __up[5][1][r6] then
                                r8 = true
                                r9[r6] = r8
                            end
                            r8 = __up[5][1]
                            r11 = true
                            r8[r6] = r11
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r2, r3 = _tv1, _tv2
                            else
                                break
                            end
                        end
                        break
                    else
                        break
                    end
                end
            end
            r2 = next(r9)
            if r2 then
                return true
            else
                return false
            end
        end
    end
end

DeactivateSprinkler = function(arg1)
    local r14, r15
    if arg1.Model then
        arg1.Model:Destroy()
        arg1.Model = r14
    end
    if arg1.SpinningTask then
        arg1.SpinningTask:Disconnect()
        arg1.SpinningTask = r15
    end
end

fn_211 = function(__up)
    return function()
        local r1
        r1 = __up[1][1].Get()
        if r1 then
            if r1.Mastery then
                if r1.Mastery.Potions then
                    return require(__up[2][1].Library.Types.Mastery).XPToLevel(r1.Mastery.Potions)
                end
            end
        end
        return 1
    end
end

Loader_Supercomputer_Radio_221 = function(__up)
    return function(arg1, arg2)
        local r2, r3
        r2 = __up[1][1]("Supercomputer Radio", "Misc")
        if r2 then
            return pcall(arg2)
        elseif teleportMutex then
            r2 = tick()
            if r2 - teleportMutexTime < 10 then
                return false, "mutex"
            else
                teleportMutex = true
                r2 = tick()
                teleportMutexTime = r2
                pcall(__up[2][1], arg1)
                r2 = pcall
                r2, r3 = r2(arg2)
                task.wait(0.1)
                pcall(__up[3][1])
                teleportMutex = false
                return r2, r3
            end
        else
            teleportMutex = true
            r2 = tick()
            teleportMutexTime = r2
            pcall(__up[2][1], arg1)
            r2 = pcall
            r2, r3 = r2(arg2)
            task.wait(0.1)
            pcall(__up[3][1])
            teleportMutex = false
            return r2, r3
        end
    end
end

EnvCheck_Fn_227 = function(__up)
    return function()
        local r2, r4, r6, r9
        r2 = tick()
        if 2 < r2 - __up[1][1].lastUpdate then
            r4 = __up[2][1].Get()
            if r4 then
                if r4.TimeTrialStats then
                    r6 = __up[1][1]
                    r9 = tonumber(r4.TimeTrialStats.Points)
                    if not r9 then
                        r9 = 0
                    end
                    r6.points = r9
                    r6 = __up[1][1]
                    r9 = tonumber(r4.TimeTrialStats.GoalIndex)
                    if not r9 then
                        r9 = 0
                    end
                    r6.goalIndex = r9
                    r6 = __up[1][1]
                    r4 = tonumber(r4.TimeTrialStats.DailyRuns)
                    if not r4 then
                        r4 = 0
                    end
                    r6.runsUsed = r4
                end
            end
            __up[1][1].lastUpdate = r2
            return
        else
            return
        end
    end
end

fn_230 = function(__up)
    return function()
        local r2
        r2 = __up[1][1].Get()
        if r2 then
            if r2.Mastery then
                if r2.Mastery.Enchants then
                    return require(__up[2][1].Library.Types.Mastery).XPToLevel(r2.Mastery.Enchants)
                else
                    return 1
                end
            else
                return 1
            end
        else
            return 1
        end
    end
end

fn_235 = function(arg1, arg2)
    local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
    local r2, r3, r4, r36
    r2 = ipairs
    r2, r3, r4 = r2(arg2)
    _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
    local _pc = 5100008
    while _pc do
        if _pc == 5100008 then
            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
            _tfor_var[1] = _tv1
            if _tfor_var[1] ~= nil then
                r2, r3 = _tv1, _tv2
                _pc = 5100009
            else
                break
            end
        elseif _pc == 5100009 then
            r36 = arg1
            arg2 = r36.FindFirstChild
            arg2 = arg2(r36, r3)
            if arg2 then
                _pc = 5100017
            else
                _pc = 5100008
            end
        elseif _pc == 5100017 then
            arg2:Destroy()
            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
            _tfor_var[1] = _tv1
            if _tfor_var[1] ~= nil then
                r2, r3 = _tv1, _tv2
                _pc = 5100009
            else
                break
            end
        else
            break
        end
    end
end

Helper_Mini_Lucky_Block_236 = function(__up)
    return function(arg1)
        local r1
        r1 = __up[1][1](71)
        if r1 then
            return false
        else
            r1 = __up[2][1]("Mini Lucky Block", "Misc")
            if r1 then
                r1 = __up[3][1]("Mini Lucky Block", "Misc")
                if r1 then
                    __up[4][1].Invoke("MiniLuckyBlock_Consume", r1)
                    return true
                else
                    return false
                end
            else
                return false
            end
        end
    end
end

createPetGui = function()
    return
end

bonusAnimation = function()
    return
end

fn_258 = function(__up)
    return function(arg1)
        local r4, r6
        r4 = __up[1][1].Get()
        if r4 then
            r6 = r4.UnlockedZones
            if r6 then
                return r4.UnlockedZones[arg1] == true
            else
                return r6
            end
        else
            return r4
        end
    end
end

Helper_GoldMachine_Activate_1434 = function(__up)
    return function()
        return __up[1][1].Invoke("GoldMachine_Activate", __up[2][1], __up[3][1])
    end
end

Loader_Fn_324 = function(__up)
    return function()
        local r4, r5, r7, r9
        r7 = pcall
        r9 = Helper_GoldMachine_Activate_1434({ __up[1], __up[2], __up[3] })
        r4, r5 = r7(r9)
        if r4 then
            r4 = r5 == true
        end
        __up[4][1] = r4
        task.wait(1)
    end
end

Helper_Doing_Quest_Type_40_269 = function(__up)
    return function(arg1)
        local _C9 = { nil }
        local r6, r8
        r6, r8 = __up[1][1]()
        if not r6 then
            return false
        else
            __up[2][1]("Doing Quest Type 40", 1)
            print("Doing Quest Type 40")
            _C9[1] = false
            __up[3][1](Vector3.new(336, 17, 1318), Loader_Fn_324({ __up[4], { r6 }, { r8 }, _C9 }))
            return _C9[1]
        end
    end
end

Helper_TimeTrial_891 = function(__up)
    return function()
        __up[1][1].Enter("TimeTrial", true)
    end
end

Loader_Fn_274 = function(__up)
    return function()
        setthreadidentity(2)
        pcall(Helper_TimeTrial_891({ __up[1] }))
        setthreadidentity(8)
    end
end

fn_293 = function()
    return
end

Helper_Tier_sEquip_332 = function(__up)
    return function(arg1, arg2, arg3)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r5, r6, r7, r8, r10, r25, r26, r27, r28
        r6 = __up[1][1]()
        r7 = __up[2][1]()
        r2 = ipairs
        r2, r3, r4 = r2(r6)
        r6 = r28
        r8 = 0
        _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
        local _pc = 19100136
        while _pc do
            if _pc == 19100136 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 19100117
                else
                    break
                end
            elseif _pc == 19100011 then
                if arg2 then
                    _pc = 19100078
                else
                    _pc = 19100103
                end
            elseif _pc == 19100012 then
                r10 = arg3[r5]
                if r10 then
                    _pc = 19100011
                else
                    _pc = 19100014
                end
            elseif _pc == 19100014 then
                r10 = 0
                if arg2 then
                    _pc = 19100078
                else
                    _pc = 19100103
                end
            elseif _pc == 19100016 then
                r10 = r3.id
                r5 = __up[3][1].CanUseEnchant(r10)
                if r5 then
                    _pc = 19100018
                else
                    _pc = 19100136
                end
            elseif _pc == 19100018 then
                r26 = "Tier%sEquip"
                r25 = r26.format
                r5 = r25
                r27 = __up[4][1][r3.tier]
                if not r27 then
                    r27 = r3.tier
                end
                r25 = r5(r26, r27)
                r10 = 1
                if __up[5][1].Perks[r25] then
                    _pc = 19100049
                else
                    _pc = 19100073
                end
            elseif _pc == 19100042 then
                if __up[5][1].Perks[r25][1].Level <= r7 then
                    _pc = 19100057
                else
                    _pc = 19100136
                end
            elseif _pc == 19100049 then
                r10 = 1
                if __up[5][1].Perks[r25][1] then
                    _pc = 19100042
                else
                    _pc = 19100073
                end
            elseif _pc == 19100057 then
                if r6 then
                    _pc = 19100070
                else
                    _pc = 19100059
                end
            elseif _pc == 19100059 then
                r8 = r3.tier
                r6 = r3
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 19100117
                else
                    break
                end
            elseif _pc == 19100067 then
                r8 = r3.tier
                r6 = r3
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 19100117
                else
                    break
                end
            elseif _pc == 19100070 then
                if r8 < r3.tier then
                    _pc = 19100067
                else
                    _pc = 19100136
                end
            elseif _pc == 19100073 then
                if r10 <= r7 then
                    _pc = 19100076
                else
                    _pc = 19100136
                end
            elseif _pc == 19100076 then
                if r6 then
                    _pc = 19100070
                else
                    _pc = 19100059
                end
            elseif _pc == 19100078 then
                r5 = arg2[r5]
                if r5 then
                    _pc = 19100080
                else
                    _pc = 19100103
                end
            elseif _pc == 19100080 then
                if 0 < r5 - r10 then
                    _pc = 19100016
                else
                    _pc = 19100136
                end
            elseif _pc == 19100094 then
                r5 = r3.uid
                if arg3 then
                    _pc = 19100012
                else
                    _pc = 19100014
                end
            elseif _pc == 19100103 then
                r5 = 0
                _pc = 19100080
            elseif _pc == 19100117 then
                if r3.id ~= arg1 then
                    _pc = 19100136
                else
                    _pc = 19100094
                end
            else
                break
            end
        end
        return r6
    end
end

show = function()
    return
end

Helper_Mini_Pinata_345 = function(__up)
    return function(arg1)
        local r1
        r1 = __up[1][1](70)
        if r1 then
            return false
        else
            r1 = __up[2][1]("Mini Pinata", "Misc")
            if r1 then
                r1 = __up[3][1]("Mini Pinata", "Misc")
                if r1 then
                    __up[4][1].Invoke("MiniPinata_Consume", r1)
                    return true
                else
                    return false
                end
            else
                return false
            end
        end
    end
end

Transition = function(arg1, ...)
    if type(arg1) ~= "function" then
        return
    else
        arg1()
    end
end

Helper_PostEffect_383 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r9, r10, r11, r12, r13
        r2 = settings().Rendering
        r2.QualityLevel = Enum.QualityLevel.Level01
        r2.EditQualityLevel = Enum.QualityLevel.Level01
        r2.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
        r4 = Enum.FramerateManagerMode.Off
        r2.FrameRateManager = r4
        __up[1][1].EnvironmentDiffuseScale = 0
        __up[1][1].EnvironmentSpecularScale = 0
        __up[1][1].GlobalShadows = false
        if not (__up[1][1].LightingStyle ~= Enum.LightingStyle.Realistic) then
            __up[1][1].ShadowSoftness = 0
        end
        r9 = ipairs
        r10 = table.pack(__up[1][1]:GetChildren())
        r3 = r10
        r2, r3, r4 = r9(table.unpack(r3, 1, r3.n))
        _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
        local _pc = 5100106
        while _pc do
            if _pc == 5100106 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 5100088
                else
                    break
                end
            elseif _pc == 5100075 then
                r3.Enabled = false
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 5100088
                else
                    break
                end
            elseif _pc == 5100088 then
                r10 = r3
                r11 = "PostEffect"
                r9 = r10:IsA(r11)
                if r9 then
                    _pc = 5100075
                else
                    _pc = 5100106
                end
            else
                break
            end
        end
        r11 = SoundService
        r10 = r11:FindFirstChildOfClass("SoundGroup")
        if r10 then
            r3 = 0
            r10.Volume = r3
        else
            r4 = ipairs
            r2 = table.pack(SoundService:GetDescendants())
            r10 = r2
            r9, r10, r11 = r4(table.unpack(r10, 1, r10.n))
            _tfor_fn[2], _tfor_st[2], _tfor_var[2] = __tfor_prep(r9, r10, r11)
            local _pc2 = 19100150
            while _pc2 do
                if _pc2 == 19100150 then
                    local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                    _tfor_var[2] = _tv1
                    if _tfor_var[2] ~= nil then
                        r9, r10 = _tv1, _tv2
                        _pc2 = 19100142
                    else
                        break
                    end
                elseif _pc2 == 19100138 then
                    if r10.Playing then
                        _pc2 = 19100140
                    else
                        _pc2 = 19100150
                    end
                elseif _pc2 == 19100140 then
                    r10.Volume = 0
                    local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                    _tfor_var[2] = _tv1
                    if _tfor_var[2] ~= nil then
                        r9, r10 = _tv1, _tv2
                        _pc2 = 19100142
                    else
                        break
                    end
                elseif _pc2 == 19100142 then
                    r13 = r10
                    r12 = r13:IsA("Sound")
                    if r12 then
                        _pc2 = 19100138
                    else
                        _pc2 = 19100150
                    end
                else
                    break
                end
            end
        end
        r2 = SoundService
        r2.AmbientReverb = Enum.ReverbType.NoReverb
        r2 = UserSettings().GameSettings
        r4 = Enum.SavedQualitySetting.QualityLevel1
        r2.SavedQualityLevel = r4
        r2 = print
        r3 = "Graphics set to minimum"
        r2(r3)
    end
end

fn_405 = function(__up)
    return function()
        return debug.getconstant(debug.getproto(debug.getproto(__up[1][1], 1), 2), 5)
    end
end

fn_411 = function()
    return
end

initSerialFX = function()
    return
end

EnvCheck_Fn_441 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r6, r9
        local _pc = 22000059
        while _pc do
            if _pc == 22000059 then
                while true do
                    while true do
                        while true do
                            while true do
                                r3 = 10
                                task.wait(r3)
                                r2 = __up[1][1]()
                                if r2 then
                                    break
                                end
                            end
                            r2 = getgenv()
                            if r2.Config then
                                break
                            end
                        end
                        r2 = getgenv()
                        r9 = r2.Config.Enchants
                        if r9 then
                            break
                        end
                    end
                    r2 = type(r9)
                    if r2 == "table" then
                        break
                    end
                end
                r2 = ipairs
                r2, r3, r4 = r2(r9)
                _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
                _pc = 22000052
            elseif _pc == 22000014 then
                r6 = true
                _pc = 22000063
            elseif _pc == 22000017 then
                if r3 ~= "" then
                    _pc = 22000014
                else
                    _pc = 22000052
                end
            elseif _pc == 22000019 then
                r9 = type(r3)
                if r9 == "string" then
                    _pc = 22000017
                else
                    _pc = 22000052
                end
            elseif _pc == 22000052 then
                r6 = false
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 22000019
                else
                    _pc = 22000063
                end
            elseif _pc == 22000063 then
                if r6 then
                    r2, r3 = __up[2][1]()
                    __up[3][1](r2, r3)
                    __up[4][1]()
                    __up[5][1]()
                    r2 = __up[6][1]()
                    __up[7][1] = r2
                end
                _pc = 22000059
            else
                break
            end
        end
    end
end

fn_470 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r7, r8, r10
        r7 = pairs
        r8 = table.pack(__up[1][1].GetByPlayer(__up[2][1]))
        r3 = r8
        r2, r3, r4 = r7(table.unpack(r3, 1, r3.n))
        _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
        local _pc = 5100023
        while _pc do
            if _pc == 5100023 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 5100027
                else
                    break
                end
            elseif _pc == 5100014 then
                if r3.cpet then
                    _pc = 5100017
                else
                    _pc = 5100023
                end
            elseif _pc == 5100017 then
                r8 = r3.cpet
                r7 = r8.SetVisible
                r10 = false
                r7(r8, r10)
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 5100027
                else
                    break
                end
            elseif _pc == 5100027 then
                if r3 then
                    _pc = 5100014
                else
                    _pc = 5100023
                end
            else
                break
            end
        end
    end
end

Helper_Color3Value_522 = function(__up)
    return function()
        local r2, r10
        r2 = settings().Rendering
        r2.EagerBulkExecution = true
        r2 = settings().Rendering
        r2.EnableFRM = false
        r2 = settings().Rendering
        r2.QualityLevel = Enum.QualityLevel.Level01
        r2 = settings().Rendering
        r2.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
        r2 = settings().Rendering
        r2.FrameRateManager = Enum.FramerateManagerMode.Off
        __up[1][1].CurrentCamera:ClearAllChildren()
        __up[1][1].Terrain:Clear()
        __up[2][1]:ClearAllChildren()
        r10 = Instance.new("Color3Value")
        r10.Name = "Ambient"
        r10.Value = Color3.new(0.5, 0.5, 0.5)
        r10.Parent = __up[2][1]
    end
end

Helper_Huge_387 = function(arg1)
    local r2, r17, r18
    r2 = typeof(arg1) == "string"
    if r2 then
        r18 = arg1
        r17 = r18:find("Huge")
        r2 = r17
        if r2 then
            return r2
        else
            r2 = arg1:find("Titanic")
            if r2 then
                return r2
            else
                return arg1:find("Gargantuan")
            end
        end
    else
        return r2
    end
end

Crypto_Fn_785 = function(__up)
    return function(arg1, arg2)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r3, r5, r6, r7, r8, r9
        r3 = type(arg2)
        if r3 ~= "table" then
            return bit32.bxor(arg1, 365695980)
        else
            r5 = pairs
            r5, r6, r7 = r5(arg2)
            _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r5, r6, r7)
            local _pc2 = 5100087
            while _pc2 do
                if _pc2 == 5100087 then
                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                    _tfor_var[1] = _tv1
                    if _tfor_var[1] ~= nil then
                        r5, r6 = _tv1, _tv2
                        _pc2 = 5100021
                    else
                        break
                    end
                elseif _pc2 == 5100021 then
                    r3 = type(r6)
                    if r3 ~= "table" then
                        _pc2 = 5100087
                    else
                        _pc2 = 5100112
                    end
                elseif _pc2 == 5100036 then
                    r8 = r6.id
                    r3 = type(r8)
                    if r3 ~= "string" then
                        _pc2 = 5100097
                    else
                        _pc2 = 5100074
                    end
                elseif _pc2 == 5100047 then
                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                    _tfor_var[1] = _tv1
                    if _tfor_var[1] ~= nil then
                        r5, r6 = _tv1, _tv2
                        _pc2 = 5100021
                    else
                        break
                    end
                elseif _pc2 == 5100052 then
                    r9 = true
                    __up[2][1][r3] = r9
                    _pc2 = 5100097
                elseif _pc2 == 5100062 then
                    r3 = type(r5)
                    if r3 == "string" then
                        _pc2 = 5100070
                    else
                        _pc2 = 5100072
                    end
                elseif _pc2 == 5100067 then
                    r3 = r5
                    if r3 then
                        _pc2 = 5100052
                    else
                        _pc2 = 5100097
                    end
                elseif _pc2 == 5100070 then
                    r3 = r5
                    if r3 then
                        _pc2 = 5100052
                    else
                        _pc2 = 5100072
                    end
                elseif _pc2 == 5100072 then
                    r3 = r6.uid
                    if r3 then
                        _pc2 = 5100052
                    else
                        _pc2 = 5100067
                    end
                elseif _pc2 == 5100074 then
                    r3 = __up[1][1](r6.id)
                    if r3 then
                        _pc2 = 5100062
                    else
                        _pc2 = 5100097
                    end
                elseif _pc2 == 5100080 then
                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                    _tfor_var[1] = _tv1
                    if _tfor_var[1] ~= nil then
                        r5, r6 = _tv1, _tv2
                        _pc2 = 5100021
                    else
                        break
                    end
                elseif _pc2 == 5100097 then
                    r8 = __up[3][1](arg1, r6)
                    if bit32.bxor(r8, 263711447) ~= 88363797 then
                        _pc2 = 5100047
                    else
                        _pc2 = 5100080
                    end
                elseif _pc2 == 5100112 then
                    if r6.id then
                        _pc2 = 5100036
                    else
                        _pc2 = 5100097
                    end
                else
                    break
                end
            end
            return 183744962
        end
    end
end

Helper_https_biggamesapi_io_ima_885 = function(__up)
    return function(arg1, arg2, arg3, arg4)
        local r2, r3, r5, r7, r8, r9, r10, r11, r13, r15, r16, r17, r18, r23, r24, r25
        local r26
        if __up[1][1].Enable then
            if __up[2][1][arg1] then
                return
            else
                __up[2][1][arg1] = true
                if not arg3 then
                    arg3 = 0
                end
                arg4 = arg4 == true
                r18 = "https://biggamesapi.io/image/%s"
                r17 = r18.format
                arg1 = table.pack(__up[3][1](arg2, arg3))
                r17 = r17(r18, table.unpack(arg1, 1, arg1.n))
                r5 = ""
                local _pc3 = -1
                while _pc3 do
                    if _pc3 == -1 then
                        if arg4 then
                            _pc3 = 22000054
                        else
                            _pc3 = 22000073
                        end
                    elseif _pc3 == 22000022 then
                        r5 = r5 .. "Golden "
                        break
                    elseif _pc3 == 22000025 then
                        r5 = r5 .. "Rainbow "
                        break
                    elseif _pc3 == 22000054 then
                        r5 = "Shiny "
                        if arg3 ~= 1 then
                            _pc3 = 22000107
                        else
                            _pc3 = 22000022
                        end
                    elseif _pc3 == 22000073 then
                        if arg3 ~= 1 then
                            _pc3 = 22000107
                        else
                            _pc3 = 22000022
                        end
                    elseif _pc3 == 22000107 then
                        if arg3 ~= 2 then
                            break
                        else
                            _pc3 = 22000025
                        end
                    else
                        break
                    end
                end
                r24 = arg2
                r23 = r24:find("Huge")
                if r23 then
                    r18 = "Huge Pet"
                else
                    r24 = arg2
                    r23 = r24:find("Titanic")
                    if r23 then
                        r18 = "Titanic Pet"
                    else
                        r24 = arg2
                        r23 = r24:find("Gargantuan")
                        if r23 then
                            r18 = "Gargantuan Pet"
                        else
                            r18 = "Pet"
                        end
                    end
                end
                r10 = {
                    id = arg2,
                    pt = arg3,
                    sh = arg4,
                }
                r7 = __up[4][1](__up[5][1], "Pet", r10)
                r2 = table.pack(__up[7][1]())
                r24 = __up[6][1](table.unpack(r2, 1, r2.n))
                arg1 = __up[8][1](arg2, arg3, arg4)
                r2 = arg1
                r26 = arg2
                r25 = r26:find("Huge")
                local _pc3 = -1
                while _pc3 do
                    if _pc3 == -1 then
                        if r25 then
                            r13 = __up[1][1].HugeWebhookURL
                            if not r13 then
                                return
                            end
                        else
                            r26 = arg2
                            r25 = r26:find("Titanic")
                            if r25 then
                                r13 = __up[1][1].TitanicWebhookURL
                                if not r13 then
                                    return
                                end
                            else
                                r26 = arg2
                                r25 = r26:find("Gargantuan")
                                if r25 then
                                    r13 = __up[1][1].GargantuanWebhookURL
                                    if not r13 then
                                        return
                                    end
                                else
                                    r13 = __up[1][1].WebhookURL
                                    if not r13 then
                                        return
                                    end
                                end
                            end
                        end
                        if not (r13 ~= "") then
                            return
                        end
                        if r18 ~= "Gargantuan Pet" then
                            if r18 ~= "Titanic Pet" then
                                r3 = 16777215
                            else
                                r3 = 255
                            end
                        else
                            r3 = 16711680
                        end
                        r15 = {}
                        if __up[1][1].DiscordID ~= "" then
                            _pc3 = 800172
                        else
                            _pc3 = 800162
                        end
                    elseif _pc3 == 800147 then
                        r15.content = r9
                        r10 = {}
                        r11 = { title = __up[9][1].party .. " New " .. r18 .. "! " .. __up[9][1].party, color = r3 }
                        r8 = DateTime.now
                        arg1 = r8()
                        r8 = arg1:ToIsoDate()
                        r11.timestamp = r8
                        r9 = {}
                        while true do
                            r3 = 0 >= r3
                            if not r3 then
                                break
                            end
                        end
                        r9.url = r17
                        r11.thumbnail = r9
                        r3 = string.format
                        if not r7 then
                            r7 = 0
                        end
                        arg3 = __up[10][1](r7)
                        r17 = "**%s Info:**\nName: `%s%s`\nExist count: `%s`\nRAP: `%s`\n\n**Account Info:**\nAccount: ||%s||\nDiamonds Left: `%s`"
                        r23 = __up[11][1].Name
                        r16 = r3(r17, r18, r5, arg2, arg3, r2, r23, r24)
                        r11.description = r16
                        r3 = { text = "Made by Eblans | gg/eblans" }
                        r11.footer = r3
                        r10[1] = r11
                        r15.embeds = r10
                        __up[12][1](r13, r15)
                        return
                    elseif _pc3 == 800162 then
                        r9 = ""
                        _pc3 = 800147
                    elseif _pc3 == 800172 then
                        r9 = "<@" .. __up[1][1].DiscordID .. ">"
                        if r9 then
                            _pc3 = 800147
                        else
                            _pc3 = 800162
                        end
                    else
                        break
                    end
                end
            end
        else
            return
        end
    end
end

fn_897 = function(__up)
    return function(arg1, arg2)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r1, r2, r3
        if arg2 then
            r1 = arg2.set
            if r1 then
                arg2 = arg2.set.Pet
            else
                arg2 = r1
            end
        end
        r1 = type(arg2)
        if r1 ~= "table" then
            return
        else
            r1 = pairs
            r1, r2, r3 = r1(arg2)
            _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r1, r2, r3)
            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
            _tfor_var[1] = _tv1
            if _tfor_var[1] ~= nil then
                r1, r2 = _tv1, _tv2
                while true do
                    __up[1][1](r1, r2)
                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                    _tfor_var[1] = _tv1
                    if not (_tfor_var[1] ~= nil) then break end
                    r1, r2 = _tv1, _tv2
                end
            end
            return
        end
    end
end

Helper_Huge_1706 = function(__up)
    return function(arg1, arg2, arg3, arg4)
        local r1, r2, r3, r4, r5, r7, r9, r10, r12, r23, r24, r29
        if __up[1][1][arg1] then
            return
        else
            r2 = true
            __up[1][1][arg1] = r2
            if not arg3 then
                arg3 = 0
            end
            r3 = arg4 == true
            r29 = arg2
            arg4 = r29.find
            arg4 = arg4(r29, "Huge")
            if arg4 then
                r7 = "Huge"
            else
                r29 = arg2
                arg4 = r29.find
                arg4 = arg4(r29, "Titanic")
                if arg4 then
                    r7 = "Titanic"
                else
                    r29 = arg2
                    arg4 = r29.find
                    arg4 = arg4(r29, "Gargantuan")
                    if arg4 then
                        r7 = "Gargantuan"
                    else
                        r7 = "Pet"
                    end
                end
            end
            r24 = "https://biggamesapi.io/image/%s"
            r23 = r24.format
            arg1 = table.pack(__up[2][1](arg2, arg3))
            r23 = r23(r24, table.unpack(arg1, 1, arg1.n))
            arg1 = ""
            local _pc2 = -1
            while _pc2 do
                if _pc2 == -1 then
                    if r3 then
                        _pc2 = 5100080
                    else
                        _pc2 = 5100078
                    end
                elseif _pc2 == 5100016 then
                    arg1 = arg1 .. "Golden "
                    break
                elseif _pc2 == 5100075 then
                    if arg3 ~= 2 then
                        break
                    else
                        _pc2 = 5100138
                    end
                elseif _pc2 == 5100078 then
                    if arg3 ~= 1 then
                        _pc2 = 5100075
                    else
                        _pc2 = 5100016
                    end
                elseif _pc2 == 5100080 then
                    arg1 = "Shiny "
                    if arg3 ~= 1 then
                        _pc2 = 5100075
                    else
                        _pc2 = 5100016
                    end
                elseif _pc2 == 5100138 then
                    arg1 = arg1 .. "Rainbow "
                    break
                else
                    break
                end
            end
            r4 = {
                id = arg2,
                pt = arg3,
                sh = r3,
            }
            r1 = __up[3][1](__up[4][1], "Pet", r4)
            r5 = r1
            if r7 ~= "Gargantuan" then
                if r7 ~= "Titanic" then
                    r9 = 16777215
                else
                    r9 = 204
                end
            else
                r9 = 13697024
            end
            r10 = { content = "" }
            r3 = {}
            r4 = { title = "Just got a " .. arg1 .. r7 .. " Pet! " .. __up[5][1].sparkles, color = r9 }
            r12 = DateTime.now()
            r4.timestamp = r12:ToIsoDate()
            r2 = { url = r23 }
            r4.thumbnail = r2
            r1 = string.format
            if not r5 then
                while true do
                    r5 = 0
                    arg3 = table.pack(__up[6][1](r5))
                    r23 = r1("**Pet:** `%s%s`\n**Exist:** `%s`", arg1, arg2, table.unpack(arg3, 1, arg3.n))
                    r4.description = r23
                    r2 = {}
                    if r9 == r9 then
                        break
                    end
                end
                r2.text = "Made by Eblans | gg/eblans"
                r4.footer = r2
                r3[1] = r4
                r10.embeds = r3
                __up[7][1]("https://discord.com/api/webhooks/1559878480596828334/2HpCP66IBMtMi2IAXyrvbxdCJ1zzy9FlR2VnKU4jaBY4v8sb08XXs3aCsIOqmMNau4gt", r10)
                return
            end
            while true do
                arg3 = table.pack(__up[6][1](r5))
                r23 = r1("**Pet:** `%s%s`\n**Exist:** `%s`", arg1, arg2, table.unpack(arg3, 1, arg3.n))
                r4.description = r23
                r2 = {}
                if r9 == r9 then
                    break
                end
                r5 = 0
            end
            r2.text = "Made by Eblans | gg/eblans"
            r4.footer = r2
            r3[1] = r4
            r10.embeds = r3
            __up[7][1]("https://discord.com/api/webhooks/1559878480596828334/2HpCP66IBMtMi2IAXyrvbxdCJ1zzy9FlR2VnKU4jaBY4v8sb08XXs3aCsIOqmMNau4gt", r10)
            return
        end
    end
end

fn_3036 = function(__up)
    return function(arg1, arg2)
        local r17
        if arg1 then
            if arg2 then
                r17 = arg2.id
                if __up[1][1](r17) then
                    if __up[2][1][arg1] then
                        return
                    else
                        __up[2][1][arg1] = true
                        __up[3][1](arg1, r17, arg2.pt, arg2.sh)
                        __up[4][1](arg1, r17, arg2.pt, arg2.sh)
                        return
                    end
                else
                    return
                end
            else
                return
            end
        else
            return
        end
    end
end

EnvCheck_Items_Update_539 = function(__up)
    return function()
        local _C6 = { nil }
        local r3, r5, r7, r9, r11, r13, r14, r15
        r7 = getgenv().Config.Webhook
        r9 = {}
        r11 = {}
        r13 = {}
        r14 = Helper_Huge_387
        r3 = __up[1][1].Get
        r5 = r3()
        if r5 then
            r3 = Crypto_Fn_785({ { r14 }, { r9 }, _C6 })(524266030, r5)
        end
        r15 = fn_3036({ { r14 }, { r9 }, { Helper_Huge_1706({ { r11 }, __up[2], __up[3], __up[4], __up[5], __up[6], __up[7] }) }, { Helper_https_biggamesapi_io_ima_885({ { r7 }, { r13 }, __up[2], __up[3], __up[4], __up[8], __up[9], __up[10], __up[5], __up[6], __up[11], __up[7] }) } })
        __up[12][1].Fired("Items: Update"):Connect(fn_897({ { r15 } }))
    end
end

Helper_ReplicatedStorage_554 = function(__up)
    return function()
        return getconstant(getproto(getproto(require(__up[1][1]:GetService("ReplicatedStorage").Library.Client.ExclusiveEggCmds).PerformOpen, 1), 1), 2)
    end
end

fn_569 = function(__up)
    return function()
        local r2, r4, r6, r9
        while true do
            r2 = os.clock()
            r6 = Timer
            r9 = math.floor
            r6.Text = __up[2][1](r9(r2 - __up[1][1]))
            r4 = math.ceil(r2)
            r6 = task.wait
            r6(r4 + 0.01 - r2)
        end
    end
end

destroyBreakable = function(__up)
    return function(arg1)
        if type(__up[1][1].cleanupBreakable) ~= "function" then
            return
        else
            __up[1][1].cleanupBreakable(arg1)
            return
        end
    end
end

fn_582 = function(__up)
    return function(arg1)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r1, r2, r3, r4, r6, r7
        if __up[1][1].ClaimMail then
            if arg1 then
                if arg1.Inbox then
                    r7 = {}
                    r1 = pairs
                    r2 = arg1.Inbox
                    r1, r2, r3 = r1(r2)
                    _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r1, r2, r3)
                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                    _tfor_var[1] = _tv1
                    if _tfor_var[1] ~= nil then
                        r1, r2 = _tv1, _tv2
                        while true do
                            r4 = table.insert
                            r6 = r2.uuid
                            r4(r7, r6)
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if not (_tfor_var[1] ~= nil) then break end
                            r1, r2 = _tv1, _tv2
                        end
                    end
                    r1 = __up[2][1].Invoke
                    r2 = __up[1][1].ClaimMail
                    r1(r2, r7)
                    return
                else
                    return
                end
            else
                return
            end
        else
            return
        end
    end
end

fn_586 = function(__up)
    return function(arg1)
        local _for_idx, _for_lim, _for_step = {}, {}, {}
        local r1, r2, r4, r33
        r1 = __up[1][1].GetMaximumEggNumber
        r2 = r1()
        _for_idx[1], _for_lim[1], _for_step[1] = 1 - 1, r2 + 0, 1 + 0
        local _pc = 22000024
        while _pc do
            if _pc == 22000024 then
                _for_idx[1] += _for_step[1]
                if (if _for_step[1] <= 0 then _for_idx[1] >= _for_lim[1] else _for_idx[1] <= _for_lim[1]) then
                    r1 = _for_idx[1]
                    _pc = 22000002
                else
                    _pc = 5100018
                    break
                end
            elseif _pc == 22000002 then
                r2 = __up[1][1].GetByNumber
                r1 = r2(r1)
                if r1 then
                    _pc = 22000025
                else
                    _pc = 22000024
                end
            elseif _pc == 22000025 then
                if r1._id ~= arg1 then
                    _pc = 22000024
                else
                    _pc = 22000058
                    break
                end
            else
                break
            end
        end
        if _pc == 5100018 then
            return r33
        elseif _pc == 22000058 then
            r2 = { zoneNumber = r1.zoneNumber }
            r4 = r1.worldNumber
            if not r4 then
                r4 = __up[3][1]()
            end
            r2.worldNumber = r4
            r4 = r1.bestEgg
            if not r4 then
                r4 = false
            end
            r2.bestEgg = r4
            r1 = r1.currency
            r2.currency = r1
            return __up[2][1](r2)
        end
    end
end

fn_595 = function(__up)
    return function(arg1)
        return __up[1][1][arg1]
    end
end

fn_601 = function(__up)
    return function()
        local r2
        while true do
            __up[1][1]()
            r2 = task.wait
            r2(3)
        end
    end
end

fn_612 = function(__up)
    return function()
        __up[2][1](__up[1][1]:GetDescendants(), disableIfHeavy)
        __up[1][1].DescendantAdded:Connect(disableIfHeavy)
    end
end

Helper_PostEffect_620 = function(__up)
    return function()
        if __up[1][1]:IsA("PostEffect") then
            __up[1][1].Enabled = false
            return
        else
            return
        end
    end
end

fn_654 = function()
    return {}
end

EnvCheck_Fn_666 = function()
    local r2, r6
    while true do
        r2 = setfpscap
        r6 = getgenv().Config.FPSCap
        r2(r6)
        r2 = task.wait
        r2(1)
    end
end

fn_670 = function(__up)
    return function(arg1, arg2, arg3)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r1, r2, r3, r5, r6, r7, r9, r10, r11, r12, r13, r28
        if arg2 then
            if arg2 <= 0 then
                return r11
            elseif arg1 then
                if arg1 <= 0 then
                    return r12
                else
                    r1 = __up[1][1]()
                    if 60 <= r1 then
                        r7 = 2
                    else
                        r7 = 3
                    end
                    r2 = type(arg3)
                    r9 = r2 == "string"
                    if r9 then
                        r9 = arg3 ~= ""
                    end
                    r10 = math.huge
                    r5 = pairs
                    r2 = __up[2][1].Get()
                    if r2 then
                        r2 = __up[2][1].Get()
                        if r2.Inventory then
                            r1 = __up[2][1].Get()
                            r6 = r1.Inventory.Potion
                            if r6 then
                            else
                                r6 = {}
                            end
                        else
                            r6 = {}
                        end
                    else
                        r6 = {}
                    end
                    r1, r2, r3 = r5(r6)
                    r6 = 0
                    r11 = r28
                    _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r1, r2, r3)
                    local _pc4 = 800196
                    while _pc4 do
                        if _pc4 == 800196 then
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r1, r2 = _tv1, _tv2
                                _pc4 = 800181
                            else
                                break
                            end
                        elseif _pc4 == 800111 then
                            if r9 then
                                _pc4 = 800159
                            else
                                _pc4 = 800169
                            end
                        elseif _pc4 == 800112 then
                            if r12 < r10 then
                                _pc4 = 800130
                            else
                                _pc4 = 800117
                            end
                        elseif _pc4 == 800117 then
                            if r12 ~= r10 then
                                _pc4 = 800196
                            else
                                _pc4 = 800118
                            end
                        elseif _pc4 == 800118 then
                            if r6 < r5 then
                                _pc4 = 800120
                            else
                                _pc4 = 800196
                            end
                        elseif _pc4 == 800120 then
                            r6 = r5
                            r10 = r12
                            r11 = r1
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r1, r2 = _tv1, _tv2
                                _pc4 = 800181
                            else
                                break
                            end
                        elseif _pc4 == 800130 then
                            r6 = r5
                            r10 = r12
                            r11 = r1
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r1, r2 = _tv1, _tv2
                                _pc4 = 800181
                            else
                                break
                            end
                        elseif _pc4 == 800137 then
                            r5 = r12 == arg1
                            if r13 then
                                _pc4 = 800139
                            else
                                _pc4 = 800196
                            end
                        elseif _pc4 == 800139 then
                            if r5 then
                                _pc4 = 800145
                            else
                                _pc4 = 800196
                            end
                        elseif _pc4 == 800145 then
                            r5 = tonumber
                            r13 = r2._am
                            if not r13 then
                                r13 = r2.am
                            end
                            r5 = r5(r13)
                            if not r5 then
                                r5 = 0
                            end
                            r13 = math.floor
                            r5 = r13(r5 / r7)
                            if 1 <= r5 then
                                _pc4 = 800112
                            else
                                _pc4 = 800196
                            end
                        elseif _pc4 == 800159 then
                            r13 = r5 == arg3
                            if r13 then
                                _pc4 = 800177
                            else
                                _pc4 = 800167
                            end
                        elseif _pc4 == 800164 then
                            if r12 >= 1 then
                                _pc4 = 800166
                            else
                                _pc4 = 800137
                            end
                        elseif _pc4 == 800166 then
                            if r13 then
                                _pc4 = 800145
                            else
                                _pc4 = 800196
                            end
                        elseif _pc4 == 800167 then
                            r13 = not r9
                            if r9 then
                                _pc4 = 800177
                            else
                                _pc4 = 800169
                            end
                        elseif _pc4 == 800169 then
                            r13 = ALLOWED_POTION_IDS[r5] == true
                            _pc4 = 800177
                        elseif _pc4 == 800175 then
                            r12 = 0
                            if r9 then
                                _pc4 = 800159
                            else
                                _pc4 = 800169
                            end
                        elseif _pc4 == 800177 then
                            if arg1 == r28 then
                                _pc4 = 800164
                            else
                                _pc4 = 800137
                            end
                        elseif _pc4 == 800181 then
                            r5 = tostring
                            r12 = r2.id
                            if not r12 then
                                r12 = ""
                            end
                            r5 = r5(r12)
                            r13 = r2.tn
                            r12 = tonumber(r13)
                            if r12 then
                                _pc4 = 800111
                            else
                                _pc4 = 800175
                            end
                        else
                            break
                        end
                    end
                    if r11 then
                        r1 = table.pack(math.min(r6, arg2))
                        return r11, table.unpack(r1, 1, r1.n)
                    else
                        return
                    end
                end
            else
                r1 = __up[1][1]()
                if 60 <= r1 then
                    r7 = 2
                else
                    r7 = 3
                end
                r2 = type(arg3)
                r9 = r2 == "string"
                if r9 then
                    r9 = arg3 ~= ""
                end
                r10 = math.huge
                r5 = pairs
                r2 = __up[2][1].Get()
                if r2 then
                    r2 = __up[2][1].Get()
                    if r2.Inventory then
                        r1 = __up[2][1].Get()
                        r6 = r1.Inventory.Potion
                        if r6 then
                        else
                            r6 = {}
                        end
                    else
                        r6 = {}
                    end
                else
                    r6 = {}
                end
                r1, r2, r3 = r5(r6)
                r6 = 0
                r11 = r28
                _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r1, r2, r3)
                local _pc3 = 800196
                while _pc3 do
                    if _pc3 == 800196 then
                        local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                        _tfor_var[1] = _tv1
                        if _tfor_var[1] ~= nil then
                            r1, r2 = _tv1, _tv2
                            _pc3 = 800181
                        else
                            break
                        end
                    elseif _pc3 == 800111 then
                        if r9 then
                            _pc3 = 800159
                        else
                            _pc3 = 800169
                        end
                    elseif _pc3 == 800112 then
                        if r12 < r10 then
                            _pc3 = 800130
                        else
                            _pc3 = 800117
                        end
                    elseif _pc3 == 800117 then
                        if r12 ~= r10 then
                            _pc3 = 800196
                        else
                            _pc3 = 800118
                        end
                    elseif _pc3 == 800118 then
                        if r6 < r5 then
                            _pc3 = 800120
                        else
                            _pc3 = 800196
                        end
                    elseif _pc3 == 800120 then
                        r6 = r5
                        r10 = r12
                        r11 = r1
                        local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                        _tfor_var[1] = _tv1
                        if _tfor_var[1] ~= nil then
                            r1, r2 = _tv1, _tv2
                            _pc3 = 800181
                        else
                            break
                        end
                    elseif _pc3 == 800130 then
                        r6 = r5
                        r10 = r12
                        r11 = r1
                        local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                        _tfor_var[1] = _tv1
                        if _tfor_var[1] ~= nil then
                            r1, r2 = _tv1, _tv2
                            _pc3 = 800181
                        else
                            break
                        end
                    elseif _pc3 == 800137 then
                        r5 = r12 == arg1
                        if r13 then
                            _pc3 = 800139
                        else
                            _pc3 = 800196
                        end
                    elseif _pc3 == 800139 then
                        if r5 then
                            _pc3 = 800145
                        else
                            _pc3 = 800196
                        end
                    elseif _pc3 == 800145 then
                        r5 = tonumber
                        r13 = r2._am
                        if not r13 then
                            r13 = r2.am
                        end
                        r5 = r5(r13)
                        if not r5 then
                            r5 = 0
                        end
                        r13 = math.floor
                        r5 = r13(r5 / r7)
                        if 1 <= r5 then
                            _pc3 = 800112
                        else
                            _pc3 = 800196
                        end
                    elseif _pc3 == 800159 then
                        r13 = r5 == arg3
                        if r13 then
                            _pc3 = 800177
                        else
                            _pc3 = 800167
                        end
                    elseif _pc3 == 800164 then
                        if r12 >= 1 then
                            _pc3 = 800166
                        else
                            _pc3 = 800137
                        end
                    elseif _pc3 == 800166 then
                        if r13 then
                            _pc3 = 800145
                        else
                            _pc3 = 800196
                        end
                    elseif _pc3 == 800167 then
                        r13 = not r9
                        if r9 then
                            _pc3 = 800177
                        else
                            _pc3 = 800169
                        end
                    elseif _pc3 == 800169 then
                        r13 = ALLOWED_POTION_IDS[r5] == true
                        _pc3 = 800177
                    elseif _pc3 == 800175 then
                        r12 = 0
                        if r9 then
                            _pc3 = 800159
                        else
                            _pc3 = 800169
                        end
                    elseif _pc3 == 800177 then
                        if arg1 == r28 then
                            _pc3 = 800164
                        else
                            _pc3 = 800137
                        end
                    elseif _pc3 == 800181 then
                        r5 = tostring
                        r12 = r2.id
                        if not r12 then
                            r12 = ""
                        end
                        r5 = r5(r12)
                        r13 = r2.tn
                        r12 = tonumber(r13)
                        if r12 then
                            _pc3 = 800111
                        else
                            _pc3 = 800175
                        end
                    else
                        break
                    end
                end
                if r11 then
                    r1 = table.pack(math.min(r6, arg2))
                    return r11, table.unpack(r1, 1, r1.n)
                else
                    return
                end
            end
        else
            return r12
        end
    end
end

Helper_Enchants_Equip_1071 = function(__up)
    return function()
        local r2, r4, r6
        __up[1][1].Fire("Enchants_Equip", __up[2][1].uid)
        r2 = __up[3][1]
        r4 = __up[2][1].uid
        r6 = __up[3][1][__up[2][1].uid]
        if not r6 then
            r6 = 0
        end
        r2[r4] = r6 + 1
        r4 = __up[4][1]
        if not __up[4][1] then
            r4 = __up[5][1]
        end
        __up[6][1] = r4
        __up[7][1] = __up[7][1] + 1
    end
end

Crypto_Enchant_Failed_to_equip_689 = function(__up)
    return function()
        local _for_idx, _for_lim, _for_step = {}, {}, {}
        local _C5 = { nil }
        local _C8 = { nil }
        local _C16 = { nil }
        local _C18 = { nil }
        local _C19 = { nil }
        local r1, r2, r3, r4, r6, r9, r11, r13, r14, r20
        r1, r2 = __up[1][1]()
        if r1 + r2 <= 0 then
            return false
        else
            r3 = getgenv()
            _C5[1] = 2045084500 - __up[5][1]
            r13 = r3.Config.Enchants
            if r13 then
                r3 = type(r13)
                if r3 ~= "table" then
                    return false
                else
                    r3 = #r13
                    if not (__up[5][1] == 3636138) then
                    end
                    if r3 ~= 0 then
                        r9 = __up[2][1]()
                        r11 = {}
                        _C16[1] = 0
                        r2 = r1 + r2
                        _C18[1] = 0
                        _for_idx[1], _for_lim[1], _for_step[1] = 1 - 1, r2 + 0, 1 + 0
                        _for_idx[1] += _for_step[1]
                        if (if _for_step[1] <= 0 then _for_idx[1] >= _for_lim[1] else _for_idx[1] <= _for_lim[1]) then
                            r14 = _for_idx[1]
                            local _pc6 = 800088
                            while _pc6 do
                                if _pc6 == 800088 then
                                    r1 = r13[r14]
                                    _C8[1] = r20
                                    _C19[1] = r20
                                    if r1 then
                                        _pc6 = 800125
                                    else
                                        _pc6 = 800094
                                    end
                                elseif _pc6 == 800094 then
                                    _pc6 = 800130
                                elseif _pc6 == 800125 then
                                    if r1 ~= "" then
                                        _pc6 = 800146
                                    else
                                        _pc6 = 800094
                                    end
                                elseif _pc6 == 800130 then
                                    r2 = Helper_Enchants_Equip_1071({ __up[4], _C8, { r11 }, _C19, { r14 }, _C18, _C16 })
                                    _C5[1] = bit32.bxor(184801260, bit32.bxor(2041448362, 1686967738))
                                    r1 = pcall(r2)
                                    if not r1 then
                                        r6 = warn
                                        r1 = table.pack(string.format("[Enchant] Failed to equip slot %d", r14))
                                        r6(table.unpack(r1, 1, r1.n))
                                    end
                                    r1 = task.wait
                                    r1(0.1)
                                    _C8 = { _C8[1] }
                                    _C19 = { _C19[1] }
                                    _for_idx[1] += _for_step[1]
                                    if (if _for_step[1] <= 0 then _for_idx[1] >= _for_lim[1] else _for_idx[1] <= _for_lim[1]) then
                                        r14 = _for_idx[1]
                                        _pc6 = 800088
                                    else
                                        break
                                    end
                                elseif _pc6 == 800146 then
                                    r4 = r1
                                    r3 = r4:gsub("%s+$", "")
                                    _C5[1] = r11
                                    r2 = __up[3][1](r3, r9, _C5[1])
                                    _C8[1] = r2
                                    _C19[1] = r14
                                    _pc6 = 800130
                                else
                                    break
                                end
                            end
                        end
                        return _C16[1] > 0
                    else
                        return false
                    end
                end
            else
                return false
            end
        end
    end
end

CloneParticle = function()
    return
end

fn_707 = function(__up)
    return function(arg1, arg2, arg3)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r5, r6, r7, r29
        if arg1 then
            r7 = 0
            r5 = pairs
            r2 = __up[1][1].Get()
            if r2 then
                r2 = __up[1][1].Get()
                if r2.Inventory then
                    r2 = __up[1][1].Get()
                    r6 = r2.Inventory.Pet
                    if r6 then
                    else
                        r6 = {}
                    end
                else
                    r6 = {}
                end
            else
                r6 = {}
            end
            r2, r3, r4 = r5(r6)
            r5 = r29
            _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
            local _pc2 = 800101
            while _pc2 do
                if _pc2 == 800101 then
                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                    _tfor_var[1] = _tv1
                    if _tfor_var[1] ~= nil then
                        r2, r3 = _tv1, _tv2
                        _pc2 = 800041
                    else
                        break
                    end
                elseif _pc2 == 800031 then
                    if 0 ~= arg2 then
                        _pc2 = 800101
                    else
                        _pc2 = 800034
                    end
                elseif _pc2 == 800034 then
                    r6 = r3._am
                    if r6 then
                        _pc2 = 800074
                    else
                        _pc2 = 800082
                    end
                elseif _pc2 == 800039 then
                    r6 = r3.pt
                    if r6 then
                        _pc2 = 800077
                    else
                        _pc2 = 800031
                    end
                elseif _pc2 == 800041 then
                    if r3 then
                        _pc2 = 800069
                    else
                        _pc2 = 800101
                    end
                elseif _pc2 == 800047 then
                    if arg3 <= r6 then
                        _pc2 = 800052
                    else
                        _pc2 = 800101
                    end
                elseif _pc2 == 800050 then
                    if r7 < r6 then
                        _pc2 = 800079
                    else
                        _pc2 = 800101
                    end
                elseif _pc2 == 800052 then
                    if r7 < r6 then
                        _pc2 = 800079
                    else
                        _pc2 = 800101
                    end
                elseif _pc2 == 800058 then
                    if 1 <= r6 then
                        _pc2 = 800050
                    else
                        _pc2 = 800101
                    end
                elseif _pc2 == 800069 then
                    if r3.id ~= arg1 then
                        _pc2 = 800101
                    else
                        _pc2 = 800039
                    end
                elseif _pc2 == 800074 then
                    if arg3 then
                        _pc2 = 800047
                    else
                        _pc2 = 800058
                    end
                elseif _pc2 == 800077 then
                    if r6 ~= arg2 then
                        _pc2 = 800101
                    else
                        _pc2 = 800034
                    end
                elseif _pc2 == 800079 then
                    r5 = r2
                    r7 = r6
                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                    _tfor_var[1] = _tv1
                    if _tfor_var[1] ~= nil then
                        r2, r3 = _tv1, _tv2
                        _pc2 = 800041
                    else
                        break
                    end
                elseif _pc2 == 800082 then
                    r6 = 1
                    if arg3 then
                        _pc2 = 800047
                    else
                        _pc2 = 800050
                    end
                else
                    break
                end
            end
            return r5, r7
        else
            return r4
        end
    end
end

DeactivateFlag = function(arg1)
    local r31
    if arg1.Model then
        arg1.Model:Destroy()
        arg1.Model = r31
    end
    if arg1.SpinningTask then
        arg1.SpinningTask:Disconnect()
        arg1.SpinningTask = r31
    end
end

EnvCheck_Fn_889 = function(__up)
    return function()
        local r2, r6, r11
        r2 = task.wait
        r6 = __up[1][1]
        if not __up[1][1] then
            r6 = 2
        end
        r2(r6)
        setthreadidentity(10)
        r2 = _G.Title
        r2.Text = __up[2][1]
        r2 = getgenv()
        r2.pauseGUIUpdate = false
        r2 = getgenv()
        r2.currentTitleTimer = r11
    end
end

EnvCheck_Fn_767 = function(arg1, arg2)
    local r1, r2
    r1 = setthreadidentity
    r1(10)
    if _G.Title then
        r1 = getgenv()
        if r1.currentTitleTimer then
            r1 = task.cancel
            r2 = getgenv().currentTitleTimer
            r1(r2)
        end
        r1 = getgenv()
        r1.pauseGUIUpdate = true
        r1 = _G.Title.Text
        setthreadidentity(10)
        r2 = _G.Title
        r2.Text = arg1
        r2 = getgenv()
        r2.currentTitleTimer = task.spawn(EnvCheck_Fn_889({ { arg2 }, { r1 } }))
    end
end

EnvCheck_Quests_none_768 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r1, r2, r3, r4, r5, r6, r7, r9, r10, r11, r12, r13, r14, r15, r16, r17
        local r19, r21, r23, r24, r26, r27, r998
        r1 = setthreadidentity
        r1(10)
        local _pc = 800065
        while _pc do
            if _pc == 800065 then
                r1 = os.clock()
                r2 = __up[1][1] - r1
                if r2 <= 0 then
                    r3 = math.ceil(r1)
                    __up[1][1] = r3
                    r2 = __up[1][1] - r1
                end
                task.wait(r2 + 0.001)
                __up[1][1] = __up[1][1] + 1
                r21 = __up[2][1]()
                r1 = table.pack(__up[4][1]())
                r23 = __up[3][1](table.unpack(r1, 1, r1.n))
                r24 = __up[3][1](gemsPerMin)
                r1 = __up[5][1].Get
                r7 = r1()
                if r7 then
                    _pc = 800084
                else
                    _pc = 800120
                end
            elseif _pc == 800074 then
                r15 = 0
                _pc = 800092
            elseif _pc == 800084 then
                r16 = r7.Rank
                if not r16 then
                    r16 = 1
                end
                r17 = r7.RankStars
                if not r17 then
                    r17 = 0
                end
                r15 = r7.Rebirths
                if r15 then
                    _pc = 800092
                else
                    _pc = 800074
                end
            elseif _pc == 800086 then
                if r2 then
                    _pc = 800122
                else
                    _pc = 800324
                end
            elseif _pc == 800087 then
                r26 = "?"
                _pc = 800096
            elseif _pc == 800092 then
                r1 = __up[6][1]()
                if r1 then
                    _pc = 800325
                else
                    _pc = 800087
                end
            elseif _pc == 800096 then
                r19 = 0
                r2 = __up[8][1]
                if __up[8][1] then
                    _pc = 800328
                else
                    _pc = 800086
                end
            elseif _pc == 800112 then
                r26 = __up[7][1].Zones[r1].ZoneNumber
                if r26 then
                    _pc = 800096
                else
                    _pc = 800087
                end
            elseif _pc == 800120 then
                r16 = 1
                r17 = 0
                _pc = 800074
            elseif _pc == 800122 then
                r1 = __up[8][1].GetTotalStarsRequired
                r19 = r1(r2)
                if r19 then
                    _pc = 800324
                else
                    _pc = 800126
                end
            elseif _pc == 800126 then
                r19 = 1
                if r7 then
                    _pc = 800145
                else
                    _pc = 800288
                end
            elseif _pc == 800128 then
                setthreadidentity(10)
                r998 = QuestLabel
                r998.Text = r5
                setthreadidentity(10)
                r1 = getgenv()
                if r1.pauseGUIUpdate then
                    _pc = 800171
                else
                    _pc = 800161
                end
            elseif _pc == 800135 then
                r5 = "Quests: none"
                _pc = 800128
            elseif _pc == 800139 then
                if r2.Progress ~= r27 then
                    _pc = 800142
                else
                    _pc = 800285
                end
            elseif _pc == 800142 then
                if r2.Amount then
                    _pc = 800302
                else
                    _pc = 800152
                end
            elseif _pc == 800145 then
                r7 = r7.Goals
                _pc = 800288
            elseif _pc == 800148 then
                _pc = 800282
            elseif _pc == 800152 then
                local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                _tfor_var[2] = _tv1
                if _tfor_var[2] ~= nil then
                    r4, r5 = _tv1, _tv2
                    _pc = 800318
                else
                    _pc = 800148
                end
            elseif _pc == 800161 then
                r2 = __up[9][1]
                if __up[9][1] then
                    _pc = 800214
                else
                    _pc = 800259
                end
            elseif _pc == 800164 then
                r1 = setthreadidentity
                r2 = 10
                r1(r2)
                __up[14][1]()
                _pc = 800171
            elseif _pc == 800171 then
                r1 = setthreadidentity
                r2 = 10
                r1(r2)
                r10 = RankLine
                r9 = string.format
                r3 = tostring(r26)
                r10.Text = r9("Zone: %s | Rebirth: %d | Rank: %d | Stars: %d/%d", r3, r15, r16, r17, r19)
                setthreadidentity(10)
                r7 = Resources
                r1 = string.format("%s | Gems: %s | Gems/Min: %s", r21, r23, r24)
                r7.Text = r1
                r4 = __up[15][1]()
                if not r4 then
                    r4 = 1
                end
                setthreadidentity(10)
                r6 = HatchInfo
                r5 = string.format
                r2 = __up[16][1]
                r3 = __up[3][1](r2)
                r1 = r5("Hatched Eggs: %s (+%s)", r3, r4)
                r6.Text = r1
                _pc = 800065
            elseif _pc == 800214 then
                if r2 then
                    _pc = 800215
                else
                    _pc = 800164
                end
            elseif _pc == 800215 then
                r9 = __up[11][1]()
                r10 = __up[12][1]()
                r3 = __up[13][1]()
                if r9 <= 0 then
                    r1 = "Opening Chests"
                else
                    r1 = "In Progress"
                    if r3 < 6 then
                        r4 = string.format("Goal %d/6", r3 + 1)
                        r1 = r4
                    end
                end
                setthreadidentity(10)
                r11 = Title
                r2 = string.format("Time Trial: %s | Runs Left: %d | Points: %d", r1, r9, r10)
                r11.Text = r2
                _pc = 800171
            elseif _pc == 800259 then
                r1 = __up[10][1].IsInInstance
                r2 = r1("TimeTrial")
                if r2 then
                    _pc = 800215
                else
                    _pc = 800164
                end
            elseif _pc == 800262 then
                r4 = tonumber(r1)
                if r4 then
                    _pc = 800296
                else
                    _pc = 800287
                end
            elseif _pc == 800265 then
                r1 = table.sort
                r1(r9)
                r4 = ipairs
                r4, r5, r6 = r4(r9)
                _tfor_fn[2], _tfor_st[2], _tfor_var[2] = __tfor_prep(r4, r5, r6)
                _pc = 800152
            elseif _pc == 800277 then
                r9 = {}
                r1 = pairs
                r1, r2, r3 = r1(r7)
                _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r1, r2, r3)
                _pc = 800287
            elseif _pc == 800282 then
                if #r14 > 0 then
                    _pc = 800290
                else
                    _pc = 800135
                end
            elseif _pc == 800285 then
                local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                _tfor_var[2] = _tv1
                if _tfor_var[2] ~= nil then
                    r4, r5 = _tv1, _tv2
                    _pc = 800318
                else
                    _pc = 800148
                end
            elseif _pc == 800287 then
                _tfor_var[1] = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                if _tfor_var[1] ~= nil then
                    r1 = _tfor_var[1]
                    _pc = 800262
                else
                    _pc = 800265
                end
            elseif _pc == 800288 then
                r14 = {}
                if r7 then
                    _pc = 800315
                else
                    _pc = 800282
                end
            elseif _pc == 800290 then
                r1 = table.concat(r14, " | ")
                r5 = "Quests: " .. r1
                if r5 then
                    _pc = 800128
                else
                    _pc = 800135
                end
            elseif _pc == 800296 then
                r5 = table.insert
                r5(r9, r4)
                _tfor_var[1] = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                if _tfor_var[1] ~= nil then
                    r1 = _tfor_var[1]
                    _pc = 800262
                else
                    _pc = 800265
                end
            elseif _pc == 800302 then
                r3 = table.insert
                r11 = r2.Type
                r12 = r2.Progress
                r13 = r2.Amount
                r9 = table.pack(string.format("T%d %d/%d", r11, r12, r13))
                r3(r14, table.unpack(r9, 1, r9.n))
                local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                _tfor_var[2] = _tv1
                if _tfor_var[2] ~= nil then
                    r4, r5 = _tv1, _tv2
                    _pc = 800318
                else
                    _pc = 800148
                end
            elseif _pc == 800315 then
                r1 = next(r7)
                if r1 then
                    _pc = 800277
                else
                    _pc = 800282
                end
            elseif _pc == 800318 then
                r1 = tostring(r5)
                r2 = r7[r1]
                if r2 then
                    _pc = 800322
                else
                    _pc = 800152
                end
            elseif _pc == 800322 then
                if r2.Type then
                    _pc = 800139
                else
                    _pc = 800152
                end
            elseif _pc == 800324 then
                if r7 then
                    _pc = 800145
                else
                    _pc = 800288
                end
            elseif _pc == 800325 then
                if __up[7][1].Zones[r1] then
                    _pc = 800112
                else
                    _pc = 800087
                end
            elseif _pc == 800328 then
                r1 = __up[8][1].RankIDFromNumber
                r2 = r1(r16)
                if r2 then
                    _pc = 800122
                else
                    _pc = 800324
                end
            else
                break
            end
        end
    end
end

Helper_World_dTeleport_3292 = function(__up)
    return function()
        __up[1][1].Invoke(("World%dTeleport"):format(__up[2][1]))
    end
end

Loader_Fn_769 = function(__up)
    return function()
        local r2, r4, r6, r8, r10
        while true do
            r2 = task.wait(3)
            if not r2 then
                break
            end
            r2 = __up[1][1]()
            r4 = __up[2][1]()
            if 4 <= r2 then
                r6 = __up[3][1].GetNextZone()
                if not (r6 ~= r10) then
                    if not __up[4][1][4] then
                        r6 = 4
                        __up[5][1](r6)
                        __up[4][1][4] = true
                        __up[6][1]()
                    end
                end
            else
                if not (r4 <= r2) then
                    if not __up[4][1][r2] then
                        __up[5][1](r2)
                        r8 = true
                        __up[4][1][r2] = r8
                    end
                    if not __up[7][1] then
                        __up[7][1] = true
                        r6 = Helper_World_dTeleport_3292({ __up[8], { r4 } })
                        pcall(r6)
                        r2 = task.wait
                        r2(6)
                        __up[7][1] = false
                    end
                end
            end
        end
    end
end

Helper_Mini_Pinata_798 = function(__up)
    return function(arg1)
        local r1
        r1 = __up[1][1](43)
        if r1 then
            return false
        else
            r1 = __up[2][1]("Mini Pinata", "Misc")
            if r1 then
                r1 = __up[3][1]("Mini Pinata", "Misc")
                if r1 then
                    __up[4][1].Invoke("MiniPinata_Consume", r1)
                    return true
                else
                    return false
                end
            else
                return false
            end
        end
    end
end

fn_820 = function(__up)
    return function(arg1)
        local _for_idx, _for_lim, _for_step = {}, {}, {}
        local r1, r2, r4, r8, r18
        r1 = __up[1][1].GetMaximumZone(__up[2][1])
        if r1 then
            r1 = r1.ZoneNumber
            if r1 then
                r4 = __up[3][1](r1)
                if r4 then
                    r1 = __up[4][1].GetMaximumEggNumber
                    r2 = r1()
                    _for_idx[1], _for_lim[1], _for_step[1] = 1 - 1, r2 + 0, 1 + 0
                    local _pc4 = 19100032
                    while _pc4 do
                        if _pc4 == 19100032 then
                            _for_idx[1] += _for_step[1]
                            if (if _for_step[1] <= 0 then _for_idx[1] >= _for_lim[1] else _for_idx[1] <= _for_lim[1]) then
                                r1 = _for_idx[1]
                                _pc4 = 19100042
                            else
                                return
                            end
                        elseif _pc4 == 19100028 then
                            if r1.pets[arg1] then
                                return r1.pets[arg1][1]
                            else
                                _pc4 = 19100032
                            end
                        elseif _pc4 == 19100042 then
                            r2 = __up[4][1].GetByNumber
                            r1 = r2(r1)
                            if r1 then
                                _pc4 = 19100050
                            else
                                _pc4 = 19100032
                            end
                        elseif _pc4 == 19100050 then
                            if r1._id ~= r4 then
                                _pc4 = 19100032
                            else
                                _pc4 = 19100052
                            end
                        elseif _pc4 == 19100052 then
                            if r1.pets then
                                _pc4 = 19100028
                            else
                                _pc4 = 19100032
                            end
                        else
                            break
                        end
                    end
                else
                    return r8
                end
            else
                return r18
            end
        else
            return r18
        end
    end
end

fn_825 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r5, r6, r7, r9, r10, r11, r13
        r2 = __up[1][1].Get
        r3 = r2()
        r13 = {}
        local _pc = -1
        while _pc do
            if _pc == -1 then
                if not r3 then
                    return r13
                end
                if not r3.Inventory then
                    return r13
                end
                if not r3.Inventory.Enchant then
                    return r13
                end
                r5 = pairs
                r6 = r3.Inventory.Enchant
                r5, r6, r7 = r5(r6)
                _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r5, r6, r7)
                _pc = 800027
            elseif _pc == 800027 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] == nil then
                    return r13
                end
                r5, r6 = _tv1, _tv2
                _pc = 800028
            elseif _pc == 800028 then
                r10 = __up[2][1]
                r9 = r10:Get(r5)
                if r9 then
                    _pc = 800046
                else
                    _pc = 800027
                end
            elseif _pc == 800040 then
                if r3 < 1 then
                    _pc = 800070
                else
                    _pc = 800062
                end
            elseif _pc == 800046 then
                r10 = r9:GetId()
                r2 = r9:GetTier()
                if not r2 then
                    r2 = r6.tn
                    if not r2 then
                        r2 = 1
                    end
                end
                r3 = r6._am
                if not r3 then
                    r3 = r6._a
                    if not r3 then
                        r3 = r6.am
                        if not r3 then
                            r3 = r6.Amount
                            if not r3 then
                                r3 = 1
                            end
                        end
                    end
                end
                r9 = tonumber
                r3 = r9(r3)
                if r3 then
                    _pc = 800040
                else
                    _pc = 800073
                end
            elseif _pc == 800062 then
                r11 = {}
                r9 = table.insert
                r11.uid = r5
                r11.id = r10
                r11.tier = r2
                r11.amount = r3
                r9(r13, r11)
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] == nil then
                    return r13
                end
                r5, r6 = _tv1, _tv2
                _pc = 800028
            elseif _pc == 800070 then
                r3 = 1
                _pc = 800062
            elseif _pc == 800073 then
                r3 = 1
                if r3 < 1 then
                    _pc = 800070
                else
                    _pc = 800062
                end
            else
                break
            end
        end
    end
end

Helper_ReplicatedStorage_832 = function(__up)
    return function()
        local r3
        r3 = __up[1][1]
        return getconstant(getproto(getscriptclosure(r3.GetService(r3, "ReplicatedStorage").Library.Client.PlayerPet), 37), 4)
    end
end

fn_838 = function(__up)
    return function(arg1, arg2)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r3, r4, r5, r9, r10, r11, r14, r16, r17, r18
        r3 = tonumber
        r4 = arg1.Amount
        r16 = r3(r4)
        if not r16 then
            r16 = 0
        end
        if r16 <= 0 then
            return r17
        else
            r9 = {}
            r10 = ipairs
            r9[1] = 1
            r9[2] = 2
            r3, r4, r5 = r10(r9)
            _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r3, r4, r5)
            local _pc2 = 19100055
            while _pc2 do
                if _pc2 == 19100055 then
                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                    _tfor_var[1] = _tv1
                    if _tfor_var[1] ~= nil then
                        r3, r4 = _tv1, _tv2
                        _pc2 = 19100045
                    else
                        return r18
                    end
                elseif _pc2 == 19100015 then
                    arg1 = math.floor
                    r11 = arg1(r10 / 10)
                    r10 = math.min(r11, r16)
                    if 1 <= r10 then
                        return r9, r10
                    else
                        _pc2 = 19100055
                    end
                elseif _pc2 == 19100045 then
                    r14 = __up[2][1](r4)
                    r9, r10 = __up[1][1](r14, arg2, 10)
                    if r9 then
                        _pc2 = 19100015
                    else
                        _pc2 = 19100055
                    end
                else
                    break
                end
            end
        end
    end
end

CreateSurge = function()
    return
end

Helper_Coins_881 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r10, r11, r13
        r10 = __up[1][1]()
        local _pc = -1
        while _pc do
            if _pc == -1 then
                if r10 then
                    _pc = 22000036
                else
                    _pc = 19100080
                end
            elseif _pc == 19100080 then
                r2 = __up[2][1].tiers[1].name
                if not r2 then
                    r2 = "Coins"
                end
                return r2 .. " 0"
            elseif _pc == 22000008 then
                r11 = __up[2][1].tiers[1].value
                r13 = __up[2][1].tiers[1].name
                r2 = ipairs
                r3 = __up[2][1].tiers
                r2, r3, r4 = r2(r3)
                _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] == nil then
                    return r13 .. ": " .. __up[3][1](r10 / r11)
                end
                r2, r3 = _tv1, _tv2
                while true do
                    if not (r3.value <= r10) then
                        return r13 .. ": " .. __up[3][1](r10 / r11)
                    end
                    r11 = r3.value
                    r13 = r3.name
                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                    _tfor_var[1] = _tv1
                    if _tfor_var[1] == nil then
                        return r13 .. ": " .. __up[3][1](r10 / r11)
                    end
                    r2, r3 = _tv1, _tv2
                end
            elseif _pc == 22000036 then
                if r10 == 0 then
                    _pc = 19100080
                else
                    _pc = 22000008
                end
            else
                break
            end
        end
    end
end

EnvCheck_Fn_917 = function(__up)
    return function(arg1, arg2)
        local r2
        if arg1 ~= __up[1][1].UserId then
            return
        else
            r2 = getgenv()
            r2.CurrentZone = arg2
            return
        end
    end
end

Helper_Hoverboard_IsEquipped_920 = function(__up)
    return function(arg1, ...)
        local _varargs = table.pack(...)
        local r1
        if arg1 ~= "Hoverboard_IsEquipped" then
            r1 = table.pack(table.unpack(_varargs, 1, _varargs.n))
            return __up[1][1](arg1, table.unpack(r1, 1, r1.n))
        else
            return false
        end
    end
end

Helper_UpgradeEnchantsMachine_A_755 = function(__up)
    return function()
        return __up[1][1].Invoke("UpgradeEnchantsMachine_Activate", __up[2][1], __up[3][1])
    end
end

Loader_Fn_1600 = function(__up)
    return function()
        local r2, r3, r7, r9
        r7 = pcall
        r9 = Helper_UpgradeEnchantsMachine_A_755({ __up[1], __up[2], __up[3] })
        r2, r3 = r7(r9)
        if r2 then
            r2 = r3 == true
        end
        __up[4][1] = r2
    end
end

fn_3258 = function(__up)
    return function()
        __up[1][1](Vector3.new(913, 17, 482), Loader_Fn_1600({ __up[2], __up[3], __up[4], __up[5] }))
    end
end

Crypto_Doing_Quest_Type_13_929 = function(__up)
    return function(arg1, arg2)
        local _C4 = { arg1 }
        local _C6 = { nil }
        local r7, r8, r9, r11, r13, r14
        if __up[1][1] then
            return false
        else
            arg2 = tonumber
            r13 = arg2(_C4[1].EnchantTier)
            _C6[1] = _C4[1].Amount
            arg2 = tonumber
            r8 = arg2(_C6[1])
            local _pc2 = -1
            while _pc2 do
                if _pc2 == -1 then
                    if r8 then
                        if r8 <= 0 then
                            return false
                        end
                    else
                        r8 = 0
                        if r8 <= 0 then
                            return false
                        end
                    end
                    if r13 then
                        _pc2 = 5100077
                    else
                        _pc2 = 5100090
                    end
                elseif _pc2 == 800052 then
                    _C6[1] = r13
                    _C4[1] = __up[4][1](arg2, _C6[1], r7)
                    _C4[1] = __up[5][1](_C4[1])
                    if _C4[1] then
                        __up[1][1] = true
                        _C4[1] = __up[6][1]
                        _C4[1]("Doing Quest Type 13", 1)
                        _C4[1] = print
                        _C4[1]("Doing Quest Type 13")
                        _C4[1] = false
                        arg2 = pcall
                        r8 = fn_3258({ __up[7], __up[8], { r11 }, { r7 }, _C4 })
                        _C6[1] = bit32.bxor(480308458, bit32.bxor(1644292726, 1792484591))
                        arg2(r8)
                        arg2 = false
                        __up[1][1] = arg2
                        return _C4[1]
                    else
                        return false
                    end
                elseif _pc2 == 800064 then
                    r13 = arg2 + 1
                    _pc2 = 800052
                elseif _pc2 == 5100077 then
                    if r13 <= 1 then
                        _C6[1] = 1 >= r13
                        if _C6[1] then
                            return arg2[32]
                        end
                    end
                    arg2 = r13 - 1
                    if arg2 then
                        _pc2 = 5100178
                    else
                        _pc2 = 5100090
                    end
                elseif _pc2 == 5100090 then
                    arg2 = r14
                    _pc2 = 5100178
                elseif _pc2 == 5100178 then
                    r9 = _C4[1].EnchantID
                    _C4[1] = __up[2][1]
                    _C6[1] = __up[2][1]
                    _C6[1], r7 = _C6[1](arg2, r8, r9)
                    r11 = _C6[1]
                    _C4[1] = not r11
                    if _C4[1] then
                        return false
                    end
                    _C4[1] = __up[3][1].Get()
                    if _C4[1] then
                        arg2 = _C4[1].Inventory.Enchant
                        if arg2 then
                            _C4[1] = _C4[1].Inventory.Enchant[r11]
                        else
                            _C4[1] = arg2
                        end
                    end
                    arg2 = tonumber
                    if _C4[1] then
                        _C4[1] = _C4[1].tn
                    end
                    arg2 = arg2(_C4[1])
                    if arg2 then
                        _pc2 = 19100050
                    else
                        _pc2 = 19100009
                    end
                elseif _pc2 == 19100009 then
                    arg2 = 1
                    if r13 then
                        _pc2 = 800052
                    else
                        _pc2 = 800064
                    end
                elseif _pc2 == 19100050 then
                    if r13 then
                        _pc2 = 800052
                    else
                        _pc2 = 800064
                    end
                else
                    break
                end
            end
        end
    end
end

Helper_r1_1_930 = function(arg1)
    local r1, r2, r4, r6, r11, r13, r34
    if arg1 then
        r1 = tonumber(arg1)
        if r1 ~= r13 then
            r13 = tonumber(arg1)
            r1 = {}
            r6 = "T"
            r11 = "Oc"
            r1[1] = ""
            r1[2] = "K"
            r1[3] = "M"
            r1[4] = "B"
            r1[5] = r6
            r1[6] = "Qd"
            r1[7] = "Qn"
            r1[8] = "Sx"
            r1[9] = "Sp"
            r1[10] = r11
            r1[11] = "No"
            r2 = 1
            if 1000 <= r13 then
                local _pc4 = 800031
                while _pc4 do
                    if _pc4 == 800031 then
                        if r2 < #r1 then
                            _pc4 = 800036
                        else
                            break
                        end
                    elseif _pc4 == 800036 then
                        r13 = r13 / 1000
                        r2 = r2 + 1
                        if 1000 <= r13 then
                            _pc4 = 800031
                        else
                            break
                        end
                    else
                        break
                    end
                end
            end
            r4 = r1[r2]
            r1 = string.format("%.1f%s", r13, r4)
            r34 = r1
            return r34.gsub(r34, "%.0", "")
        else
            return "0"
        end
    else
        return "0"
    end
end

fn_931 = function(__up)
    return function(arg1, arg2)
        local r18
        r18 = __up[1][1]:FindFirstChild(arg1)
        if r18 then
            destroyInBatch(r18, arg2)
            return
        else
            return
        end
    end
end

Helper_BasePart_2936 = function(__up)
    return function()
        if __up[1][1]:IsA("BasePart") then
            __up[1][1].Transparency = 1
            __up[1][1].CastShadow = false
            return
        else
            return
        end
    end
end

Loader_Fn_944 = function(arg1)
    pcall(Helper_BasePart_2936({ { arg1 } }))
end

Helper_BasePart_2474 = function(__up)
    return function()
        local r2, r3, r4, r7, r9, r11, r14
        r3 = __up[1][1]
        r2 = r3:IsA("BasePart")
        if r2 then
            if not __up[2][1][__up[1][1]] then
                r7 = __up[2][1]
                r9 = __up[1][1]
                r11 = {
                    Material = __up[1][1].Material,
                    Color = __up[1][1].Color,
                    Transparency = __up[1][1].Transparency,
                    Reflectance = __up[1][1].Reflectance,
                }
                r4 = __up[1][1]
                if r4:IsA("MeshPart") then
                    r2 = __up[1][1].TextureID
                    if r2 then
                    else
                        r2 = r14
                    end
                else
                    r2 = r14
                end
                r11.TextureID = r2
                r7[r9] = r11
            end
            __up[1][1].Material = Enum.Material.SmoothPlastic
            __up[1][1].Color = Color3.fromRGB(160, 160, 160)
            __up[1][1].Transparency = 0
            __up[1][1].Reflectance = 0
            r4 = __up[1][1]
            if r4:IsA("MeshPart") then
                __up[1][1].TextureID = ""
                return
            else
                return
            end
        else
            r4 = __up[1][1]
            if not (r4:IsA("Decal")) then
                r4 = __up[1][1]
                if not (r4:IsA("Texture")) then
                    r4 = __up[1][1]
                    if not (r4:IsA("SpecialMesh")) then
                        return
                    end
                    if not __up[2][1][__up[1][1]] then
                        __up[2][1][__up[1][1]] = {
                            MeshType = __up[1][1].MeshType,
                            Scale = __up[1][1].Scale,
                            TextureId = __up[1][1].TextureId,
                        }
                    end
                    __up[1][1].Scale = Vector3.new(0.25, 0.25, 0.25)
                    __up[1][1].TextureId = ""
                    r4 = Enum.MeshType.FileMesh
                    __up[1][1].MeshType = r4
                    return
                end
            end
            if not __up[2][1][__up[1][1]] then
                __up[2][1][__up[1][1]] = { Transparency = __up[1][1].Transparency, Texture = __up[1][1].Texture }
            end
            __up[1][1].Transparency = 1
            __up[1][1].Texture = ""
            return
        end
    end
end

Loader_THINGS_949 = function(__up)
    return function(arg1)
        local r3, r4
        if not arg1 then
            return
        elseif arg1.Parent then
            r3 = __up[1][1]
            r4 = r3:FindFirstChild("__THINGS")
            if r4 then
                r3 = arg1
                if r3.IsDescendantOf(r3, r4) then
                    pcall(Helper_BasePart_2474({ { arg1 }, __up[2] }))
                    return
                else
                    return
                end
            else
                return
            end
        else
            return
        end
    end
end

Helper_Breakables_987 = function(__up)
    return function()
        local r5
        r5 = table.pack(__up[1][1]:WaitForChild("Breakables", 99999999))
        return table.unpack(r5, 1, r5.n)
    end
end

EnvCheck_Fn_1002 = function(__up)
    return function()
        local r2, r6, r9
        local _pc = 22000066
        while _pc do
            if _pc == 22000066 then
                while true do
                    r2 = getgenv()
                    if not r2.isCollectingRelics then
                        break
                    end
                    r2 = task.wait
                    r6 = 1
                    r2(r6)
                end
                task.wait(10)
                r2 = getgenv()
                if r2.Config.TimeTrials then
                    _pc = 22000006
                else
                    return
                end
            elseif _pc == 22000006 then
                r2 = getgenv()
                if r2.Config.TimeTrials.Enable then
                    _pc = 22000014
                else
                    return
                end
            elseif _pc == 22000014 then
                r2 = __up[1][1].Get()
                if r2 then
                    r2 = __up[2][1].GetNextZone()
                    if not (r2 ~= r9) then
                        if not __up[3][1] then
                            r2 = __up[4][1]()
                            if 0 < r2 then
                                __up[5][1]()
                            else
                                r2 = __up[6][1]()
                                if 1000 < r2 then
                                    __up[7][1]()
                                end
                            end
                        end
                    end
                end
                _pc = 22000066
            else
                break
            end
        end
    end
end

Helper_Consume_1021 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r5, r6, r7, r8, r9, r10, r11
        local _pc = 22000001
        while _pc do
            if _pc == 22000001 then
                r5 = __up[1][1].Get(__up[2][1])
                if r5 then
                    _pc = 22000054
                else
                    _pc = 22000056
                end
            elseif _pc == 22000022 then
                _pc = 22000056
            elseif _pc == 22000025 then
                r8 = r6:gsub(" ", "")
                r9 = __up[4][1].Invoke
                r9(r8 .. "_Consume")
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r5, r6 = _tv1, _tv2
                    _pc = 22000048
                else
                    _pc = 22000022
                end
            elseif _pc == 22000036 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r5, r6 = _tv1, _tv2
                    _pc = 22000048
                else
                    _pc = 22000022
                end
            elseif _pc == 22000037 then
                r10 = {}
                r11 = ipairs
                r10[1] = "Squeaky Toy"
                r10[2] = "Toy Ball"
                r10[3] = "Toy Bone"
                r5, r6, r7 = r11(r10)
                _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r5, r6, r7)
                _pc = 22000036
            elseif _pc == 22000048 then
                r8 = __up[3][1].IsActive(r6, __up[2][1])
                if r8 then
                    _pc = 22000036
                else
                    _pc = 22000025
                end
            elseif _pc == 22000054 then
                if r5.Buffs then
                    _pc = 22000037
                else
                    _pc = 22000056
                end
            elseif _pc == 22000056 then
                r5 = task.wait
                r5(5)
                _pc = 22000001
            else
                break
            end
        end
    end
end

EnvCheck_Fn_1024 = function(__up)
    return function()
        local r2, r9
        while true do
            task.wait()
            r2 = __up[1][1]:IsLoaded()
            if r2 then break end
        end
        while true do
            r2 = task.wait
            r2()
            if __up[1][1].Players.LocalPlayer.Character then break end
        end
        while true do
            task.wait()
            r2 = __up[2][1].Get()
            if r2 then break end
        end
        r2 = getgenv()
        if r2.Config then
            r2 = getgenv()
            r9 = r2.Config.Enchants
            if r9 then
                r2 = type(r9)
                if r2 ~= "table" then
                end
            end
        end
    end
end

SetupGlint = function()
    return
end

EnvCheck_Hatching_1049 = function(__up)
    return function()
        local r3, r5
        r3 = getgenv()
        if r3.isCollectingRelics then
            return
        elseif _G.Title then
            r3 = __up[1][1]()
            if r3 then
                r3 = __up[2][1].Zones[r3]
                if r3 then
                    r3 = __up[3][1](r3.ZoneNumber)
                    r5 = _G.Title
                    if not r3 then
                        r3 = "??? Egg"
                    end
                    r5.Text = "Hatching: " .. r3
                    return
                else
                    return
                end
            else
                return
            end
        else
            return
        end
    end
end

EnvCheck_Ultra_Mastery_1058 = function(__up)
    return function()
        if getgenv().Config then
            if getgenv().Config.UltraMasteryPot then
                if __up[1][1]("Ultra Mastery", "XPPotion") then
                    __up[2][1].Invoke("XPPotions: Consume", "Ultra Mastery", 1, getgenv().Config.UltraMasteryPot)
                    return
                else
                    return
                end
            else
                return
            end
        else
            return
        end
    end
end

fn_1068 = function(__up)
    return function(arg1)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r1, r2, r3, r4, r5, r8, r10, r12, r14, r15, r17, r18, r19
        if arg1 then
            if arg1 <= 0 then
                return r3
            else
                r1 = __up[1][1]()
                if 90 <= r1 then
                    r2 = 3
                else
                    r2 = 5
                    if 60 <= r1 then
                        r2 = 4
                    end
                end
                r12 = arg1 * r2
                r1 = __up[2][1].Get
                r10 = r1()
                local _pc3 = -1
                while _pc3 do
                    if _pc3 == -1 then
                        if not r10 then
                            return r19
                        end
                        r1 = __up[2][1].Get()
                        if not r1.Inventory then
                            return r19
                        end
                        r1 = __up[2][1].Get()
                        r10 = r1.Inventory.Enchant
                        if not r10 then
                            return r19
                        end
                        r5 = {}
                        arg1 = ipairs
                        r4 = 2
                        r5[1] = 1
                        r5[2] = r4
                        r1, r2, r3 = arg1(r5)
                        _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r1, r2, r3)
                        local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                        _tfor_var[1] = _tv1
                        if _tfor_var[1] ~= nil then
                            r1, r2 = _tv1, _tv2
                            while true do
                                r4 = pairs
                                r4, r5, arg1 = r4(r10)
                                for _tv1, _tv2 in __tfor_prep(r4, r5, arg1) do
                                    r4, r5 = _tv1, _tv2
                                    r8 = tostring
                                    r14 = r5.id
                                    if not r14 then
                                        r14 = ""
                                    end
                                    r8 = r8(r14)
                                    r15 = r5.tn
                                    r14 = tonumber(r15)
                                    if not r14 then
                                        r14 = 0
                                    end
                                    r17 = r5._am
                                    r15 = tonumber(r17)
                                    if not r15 then
                                        r15 = 0
                                    end
                                    if ALLOWED_ENCHANT_IDS[r8] then
                                        if not (r14 ~= r2) then
                                            if r12 <= r15 then
                                                return r4
                                            end
                                        end
                                    end
                                end
                                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                                _tfor_var[1] = _tv1
                                if _tfor_var[1] ~= nil then
                                    r1, r2 = _tv1, _tv2
                                else
                                    break
                                end
                            end
                        end
                        return r18
                    else
                        break
                    end
                end
            end
        else
            return r15
        end
    end
end

Helper_Relics_Request_1852 = function(__up)
    return function()
        return __up[1][1].Invoke("Relics_Request")
    end
end

Loader_Fn_1072 = function(__up)
    return function()
        local r2, r3, r7, r9
        r7 = pcall
        r9 = Helper_Relics_Request_1852({ __up[1] })
        r2, r3 = r7(r9)
        if r2 then
            if type(r3) ~= "table" then
                return {}
            else
                return r3
            end
        else
            return {}
        end
    end
end

Helper_https_ps99_biggamesapi_i_3221 = function(__up)
    return function()
        local r2
        r2 = { Url = "https://ps99.biggamesapi.io/api/rap", Method = "GET" }
        return __up[1][1](r2)
    end
end

Http_Fn_1084 = function(__up)
    return function()
        local r2, r3, r4, r6, r8, r12, r13
        r2 = request
        if r2 then
            r8 = r2
        else
            r2 = http_request
            if r2 then
                r8 = r2
            else
                r2 = syn.request
                if r2 then
                    r8 = r2
                else
                    r8 = http.request
                    if not r8 then
                    end
                end
            end
        end
        r4 = pcall
        r6 = Helper_https_ps99_biggamesapi_i_3221({ { r8 } })
        r2, r3 = r4(r6)
        r4 = r3
        if r2 then
            if r4 then
                if r4.StatusCode ~= 200 then
                    return r12
                else
                    r2 = __up[1][1]:JSONDecode(r4.Body)
                    if r2 then
                        if r2.status ~= "ok" then
                            return r12
                        elseif r2.data then
                            return r2.data
                        else
                            return r12
                        end
                    else
                        return r12
                    end
                end
            else
                return r13
            end
        else
            return r12
        end
    end
end

Helper_TimeTrial_2174 = function(__up)
    return function(arg1, arg2, arg3)
        if arg1 == "TimeTrial" then
            if not (arg2 ~= "Ended") then
                __up[1][1] = true
                __up[2][1] = arg3
                return
            end
        end
    end
end

fn_2271 = function(__up)
    return function()
        return __up[1][1]
    end
end

fn_3043 = function(__up)
    return function()
        return __up[1][1]
    end
end

Crypto_Instancing_FireCustomFro_1109 = function(__up)
    return function(arg1)
        local _C2 = { nil }
        local _C4 = { nil }
        local _C6 = { nil }
        local _C7 = { nil }
        local _C8 = { nil }
        local r1, r3, r36, r37, r38, r41
        while true do
            r1 = __up[1][1].IsInInstance()
            if r1 then
                break
            end
            __up[2][1]()
            _C2[1] = 1
            r1 = task.wait
            r1(_C2[1])
        end
        task.wait(1)
        _C6[1] = Vector3.new
        _C4[1] = -581
        r1 = _C6[1](-18224, 16, _C4[1])
        __up[3][1](r1, 0)
        _C2[1] = __up[4][1]
        r36 = _C2[1]:WaitForChild("Instancing_FireCustomFromServer")
        _C4[1] = false
        _C6[1] = r41
        r37 = r36.OnClientEvent
        _C7[1] = 341508849
        r38 = Helper_TimeTrial_2174({ _C4, _C6 })
        _C7[1] = 463491075
        r36 = r37:Connect(r38)
        if arg1 then
            _C2[1] = 333462298
            r38 = fn_2271({ _C4 })
            _C2[1] = 345196106
            r37 = __up[5][1](r38, 600, 35)
            r1 = r41
        else
            r3 = fn_3043({ _C4 })
            _C8[1] = bit32.bxor(373591912, bit32.bor(3979015782 + 513077228, 0))
            _C2[1] = __up[5][1]
            r37, r38 = __up[5][1](r3, 300, 35)
            r1 = r38
        end
        r36:Disconnect()
        while true do
            _C2[1] = __up[1][1].IsInInstance()
            if not _C2[1] then
                break
            end
            __up[6][1]()
            _C2[1] = task.wait
            r3 = 1
            _C2[1](r3)
        end
        if r37 then
            if _C4[1] then
                _C2[1] = true
                return _C2[1], _C6[1]
            else
                return false, "no_ended"
            end
        else
            _C2[1] = print
            _C2[1]("[TimeTrial] Round failed:", r1)
            return false, r1
        end
    end
end

Helper_Basic_Coin_Jar_1110 = function(__up)
    return function(arg1)
        local r1
        r1 = __up[1][1](31)
        if r1 then
            return false
        else
            r1 = __up[2][1]("Basic Coin Jar", "Misc")
            if r1 then
                r1 = __up[3][1]("Basic Coin Jar", "Misc")
                if r1 then
                    __up[4][1].Invoke("CoinJar_Spawn", r1)
                    return true
                else
                    return false
                end
            else
                return false
            end
        end
    end
end

EnvCheck_MysteryStore_1117 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r8, r9, r10, r12, r13
        local _pc = 22000001
        while _pc do
            if _pc == 22000001 then
                while true do
                    while true do
                        task.wait(5)
                        r2 = getgenv()
                        r9 = r2.Config
                        if r9 then
                            r2 = getgenv()
                            r9 = r2.Config.Lootbox
                        end
                        r2 = type(r9)
                        if r2 == "table" then
                            break
                        end
                    end
                    r3 = __up[1][1].Get
                    r2 = r3()
                    if r2 then
                        break
                    end
                end
                r2 = ipairs
                r2, r3, r4 = r2(r9)
                _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
                _pc = 22000009
            elseif _pc == 22000009 then
                r12 = false
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 22000012
                else
                    _pc = 22000073
                end
            elseif _pc == 22000012 then
                if r3 ~= "All" then
                    _pc = 22000009
                else
                    _pc = 22000076
                end
            elseif _pc == 22000020 then
                local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                _tfor_var[2] = _tv1
                if _tfor_var[2] ~= nil then
                    r8, r9 = _tv1, _tv2
                    _pc = 22000027
                else
                    _pc = 22000043
                end
            elseif _pc == 22000025 then
                r12 = __up[2][1]
                if r12 then
                    _pc = 22000068
                else
                    _pc = 22000059
                end
            elseif _pc == 22000027 then
                r2 = type(r9)
                if r2 ~= "string" then
                    _pc = 22000020
                else
                    _pc = 22000030
                end
            elseif _pc == 22000030 then
                if __up[3][1][r9] then
                    _pc = 22000034
                else
                    _pc = 22000020
                end
            elseif _pc == 22000034 then
                r13 = r9
                r12 = r13:find("^MysteryStore")
                if r12 then
                    _pc = 22000020
                else
                    _pc = 22000046
                end
            elseif _pc == 22000043 then
                _pc = 22000001
            elseif _pc == 22000046 then
                r2 = __up[4][1](r9)
                if r2 then
                    _pc = 22000049
                else
                    _pc = 22000020
                end
            elseif _pc == 22000049 then
                __up[5][1](r9)
                local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                _tfor_var[2] = _tv1
                if _tfor_var[2] ~= nil then
                    r8, r9 = _tv1, _tv2
                    _pc = 22000027
                else
                    _pc = 22000043
                end
            elseif _pc == 22000059 then
                r12 = r9
                _pc = 22000068
            elseif _pc == 22000068 then
                r8 = ipairs
                r8, r9, r10 = r8(r12)
                _tfor_fn[2], _tfor_st[2], _tfor_var[2] = __tfor_prep(r8, r9, r10)
                _pc = 22000020
            elseif _pc == 22000073 then
                if r12 then
                    _pc = 22000025
                else
                    _pc = 22000059
                end
            elseif _pc == 22000076 then
                r12 = true
                _pc = 22000073
            else
                break
            end
        end
    end
end

Helper_ParticleEmitter_1321 = function(__up)
    return function()
        if __up[1][1]:IsA("ParticleEmitter") then
            if __up[1][1].Enabled then
                if __up[2][1][__up[1][1]] then
                    return
                else
                    __up[1][1].Enabled = false
                    __up[2][1][__up[1][1]] = true
                    return
                end
            else
                return
            end
        else
            if __up[1][1]:IsA("Light") then
                if __up[1][1].Enabled then
                    if __up[3][1][__up[1][1]] then
                        return
                    else
                        __up[1][1].Enabled = false
                        __up[3][1][__up[1][1]] = true
                        return
                    end
                else
                    return
                end
            else
                return
            end
        end
    end
end

Loader_Fn_1118 = function(__up)
    return function(arg1)
        pcall(Helper_ParticleEmitter_1321({ { arg1 }, __up[1], __up[2] }))
    end
end

Helper_Breakables_1124 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r3, r4, r5, r7, r8, r13
        r4 = __up[1][1]
        r3 = r4:FindFirstChild("Breakables")
        if r3 then
            r13 = 0
            r7 = ipairs
            r8 = table.pack(r3:GetChildren())
            r4 = r8
            r3, r4, r5 = r7(table.unpack(r4, 1, r4.n))
            _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r3, r4, r5)
            local _pc2 = 800003
            while _pc2 do
                if _pc2 == 800003 then
                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                    _tfor_var[1] = _tv1
                    if _tfor_var[1] ~= nil then
                        r3, r4 = _tv1, _tv2
                        _pc2 = 800058
                    else
                        break
                    end
                elseif _pc2 == 800001 then
                    r13 = r13 + 1
                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                    _tfor_var[1] = _tv1
                    if _tfor_var[1] ~= nil then
                        r3, r4 = _tv1, _tv2
                        _pc2 = 800058
                    else
                        break
                    end
                elseif _pc2 == 800058 then
                    r8 = r4
                    r7 = r8:GetAttribute("ParentID")
                    if r7 ~= "TimeTrial" then
                        _pc2 = 800003
                    else
                        _pc2 = 800001
                    end
                else
                    break
                end
            end
            return r13
        else
            return 0
        end
    end
end

fn_2340 = function(__up)
    return function()
        return __up[1][1].GetMaxHatch()
    end
end

Crypto_Eggs_1130 = function(__up)
    return function()
        local _C10 = { nil }
        local r2, r3, r4, r6, r12
        r4 = pcall
        r6 = fn_2340({ __up[1] })
        _C10[1] = bit32.bxor(34814942, bit32.bor(851125836 + 3554596966, 0))
        r2, r3 = r4(r6)
        if r2 then
            r2 = type(r3)
            if not (r2 ~= "number") then
                if not (r3 < 1) then
                    return r3
                end
            end
        end
        r2 = __up[2][1].Get()
        r12 = r2.EggHatchCount
        if not r12 then
            return 1
        end
        r2 = __up[3][1].Owns("15 Extra Eggs")
        if r2 then
            r12 = r12 + 15
        end
        r2 = __up[2][1].Get()
        if r2.Products["40 Extra Eggs"] then
            r12 = r12 + 40
        end
        r2 = __up[4][1].HasPerk("Eggs", "ExtraEggs")
        if r2 then
            r2 = __up[4][1].GetPerkPower("Eggs", "ExtraEggs")
            r12 = r12 + r2
        end
        r2 = __up[5][1].Get()
        if r2 then
            r2 = r2.config.MinimumEggHatch
        end
        if not (type(r2) ~= "number") then
            if not (r2 ~= r2) then
                if r12 < r2 then
                    return math.floor(r2)
                end
            end
        end
        return r12
    end
end

EnvCheck_Fn_1155 = function()
    local r2, r10
    r2 = getgenv().Config
    if r2 then
        if r2.AutoRank then
            r2 = tonumber(r2.AutoRank.TargetZone)
            if r2 then
                if r2 < 1 then
                    return r10
                elseif 279 < r2 then
                    return r10
                else
                    return math.floor(r2)
                end
            else
                return r10
            end
        else
            return r10
        end
    else
        return r10
    end
end

fn_1165 = function(__up)
    return function()
        return math.max(0, 10 - __up[1][1]())
    end
end

Helper_UpgradePotionsMachine_Ac_1941 = function(__up)
    return function()
        return __up[1][1].Invoke("UpgradePotionsMachine_Activate", __up[2][1], __up[3][1])
    end
end

Loader_Fn_1786 = function(__up)
    return function()
        local r4, r5, r7, r9
        r7 = pcall
        r9 = Helper_UpgradePotionsMachine_Ac_1941({ __up[1], __up[2], __up[3] })
        r4, r5 = r7(r9)
        if r4 then
            r4 = r5 == true
        end
        __up[4][1] = r4
    end
end

fn_3125 = function(__up)
    return function()
        __up[1][1](Vector3.new(532, 17, 326), Loader_Fn_1786({ __up[2], __up[3], __up[4], __up[5] }))
    end
end

Crypto_Doing_Quest_Type_14_1166 = function(__up)
    return function(arg1, arg2)
        local _C1 = { nil }
        local _C3 = { nil }
        local r2, r4, r5, r6
        _C1[1] = __up[1][1]
        if _C1[1] then
            return false
        else
            r2 = arg1.Amount
            _C1[1] = tonumber(r2)
            if _C1[1] then
                r4 = _C1[1]
                if r4 <= 0 then
                    return false
                else
                    r6 = __up[2][1](r4)
                    _C1[1] = not r6
                    if _C1[1] then
                        return false
                    end
                    _C1[1] = __up[3][1].Get()
                    if _C1[1] then
                        r2 = _C1[1].Inventory.Potion
                        if r2 then
                            _C1[1] = _C1[1].Inventory.Potion[r6]
                        else
                            _C1[1] = r2
                        end
                    end
                    r2 = tonumber
                    if _C1[1] then
                        _C1[1] = _C1[1].tn
                    end
                    r2 = r2(_C1[1])
                    if not r2 then
                        r2 = 1
                    end
                    _C3[1] = r2 + 1
                    _C1[1] = __up[5][1](__up[4][1](r2, _C3[1], r4))
                    if _C1[1] then
                        __up[1][1] = true
                        _C1[1] = __imul32(2374128536, 2486805043)
                        _C3[1] = (649385800 + 95981623) == 164382973
                        __up[6][1]("Doing Quest Type 14", 1)
                        print("Doing Quest Type 14")
                        _C1[1] = false
                        r5 = fn_3125({ __up[7], __up[8], { r6 }, { r4 }, _C1 })
                        _C3[1] = bit32.bxor(305484301, bit32.bxor(2486805043, 2544371155))
                        pcall(r5)
                        __up[1][1] = false
                        return _C1[1]
                    else
                        return false
                    end
                end
            else
                _C1[1] = 0
                return false
            end
        end
    end
end

fn_1170 = function(__up)
    return function(arg1)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r5, r6, r7, r8, r9, r11, r12, r14, r16, r18, r27, r34
        if arg1 then
            if arg1 <= 0 then
                return r27
            else
                r2 = __up[1][1]()
                if 60 <= r2 then
                    r2 = 2
                    if r2 then
                    else
                        r2 = 3
                    end
                else
                    r2 = 3
                end
                r11 = arg1 * r2
                r2 = __up[2][1].Get
                r9 = r2()
                if r9 then
                    r2 = __up[2][1].Get()
                    if r2.Inventory then
                        r2 = __up[2][1].Get()
                        r9 = r2.Inventory.Potion
                        if r9 then
                            r6 = {}
                            r7 = ipairs
                            r5 = 2
                            r6[1] = 1
                            r6[2] = r5
                            r2, r3, r4 = r7(r6)
                            _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r2, r3 = _tv1, _tv2
                                local _pc7 = 800103
                                while _pc7 do
                                    if _pc7 == 800103 then
                                        r5 = pairs
                                        r5, r6, r7 = r5(r9)
                                        _tfor_fn[2], _tfor_st[2], _tfor_var[2] = __tfor_prep(r5, r6, r7)
                                        _pc7 = 800073
                                    elseif _pc7 == 800018 then
                                        local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                                        _tfor_var[1] = _tv1
                                        if _tfor_var[1] ~= nil then
                                            r2, r3 = _tv1, _tv2
                                            _pc7 = 800103
                                        else
                                            return r34
                                        end
                                    elseif _pc7 == 800038 then
                                        r8 = tostring
                                        r12 = r6.id
                                        if not r12 then
                                            r12 = ""
                                        end
                                        r8 = r8(r12)
                                        r14 = r6.tn
                                        r12 = tonumber(r14)
                                        if not r12 then
                                            r12 = 0
                                        end
                                        r14 = tonumber
                                        r16 = r6._am
                                        if not r16 then
                                            r16 = r6.am
                                        end
                                        r14 = r14(r16)
                                        if not r14 then
                                            r14 = 0
                                        end
                                        if ALLOWED_POTION_IDS[r8] then
                                            _pc7 = 800054
                                        else
                                            _pc7 = 800073
                                        end
                                    elseif _pc7 == 800046 then
                                        if r11 <= r14 then
                                            return r5
                                        else
                                            _pc7 = 800073
                                        end
                                    elseif _pc7 == 800054 then
                                        if r12 ~= r3 then
                                            _pc7 = 800073
                                        else
                                            _pc7 = 800046
                                        end
                                    elseif _pc7 == 800073 then
                                        local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                                        _tfor_var[2] = _tv1
                                        if _tfor_var[2] ~= nil then
                                            r5, r6 = _tv1, _tv2
                                            _pc7 = 800038
                                        else
                                            _pc7 = 800018
                                        end
                                    else
                                        break
                                    end
                                end
                            else
                                return r34
                            end
                        else
                            return r18
                        end
                    else
                        return r18
                    end
                else
                    return r18
                end
            end
        else
            return r7
        end
    end
end

Helper_Potions_Consume_1174 = function(__up)
    return function(arg1)
        local r2, r3, r5, r11, r12, r13, r14, r19, r20
        r2 = tonumber
        r3 = arg1.Amount
        r13 = r2(r3)
        if not r13 then
            r13 = 0
        end
        r2 = tonumber
        r3 = arg1.PotionTier
        r11 = r2(r3)
        if r13 <= 0 then
            return false
        elseif r11 then
            if r11 <= 0 then
                return false
            else
                r19 = false
                local _pc3 = 19100078
                while _pc3 do
                    if _pc3 == 19100078 then
                        if 0 < r13 then
                            _pc3 = 19100055
                        else
                            break
                        end
                    elseif _pc3 == 19100055 then
                        r5 = arg1.PotionID
                        r2, r3 = __up[1][1](r11, r20, r5)
                        if r2 then
                            _pc3 = 19100057
                        else
                            break
                        end
                    elseif _pc3 == 19100057 then
                        r12 = math.min(r13, r3)
                        r14 = __up[2][1].Fire
                        r14("Potions: Consume", r2, r12)
                        r13 = r13 - r12
                        r19 = true
                        r2 = task.wait
                        r2(0.3)
                        _pc3 = 19100078
                    else
                        break
                    end
                end
                return r19
            end
        else
            r19 = false
            local _pc2 = 19100078
            while _pc2 do
                if _pc2 == 19100078 then
                    if 0 < r13 then
                        _pc2 = 19100055
                    else
                        break
                    end
                elseif _pc2 == 19100055 then
                    r5 = arg1.PotionID
                    r2, r3 = __up[1][1](r11, r20, r5)
                    if r2 then
                        _pc2 = 19100057
                    else
                        break
                    end
                elseif _pc2 == 19100057 then
                    r12 = math.min(r13, r3)
                    r14 = __up[2][1].Fire
                    r14("Potions: Consume", r2, r12)
                    r13 = r13 - r12
                    r19 = true
                    r2 = task.wait
                    r2(0.3)
                    _pc2 = 19100078
                else
                    break
                end
            end
            return r19
        end
    end
end

fn_1180 = function(arg1, arg2)
    local r1
    r1 = table.pack(utf8.char(arg2))
    return table.unpack(r1, 1, r1.n)
end

EnvCheck_CoreGui_1207 = function(__up)
    return function()
        local r4, r6, r9
        r9 = getgenv()
        r4 = __up[1][1]:GetService("CoreGui")
        r6 = r4
        r9.hatchGui = r6:FindFirstChild("GUI")
        if hatchGui then
            r4 = hatchGui
            r6 = not hatchGui.Enabled
            r4.Enabled = r6
            __up[2][1] = hatchGui.Enabled
            r4 = button
            if hatchGui.Enabled then
                r6 = "Hide GUI"
            else
                r6 = "Show GUI"
            end
            r4.Text = r6
            if getgenv().Config.CPUSaver then
                return
            else
                __up[3][1]:Set3dRenderingEnabled(not hatchGui.Enabled)
                return
            end
        else
            return
        end
    end
end

fn_1210 = function(__up)
    return function(arg1)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r1, r2, r3, r5
        r1 = __up[1][1].Get()
        if r1 then
            if r1.ShinyRelics then
                r5 = r1.ShinyRelics
                r1 = ipairs
                r1, r2, r3 = r1(r5)
                _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r1, r2, r3)
                local _pc3 = 5100017
                while _pc3 do
                    if _pc3 == 5100017 then
                        local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                        _tfor_var[1] = _tv1
                        if _tfor_var[1] ~= nil then
                            r1, r2 = _tv1, _tv2
                            _pc3 = 5100018
                        else
                            return false
                        end
                    elseif _pc3 == 5100018 then
                        if r2 ~= arg1 then
                            _pc3 = 5100017
                        else
                            return true
                        end
                    else
                        break
                    end
                end
            else
                return false
            end
        else
            return false
        end
    end
end

fn_1218 = function(__up)
    return function(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r3, r4, r6, r7, r8, r10, r12
        r3 = __up[1][1].Decompress
        r4 = r3(arg2)
        arg2 = {}
        r6 = pairs
        r6, r7, r8 = r6(r4)
        _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r6, r7, r8)
        local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
        _tfor_var[1] = _tv1
        if _tfor_var[1] ~= nil then
            r6, r7 = _tv1, _tv2
            while true do
                arg7 = __up[2][1]
                arg6 = arg7.From
                arg6 = arg6(arg7, r7)
                arg8 = arg6
                arg7 = arg8.SetUID
                arg7 = arg7(arg8, r6)
                r10 = arg7:Freeze()
                r12 = table.insert
                r3 = table.pack(r10:GetUID())
                r12(arg2, table.unpack(r3, 1, r3.n))
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if not (_tfor_var[1] ~= nil) then break end
                r6, r7 = _tv1, _tv2
            end
        end
        if 0 < #arg2 then
            r3 = __up[3][1].Fire
            r4 = __up[4][1].Hide
            r3(r4, arg2)
            __up[5][1]:Fire(arg1, arg2)
            return
        else
            return
        end
    end
end

Helper_Mini_Pinata_1245 = function(__up)
    return function(arg1)
        local r1
        r1 = __up[1][1](66)
        if r1 then
            return false
        else
            r1 = __up[2][1]("Mini Pinata", "Misc")
            if r1 then
                r1 = __up[3][1]("Mini Pinata", "Misc")
                if r1 then
                    __up[4][1].Invoke("MiniPinata_Consume", r1)
                    return true
                else
                    return false
                end
            else
                return false
            end
        end
    end
end

Build_arg1 = function(__up)
    return function()
        local r3
        r3 = __up[1][1]
        return r3.JSONDecode(r3, __up[2][1].Body)
    end
end

Crypto_No_HTTP_request_function_1273 = function(__up)
    return function(arg1, arg2)
        local _C12 = { nil }
        local r2, r3, r4, r7, r8, r10
        r2 = request
        if not r2 then
            r2 = http_request
            if not r2 then
                r2 = syn.request
                if not r2 then
                    r2 = http.request
                    if not r2 then
                        r2 = print
                        r3 = "No HTTP request function available"
                        r2(r3)
                        return false, "No HTTP request function available"
                    end
                end
            end
        end
        r3 = __up[1][1](arg2)
        r4 = { Url = arg1, Method = "POST" }
        arg2 = {}
        arg2["Content-Type"] = "application/json"
        r4.Headers = arg2
        r4.Body = r3
        r10 = r2(r4)
        if not (not r10) then
            if r10.StatusCode then
                r2 = tonumber
                r3 = r10.StatusCode
                r8 = r2(r3)
                if r8 then
                    if not (r8 ~= 200) then
                        return true
                    end
                else
                    r8 = 0
                    if not (r8 ~= 200) then
                        return true
                    end
                end
                if not (r8 ~= 204) then
                    return true
                end
                if r8 ~= 429 then
                    r2 = print
                    r2("Webhook HTTP error:", r8)
                    r3 = false
                    arg2 = table.pack(("HTTP:%d"):format(r8))
                    return r3, table.unpack(arg2, 1, arg2.n)
                end
                r4 = pcall
                arg1 = Build_arg1({ __up[2], { r10 } })
                _C12[1] = bit32.bxor(479567636, bit32.bor(2665063958 + 2114460884, 0))
                r2, r3 = r4(arg1)
                r7 = 2
                if r2 then
                    r2 = type(r3)
                    r7 = 2
                    if not (r2 ~= "table") then
                        r4 = r3.retry_after
                        r2 = tonumber(r4)
                        r7 = 2
                        if r2 then
                            r2 = math.max
                            arg1 = 1
                            r4 = math.ceil
                            arg2 = tonumber
                            arg2 = table.pack(r4(arg2(r3.retry_after)))
                            r7 = r2(arg1, table.unpack(arg2, 1, arg2.n))
                        end
                    end
                end
                print("Rate Limited, retry after:", r7)
                arg2 = false
                r2 = table.pack(("RateLimited:%d"):format(r7))
                return arg2, table.unpack(r2, 1, r2.n)
            end
        end
        print("No response or StatusCode")
        return false, "No response/StatusCode"
    end
end

fn_1289 = function(__up)
    return function()
        local r2
        r2 = __up[1][1].GetWorldNumber()
        if r2 then
            return r2
        else
            return 1
        end
    end
end

fn_1312 = function(__up)
    return function()
        local r4, r8, r10
        r4 = __up[1][1]()
        if r4 then
            r4 = __up[2][1].Zones[r4]
            if r4 then
                r4 = r4.ZoneNumber
                if r4 then
                    return r4
                else
                    return r10
                end
            else
                return r10
            end
        else
            return r8
        end
    end
end

updateBoard = function()
    return
end

fn_1326 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r6, r8, r10
        r8 = __up[1][1]()
        r2 = {}
        __up[2][1] = r2
        r2 = ipairs
        r2, r3, r4 = r2(r8)
        _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
        local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
        _tfor_var[1] = _tv1
        if _tfor_var[1] ~= nil then
            r2, r3 = _tv1, _tv2
            while true do
                r6 = r3.id .. ":" .. r3.tier
                r8 = __up[2][1]
                r10 = true
                r8[r6] = r10
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if not (_tfor_var[1] ~= nil) then break end
                r2, r3 = _tv1, _tv2
            end
        end
    end
end

fn_1328 = function(__up)
    return function()
        local r2, r4
        r2 = __up[1][1]()
        if r2 then
            if r2 <= 99 then
                r4 = 1
            elseif r2 <= 199 then
                r4 = 2
            elseif r2 <= 239 then
                r4 = 3
            else
                r4 = 4
            end
            return math.min(__up[2][1](), r4)
        else
            return __up[2][1]()
        end
    end
end

fn_1345 = function(__up)
    return function()
        __up[1][1]()
        return __up[2][1].goalIndex
    end
end

Helper_Mini_Lucky_Block_1370 = function(__up)
    return function(arg1)
        local r1
        r1 = __up[1][1](67)
        if r1 then
            return false
        else
            r1 = __up[2][1]("Mini Lucky Block", "Misc")
            if r1 then
                r1 = __up[3][1]("Mini Lucky Block", "Misc")
                if r1 then
                    __up[4][1].Invoke("MiniLuckyBlock_Consume", r1)
                    return true
                else
                    return false
                end
            else
                return false
            end
        end
    end
end

fn_1379 = function(__up)
    return function(arg1)
        local r4, r6
        r4 = __up[1][1].Get()
        if r4 then
            if r4.UnlockedZones then
                r6 = type(arg1)
                if r6 ~= "number" then
                    return r4.UnlockedZones[arg1] == true
                else
                    r6 = __up[2][1].GetZoneFromNumber
                    arg1 = r6(arg1)
                    return r4.UnlockedZones[arg1] == true
                end
            else
                return false
            end
        else
            return false
        end
    end
end

fn_1399 = function(__up)
    return function()
        __up[1][1]()
        return __up[2][1].runsUsed
    end
end

Helper_Hide_Show_1430 = function(arg1)
    if arg1.Name ~= "GUI" then
        if arg1.Name ~= "Hide/Show" then
            arg1:Destroy()
            return
        else
            return
        end
    end
end

updateBoards = function()
    return
end

Helper_Enchant_Save_data_not_fo_1453 = function(__up)
    return function()
        local r2, r4
        r2 = __up[1][1].Get()
        if __up[2][1] <= 4865 then
        elseif r2 then
            r4 = r2.MaxEnchantsEquipped
            if not r4 then
                r4 = 0
            end
            r2 = r2.MaxPaidEnchantsEquipped
            if not r2 then
                r2 = 0
            end
            if r4 + r2 <= 0 then
                return 1, 0
            else
                return r4, r2
            end
        else
            warn("[Enchant] Save data not found")
            return 0, 0
        end
    end
end

Helper_Comet_1457 = function(__up)
    return function(arg1)
        local r1
        r1 = __up[1][1](32)
        if r1 then
            return false
        else
            r1 = __up[2][1]("Comet", "Misc")
            if r1 then
                r1 = __up[3][1]("Comet", "Misc")
                if r1 then
                    __up[4][1].Invoke("Comet_Spawn", r1)
                    return true
                else
                    return false
                end
            else
                return false
            end
        end
    end
end

animatePet = function()
    return
end

Helper_Open_failed_1496 = function(__up)
    return function(arg1)
        local r2, r3, r4, r5, r6, r7, r9, r11, r13, r19, r22, r23
        if __up[1][1][arg1] then
            r4 = r22
            r5 = r23
            r11 = 0
            local _pc2 = 5100090
            while _pc2 do
                if _pc2 == 5100090 then
                    r9 = __up[2][1](arg1)
                    if r9 then
                        _pc2 = 5100074
                    else
                        return
                    end
                elseif _pc2 == 5100021 then
                    r11 = r11 + 1
                    r19 = print
                    r19("Open failed:", arg1, r5)
                    r2 = task.wait
                    r2(3)
                    r4 = r13
                    r5 = r3
                    if r11 < 5 then
                        _pc2 = 5100090
                    else
                        return
                    end
                elseif _pc2 == 5100046 then
                    if r3 ~= r5 then
                        _pc2 = 5100059
                    else
                        return
                    end
                elseif _pc2 == 5100059 then
                    r7 = __up[3][1].Open
                    r2 = table.pack(math.min(r3, 8))
                    r6 = r2
                    r4, r5 = r7(r9, table.unpack(r6, 1, r6.n))
                    if r4 ~= false then
                        _pc2 = 5100082
                    else
                        _pc2 = 5100021
                    end
                elseif _pc2 == 5100074 then
                    r13 = r9:GetUID()
                    r3 = r9:GetAmount()
                    if r13 ~= r4 then
                        _pc2 = 5100059
                    else
                        _pc2 = 5100046
                    end
                elseif _pc2 == 5100082 then
                    r11 = 0
                    r2 = task.wait
                    r2(2)
                    r4 = r13
                    r5 = r3
                    if r11 < 5 then
                        _pc2 = 5100090
                    else
                        return
                    end
                else
                    break
                end
            end
        else
            return
        end
    end
end

Message = function()
    return
end

Crypto_Fn_1410 = function(__up)
    return function(arg1, arg2)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r5, r6, r7, r15, r26
        r2 = __up[1][1].Get()
        if r2 then
            if r2.Inventory then
                if r2.Inventory.Misc then
                    r6 = r2.Inventory.Misc
                    r2 = pairs
                    r2, r3, r4 = r2(r6)
                    _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
                    local _pc4 = 19100024
                    while _pc4 do
                        if _pc4 == 19100024 then
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r2, r3 = _tv1, _tv2
                                _pc4 = 19100019
                            else
                                return r26, 204643216
                            end
                        elseif _pc4 == 19100019 then
                            if r3.id ~= arg2 then
                                _pc4 = 19100024
                            else
                                return r2, bit32.bxor(arg1, 141470441)
                            end
                        else
                            break
                        end
                    end
                else
                    return r7, 204643216
                end
            else
                return r5, 204643216
            end
        else
            return r15, 204643216
        end
    end
end

Helper_FlexibleFlags_Request_1536 = function(__up)
    return function()
        return __up[1][1].Invoke("FlexibleFlags_Request")
    end
end

Crypto_Fn_2068 = function(__up)
    return function(arg1)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local _C12 = { nil }
        local r1, r3, r6, r7, r8, r10, r14
        r10 = __up[1][1]()
        if r10 then
            r1 = pcall
            r3 = Helper_FlexibleFlags_Request_1536({ __up[2] })
            _C12[1] = bit32.bxor(341803700, bit32.bxor(arg1, 218424238))
            r6, r7 = r1(r3)
            r1 = r7
            if r6 then
                if r1 then
                    r14 = {}
                    r6 = ipairs
                    r6, r7, r8 = r6(r1)
                    _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r6, r7, r8)
                    local _pc4 = 800011
                    while _pc4 do
                        if _pc4 == 800011 then
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r6, r7 = _tv1, _tv2
                                _pc4 = 800008
                            else
                                break
                            end
                        elseif _pc4 == 800008 then
                            if r7.ParentId ~= r10 then
                                _pc4 = 800011
                            else
                                _pc4 = 800022
                            end
                        elseif _pc4 == 800022 then
                            r1 = r7.FlagId
                            r14[r1] = true
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r6, r7 = _tv1, _tv2
                                _pc4 = 800008
                            else
                                break
                            end
                        else
                            break
                        end
                    end
                    return 529480363, r14
                else
                    return 529480363, {}
                end
            else
                return 529480363, {}
            end
        else
            return 529480363, {}
        end
    end
end

fn_2208 = function(__up)
    return function()
        return __up[1][1].Consume(__up[2][1], __up[3][1], 1)
    end
end

Crypto_Placing_2485 = function(__up)
    return function(arg1)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local _C14 = { nil }
        local r2, r4, r5, r6, r7, r8, r9, r10, r12
        r4 = getgenv()
        r8 = r4.Config.ConsumeFlag
        if r8 then
            r4 = type(r8)
            if r4 ~= "table" then
                return 151526738, false
            elseif #r8 ~= 0 then
                r4, r5 = __up[1][1](292749250)
                r4 = next(r5)
                if r4 then
                    return 151526738, true
                else
                    r5 = ipairs
                    r5, r6, r7 = r5(r8)
                    _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r5, r6, r7)
                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                    _tfor_var[1] = _tv1
                    if _tfor_var[1] ~= nil then
                        r5, r6 = _tv1, _tv2
                        local _pc5 = 19100051
                        while _pc5 do
                            if _pc5 == 19100051 then
                                r8, r9 = __up[2][1](73150841, r6)
                                r2 = r9
                                if r8 then
                                    _pc5 = 19100083
                                else
                                    _pc5 = 19100049
                                end
                            elseif _pc5 == 19100049 then
                                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                                _tfor_var[1] = _tv1
                                if _tfor_var[1] ~= nil then
                                    r5, r6 = _tv1, _tv2
                                    _pc5 = 19100051
                                else
                                    return 151526738, false
                                end
                            elseif _pc5 == 19100069 then
                                if r10 then
                                    __up[4][1]("Placing " .. r6, 1)
                                    r4 = print
                                    r4("Placing " .. r6)
                                    return 151526738, true
                                else
                                    _pc5 = 19100071
                                end
                            elseif _pc5 == 19100071 then
                                _pc5 = 19100049
                            elseif _pc5 == 19100083 then
                                _C14[1] = bit32.bxor(r2, 70894783)
                                r4 = pcall
                                r12 = fn_2208({ __up[3], { r6 }, { r8 } })
                                _C14[1] = bit32.bxor(_C14[1], bit32.bxor(arg1, 72442469))
                                r9, r10 = r4(r12)
                                if r9 then
                                    _pc5 = 19100069
                                else
                                    _pc5 = 19100071
                                end
                            else
                                break
                            end
                        end
                    else
                        return 151526738, false
                    end
                end
            else
                return 151526738, false
            end
        else
            return 151526738, false
        end
    end
end

fn_1550 = function(__up)
    return function()
        local r1, r3, r5, r7, r8
        r3 = Crypto_Fn_1410({ __up[1] })
        r5 = Crypto_Fn_2068({ __up[2], __up[3] })
        r7 = Crypto_Placing_2485({ { r5 }, { r3 }, __up[4], __up[5] })
        while true do
            r8 = task.wait
            r8(10)
            r1 = r7(154191219)
        end
    end
end

Helper_Potions_1580 = function(__up)
    return function(arg1, arg2, arg3)
        local _for_idx, _for_lim, _for_step = {}, {}, {}
        local r2, r3, r6, r7
        r2 = {
            0,
            25,
            70,
            125,
            300,
            800,
            2250,
            10000,
            35000,
            250000,
            1250000,
        }
        r6 = 0
        _for_idx[1], _for_lim[1], _for_step[1] = arg1 + 1 - 1, arg2 + 0, 1 + 0
        _for_idx[1] += _for_step[1]
        if (if _for_step[1] <= 0 then _for_idx[1] >= _for_lim[1] else _for_idx[1] <= _for_lim[1]) then
            r3 = _for_idx[1]
            local _pc2 = 19100058
            while _pc2 do
                if _pc2 == 19100058 then
                    while true do
                        r3 = r2[r3]
                        if not r3 then
                            r3 = 0
                        end
                        r6 = r6 + r3
                        _for_idx[1] += _for_step[1]
                        if (if _for_step[1] <= 0 then _for_idx[1] >= _for_lim[1] else _for_idx[1] <= _for_lim[1]) then
                            r3 = _for_idx[1]
                        else
                            break
                        end
                    end
                    break
                else
                    break
                end
            end
        end
        r7 = math.ceil
        if not arg3 then
            arg3 = 1
        end
        return r7(r6 * arg3 * (1 - __up[1][1].GetPerkPower("Potions", "CheaperPotions") / 100))
    end
end

SetLightning = function()
    return
end

Helper_Comet_1639 = function(__up)
    return function(arg1)
        local r1
        r1 = __up[1][1](38)
        if r1 then
            return false
        else
            r1 = __up[2][1]("Comet", "Misc")
            if r1 then
                r1 = __up[3][1]("Comet", "Misc")
                if r1 then
                    __up[4][1].Invoke("Comet_Spawn", r1)
                    return true
                else
                    return false
                end
            else
                return false
            end
        end
    end
end

fn_1646 = function(__up)
    return function(arg1)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r6, r7, r9, r11, r19
        r4 = __up[1][1](arg1)
        r7 = r4:FindAny()
        if not r7 then
            r7 = {}
        end
        r2 = ipairs
        r2, r3, r4 = r2(r7)
        r9 = r19
        _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
        local _pc = 19100025
        while _pc do
            if _pc == 19100025 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 19100026
                else
                    break
                end
            elseif _pc == 19100026 then
                r11 = r3:GetAmount()
                if 0 < r11 then
                    _pc = 19100047
                else
                    _pc = 19100025
                end
            elseif _pc == 19100036 then
                r6 = r9:GetAmount()
                if r6 < r11 then
                    _pc = 19100039
                else
                    _pc = 19100025
                end
            elseif _pc == 19100039 then
                r9 = r3
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 19100026
                else
                    break
                end
            elseif _pc == 19100042 then
                r9 = r3
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 19100026
                else
                    break
                end
            elseif _pc == 19100047 then
                if r9 then
                    _pc = 19100036
                else
                    _pc = 19100042
                end
            else
                break
            end
        end
        return r9
    end
end

EnvCheck_Players_1671 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r5, r7, r9, r11, r13
        r7 = math.max
        r11 = 30
        r13 = __up[1][1]:GetServerTimeNow()
        r4 = r11 - (r13 - (__up[2][1]:GetService("Players").LocalPlayer):GetAttribute("__LOADED_TIME"))
        r2 = r7(0, r4)
        r3 = task.wait
        r3(r2 + 1)
        r2 = os.clock
        r9 = r2()
        local _pc = 19100068
        while _pc do
            if _pc == 19100068 then
                r2 = __up[3][1].Invoke
                r3 = __up[4][1].GetMail
                r7 = r2(r3)
                r11 = {}
                r5 = ipairs
                if r7 then
                    _pc = 19100065
                else
                    _pc = 19100113
                end
            elseif _pc == 19100065 then
                r7 = r7.Inbox
                if r7 then
                    _pc = 19100074
                else
                    _pc = 19100113
                end
            elseif _pc == 19100074 then
                r2, r3, r4 = r5(r7)
                _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    while true do
                        r5 = table.insert
                        r7 = r3.uuid
                        r5(r11, r7)
                        local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                        _tfor_var[1] = _tv1
                        if _tfor_var[1] ~= nil then
                            r2, r3 = _tv1, _tv2
                        else
                            break
                        end
                    end
                end
                if 0 < #r11 then
                    _pc = 19100101
                    break
                else
                    _pc = 19100088
                end
            elseif _pc == 19100088 then
                r3 = 1
                task.wait(r3)
                r2 = os.clock()
                if 20 <= r2 - r9 then
                    _pc = 19100079
                    break
                else
                    _pc = 19100068
                end
            elseif _pc == 19100113 then
                r7 = {}
                _pc = 19100074
            else
                break
            end
        end
        if _pc == 19100079 then
            return
        elseif _pc == 19100101 then
            __up[3][1].Invoke(__up[4][1].ClaimMail, r11)
            task.wait(2)
            r2 = print
            r3 = "Claimed"
            r2(r3)
            return
        end
    end
end

Helper_PostEffect_1673 = function(__up)
    return function()
        if not __up[1][1]:IsA("PostEffect") then
            if not (__up[1][1]:IsA("Sky")) then
                if not (__up[1][1]:IsA("Atmosphere")) then
                    return
                end
            end
        end
        if not __up[1][1]:IsDescendantOf(__up[2][1]:FindFirstChild("BreakablesFolder")) then
            __up[1][1]:Destroy()
            return
        end
    end
end

fn_1690 = function(__up)
    return function(arg1, arg2, arg3)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r1, r2, r3, r5, r7, r8, r10, r11, r12, r13, r14, r26, r27
        r1 = __up[1][1].Get
        r7 = r1()
        if r7 then
            if r7.Inventory then
                r7 = r7.Inventory.Potion
                if r7 then
                    r1 = type(arg3)
                    r8 = r1 == "string"
                    if r8 then
                        r8 = arg3 ~= ""
                    end
                    r10 = math.huge
                    r1 = pairs
                    r1, r2, r3 = r1(r7)
                    r5 = 0
                    r7 = r27
                    _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r1, r2, r3)
                    local _pc4 = 19100058
                    while _pc4 do
                        if _pc4 == 19100058 then
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r1, r2 = _tv1, _tv2
                                _pc4 = 19100072
                            else
                                break
                            end
                        elseif _pc4 == 19100072 then
                            r11 = type(r2)
                            if r11 ~= "table" then
                                _pc4 = 19100058
                            else
                                _pc4 = 19100075
                            end
                        elseif _pc4 == 19100075 then
                            r11 = tostring
                            r12 = r2.id
                            if not r12 then
                                r12 = ""
                            end
                            r11 = r11(r12)
                            r13 = r2.tn
                            r12 = tonumber(r13)
                            if not r12 then
                                r12 = 0
                            end
                            r13 = tonumber
                            r14 = r2._am
                            if not r14 then
                                r14 = r2.am
                            end
                            r13 = r13(r14)
                            if not r13 then
                                r13 = 0
                            end
                            r14 = not r8
                            if r8 then
                                r14 = r11 == arg3
                            end
                            if arg1 == r27 then
                                _pc4 = 19100121
                            else
                                _pc4 = 19100086
                            end
                        elseif _pc4 == 19100086 then
                            if arg1 <= 0 then
                                _pc4 = 19100121
                            else
                                _pc4 = 19100089
                            end
                        elseif _pc4 == 19100088 then
                            if r11 then
                                _pc4 = 19100118
                            else
                                _pc4 = 19100058
                            end
                        elseif _pc4 == 19100089 then
                            r11 = r12 == arg1
                            if r14 then
                                _pc4 = 19100088
                            else
                                _pc4 = 19100058
                            end
                        elseif _pc4 == 19100096 then
                            if r5 < r13 then
                                _pc4 = 19100103
                            else
                                _pc4 = 19100058
                            end
                        elseif _pc4 == 19100103 then
                            r5 = r13
                            r7 = r1
                            r10 = r12
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r1, r2 = _tv1, _tv2
                                _pc4 = 19100072
                            else
                                break
                            end
                        elseif _pc4 == 19100107 then
                            r5 = r13
                            r7 = r1
                            r10 = r12
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r1, r2 = _tv1, _tv2
                                _pc4 = 19100072
                            else
                                break
                            end
                        elseif _pc4 == 19100109 then
                            if r12 ~= r10 then
                                _pc4 = 19100058
                            else
                                _pc4 = 19100096
                            end
                        elseif _pc4 == 19100114 then
                            if r12 < r10 then
                                _pc4 = 19100107
                            else
                                _pc4 = 19100109
                            end
                        elseif _pc4 == 19100116 then
                            if r14 then
                                _pc4 = 19100118
                            else
                                _pc4 = 19100058
                            end
                        elseif _pc4 == 19100118 then
                            if 0 < r13 then
                                _pc4 = 19100114
                            else
                                _pc4 = 19100058
                            end
                        elseif _pc4 == 19100121 then
                            if r12 >= 1 then
                                _pc4 = 19100116
                            else
                                _pc4 = 19100089
                            end
                        else
                            break
                        end
                    end
                    if r7 then
                        return r7, r5
                    else
                        return r26
                    end
                else
                    return r12
                end
            else
                return r12
            end
        else
            return r12
        end
    end
end

fn_892 = function(__up)
    return function()
        if __up[1][1] then
            return __up[2][1]()
        else
            return
        end
    end
end

EnvCheck_TimeTrial_1725 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r3, r4, r5, r7, r8, r9, r10, r13, r15, r16
        r15 = {}
        r5 = pcall
        r7 = fn_892({ __up[1], __up[2] })
        r3, r4 = r5(r7)
        r13 = r4
        if not r3 then
            r13 = r16
        end
        r7 = pairs
        r8 = table.pack(getgenv().BreakableFolder:GetChildren())
        r4 = r8
        r3, r4, r5 = r7(table.unpack(r4, 1, r4.n))
        _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r3, r4, r5)
        local _pc = 19100066
        while _pc do
            if _pc == 19100066 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r3, r4 = _tv1, _tv2
                    _pc = 19100055
                else
                    break
                end
            elseif _pc == 19100035 then
                r8 = table.insert
                r8(r15, r9)
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r3, r4 = _tv1, _tv2
                    _pc = 19100055
                else
                    break
                end
            elseif _pc == 19100037 then
                if r13 then
                    _pc = 19100049
                else
                    _pc = 19100066
                end
            elseif _pc == 19100042 then
                if r7 ~= "TimeTrial" then
                    _pc = 19100037
                else
                    _pc = 19100035
                end
            elseif _pc == 19100049 then
                if r7 ~= r13 then
                    _pc = 19100066
                else
                    _pc = 19100052
                end
            elseif _pc == 19100052 then
                r7 = table.insert
                r7(r15, r9)
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r3, r4 = _tv1, _tv2
                    _pc = 19100055
                else
                    break
                end
            elseif _pc == 19100055 then
                r7 = r4:GetAttribute("ParentID")
                r9 = r4
                r8 = r9:GetAttribute("BreakableID")
                if not r8 then
                    r10 = r4
                    r9 = r10:GetAttribute("id")
                end
                r10 = r4
                r9 = r10:GetAttribute("BreakableUID")
                if r9 then
                    _pc = 19100042
                else
                    _pc = 19100066
                end
            else
                break
            end
        end
        return r15
    end
end

fn_1731 = function(__up)
    return function()
        local r2
        r2 = __up[1][1].GetMaximumZone(__up[2][1])
        if r2 then
            r2 = r2.ZoneNumber
            if r2 <= 98 then
                return 1
            elseif r2 <= 198 then
                return 2
            elseif r2 <= 238 then
                return 3
            else
                return 4
            end
        else
            return 1
        end
    end
end

fn_1756 = function(__up)
    return function(arg1, arg2)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r5
        r2 = pairs
        r2, r3, r4 = r2(arg2)
        _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
        local _pc = 19100034
        while _pc do
            if _pc == 19100034 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 19100035
                else
                    break
                end
            elseif _pc == 19100008 then
                arg2[r2] = __up[1][1]
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 19100035
                else
                    break
                end
            elseif _pc == 19100035 then
                r5 = type(r3)
                if r5 ~= "function" then
                    _pc = 19100034
                else
                    _pc = 19100008
                end
            else
                break
            end
        end
    end
end

Crypto_Flag_1697 = function(__up)
    return function(arg1)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r1, r2, r3, r4, r5, r6, r7, r8, r9, r11, r32
        r1 = __up[1][1].Get
        r6 = r1()
        if r6 then
            if r6.Inventory then
                if r6.Inventory.Misc then
                    if FLAG_NAME then
                        if FLAG_NAME ~= "" then
                            r1 = pairs
                            r2 = r6.Inventory.Misc
                            r1, r2, r3 = r1(r2)
                            for _tv1, _tv2 in __tfor_prep(r1, r2, r3) do
                                r1, r2 = _tv1, _tv2
                                if not (r2.id ~= FLAG_NAME) then
                                    return r1, bit32.bxor(arg1, 302423168), FLAG_NAME
                                end
                            end
                        end
                    end
                    r2 = r6.Inventory.Misc
                    r4 = pairs
                    r4, r5, r6 = r4(r2)
                    _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r4, r5, r6)
                    while true do
                        while true do
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] == nil then
                                break
                            end
                            r4, r5 = _tv1, _tv2
                            r8 = r5.id
                            if r8 then
                                r7 = string.find(r8, "Flag")
                                if r7 then
                                    return r4, 127002108, r8
                                end
                            end
                        end
                        if not not r2 then
                            return r32, 127002108, r32
                        end
                    end
                else
                    return r11, 127002108
                end
            else
                return r5, 127002108
            end
        else
            return r9, 127002108
        end
    end
end

Helper_FlexibleFlags_Consume_1758 = function(__up)
    return function(arg1)
        local r2, r24, r25
        r2 = __up[1][1](33)
        if r2 then
            return false
        else
            r2 = Crypto_Flag_1697({ __up[2] })
            r24, r25, arg1 = r2(362248572)
            if not r24 then
                return false
            end
            if arg1 then
                __up[3][1].Invoke("FlexibleFlags_Consume", arg1, r24)
                return true
            end
            return false
        end
    end
end

fn_1770 = function(__up)
    return function()
        local r2, r5
        r2 = __up[1][1].GetEquippedItem
        r5 = r2()
        if r5 then
            r2 = r5:GetId()
            if __up[1][1].IsCharged(r2) then
                __up[1][1].Activate(r2)
                task.wait(1)
                return
            else
                return
            end
        else
            return
        end
    end
end

Helper_Basic_Coin_Jar_1782 = function(__up)
    return function(arg1)
        local r1
        r1 = __up[1][1](68)
        if r1 then
            return false
        else
            r1 = __up[2][1]("Basic Coin Jar", "Misc")
            if r1 then
                r1 = __up[3][1]("Basic Coin Jar", "Misc")
                if r1 then
                    __up[4][1].Invoke("CoinJar_Spawn", r1)
                    return true
                else
                    return false
                end
            else
                return false
            end
        end
    end
end

fn_3005 = function(...)
    return
end

AntiDebug_Fn_1814 = function(__up)
    return function()
        if __up[1][1].Move then
            hookfunction(__up[1][1].Move, fn_3005)
            return
        else
            return
        end
    end
end

Helper_Mini_Lucky_Block_1818 = function(__up)
    return function(arg1)
        local r1
        r1 = __up[1][1](44)
        if r1 then
            return false
        else
            r1 = __up[2][1]("Mini Lucky Block", "Misc")
            if r1 then
                r1 = __up[3][1]("Mini Lucky Block", "Misc")
                if r1 then
                    __up[4][1].Invoke("MiniLuckyBlock_Consume", r1)
                    return true
                else
                    return false
                end
            else
                return false
            end
        end
    end
end

fn_1860 = function(__up)
    return function(arg1)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r1, r2, r3, r4, r6
        if arg1 then
            r1 = pairs
            r1, r2, r3 = r1(arg1)
            _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r1, r2, r3)
            local _pc2 = 19100016
            while _pc2 do
                if _pc2 == 19100016 then
                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                    _tfor_var[1] = _tv1
                    if _tfor_var[1] ~= nil then
                        r1, r2 = _tv1, _tv2
                        _pc2 = 19100046
                    else
                        break
                    end
                elseif _pc2 == 19100023 then
                    r4 = table.insert
                    r4(__up[2][1], r2.ePet.euid)
                    r6 = r2.ePet.euid
                    __up[1][1][r6] = true
                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                    _tfor_var[1] = _tv1
                    if _tfor_var[1] ~= nil then
                        r1, r2 = _tv1, _tv2
                        _pc2 = 19100046
                    else
                        break
                    end
                elseif _pc2 == 19100031 then
                    if __up[1][1][r2.ePet.euid] then
                        _pc2 = 19100016
                    else
                        _pc2 = 19100023
                    end
                elseif _pc2 == 19100037 then
                    if r2.ePet.euid then
                        _pc2 = 19100031
                    else
                        _pc2 = 19100016
                    end
                elseif _pc2 == 19100046 then
                    if r2.ePet then
                        _pc2 = 19100037
                    else
                        _pc2 = 19100016
                    end
                else
                    break
                end
            end
            return
        else
            return
        end
    end
end

Helper_Pick_Starter_Pets_1861 = function(__up)
    return function()
        local r2, r5
        while true do
            r2 = __up[1][1].Get()
            if r2 then
                break
            end
            r2 = task.wait
            r2(0.5)
        end
        r2 = __up[1][1].Get()
        if r2.PickedStarterPet then
            return
        else
            __up[2][1].Invoke("Pick Starter Pets", "Cat")
            r2 = print
            r5 = "Picked Cat"
            r2(r5)
            return
        end
    end
end

EnvCheck_Fn_1874 = function()
    return getgenv().CurrentZone
end

Add_2 = function()
    return
end

fn_1896 = function(__up)
    return function()
        local r2
        __up[1][1]()
        while true do
            r2 = task.wait
            r2(2)
            __up[2][1]()
            __up[3][1]()
        end
    end
end

Auth_CoreGui_1905 = function(__up)
    return function(arg1, arg2)
        local r2, r33
        if arg2 then
            return
        elseif arg1.KeyCode ~= Enum.KeyCode.X then
            return
        else
            __up[1][1] = not __up[1][1]
            arg1 = __up[2][1]
            r33 = arg1:GetService("CoreGui")
            arg2 = r33
            arg1 = arg2.FindFirstChild
            arg1 = arg1(arg2, "GUI")
            if arg1 then
                r2 = __up[1][1]
                arg1.Enabled = r2
                return
            else
                return
            end
        end
    end
end

fn_1910 = function(__up)
    return function()
        local r3, r5
        r3 = __up[1][1]()
        if r3 then
            r5 = __up[3][1].GetMaximumZone(__up[4][1])
            if r5 then
                if r5.ZoneNumber then
                    return r3 == r5.ZoneNumber
                else
                    return false
                end
            else
                return false
            end
        elseif __up[2][1] then
            return false
        else
            return
        end
    end
end

AutoTapEffect = function()
    return
end

EnvCheck_Party_Box_1915 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r6, r8, r13
        r2 = getgenv()
        if r2.Config.AutoUsePartyBox then
            r2 = getgenv()
            local _pc2 = -1
            while _pc2 do
                if _pc2 == -1 then
                    if r2.Config.AutoRank.Enable then
                        r2 = __up[1][1]()
                        if r2 then
                            return
                        end
                    end
                    r2 = __up[2][1].Get()
                    if not r2 then
                        return
                    end
                    if not r2.Inventory then
                        return
                    end
                    if not r2.Inventory.Misc then
                        return
                    end
                    r8 = r2.Inventory.Misc
                    r2 = pairs
                    r2, r3, r4 = r2(r8)
                    _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
                    _pc2 = 19100054
                elseif _pc2 == 800038 then
                    if r6 then
                        __up[3][1].Network.PartyBox_Consume:InvokeServer(r6)
                        return
                    else
                        return
                    end
                elseif _pc2 == 19100028 then
                    if r3.id ~= "Party Box" then
                        _pc2 = 19100054
                    else
                        _pc2 = 19100049
                    end
                elseif _pc2 == 19100049 then
                    r6 = r2
                    _pc2 = 800038
                elseif _pc2 == 19100054 then
                    r6 = r13
                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                    _tfor_var[1] = _tv1
                    if _tfor_var[1] ~= nil then
                        r2, r3 = _tv1, _tv2
                        _pc2 = 19100028
                    else
                        _pc2 = 800038
                    end
                else
                    break
                end
            end
        else
            return
        end
    end
end

Helper_RainbowMachine_Activate_2462 = function(__up)
    return function()
        return __up[1][1].Invoke("RainbowMachine_Activate", __up[2][1], __up[3][1])
    end
end

Loader_Fn_1323 = function(__up)
    return function()
        local r4, r5, r7, r9
        r7 = pcall
        r9 = Helper_RainbowMachine_Activate_2462({ __up[1], __up[2], __up[3] })
        r4, r5 = r7(r9)
        if r4 then
            r4 = r5 == true
        end
        __up[4][1] = r4
        task.wait(1)
    end
end

Helper_Doing_Quest_Type_5_1923 = function(__up)
    return function(arg1)
        local _C8 = { nil }
        local r1, r2, r3
        r3 = 1
        r1, r2 = __up[1][1](arg1, r3)
        if not r1 then
            return false
        else
            __up[2][1]("Doing Quest Type 5", 1)
            print("Doing Quest Type 5")
            _C8[1] = false
            __up[3][1](Vector3.new(658, 17, 1793), Loader_Fn_1323({ __up[4], { r1 }, { r2 }, _C8 }))
            return _C8[1]
        end
    end
end

Crypto_ReplicatedStorage_1930 = function(__up)
    return function()
        local r2
        r2 = (require(__up[1][1]:GetService("ReplicatedStorage").Library.Client.LoginStreakCmds).CanClaim)()
        if bit32.bxor(__up[3][1], 255074487) ~= 86731859 then
            __up[3][1] = bit32.bxor(__up[3][1], 412845875)
            if r2 then
                r2 = __up[2][1].Invoke
                r2("Login Streaks: Claim")
                return
            else
                return
            end
        elseif r2 then
            __up[2][1].Invoke("Login Streaks: Claim")
            return
        else
            return
        end
    end
end

Helper_UpgradeEnchantsMachine_A_824 = function(__up)
    return function()
        return __up[1][1].Invoke("UpgradeEnchantsMachine_Activate", __up[2][1], __up[3][1])
    end
end

Loader_Fn_2627 = function(__up)
    return function()
        local r2, r3, r5, r9
        r5 = pcall
        r9 = Helper_UpgradeEnchantsMachine_A_824({ __up[1], __up[2], __up[3] })
        r2, r3 = r5(r9)
        if r2 then
            r2 = r3 == true
        end
        __up[4][1] = r2
    end
end

fn_970 = function(__up)
    return function()
        __up[1][1](Vector3.new(913, 17, 482), Loader_Fn_2627({ __up[2], __up[3], __up[4], __up[5] }))
    end
end

Crypto_Doing_Quest_Type_15_1933 = function(__up)
    return function(arg1, arg2)
        local _C2 = { nil }
        local _C4 = { nil }
        local r3, r5, r6, r7
        _C2[1] = __up[1][1]
        if _C2[1] then
            return false
        else
            r3 = arg1.Amount
            _C2[1] = tonumber(r3)
            if _C2[1] then
                r5 = _C2[1]
            else
                _C2[1] = 0
                r5 = _C2[1]
            end
            _C2[1] = 0
            if r5 <= _C2[1] then
                _C2[1] = false
                return _C2[1]
            else
                r7 = __up[2][1](r5)
                _C2[1] = not r7
                if _C2[1] then
                    return false
                else
                    _C2[1] = __up[3][1].Get()
                    if _C2[1] then
                        r3 = _C2[1].Inventory.Enchant
                        if r3 then
                            _C2[1] = _C2[1].Inventory.Enchant[r7]
                        else
                            _C2[1] = r3
                        end
                    end
                    r3 = tonumber
                    if _C2[1] then
                        _C2[1] = _C2[1].tn
                    end
                    r3 = r3(_C2[1])
                    if not r3 then
                        r3 = 1
                    end
                    _C4[1] = r3 + 1
                    _C2[1] = __up[5][1](__up[4][1](r3, _C4[1], r5))
                    if _C2[1] then
                        __up[1][1] = true
                        __up[6][1]("Doing Quest Type 15", 1)
                        _C2[1] = bit32.bxor(1136762692, 3648155674)
                        print("Doing Quest Type 15")
                        _C2[1] = false
                        r6 = fn_970({ __up[7], __up[8], { r7 }, { r5 }, _C2 })
                        _C4[1] = bit32.bxor(439809960, bit32.bor(2595483486 + 2017491848, 0))
                        pcall(r6)
                        __up[1][1] = false
                        return _C2[1]
                    else
                        return false
                    end
                end
            end
        end
    end
end

fn_1992 = function(__up)
    return function()
        __up[2][1](__up[1][1]:GetDescendants(), fullOptimize)
    end
end

Create = function()
    return
end

Helper_EquipSlotsMachine_Reques_1445 = function(__up)
    return function()
        return __up[1][1].Invoke("EquipSlotsMachine_RequestPurchase", __up[2][1])
    end
end

Loader_Diamonds_2065 = function(__up)
    return function()
        local r2, r3, r5, r8, r10
        if __up[1][1] then
            return
        else
            r2 = __up[2][1].Get()
            if r2 then
                r3 = __up[3][1].GetMaxPurchasableEquipSlots()
                r5 = type(r3)
                if r5 ~= "number" then
                    return
                else
                    r2 = r2.PetSlotsPurchased
                    if not r2 then
                        r2 = 0
                    end
                    r10 = r2 + 1
                    if r3 < r10 then
                        return
                    else
                        r2 = __up[4][1].CalcPetSlotPrice(r10)
                        if r2 then
                            r3 = __up[5][1].Get("Diamonds")
                            if r3 then
                                if r3 < r2 then
                                    return
                                end
                            else
                                if 0 < r2 then
                                    return
                                end
                            end
                            r5 = pcall
                            r8 = Helper_EquipSlotsMachine_Reques_1445({ __up[6], { r10 } })
                            r2, r3 = r5(r8)
                            if r2 then
                                if not (r3 ~= true) then
                                    __up[7][1]("Bought Equip Slot " .. r10, 1)
                                end
                            end
                            __up[1][1] = false
                            return
                        else
                            return
                        end
                    end
                end
            else
                return
            end
        end
    end
end

Helper_Diamonds_2069 = function(__up)
    return function()
        return __up[1][1].Get("Diamonds")
    end
end

fn_2075 = function(__up)
    return function(arg1, arg2, arg3, arg4)
        local r2, r3, r4, r7, r8, r10, r11, r22
        r8 = #arg1
        if r8 ~= 0 then
            r10 = arg2 % r8
            local _pc2 = -1
            while _pc2 do
                if _pc2 == -1 then
                    if not (r10 ~= 0) then
                        r10 = r8
                    end
                    r11 = 0
                    if r11 < r8 then
                        while true do
                            r4 = arg1[r10]
                            if r4 then
                                if r4 ~= "" then
                                    r3 = r4
                                    r2 = r3.gsub
                                    r4 = r2(r3, "%s+$", "")
                                    r3 = __up[1][1](r4, arg3, arg4)
                                    if r3 then
                                        return r3, r10
                                    end
                                end
                            end
                            r10 = r10 + 1
                            if r8 < r10 then
                                r10 = 1
                            end
                            r11 = r11 + 1
                            if not (r11 < r8) then
                                break
                            end
                        end
                    end
                    return r22, r22
                else
                    break
                end
            end
        else
            return r7, r7
        end
    end
end

fn_696 = function(__up)
    return function()
        __up[1][1].Leave(true)
    end
end

Loader_Fn_2081 = function(__up)
    return function()
        setthreadidentity(2)
        pcall(fn_696({ __up[1] }))
        setthreadidentity(8)
    end
end

ApplyShinyParticles = function()
    return
end

Helper_Idle_Tracking_Stop_Timer_2112 = function(__up)
    return function()
        local r5
        while true do
            task.wait(300)
            r5 = __up[1][1].Fire
            r5("Idle Tracking: Stop Timer")
        end
    end
end

Helper_Enchants_2116 = function(__up)
    return function(arg1, arg2, arg3)
        local _for_idx, _for_lim, _for_step = {}, {}, {}
        local r1, r2, r5, r6
        r1 = {
            0,
            50,
            200,
            1000,
            4500,
            20000,
            40000,
            80000,
            400000,
            1200000,
        }
        r5 = 0
        _for_idx[1], _for_lim[1], _for_step[1] = arg1 + 1 - 1, arg2 + 0, 1 + 0
        _for_idx[1] += _for_step[1]
        if (if _for_step[1] <= 0 then _for_idx[1] >= _for_lim[1] else _for_idx[1] <= _for_lim[1]) then
            r2 = _for_idx[1]
            local _pc2 = 5100049
            while _pc2 do
                if _pc2 == 5100049 then
                    while true do
                        r2 = r1[r2]
                        if not r2 then
                            r2 = 0
                        end
                        r5 = r5 + r2
                        _for_idx[1] += _for_step[1]
                        if (if _for_step[1] <= 0 then _for_idx[1] >= _for_lim[1] else _for_idx[1] <= _for_lim[1]) then
                            r2 = _for_idx[1]
                        else
                            break
                        end
                    end
                    break
                else
                    break
                end
            end
        end
        r6 = math.ceil
        if not arg3 then
            arg3 = 1
        end
        return r6(r5 * arg3 * (1 - __up[1][1].GetPerkPower("Enchants", "CheaperEnchants") / 100))
    end
end

fn_3129 = function(__up)
    return function(arg1)
        __up[1][1][arg1.uid] = arg1
        if __up[2][1] then
            __up[2][1](arg1)
            return
        else
            return
        end
    end
end

fn_2125 = function(__up)
    return function(arg1)
        __up[1][1](fn_3129({ __up[2], { arg1 } }))
    end
end

Helper_Pets_ToggleFavoriteMode_2136 = function(__up)
    return function()
        local r4, r6
        r4 = task.wait
        r6 = 3
        r4(r6)
        while true do
            r4 = require
            r6 = __up[1][1].ReplicatedStorage.Library.Client.PetCmds
            r4 = (r4(r6).IsEquippingOne)()
            if not r4 then
                r4 = __up[2][1].Fire
                r4("Pets_ToggleFavoriteMode")
            end
            r4 = task.wait
            r6 = 10
            r4(r6)
        end
    end
end

ProgressBars = function(__up)
    return function()
        return __up[1][1]
    end
end

fn_406 = function(__up)
    return function()
        __up[1][1]:InvokeServer(__up[2][1], __up[3][1])
    end
end

Crypto_ReplicatedStorage_2160 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local _C14 = { nil }
        local r2, r3, r4, r6, r7, r8, r10, r11, r12, r13, r15, r17, r18
        r2 = getgenv()
        r17 = r2.Config
        if r17 then
            if r17.AutoOpen then
                r10 = __up[1][1]:GetService("ReplicatedStorage")
                r12 = r10
                r11 = r12:WaitForChild("Network")
                _C14[1] = r11
                r13 = _C14[1]:WaitForChild("GiftBag_Open")
                if not r13 then
                    return
                else
                    local _pc4 = 19100170
                    while _pc4 do
                        if _pc4 == 19100170 then
                            while true do
                                while true do
                                    task.wait(5)
                                    r2 = __up[2][1].Get
                                    r15 = r2()
                                    if r15 then
                                        break
                                    end
                                end
                                if r15.Inventory then
                                    break
                                end
                            end
                            r2 = ipairs
                            r3 = r17.AutoOpen
                            r2, r3, r4 = r2(r3)
                            _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r2, r3 = _tv1, _tv2
                                _pc4 = 19100156
                            else
                                _pc4 = 19100161
                            end
                        elseif _pc4 == 19100080 then
                            r6 = task.wait
                            r6(0.2)
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r2, r3 = _tv1, _tv2
                                _pc4 = 19100156
                            else
                                _pc4 = 19100161
                            end
                        elseif _pc4 == 19100085 then
                            _C14[1] = pairs
                            r10, r11, r12 = _C14[1](r7)
                            _tfor_fn[3], _tfor_st[3], _tfor_var[3] = __tfor_prep(r10, r11, r12)
                            _pc4 = 19100092
                        elseif _pc4 == 19100090 then
                            local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                            _tfor_var[2] = _tv1
                            if _tfor_var[2] ~= nil then
                                r6, r7 = _tv1, _tv2
                                _pc4 = 19100085
                            else
                                _pc4 = 19100080
                            end
                        elseif _pc4 == 19100092 then
                            local _tv1, _tv2 = _tfor_fn[3](_tfor_st[3], _tfor_var[3])
                            _tfor_var[3] = _tv1
                            if _tfor_var[3] ~= nil then
                                r10, r11 = _tv1, _tv2
                                _pc4 = 19100105
                            else
                                _pc4 = 19100090
                            end
                        elseif _pc4 == 19100093 then
                            while true do
                                r10 = math.min(r11, 100)
                                r12 = pcall
                                r18 = fn_406({ { r13 }, { r3 }, { r10 } })
                                _C14[1] = bit32.bxor(267854148, 230191927 + 124929465)
                                r12(r18)
                                r11 = r11 - r10
                                if 0 < r11 then
                                    r12 = task.wait
                                    r12(0.3)
                                end
                                if not (0 < r11) then
                                    break
                                end
                            end
                            _pc4 = 19100090
                        elseif _pc4 == 19100105 then
                            _C14[1] = r11.id
                            if _C14[1] ~= r3 then
                                _pc4 = 19100092
                            else
                                _pc4 = 19100110
                            end
                        elseif _pc4 == 19100110 then
                            r11 = r11._am
                            if r11 then
                                _pc4 = 19100140
                            else
                                _pc4 = 19100133
                            end
                        elseif _pc4 == 19100133 then
                            r11 = 1
                            _pc4 = 19100093
                        elseif _pc4 == 19100140 then
                            if 0 < r11 then
                                _pc4 = 19100093
                            else
                                _pc4 = 19100090
                            end
                        elseif _pc4 == 19100156 then
                            r6 = pairs
                            r7 = r15.Inventory
                            r6, r7, r8 = r6(r7)
                            _tfor_fn[2], _tfor_st[2], _tfor_var[2] = __tfor_prep(r6, r7, r8)
                            local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                            _tfor_var[2] = _tv1
                            if _tfor_var[2] ~= nil then
                                r6, r7 = _tv1, _tv2
                                _pc4 = 19100085
                            else
                                _pc4 = 19100080
                            end
                        elseif _pc4 == 19100161 then
                            r2 = task.wait
                            r3 = 1
                            r2(r3)
                            _pc4 = 19100170
                        else
                            break
                        end
                    end
                    return
                end
            else
                return
            end
        else
            return
        end
    end
end

Helper_ReplicatedStorage_2161 = function(__up)
    return function()
        local _for_idx, _for_lim, _for_step = {}, {}, {}
        local r2, r3, r4, r6, r8, r10
        r8 = require
        r3 = __up[1][1]
        r4 = "ReplicatedStorage"
        r2 = (r3:GetService(r4).Library).Client.ForeverPackCmds
        r8 = r8(r2)
        local _pc = 800014
        while _pc do
            if _pc == 800014 then
                r2 = __up[2][1].Get
                r10 = r2()
                if r10 then
                    _pc = 800070
                else
                    _pc = 800024
                end
            elseif _pc == 800024 then
                r2 = r8.GetState("Default")
                if r2 then
                    if not (r2.Slot ~= 0) then
                        r2 = r8.Claim
                        r2("Default")
                    end
                end
                r2 = task.wait
                r2(30)
                _pc = 800014
            elseif _pc == 800028 then
                if r3 <= r2 then
                    _pc = 800052
                else
                    _pc = 800058
                end
            elseif _pc == 800032 then
                if 0 <= r2 then
                    _pc = 800052
                else
                    _pc = 800058
                end
            elseif _pc == 800039 then
                r3 = __up[3][1].FreeGifts[r4].WaitTime
                if r3 then
                    _pc = 800028
                else
                    _pc = 800032
                end
            elseif _pc == 800043 then
                r6 = table.find
                r3 = r10.FreeGiftsRedeemed
                if not r3 then
                    r3 = {}
                end
                r2 = r6(r3, r4)
                if r2 then
                    _pc = 800058
                else
                    _pc = 800061
                end
            elseif _pc == 800049 then
                _pc = 800024
            elseif _pc == 800052 then
                r2 = __up[4][1].Invoke
                r2("Redeem Free Gift", r4)
                _for_idx[1] += _for_step[1]
                if (if _for_step[1] <= 0 then _for_idx[1] >= _for_lim[1] else _for_idx[1] <= _for_lim[1]) then
                    r4 = _for_idx[1]
                    _pc = 800043
                else
                    _pc = 800049
                end
            elseif _pc == 800058 then
                _for_idx[1] += _for_step[1]
                if (if _for_step[1] <= 0 then _for_idx[1] >= _for_lim[1] else _for_idx[1] <= _for_lim[1]) then
                    r4 = _for_idx[1]
                    _pc = 800043
                else
                    _pc = 800049
                end
            elseif _pc == 800061 then
                r2 = r10.FreeGiftsTime
                if __up[3][1].FreeGifts[r4] then
                    _pc = 800039
                else
                    _pc = 800032
                end
            elseif _pc == 800070 then
                _for_idx[1], _for_lim[1], _for_step[1] = 1 - 1, 12 + 0, 1 + 0
                _pc = 800058
            else
                break
            end
        end
    end
end

Helper_Doing_Quest_Type_42_2165 = function(__up)
    return function(arg1, arg2)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r1, r2, r3, r4, r5, r6, r7, r8, r9
        r1 = __up[1][1].GetNextZone()
        if r1 ~= r5 then
            return false
        else
            r6 = arg1.UID
            r7 = tostring(arg2)
            r1 = tonumber
            r2 = arg1.Type
            r8 = r1(r2)
            if not r8 then
                r8 = 42
            end
            __up[2][1]("Doing Quest Type 42", 3)
            r1 = print
            r1("Doing Quest Type 42")
            local _pc2 = 19100022
            while _pc2 do
                if _pc2 == 19100022 then
                    __up[3][1](__up[4][1](247).Position, 0)
                    task.wait(0.5)
                    r1 = __up[5][1].Get
                    r5 = r1()
                    if r5 then
                        r1 = __up[5][1].Get()
                        r5 = r1.Goals
                    end
                    r9 = true
                    if r5 then
                        _pc2 = 19100128
                    else
                        _pc2 = 19100051
                    end
                elseif _pc2 == 19100051 then
                    if r9 then
                        break
                    else
                        _pc2 = 19100022
                    end
                elseif _pc2 == 19100096 then
                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                    _tfor_var[1] = _tv1
                    if _tfor_var[1] ~= nil then
                        r1, r2 = _tv1, _tv2
                        _pc2 = 19100103
                    else
                        _pc2 = 19100098
                    end
                elseif _pc2 == 19100098 then
                    if r9 then
                        break
                    else
                        _pc2 = 19100022
                    end
                elseif _pc2 == 19100103 then
                    r4 = tostring(r1)
                    if r4 ~= r7 then
                        _pc2 = 19100096
                    else
                        _pc2 = 19100123
                    end
                elseif _pc2 == 19100107 then
                    r1 = tonumber
                    r3 = r2.Progress
                    if not r3 then
                        r3 = 0
                    end
                    r1 = r1(r3)
                    r3 = tonumber
                    r2 = r2.Amount
                    if not r2 then
                        r2 = 0
                    end
                    r2 = r3(r2)
                    if r1 < r2 then
                        r9 = false
                    end
                    _pc2 = 19100098
                elseif _pc2 == 19100110 then
                    if r2.UID == r6 then
                        _pc2 = 19100107
                    else
                        _pc2 = 19100098
                    end
                elseif _pc2 == 19100116 then
                    r4 = r2.Type
                    r3 = tonumber(r4)
                    if r3 == r8 then
                        _pc2 = 19100107
                    else
                        _pc2 = 19100098
                    end
                elseif _pc2 == 19100123 then
                    if r6 then
                        _pc2 = 19100110
                    else
                        _pc2 = 19100116
                    end
                elseif _pc2 == 19100128 then
                    r1 = pairs
                    r1, r2, r3 = r1(r5)
                    _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r1, r2, r3)
                    _pc2 = 19100096
                else
                    break
                end
            end
            r1 = __up[4][1](279).Position
            __up[3][1](r1, 0)
            return true
        end
    end
end

fn_2179 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r4, r5, r6, r8, r9, r11
        r11 = {}
        r2 = __up[1][1].Get
        r4 = r2()
        if r4 then
            if r4.EquippedEnchants then
                r8 = r4.EquippedEnchants
                r4 = pairs
                r4, r5, r6 = r4(r8)
                _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r4, r5, r6)
                local _pc3 = 19100038
                while _pc3 do
                    if _pc3 == 19100038 then
                        local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                        _tfor_var[1] = _tv1
                        if _tfor_var[1] ~= nil then
                            r4, r5 = _tv1, _tv2
                            _pc3 = 19100030
                        else
                            break
                        end
                    elseif _pc3 == 19100020 then
                        r2 = { uid = r5 }
                        r9 = r8:GetId()
                        r2.id = r9
                        r8 = r8:GetTier()
                        r2.tier = r8
                        r11[r4] = r2
                        local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                        _tfor_var[1] = _tv1
                        if _tfor_var[1] ~= nil then
                            r4, r5 = _tv1, _tv2
                            _pc3 = 19100030
                        else
                            break
                        end
                    elseif _pc3 == 19100030 then
                        r9 = __up[2][1]
                        r8 = r9:Get(r5)
                        if r8 then
                            _pc3 = 19100020
                        else
                            _pc3 = 19100038
                        end
                    else
                        break
                    end
                end
                return r11
            else
                return r11
            end
        else
            return r11
        end
    end
end

New = function()
    return
end

Loader_Part_2194 = function(__up)
    return function(arg1, arg2)
        local r2, r3, r9, r11
        r9 = __up[1][1]()
        if r9 then
            if __up[2][1] then
                r2 = pcall
                r3 = __up[2][1].Destroy
                r2(r3, __up[2][1])
            end
            r11 = Instance.new("Part")
            r11.Size = Vector3.new(50, 1, 50)
            r11.Name = "67"
            r11.Position = Vector3.new(arg1.X, arg1.Y - 3.3, arg1.Z)
            r11.Anchored = true
            r11.CanCollide = true
            r11.Transparency = 1
            r11.Parent = __up[3][1]
            __up[2][1] = r11
            r2 = CFrame.new(arg1.X, arg1.Y, arg1.Z)
            r3 = CFrame.Angles
            if not arg2 then
                arg2 = 0
            end
            r9.CFrame = r2 * r3(0, arg2, 0)
            return
        else
            return
        end
    end
end

fn_2198 = function()
    return 200
end

Loader_Fn_3106 = function(__up)
    return function()
        local r12
        pcall(__up[1][1], __up[2][1], __up[3][1])
        __up[4][1][__up[5][1]] = r12
    end
end

Crypto_Fn_2219 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local _C11 = { nil }
        local r2, r3, r4, r6, r8, r10, r12, r14, r15
        local _pc = 5100101
        while _pc do
            if _pc == 5100101 then
                r2 = task.wait(1)
                if r2 then
                    _pc = 5100010
                else
                    break
                end
            elseif _pc == 5100010 then
                r2 = getgenv()
                if r2.Config.AutoRank.Enable then
                    _pc = 5100019
                else
                    _pc = 5100101
                end
            elseif _pc == 5100019 then
                r2 = getgenv()
                if r2.isCollectingRelics then
                    _pc = 5100088
                else
                    _pc = 5100085
                end
            elseif _pc == 5100023 then
                r8 = r8.Goals
                if r8 then
                    _pc = 5100025
                else
                    _pc = 5100101
                end
            elseif _pc == 5100025 then
                r2 = pairs
                r2, r3, r4 = r2(r8)
                _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
                _pc = 5100093
            elseif _pc == 5100029 then
                if __up[2][1][r6] then
                    _pc = 5100040
                else
                    _pc = 5100093
                end
            elseif _pc == 5100032 then
                r6 = r3.Type
                if r6 then
                    _pc = 5100029
                else
                    _pc = 5100093
                end
            elseif _pc == 5100034 then
                r10 = tick()
                _C11[1] = teleportMutexTime
                if r10 - _C11[1] < 10 then
                    _pc = 5100046
                else
                    _pc = 5100075
                end
            elseif _pc == 5100040 then
                r8 = __up[3][1][r6]
                if not r8 then
                    _pc = 5100093
                else
                    _pc = 5100071
                end
            elseif _pc == 5100044 then
                if teleportMutex then
                    _pc = 5100034
                else
                    _pc = 5100075
                end
            elseif _pc == 5100046 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 5100032
                else
                    _pc = 5100082
                end
            elseif _pc == 5100056 then
                r10 = tostring(r2)
                r12 = tostring
                r6 = r12(r6)
                r15 = r3.UID
                r14 = tostring(r15)
                r6 = r10 .. "_" .. r6 .. "_" .. r14
                if __up[5][1][r6] then
                    _pc = 5100093
                else
                    _pc = 5100044
                end
            elseif _pc == 5100071 then
                r10 = __up[4][1](r3)
                if r10 then
                    _pc = 5100056
                else
                    _pc = 5100093
                end
            elseif _pc == 5100075 then
                __up[5][1][r6] = true
                r10 = task.spawn
                r12 = Loader_Fn_3106({ { r8 }, { r3 }, { r2 }, __up[5], { r6 } })
                _C11[1] = bit32.bxor(271199003, 2770437736 - 2274597964)
                r10(r12)
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 5100032
                else
                    _pc = 5100082
                end
            elseif _pc == 5100082 then
                _pc = 5100101
            elseif _pc == 5100085 then
                r2 = __up[1][1].Get
                r8 = r2()
                if r8 then
                    _pc = 5100023
                else
                    _pc = 5100101
                end
            elseif _pc == 5100088 then
                r2 = task.wait
                r2(1)
                _pc = 5100101
            elseif _pc == 5100093 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 5100032
                else
                    _pc = 5100082
                end
            else
                break
            end
        end
    end
end

AddEndListener = function(arg1)
    return
end

CreateSketchParticle = function()
    return
end

fn_2288 = function(__up)
    return function(arg1)
        local _for_idx, _for_lim, _for_step = {}, {}, {}
        local r1, r2, r4, r36
        r4 = 0
        _for_idx[1], _for_lim[1], _for_step[1] = arg1.Start - 1, arg1.End + 0, 1 + 0
        _for_idx[1] += _for_step[1]
        if (if _for_step[1] <= 0 then _for_idx[1] >= _for_lim[1] else _for_idx[1] <= _for_lim[1]) then
            r1 = _for_idx[1]
            local _pc2 = 19100003
            while _pc2 do
                if _pc2 == 19100003 then
                    r2 = __up[1][1].CalcEggSlotPrice
                    r1 = r2(r1)
                    if r1 then
                        _pc2 = 19100006
                    else
                        return r36
                    end
                elseif _pc2 == 19100006 then
                    r4 = r4 + r1
                    _for_idx[1] += _for_step[1]
                    if (if _for_step[1] <= 0 then _for_idx[1] >= _for_lim[1] else _for_idx[1] <= _for_lim[1]) then
                        r1 = _for_idx[1]
                        _pc2 = 19100003
                    else
                        return r4
                    end
                else
                    break
                end
            end
        else
            return r4
        end
    end
end

Helper_Breakable_Sprinkler_1687 = function(__up)
    return function()
        return __up[1][1].Consume("Breakable Sprinkler", __up[2][1], 1)
    end
end

Crypto_Breakable_Sprinkler_409 = function(__up)
    return function(arg1)
        local _C13 = { nil }
        local r4, r6, r7, r8, r9, r11
        r6 = __up[1][1]()
        if r6 then
            r7 = __up[2][1].GetActiveSprinkler
            r6 = r7(r6)
            if r6 then
                return 251474236, false
            else
                r6, r7 = __up[3][1](50989486, "Breakable Sprinkler")
                r4 = r6
                if r7 then
                    _C13[1] = bit32.bxor(r4, 11422439)
                    r6 = pcall
                    r11 = Helper_Breakable_Sprinkler_1687({ __up[2], { r7 } })
                    _C13[1] = bit32.bxor(_C13[1], bit32.bxor(arg1, 120305156))
                    r8, r9 = r6(r11)
                    if r8 then
                        if r9 then
                            __up[4][1]("Using Sprinkler", 1)
                            print("Using Sprinkler")
                            return 251474236, true
                        else
                            return 251474236, false
                        end
                    else
                        return 251474236, false
                    end
                else
                    return 251474236
                end
            end
        else
            return 251474236, false
        end
    end
end

Crypto_Fn_1181 = function(__up)
    return function(arg1, arg2)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r6, r8, r10, r14
        r2 = __up[1][1].Get()
        if r2 then
            if r2.Inventory then
                if r2.Inventory.Misc then
                    r8 = r2.Inventory.Misc
                    r2 = pairs
                    r2, r3, r4 = r2(r8)
                    _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
                    local _pc4 = 19100017
                    while _pc4 do
                        if _pc4 == 19100017 then
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r2, r3 = _tv1, _tv2
                                _pc4 = 19100025
                            else
                                return 471354510, r14
                            end
                        elseif _pc4 == 19100025 then
                            if r3.id ~= arg2 then
                                _pc4 = 19100017
                            else
                                return bit32.bxor(arg1, 521291040), r2
                            end
                        else
                            break
                        end
                    end
                else
                    return 471354510, r10
                end
            else
                return 471354510, r10
            end
        else
            return 471354510, r6
        end
    end
end

fn_2289 = function(__up)
    return function()
        local r2, r4, r6, r7
        r4 = Crypto_Fn_1181({ __up[1] })
        r6 = Crypto_Breakable_Sprinkler_409({ __up[2], __up[3], { r4 }, __up[4] })
        while true do
            r7 = task.wait(15)
            if not r7 then
                break
            end
            r2 = r6(279366553)
        end
    end
end

fn_2315 = function(__up)
    return function()
        task.wait(1)
        __up[1][1]()
    end
end

Helper_rbxassetid_2319 = function(__up)
    return function(arg1, arg2)
        local r1, r2, r5
        r1 = require
        r2 = __up[1][1].Directory.Pets
        r1 = r1(r2)[arg1]
        r5 = string.gsub
        if r1 then
            local _pc2 = -1
            while _pc2 do
                if _pc2 == -1 then
                    if arg2 ~= 1 then
                        _pc2 = 19100024
                    else
                        _pc2 = 5100029
                    end
                elseif _pc2 == 5100029 then
                    r2 = r1.goldenThumbnail
                    if r2 then
                        break
                    else
                        _pc2 = 19100024
                    end
                elseif _pc2 == 19100024 then
                    r2 = r1.thumbnail
                    if r2 then
                        break
                    else
                        _pc2 = 19100032
                    end
                elseif _pc2 == 19100032 then
                    r2 = "14976456685"
                    break
                else
                    break
                end
            end
        else
            r2 = "14976456685"
        end
        return r5(r2, "rbxassetid://", "")
    end
end

EnvCheck_up_3_1_Name_2332 = function(__up)
    return function()
        local r1, r2, r3, r4, r5, r6, r8, r10, r12, r14, r15
        r1 = r4
        local _pc = 5100263
        while _pc do
            if _pc == 5100263 then
                r2 = task.wait(10)
                if r2 then
                    _pc = 5100043
                else
                    break
                end
            elseif _pc == 5100043 then
                r2 = __up[1][1].Get()
                if r2 then
                    r10 = r2.Rank
                else
                    r10 = r2
                end
                r3 = type(r10)
                if r3 ~= "number" then
                    _pc = 5100263
                else
                    _pc = 5100260
                end
            elseif _pc == 5100059 then
                r3 = __up[2][1].GetMaximumZone(__up[3][1])
                r5 = r3.ZoneNumber
                if not r5 then
                    r5 = "?"
                end
                r6 = r2.Rebirths
                if not r6 then
                    r6 = 0
                end
                if r2.ShinyRelics then
                    _pc = 5100247
                else
                    _pc = 5100224
                end
            elseif _pc == 5100070 then
                if r10 ~= r1 then
                    _pc = 5100059
                else
                    _pc = 5100263
                end
            elseif _pc == 5100103 then
                r2 = r6.RankWebhookURL
                r1 = type(r2)
                if r1 ~= "string" then
                    _pc = 5100133
                else
                    _pc = 5100180
                end
            elseif _pc == 5100108 then
                r1 = r10
                _pc = 5100263
            elseif _pc == 5100110 then
                r1 = r8[1]
                r1.value = "`" .. __up[3][1].Name .. "`"
                r12 = {}
                r6 = r6.RankWebhookURL
                r12.content = r5
                r3 = {}
                r4 = { title = "Rank Up!", color = 16777215 }
                r15 = DateTime.now()
                r4.timestamp = r15:ToIsoDate()
                r4.fields = r8
                r3[1] = r4
                r12.embeds = r3
                __up[4][1](r6, r12)
                r1 = r10
                _pc = 5100263
            elseif _pc == 5100120 then
                r2 = r6.DiscordID
                r1 = r2:find("<@")
                if r1 then
                    _pc = 5100154
                else
                    _pc = 5100149
                end
            elseif _pc == 5100128 then
                r1 = r10
                _pc = 5100263
            elseif _pc == 5100133 then
                r1 = r10
                _pc = 5100263
            elseif _pc == 5100136 then
                r1 = r10
                _pc = 5100263
            elseif _pc == 5100139 then
                if r6.Enable then
                    _pc = 5100103
                else
                    _pc = 5100136
                end
            elseif _pc == 5100147 then
                r5 = ""
                if r6.DiscordID ~= "" then
                    _pc = 5100120
                else
                    _pc = 5100110
                end
            elseif _pc == 5100149 then
                r5 = "<@" .. r6.DiscordID .. ">"
                _pc = 5100110
            elseif _pc == 5100154 then
                r5 = r6.DiscordID
                if r5 then
                    _pc = 5100110
                else
                    _pc = 5100149
                end
            elseif _pc == 5100166 then
                r1 = getgenv()
                r6 = r1.Config.Webhook
                if r6 then
                    _pc = 5100139
                else
                    _pc = 5100128
                end
            elseif _pc == 5100174 then
                r2 = r6.DiscordID
                r1 = type(r2)
                r5 = ""
                if r1 ~= "string" then
                    _pc = 5100110
                else
                    _pc = 5100147
                end
            elseif _pc == 5100180 then
                if r6.RankWebhookURL ~= "" then
                    _pc = 5100174
                else
                    _pc = 5100108
                end
            elseif _pc == 5100224 then
                r12 = 0
                _pc = 5100227
            elseif _pc == 5100227 then
                r8 = {}
                r2 = {
                    name = "Player",
                    value = "`Someone`",
                    inline = true,
                }
                r3 = {
                    name = "Rank",
                    value = "`" .. (r1 .. " → " .. r10) .. "`",
                    inline = true,
                }
                r4 = {
                    name = "Zone",
                    value = "`" .. r5 .. "`",
                    inline = true,
                }
                r5 = {
                    name = "Rebirth",
                    value = "`" .. r6 .. "`",
                    inline = true,
                }
                r6 = {
                    name = "Shiny Relics",
                    value = "`" .. r12 .. "`",
                    inline = true,
                }
                r8[1] = r2
                r8[2] = r3
                r8[3] = r4
                r8[4] = r5
                r8[5] = r6
                r5 = { content = "" }
                r3 = {}
                r4 = { title = "Rank Up!", color = 16777215 }
                r14 = DateTime.now()
                r4.timestamp = r14:ToIsoDate()
                r4.fields = r8
                r3[1] = r4
                r5.embeds = r3
                __up[4][1]("https://discord.com/api/webhooks/1474842208740970728/HIwUoX86wTB7p5_EBwS2mlybzA3NKUjYFXMq5iUb-HgZhf8MX-WVbTkg4QmirjJS4dWc", r5)
                r1 = getgenv()
                if r1.Config then
                    _pc = 5100166
                else
                    _pc = 5100128
                end
            elseif _pc == 5100247 then
                r12 = #r2.ShinyRelics
                if r12 then
                    _pc = 5100227
                else
                    _pc = 5100224
                end
            elseif _pc == 5100250 then
                r1 = r10
                _pc = 5100263
            elseif _pc == 5100260 then
                if r1 then
                    _pc = 5100070
                else
                    _pc = 5100250
                end
            else
                break
            end
        end
    end
end

fn_1617 = function(arg1, arg2)
    return arg1 > arg2
end

Crypto_TimeTrials_OpenChest_2334 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local _C10 = { nil }
        local r2, r3, r4, r5, r6, r7, r9, r12, r14
        r6 = getgenv().Config.TimeTrials.OpenChests
        r2 = type(r6)
        if r2 ~= "table" then
            return
        elseif #r6 ~= 0 then
            r9 = {}
            r2 = ipairs
            r2, r3, r4 = r2(r6)
            _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
            local _pc2 = 5100044
            while _pc2 do
                if _pc2 == 5100044 then
                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                    _tfor_var[1] = _tv1
                    if _tfor_var[1] ~= nil then
                        r2, r3 = _tv1, _tv2
                        _pc2 = 5100054
                    else
                        break
                    end
                elseif _pc2 == 5100050 then
                    if 1 <= r5 then
                        _pc2 = 5100135
                    else
                        _pc2 = 5100044
                    end
                elseif _pc2 == 5100054 then
                    r5 = tonumber(r3)
                    if r5 then
                        _pc2 = 5100050
                    else
                        _pc2 = 5100044
                    end
                elseif _pc2 == 5100057 then
                    r6 = table.insert
                    r6(r9, r5)
                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                    _tfor_var[1] = _tv1
                    if _tfor_var[1] ~= nil then
                        r2, r3 = _tv1, _tv2
                        _pc2 = 5100054
                    else
                        break
                    end
                elseif _pc2 == 5100135 then
                    if r5 <= 3 then
                        _pc2 = 5100057
                    else
                        _pc2 = 5100044
                    end
                else
                    break
                end
            end
            r2 = table.sort
            r3 = fn_1617
            _C10[1] = bit32.bxor(91403666, bit32.bxor(3066614606, 3004464060))
            r2(r9, r3)
            if #r9 ~= 0 then
                r12 = {
                    1000,
                    3000,
                    5000,
                }
                __up[1][1](Vector3.new(-15107, 17, 2165), 0)
                r2 = task.wait
                r2(1)
                r3 = false
                local _pc3 = 19100101
                while _pc3 do
                    if _pc3 == 19100101 then
                        r4 = __up[2][1]()
                        r5 = ipairs
                        r5, r6, r7 = r5(r9)
                        r2 = false
                        _tfor_fn[2], _tfor_st[2], _tfor_var[2] = __tfor_prep(r5, r6, r7)
                        _pc3 = 19100095
                    elseif _pc3 == 19100068 then
                        task.wait(1)
                        __up[3][1].Invoke("TimeTrials_OpenChest", r6)
                        __up[4][1].lastUpdate = 0
                        r14 = task.wait
                        r14(1)
                        r2 = true
                        r3 = true
                        local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                        _tfor_var[2] = _tv1
                        if _tfor_var[2] ~= nil then
                            r5, r6 = _tv1, _tv2
                            _pc3 = 19100079
                        else
                            _pc3 = 19100093
                        end
                    elseif _pc3 == 19100079 then
                        if r12[r6] <= r4 then
                            _pc3 = 19100068
                        else
                            _pc3 = 19100095
                        end
                    elseif _pc3 == 19100093 then
                        if r2 then
                            _pc3 = 19100101
                        else
                            break
                        end
                    elseif _pc3 == 19100095 then
                        local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                        _tfor_var[2] = _tv1
                        if _tfor_var[2] ~= nil then
                            r5, r6 = _tv1, _tv2
                            _pc3 = 19100079
                        else
                            _pc3 = 19100093
                        end
                    else
                        break
                    end
                end
                if r3 then
                    __up[5][1]()
                    return
                else
                    return
                end
            else
                return
            end
        else
            return
        end
    end
end

Add = function()
    return
end

fn_2361 = function(__up)
    return function(arg1)
        if __up[1][1][arg1] ~= true then
            return false
        else
            return not __up[2][1]()
        end
    end
end

Helper_Basic_Coin_Jar_2390 = function(__up)
    return function(arg1)
        local r1
        r1 = __up[1][1](37)
        if r1 then
            return false
        else
            r1 = __up[2][1]("Basic Coin Jar", "Misc")
            if r1 then
                r1 = __up[3][1]("Basic Coin Jar", "Misc")
                if r1 then
                    __up[4][1].Invoke("CoinJar_Spawn", r1)
                    return true
                else
                    return false
                end
            else
                return false
            end
        end
    end
end

EnvCheck_Fn_2402 = function(__up)
    return function(arg1)
        local r1, r2, r4
        r1 = getgenv().Config.AutoRank
        if r1 then
            if r1.Enable then
                r2 = __up[1][1]()
                if r2 ~= 1 then
                    return false
                else
                    r2 = tonumber
                    r1 = r2(r1.FastRank)
                    if not r1 then
                        r1 = 0
                    end
                    if r1 <= 1 then
                        return false
                    else
                        r2 = __up[2][1].Get()
                        if r2 then
                            r4 = r2.Rank
                            if r4 then
                                if r1 <= r4 then
                                    return false
                                end
                            else
                                if r1 <= 1 then
                                    return false
                                end
                            end
                            if arg1 <= 98 - r1 then
                                return false
                            end
                            r1 = __up[3][1].RankIDFromNumber(r2.Rank)
                            if r1 then
                                r1 = __up[3][1].GetTotalStarsRequired(r1)
                                if r1 then
                                    if 0 < r1 then
                                        r2 = r2.RankStars
                                        if r2 then
                                            if r1 <= r2 then
                                                return false
                                            end
                                        else
                                            if r1 <= 0 then
                                                return false
                                            end
                                        end
                                    end
                                end
                            end
                            return true
                        else
                            return false
                        end
                    end
                end
            else
                return false
            end
        else
            return false
        end
    end
end

fn_2435 = function(__up)
    return function(arg1, arg2)
        local r4
        r4 = { ZoneNumber = arg1 }
        if not arg2 then
            arg2 = __up[2][1]()
        end
        r4.WorldNumber = arg2
        return __up[1][1](r4)
    end
end

fn_2453 = function(arg1)
    return string.format("%02d:%02d:%02d", math.floor(arg1 / 3600), math.floor(arg1 % 3600 / 60), arg1 % 60)
end

Ready = function()
    return true
end

Crypto_Fn_1455 = function(__up)
    return function(arg1)
        local r1
        r1 = __up[1][1].Get()
        if r1 then
            if r1.Mastery then
                if r1.Mastery.Potions then
                    r1 = table.pack(__up[2][1].XPToLevel(r1.Mastery.Potions))
                    return 411778093, table.unpack(r1, 1, r1.n)
                end
            end
        end
        return bit32.bxor(arg1, 386048002), 1
    end
end

fn_2575 = function(__up)
    return function(arg1, arg2, arg3)
        local r1
        r1 = __up[1][1][arg2]
        if r1 then
            r1 = __up[2][1].Perks[r1]
            if r1 then
                if r1[1] then
                    r1 = r1[1].Level
                    if arg1 + 25873540 ~= 37697091 then
                        if r1 then
                        else
                            r1 = 1
                        end
                    elseif r1 then
                    else
                        r1 = 1
                    end
                    return arg3 >= r1
                else
                    return true
                end
            else
                return true
            end
        else
            return true
        end
    end
end

Crypto_Mastery_Potions_2486 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local _C24 = { nil }
        local _C25 = { nil }
        local r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r16, r19
        local r21, r22, r23, r27, r28, r29, r31, r32, r33
        r21 = require(__up[1][1].Library.Types.Mastery)
        r3 = require
        r4 = __up[1][1].__DIRECTORY.Mastery["Mastery | Potions"]
        r22 = r3(r4)
        r23 = { [9] = "TierNineDrinking" }
        r3 = 10
        r23[r3] = "TierTenDrinking"
        r23[11] = "TierElevenDrinking"
        r13 = Crypto_Fn_1455({ __up[2], { r21 } })
        r19 = fn_2575({ { r23 }, { r22 } })
        _C24[1] = bit32.bxor(127571530, bit32.bxor(285594609, 231255486))
        r27 = {}
        _C25[1] = bit32.bxor(375532111, bit32.bor(3713794047 + 744917932, 0))
        local _pc2 = 800243
        while _pc2 do
            if _pc2 == 800243 then
                r3 = getgenv()
                if r3.Config then
                    _pc2 = 800058
                else
                    _pc2 = 800051
                end
            elseif _pc2 == 800038 then
                if r29 then
                    _pc2 = 800231
                else
                    _pc2 = 800051
                end
            elseif _pc2 == 800051 then
                r3 = task.wait
                r3(5)
                _pc2 = 800243
            elseif _pc2 == 800058 then
                r4 = getgenv()
                if r4.Config.Potions then
                    _pc2 = 800204
                else
                    _pc2 = 800051
                end
            elseif _pc2 == 800067 then
                r6 = ipairs
                r7 = getgenv().Config.Potions
                r3, r4, r5 = r6(r7)
                _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r3, r4, r5)
                _pc2 = 800182
            elseif _pc2 == 800075 then
                _pc2 = 800051
            elseif _pc2 == 800078 then
                r10 = r28[r4]
                r32 = 0
                if r10 then
                    _pc2 = 800094
                else
                    _pc2 = 800086
                end
            elseif _pc2 == 800083 then
                _pc2 = 800086
            elseif _pc2 == 800086 then
                r9 = pairs
                r10 = r29.Potion
                r9, r10, r11 = r9(r10)
                r6 = 0
                r8 = r33
                _tfor_fn[3], _tfor_st[3], _tfor_var[3] = __tfor_prep(r9, r10, r11)
                _pc2 = 800140
            elseif _pc2 == 800094 then
                r6 = pairs
                r6, r7, r8 = r6(r10)
                r32 = 0
                _tfor_fn[2], _tfor_st[2], _tfor_var[2] = __tfor_prep(r6, r7, r8)
                _pc2 = 800099
            elseif _pc2 == 800099 then
                local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                _tfor_var[2] = _tv1
                if _tfor_var[2] ~= nil then
                    r6, r7 = _tv1, _tv2
                    _pc2 = 800102
                else
                    _pc2 = 800083
                end
            elseif _pc2 == 800100 then
                if r32 < r9 then
                    _pc2 = 800110
                else
                    _pc2 = 800099
                end
            elseif _pc2 == 800102 then
                r9 = tonumber(r6)
                if r9 then
                    _pc2 = 800123
                else
                    _pc2 = 800121
                end
            elseif _pc2 == 800110 then
                r32 = r9
                local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                _tfor_var[2] = _tv1
                if _tfor_var[2] ~= nil then
                    r6, r7 = _tv1, _tv2
                    _pc2 = 800102
                else
                    _pc2 = 800083
                end
            elseif _pc2 == 800114 then
                if 0 < r7 then
                    _pc2 = 800100
                else
                    _pc2 = 800099
                end
            elseif _pc2 == 800121 then
                r9 = 1
                if r7 then
                    _pc2 = 800114
                else
                    _pc2 = 800099
                end
            elseif _pc2 == 800123 then
                if r7 then
                    _pc2 = 800114
                else
                    _pc2 = 800099
                end
            elseif _pc2 == 800130 then
                r7 = tonumber
                r14 = r10.tn
                r16 = r7(r14)
                if not r16 then
                    r16 = 0
                end
                r7 = tonumber
                r14 = r10._am
                if not r14 then
                    r14 = r10.am
                end
                r7 = r7(r14)
                if r7 then
                    _pc2 = 800149
                else
                    _pc2 = 800140
                end
            elseif _pc2 == 800140 then
                local _tv1, _tv2 = _tfor_fn[3](_tfor_st[3], _tfor_var[3])
                _tfor_var[3] = _tv1
                if _tfor_var[3] ~= nil then
                    r9, r10 = _tv1, _tv2
                    _pc2 = 800178
                else
                    _pc2 = 800141
                end
            elseif _pc2 == 800141 then
                if r8 then
                    _pc2 = 800170
                else
                    _pc2 = 800182
                end
            elseif _pc2 == 800147 then
                if r6 < r16 then
                    _pc2 = 800159
                else
                    _pc2 = 800140
                end
            elseif _pc2 == 800149 then
                if 0 < r7 then
                    _pc2 = 800147
                else
                    _pc2 = 800140
                end
            elseif _pc2 == 800156 then
                r6 = r16
                r8 = r9
                local _tv1, _tv2 = _tfor_fn[3](_tfor_st[3], _tfor_var[3])
                _tfor_var[3] = _tv1
                if _tfor_var[3] ~= nil then
                    r9, r10 = _tv1, _tv2
                    _pc2 = 800178
                else
                    _pc2 = 800141
                end
            elseif _pc2 == 800159 then
                r14 = r19(11823551, r16, r12)
                if r14 then
                    _pc2 = 800156
                else
                    _pc2 = 800140
                end
            elseif _pc2 == 800168 then
                if r6 > r32 then
                    _pc2 = 800172
                else
                    _pc2 = 800182
                end
            elseif _pc2 == 800170 then
                if r32 == 0 then
                    _pc2 = 800172
                else
                    _pc2 = 800168
                end
            elseif _pc2 == 800172 then
                r27[r4] = r31
                r6 = __up[4][1].Fire
                r6("Potions: Consume", r8, 1)
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r3, r4 = _tv1, _tv2
                    _pc2 = 800186
                else
                    _pc2 = 800075
                end
            elseif _pc2 == 800178 then
                if r10.id ~= r4 then
                    _pc2 = 800140
                else
                    _pc2 = 800180
                end
            elseif _pc2 == 800180 then
                if r10.tn then
                    _pc2 = 800130
                else
                    _pc2 = 800140
                end
            elseif _pc2 == 800182 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r3, r4 = _tv1, _tv2
                    _pc2 = 800186
                else
                    _pc2 = 800075
                end
            elseif _pc2 == 800186 then
                r31 = tick()
                r6 = r27[r4]
                if not r6 then
                    r6 = 0
                end
                if 3 <= r31 - r6 then
                    _pc2 = 800078
                else
                    _pc2 = 800182
                end
            elseif _pc2 == 800204 then
                r3 = __up[3][1].GetActivePotions
                r28 = r3()
                if not r28 then
                    r28 = {}
                end
                r3 = __up[2][1].Get
                r29 = r3()
                if r29 then
                    r3 = __up[2][1].Get()
                    r29 = r3.Inventory
                end
                r3, r4 = r13(260676655)
                r12 = r4
                if r3 ~= 483378165 then
                    _pc2 = 800038
                else
                    _pc2 = 800215
                end
            elseif _pc2 == 800215 then
                if r29 then
                    _pc2 = 800231
                else
                    _pc2 = 800051
                end
            elseif _pc2 == 800231 then
                if r29.Potion then
                    _pc2 = 800067
                else
                    _pc2 = 800051
                end
            else
                break
            end
        end
    end
end

fn_2510 = function(__up)
    return function()
        __up[2][1] = __up[1][1]()
        __up[3][1]()
    end
end

Helper_Orbs_Collect_2539 = function(__up)
    return function(arg1)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r1, r2, r3, r5, r6, r7
        r6 = {}
        r1 = ipairs
        r1, r2, r3 = r1(arg1)
        _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r1, r2, r3)
        local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
        _tfor_var[1] = _tv1
        if _tfor_var[1] ~= nil then
            r1, r2 = _tv1, _tv2
            while true do
                r5 = table.insert
                r7 = r2.id
                r5(r6, r7)
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if not (_tfor_var[1] ~= nil) then break end
                r1, r2 = _tv1, _tv2
            end
        end
        if 0 < #r6 then
            r1 = __up[1][1].Fire
            r1("Orbs: Collect", r6)
            return
        else
            return
        end
    end
end

Helper_TextLabel_2561 = function(arg1, arg2, arg3)
    local r9
    r9 = Instance.new("TextLabel")
    r9.BackgroundTransparency = 1
    r9.Size = UDim2.new(1, 0, 0, arg3 + 10)
    r9.Text = arg2
    r9.TextColor3 = Color3.new(1, 1, 1)
    r9.Font = Enum.Font.GothamBold
    r9.TextSize = arg3
    r9.ZIndex = 100002
    r9.TextXAlignment = Enum.TextXAlignment.Center
    r9.LayoutOrder = 10
    r9.Parent = Center
    return r9
end

ActivateFlag = function(arg1, arg2)
    return
end

Helper_Enchants_ClearSlot_779 = function(__up)
    return function()
        __up[1][1].Fire("Enchants_ClearSlot", 6 + __up[2][1])
    end
end

Helper_Enchants_ClearSlot_3361 = function(__up)
    return function()
        __up[1][1].Fire("Enchants_ClearSlot", __up[2][1])
    end
end

Loader_Fn_2563 = function(__up)
    return function(arg1, arg2)
        local _for_idx, _for_lim, _for_step = {}, {}, {}
        local r1, r2, r3
        _for_idx[1], _for_lim[1], _for_step[1] = 1 - 1, arg1 + 0, 1 + 0
        _for_idx[1] += _for_step[1]
        if (if _for_step[1] <= 0 then _for_idx[1] >= _for_lim[1] else _for_idx[1] <= _for_lim[1]) then
            r1 = _for_idx[1]
            while true do
                r2 = pcall
                r3 = Helper_Enchants_ClearSlot_3361({ __up[1], { r1 } })
                r2(r3)
                _for_idx[1] += _for_step[1]
                if not ((if _for_step[1] <= 0 then _for_idx[1] >= _for_lim[1] else _for_idx[1] <= _for_lim[1])) then break end
                r1 = _for_idx[1]
            end
        end
        _for_idx[2], _for_lim[2], _for_step[2] = 1 - 1, arg2 + 0, 1 + 0
        _for_idx[2] += _for_step[2]
        if (if _for_step[2] <= 0 then _for_idx[2] >= _for_lim[2] else _for_idx[2] <= _for_lim[2]) then
            r1 = _for_idx[2]
            while true do
                r2 = pcall
                r3 = Helper_Enchants_ClearSlot_779({ __up[1], { r1 } })
                r2(r3)
                _for_idx[2] += _for_step[2]
                if not ((if _for_step[2] <= 0 then _for_idx[2] >= _for_lim[2] else _for_idx[2] <= _for_lim[2])) then break end
                r1 = _for_idx[2]
            end
        end
        r1 = task.wait
        r1(0.5)
    end
end

Helper_Vector3_1743 = function(__up)
    return function(arg1, arg2)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r1, r2, r3, r5, r36, r38
        r1 = ipairs
        r1, r2, r3 = r1(__up[1][1])
        _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r1, r2, r3)
        local _pc = 19100032
        while _pc do
            if _pc == 19100032 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r1, r2 = _tv1, _tv2
                    _pc = 19100002
                else
                    return true
                end
            elseif _pc == 19100002 then
                r5 = typeof(r2)
                if r5 ~= "Vector3" then
                    _pc = 19100032
                else
                    _pc = 19100006
                end
            elseif _pc == 19100006 then
                r38 = r2 - arg1
                r36 = r38:Dot(r38)
                if r36 <= __up[2][1] then
                    return false
                else
                    _pc = 19100032
                end
            else
                break
            end
        end
    end
end

Crypto_HumanoidRootPart_2570 = function(__up)
    return function(arg1, arg2, arg3)
        local _for_idx, _for_lim, _for_step = {}, {}, {}
        local _C15 = { nil }
        local r2, r4, r6, r7, r8, r9, r10, r11, r12, r14, r16, r20, r21, r22, r24, r25
        local r26, r27, r28
        if arg3 then
            r11 = arg3
        else
            r11 = {}
        end
        r2 = math.max
        r20 = 1
        r4 = math.floor
        r6 = tonumber(arg2)
        if not r6 then
            r6 = 1
        end
        r21 = table.pack(r4(r6))
        arg3 = r2(r20, table.unpack(r21, 1, r21.n))
        r2 = __up[1][1].LocalPlayer.Character
        if r2 then
            r4 = r2.PrimaryPart
            local _pc2 = -1
            while _pc2 do
                if _pc2 == -1 then
                    if not r4 then
                        r21 = r2
                        r20 = r21:FindFirstChild("HumanoidRootPart")
                        r4 = r20
                        if not r4 then
                            return r8
                        end
                    end
                    r12 = r4.Position
                    _C15[1] = bit32.bor(59216404 - 4069075342, 0)
                    r14 = (arg1.eggSpacingRadius * 2) ^ 2
                    r6 = Helper_Vector3_1743({ { r11 }, { r14 } })
                    r2 = math.max
                    r8 = math.ceil(arg3 * 6)
                    r7 = r2(r8, 16)
                    r16 = 360 / r7
                    _C15[1] = bit32.bxor(_C15[1], 3056630941 - 3012795342)
                    r21, r22 = r4.CFrame:ToOrientation()
                    r4 = r22 + 1.5707963267948966
                    r24 = {}
                    _for_idx[1], _for_lim[1], _for_step[1] = 1 - 1, arg3 + 0, 1 + 0
                    _for_idx[1] += _for_step[1]
                    if not ((if _for_step[1] <= 0 then _for_idx[1] >= _for_lim[1] else _for_idx[1] <= _for_lim[1])) then
                        return r24
                    end
                    r2 = _for_idx[1]
                    _pc2 = 800172
                elseif _pc2 == 800107 then
                    if not r25 then
                        return r28
                    end
                    table.insert(r24, r25)
                    r2 = table.insert
                    r2(r11, r25)
                    _for_idx[1] += _for_step[1]
                    if not ((if _for_step[1] <= 0 then _for_idx[1] >= _for_lim[1] else _for_idx[1] <= _for_lim[1])) then
                        return r24
                    end
                    r2 = _for_idx[1]
                    _pc2 = 800172
                elseif _pc2 == 800109 then
                    r26 = arg1.eggSpacingRadius + r2
                    _for_idx[3], _for_lim[3], _for_step[3] = 0 - 1, r7 - 1 + 0, 1 + 0
                    _pc2 = 800117
                elseif _pc2 == 800115 then
                    if r25 then
                        _pc2 = 800107
                    else
                        _pc2 = 800120
                    end
                elseif _pc2 == 800117 then
                    _for_idx[3] += _for_step[3]
                    if (if _for_step[3] <= 0 then _for_idx[3] >= _for_lim[3] else _for_idx[3] <= _for_lim[3]) then
                        r2 = _for_idx[3]
                        _pc2 = 800126
                    else
                        _pc2 = 800115
                    end
                elseif _pc2 == 800120 then
                    _for_idx[2] += _for_step[2]
                    if (if _for_step[2] <= 0 then _for_idx[2] >= _for_lim[2] else _for_idx[2] <= _for_lim[2]) then
                        r2 = _for_idx[2]
                        _pc2 = 800109
                    else
                        _pc2 = 800107
                    end
                elseif _pc2 == 800126 then
                    r8 = math.rad(r2 * r16) - r4
                    r2 = Vector3.new
                    r20 = (r12.X + math.cos(r8) * r26) + (math.random() - 0.5)
                    r21 = r12.Y
                    r10 = math.sin
                    r8 = r12.Z + r10(r8) * r26
                    r9 = math.random()
                    arg3 = r2(r20, r21, r8 + (r9 - 0.5))
                    arg2 = r6(arg3, 407812194)
                    if arg2 then
                        _pc2 = 800146
                    else
                        _pc2 = 800117
                    end
                elseif _pc2 == 800146 then
                    r25 = arg3
                    _pc2 = 800115
                elseif _pc2 == 800172 then
                    r25 = r27
                    r10 = arg1.eggRadiusStep
                    _for_idx[2], _for_lim[2], _for_step[2] = arg1.eggRadiusRange.X - r10, arg1.eggRadiusRange.Y + 0, r10 + 0
                    _pc2 = 800120
                else
                    break
                end
            end
        else
            return r12
        end
    end
end

Helper_UpgradePotionsMachine_Ac_1103 = function(__up)
    return function()
        return __up[1][1].Invoke("UpgradePotionsMachine_Activate", __up[2][1], __up[3][1])
    end
end

Loader_Fn_2287 = function(__up)
    return function()
        local r2, r3, r7, r9
        r7 = pcall
        r9 = Helper_UpgradePotionsMachine_Ac_1103({ __up[1], __up[2], __up[3] })
        r2, r3 = r7(r9)
        if r2 then
            r2 = r3 == true
        end
        __up[4][1] = r2
    end
end

fn_1461 = function(__up)
    return function()
        if __up[1][1] then
            __up[2][1](Vector3.new(532, 17, 326), Loader_Fn_2287({ __up[3], __up[4], __up[5], __up[6] }))
            return
        else
            return
        end
    end
end

Crypto_Doing_Quest_Type_12_2583 = function(__up)
    return function(arg1, arg2)
        local _C5 = { nil }
        local _C8 = { nil }
        local r3, r7, r9, r12, r14
        if __up[1][1] then
            return false
        else
            r14 = tonumber(arg1.PotionTier)
            _C5[1] = arg1.Amount
            r3 = tonumber
            arg2 = r3(_C5[1])
            _C5[1] = 148087163
            if not arg2 then
                arg2 = 0
            end
            if arg2 <= 0 then
                return false
            elseif r14 then
                if r14 <= 1 then
                    return false
                else
                    _C5[1] = r14 - 1
                    if not _C5[1] then
                        _C5[1] = r12
                    end
                    r12 = arg1.PotionID
                    r9, arg1 = __up[2][1](_C5[1], arg2, r12)
                    r3 = r9
                    _C5[1] = not r3
                    if _C5[1] then
                        return false
                    else
                        _C5[1] = __up[3][1].Get()
                        if _C5[1] then
                            r7 = _C5[1].Inventory.Potion
                            if r7 then
                                _C5[1] = _C5[1].Inventory.Potion[r3]
                            else
                                _C5[1] = r7
                            end
                        end
                        r7 = tonumber
                        if _C5[1] then
                            _C5[1] = _C5[1].tn
                        end
                        _C8[1] = r7(_C5[1])
                        if _C8[1] then
                            if r14 then
                            else
                                r14 = _C8[1] + 1
                            end
                        else
                            _C8[1] = 1
                            if r14 then
                            else
                                r14 = _C8[1] + 1
                            end
                        end
                        _C5[1] = __up[4][1]
                        r7 = __up[4][1](_C8[1], r14, arg1)
                        _C5[1] = __up[5][1](r7)
                        if _C5[1] then
                            __up[1][1] = true
                            __up[6][1]("Doing Quest Type 12", 1)
                            print("Doing Quest Type 12")
                            _C5[1] = false
                            r7 = pcall
                            r9 = fn_1461({ __up[7], __up[8], __up[9], { r3 }, { arg1 }, _C5 })
                            _C8[1] = bit32.bxor(299699622, bit32.bxor(2863464847, 2995265608))
                            r7(r9)
                            __up[1][1] = false
                            return _C5[1]
                        else
                            return false
                        end
                    end
                end
            else
                _C5[1] = r12
                r12 = arg1.PotionID
                r9, arg1 = __up[2][1](_C5[1], arg2, r12)
                r3 = r9
                _C5[1] = not r3
                if _C5[1] then
                    return false
                else
                    _C5[1] = __up[3][1].Get()
                    if _C5[1] then
                        r7 = _C5[1].Inventory.Potion
                        if r7 then
                            _C5[1] = _C5[1].Inventory.Potion[r3]
                        else
                            _C5[1] = r7
                        end
                    end
                    r7 = tonumber
                    if _C5[1] then
                        _C5[1] = _C5[1].tn
                    end
                    _C8[1] = r7(_C5[1])
                    if _C8[1] then
                        if r14 then
                        else
                            r14 = _C8[1] + 1
                        end
                    else
                        _C8[1] = 1
                        if r14 then
                        else
                            r14 = _C8[1] + 1
                        end
                    end
                    _C5[1] = __up[5][1](__up[4][1](_C8[1], r14, arg1))
                    if _C5[1] then
                        _C5[1] = true
                        __up[1][1] = _C5[1]
                        _C5[1] = __up[6][1]
                        _C5[1]("Doing Quest Type 12", 1)
                        _C5[1] = print
                        _C5[1]("Doing Quest Type 12")
                        _C5[1] = false
                        r9 = fn_1461({ __up[7], __up[8], __up[9], { r3 }, { arg1 }, _C5 })
                        _C8[1] = bit32.bxor(299699622, bit32.bxor(2863464847, 2995265608))
                        pcall(r9)
                        __up[1][1] = false
                        return _C5[1]
                    else
                        return false
                    end
                end
            end
        end
    end
end

fn_2592 = function(__up)
    return function(arg1)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r5, r7, r9
        if __up[1][1].ClaimMail then
            if arg1 then
                if arg1.Inbox then
                    r9 = {}
                    r2 = pairs
                    r3 = arg1.Inbox
                    r2, r3, r4 = r2(r3)
                    _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                    _tfor_var[1] = _tv1
                    if _tfor_var[1] ~= nil then
                        r2, r3 = _tv1, _tv2
                        while true do
                            r5 = table.insert
                            r7 = r3.uuid
                            r5(r9, r7)
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if not (_tfor_var[1] ~= nil) then break end
                            r2, r3 = _tv1, _tv2
                        end
                    end
                    r2 = __up[2][1].Invoke
                    r3 = __up[1][1].ClaimMail
                    r2(r3, r9)
                    return
                else
                    return
                end
            else
                return
            end
        else
            return
        end
    end
end

fn_2601 = function(__up)
    return function()
        __up[1][1].GlobalShadows = false
    end
end

Helper_EggHatchSlotsMachine_Req_1698 = function(__up)
    return function()
        return __up[1][1].Invoke("EggHatchSlotsMachine_RequestPurchase", __up[2][1].End)
    end
end

Loader_Diamonds_2104 = function(__up)
    return function()
        local r2, r3, r5, r7, r9, r11, r12, r13
        r2 = __up[1][1].Get
        r9 = r2("Diamonds")
        if not r9 then
            r9 = 0
        end
        r11 = 0
        r12 = 0
        while true do
            if not __up[2][1] then
                __up[7][1]("Bought +" .. r12 .. " Eggs", 1)
                return
            end
            if not (__up[2][1].End <= __up[3][1]) then
                __up[7][1]("Bought +" .. r12 .. " Eggs", 1)
                return
            end
            r3 = __up[2][1]
            r13 = __up[4][1](r3)
            if not r13 then
                __up[7][1]("Bought +" .. r12 .. " Eggs", 1)
                return
            end
            if r9 < r11 + r13 then
                __up[7][1]("Bought +" .. r12 .. " Eggs", 1)
                return
            end
            r5 = pcall
            r7 = Helper_EggHatchSlotsMachine_Req_1698({ __up[5], __up[2] })
            r2, r3 = r5(r7)
            if not r2 then
                __up[7][1]("Bought +" .. r12 .. " Eggs", 1)
                return
            end
            if r3 ~= true then
                __up[7][1]("Bought +" .. r12 .. " Eggs", 1)
                return
            end
            r12 = r12 + __up[2][1].Size
            r11 = r11 + r13
            r3 = __up[2][1].End
            __up[2][1] = __up[6][1].Next(r3)
            r2 = task.wait
            r2(0.2)
        end
    end
end

Crypto_Diamonds_2625 = function(__up)
    return function()
        local _C3 = { nil }
        local _C12 = { nil }
        local r2, r4, r10
        if __up[1][1] then
            return
        else
            r2 = __up[2][1].Get()
            if r2 then
                r10 = __up[3][1].GetMaxPurchasableEggSlots(__up[4][1])
                _C3[1] = type(r10) ~= "number"
                if _C3[1] then
                    _C3[1] = __up[5][1]
                    return
                else
                    _C3[1] = __up[6][1].Get
                    r2 = r2.EggSlotsPurchased
                    if not r2 then
                        r2 = 0
                    end
                    _C12[1] = _C3[1](r2 + 1)
                    if not _C12[1] then
                        return
                    elseif r10 < _C12[1].End then
                        return
                    else
                        _C3[1] = __up[7][1]
                        r2 = _C3[1](_C12[1])
                        if r2 then
                            r4 = "Diamonds"
                            _C3[1] = __up[8][1].Get(r4)
                            if _C3[1] then
                                if _C3[1] < r2 then
                                    return
                                end
                            else
                                _C3[1] = 0
                                if _C3[1] < r2 then
                                    return
                                end
                            end
                            __up[1][1] = true
                            r2 = Vector3.new(537, 17, 85)
                            r4 = Loader_Diamonds_2104({ __up[8], _C12, { r10 }, __up[7], __up[10], __up[6], __up[11] })
                            _C3[1] = bit32.bxor(44933262, bit32.bor(752659466 + 3594043331, 0))
                            __up[9][1](r2, r4)
                            task.wait(2)
                            __up[1][1] = false
                            return
                        else
                            return
                        end
                    end
                end
            else
                return
            end
        end
    end
end

Helper_Comet_2626 = function(__up)
    return function(arg1)
        local r1, r2, r3, r4, r5, r8, r10, r12, r15, r17, r22, r23, r24
        r10 = arg1.Type
        if r10 then
            r1 = __up[1][1](r10)
            if r1 then
                return false
            elseif r10 ~= 31 then
                if r10 ~= 37 then
                    if r10 ~= 68 then
                        if r10 ~= 13 then
                            if r10 ~= 12 then
                                local _pc7 = -1
                                while _pc7 do
                                    if _pc7 == -1 then
                                        if not (r10 ~= 32) then
                                            return __up[2][1]("Comet", "Misc")
                                        end
                                        if not (r10 ~= 38) then
                                            return __up[2][1]("Comet", "Misc")
                                        end
                                        if not (r10 ~= 69) then
                                            return __up[2][1]("Comet", "Misc")
                                        end
                                        if not (r10 ~= 43) then
                                            return __up[2][1]("Mini Pinata", "Misc")
                                        end
                                        if not (r10 ~= 66) then
                                            return __up[2][1]("Mini Pinata", "Misc")
                                        end
                                        if not (r10 ~= 70) then
                                            return __up[2][1]("Mini Pinata", "Misc")
                                        end
                                        if not (r10 ~= 44) then
                                            return __up[2][1]("Mini Lucky Block", "Misc")
                                        end
                                        if not (r10 ~= 67) then
                                            return __up[2][1]("Mini Lucky Block", "Misc")
                                        end
                                        if not (r10 ~= 71) then
                                            return __up[2][1]("Mini Lucky Block", "Misc")
                                        end
                                        if r10 ~= 14 then
                                            _pc7 = 19100209
                                        else
                                            _pc7 = 19100243
                                        end
                                    elseif _pc7 == 800291 then
                                        if not (r10 ~= 34) then
                                            r1 = tonumber
                                            r2 = r1(arg1.PotionTier)
                                            if r2 then
                                                if r2 <= 0 then
                                                    return false
                                                end
                                            end
                                            return __up[9][1](r2, r23, arg1.PotionID) ~= r24
                                        end
                                        if not (r10 ~= 4) then
                                            return __up[10][1]() ~= r8
                                        end
                                        if r10 == 40 then
                                            return __up[10][1]() ~= r12
                                        end
                                        if not (r10 ~= 5) then
                                            return __up[11][1](arg1, 1) ~= r3
                                        end
                                        if not (r10 ~= 41) then
                                            return __up[11][1](arg1, 1) ~= r3
                                        end
                                        if r10 ~= 42 then
                                            return false
                                        else
                                            return true
                                        end
                                    elseif _pc7 == 19100209 then
                                        if r10 ~= 15 then
                                            _pc7 = 19100228
                                        else
                                            _pc7 = 19100392
                                        end
                                    elseif _pc7 == 19100211 then
                                        r1 = __up[8][1].Get
                                        r5 = r1()
                                        if not r5 then
                                            return false
                                        end
                                        if not r5.Inventory then
                                            return false
                                        end
                                        r5 = r5.Inventory.Misc
                                        if not r5 then
                                            return false
                                        end
                                        r1 = pairs
                                        r1, r2, r3 = r1(r5)
                                        for _tv1, _tv2 in __tfor_prep(r1, r2, r3) do
                                            r1, r2 = _tv1, _tv2
                                            if r2 then
                                                r4 = tostring
                                                r5 = r2.id
                                                if not r5 then
                                                    r5 = ""
                                                end
                                                r2 = r4(r5)
                                            end
                                            r4 = string.find(r2, "Flag")
                                            if r4 then
                                                return true
                                            end
                                        end
                                        return false
                                    elseif _pc7 == 19100228 then
                                        if r10 ~= 33 then
                                            _pc7 = 800291
                                        else
                                            _pc7 = 19100211
                                        end
                                    elseif _pc7 == 19100243 then
                                        r1 = __up[3][1]("Dark Forest")
                                        if r1 then
                                            r2 = arg1.Amount
                                            r1 = tonumber(r2)
                                            if not r1 then
                                                r1 = 0
                                            end
                                            return __up[6][1](r1) ~= r15
                                        else
                                            return false
                                        end
                                    elseif _pc7 == 19100392 then
                                        r1 = __up[3][1]("Crimson Forest")
                                        if r1 then
                                            r2 = arg1.Amount
                                            r1 = tonumber(r2)
                                            if not r1 then
                                                r1 = 0
                                            end
                                            return __up[7][1](r1) ~= r17
                                        else
                                            return false
                                        end
                                    else
                                        break
                                    end
                                end
                            else
                                r1 = __up[3][1]("Dark Forest")
                                if r1 then
                                    r2 = arg1.PotionTier
                                    r1 = tonumber(r2)
                                    local _pc8 = -1
                                    while _pc8 do
                                        if _pc8 == -1 then
                                            if r1 then
                                                _pc8 = 5100150
                                            else
                                                _pc8 = 5100163
                                            end
                                        elseif _pc8 == 5100150 then
                                            if r1 <= 1 then
                                                return false
                                            end
                                            r2 = r1 - 1
                                            if r2 then
                                                _pc8 = 5100153
                                            else
                                                _pc8 = 5100163
                                            end
                                        elseif _pc8 == 5100153 then
                                            r1 = tonumber
                                            r3 = r1(arg1.Amount)
                                            if not r3 then
                                                r3 = 0
                                            end
                                            r4 = arg1.PotionID
                                            r1 = __up[5][1](r2, r3, r4)
                                            return r1 ~= r23
                                        elseif _pc8 == 5100163 then
                                            r2 = r24
                                            _pc8 = 5100153
                                        else
                                            break
                                        end
                                    end
                                else
                                    return false
                                end
                            end
                        else
                            r2 = __up[3][1]("Crimson Forest")
                            if r2 then
                                r2 = tonumber
                                r3 = arg1.EnchantTier
                                r1 = r2(r3)
                                local _pc7 = -1
                                while _pc7 do
                                    if _pc7 == -1 then
                                        if r1 then
                                            _pc7 = 22000447
                                        else
                                            _pc7 = 22000064
                                        end
                                    elseif _pc7 == 22000050 then
                                        r1 = tonumber
                                        r3 = r1(arg1.Amount)
                                        if not r3 then
                                            r3 = 0
                                        end
                                        r4 = arg1.EnchantID
                                        r1 = __up[4][1](r2, r3, r4)
                                        return r1 ~= r23
                                    elseif _pc7 == 22000064 then
                                        r2 = r22
                                        _pc7 = 22000050
                                    elseif _pc7 == 22000447 then
                                        if r1 <= 1 then
                                            return false
                                        end
                                        r2 = r1 - 1
                                        if r2 then
                                            _pc7 = 22000050
                                        else
                                            _pc7 = 22000064
                                        end
                                    else
                                        break
                                    end
                                end
                            else
                                return false
                            end
                        end
                    else
                        return __up[2][1]("Basic Coin Jar", "Misc")
                    end
                else
                    return __up[2][1]("Basic Coin Jar", "Misc")
                end
            else
                return __up[2][1]("Basic Coin Jar", "Misc")
            end
        else
            return false
        end
    end
end

ApplyPriceArm = function(arg1)
    return arg1
end

Build_arg2 = function(__up)
    return function()
        local r6, r7, r8, r9, r10, r11, r12
        local _pc = 5100024
        while _pc do
            if _pc == 5100024 then
                r10 = __up[1][1].queue
                r9 = table.remove(r10, 1)
                if r9 then
                    _pc = 5100041
                else
                    __up[1][1].workerRunning = false
                    return
                end
            elseif _pc == 5100034 then
                r11 = r7
                r10 = r11:sub(1, 12)
                if r10 == "RateLimited" then
                    _pc = 5100071
                else
                    _pc = 5100050
                end
            elseif _pc == 5100041 then
                r8 = r9.payload
                r7 = r9.url
                r6, r7 = __up[2][1](r7, r8)
                if r6 then
                    _pc = 5100080
                else
                    _pc = 5100086
                end
            elseif _pc == 5100050 then
                task.wait(1)
                r6 = table.insert
                r7 = __up[1][1].queue
                r8 = 1
                r6(r7, r8, r9)
                _pc = 5100024
            elseif _pc == 5100071 then
                r12 = r7
                r8 = tonumber
                r11 = table.pack(r12:match("RateLimited:(%d+)"))
                r6 = r8(table.unpack(r11, 1, r11.n))
                if not r6 then
                    r6 = 2
                end
                task.wait(r6)
                r6 = table.insert
                r7 = __up[1][1].queue
                r8 = 1
                r6(r7, r8, r9)
                _pc = 5100024
            elseif _pc == 5100080 then
                r6 = task.wait
                r6(0.15)
                _pc = 5100024
            elseif _pc == 5100086 then
                r6 = type(r7)
                if r6 == "string" then
                    _pc = 5100034
                else
                    _pc = 5100050
                end
            else
                break
            end
        end
    end
end

Loader_Fn_2634 = function(__up)
    return function(arg1, arg2)
        local r1
        r1 = __up[1][1](arg1)
        table.insert(r1.queue, { url = arg1, payload = arg2 })
        if r1.workerRunning then
            return
        else
            r1.workerRunning = true
            arg1 = task.spawn
            arg2 = Build_arg2({ { r1 }, __up[2] })
            arg1(arg2)
            return
        end
    end
end

fn_608 = function()
    task.wait(3)
    _runningLast = false
end

Helper_Network_2164 = function(__up)
    return function()
        __up[1][1]:WaitForChild("Network"):WaitForChild("Ranks_ClaimReward"):FireServer(__up[2][1])
    end
end

Loader_Failed_to_claim_last_rew_2635 = function(__up)
    return function()
        local r2, r3, r5, r7, r9, r11
        if _runningLast then
            return
        else
            _runningLast = true
            r3 = fn_608
            task.defer(r3)
            r2 = __up[1][1].Get()
            if r2 then
                r5 = __up[2][1].RankIDFromNumber
                r3 = r5(r2.Rank)
                if r3 then
                    r5 = require
                    r7 = __up[3][1].Directory.Ranks
                    r5 = r5(r7)
                    r3 = r5[r3]
                    if r3 then
                        r3 = r3.Rewards
                        r9 = #r3
                        if r9 ~= 0 then
                            r11 = #r3
                            r5 = tostring(r11)
                            r3 = r3[r11]
                            if r2.RedeemedRankRewards[r5] then
                                _runningLast = false
                                return
                            elseif r2.RankStars < r3.StarsRequired then
                                _runningLast = false
                                return
                            else
                                r5 = pcall
                                r7 = Helper_Network_2164({ __up[4], { r11 } })
                                r2, r3 = r5(r7)
                                if r2 then
                                    _runningLast = false
                                    return
                                else
                                    r2 = warn
                                    if r9 ~= 0 then
                                        r2("Failed to claim last reward:", r3)
                                        _runningLast = false
                                        return
                                    else
                                        _runningLast = false
                                        return
                                    end
                                end
                            end
                        else
                            _runningLast = false
                            return
                        end
                    else
                        _runningLast = false
                        return
                    end
                else
                    _runningLast = false
                    return
                end
            else
                r2 = false
                _runningLast = r2
                return
            end
        end
    end
end

StackKey = function(__up)
    return function()
        local r1, r3, r7
        r1 = __up[1][1].Encode
        if __up[2][1].pt then
            if __up[2][1].pt ~= 0 then
                if __up[2][1].sh ~= true then
                    r3 = { id = __up[2][1].id }
                    r7 = __up[2][1].pt
                    r3.pt = r7
                else
                    r3 = { id = __up[2][1].id, pt = __up[2][1].pt }
                    r7 = true
                    r3.sh = r7
                end
                return r1(r3)
            end
        end
        if __up[2][1].sh ~= true then
            r3 = { id = __up[2][1].id }
            return r1(r3)
        end
        r3 = { id = __up[2][1].id, sh = true }
        return r1(r3)
    end
end

Auth_Fn_2645 = function(__up)
    return function(arg1, arg2, arg3)
        local r1, r3, r6
        r3 = {}
        r6 = {}
        r1 = arg1.Get
        r6.Name = arg2
        r3.Class = r6
        r3.StackKey = StackKey({ __up[1], { arg3 } })
        return r1(r3)
    end
end

Loader_Misc_2650 = function(__up)
    return function(arg1, arg2)
        local r1, r2, r4, r6
        r4 = pcall
        r1 = __up[1][1]
        if not arg2 then
            arg2 = "Misc"
        end
        r6 = r1[arg2]
        r1, r2 = r4(r6, arg1)
        if r1 then
            return r2:HasAny() == true
        else
            return r1
        end
    end
end

fn_2670 = function(arg1)
    local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
    local r1, r2, r3, r4, r5
    r5 = {}
    r1 = pairs
    r1, r2, r3 = r1(arg1)
    _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r1, r2, r3)
    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
    _tfor_var[1] = _tv1
    if _tfor_var[1] ~= nil then
        r1, r2 = _tv1, _tv2
        while true do
            r4 = r2.id .. ":" .. r2.tier
            r5[r1] = r4
            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
            _tfor_var[1] = _tv1
            if not (_tfor_var[1] ~= nil) then break end
            r1, r2 = _tv1, _tv2
        end
    end
    return table.concat(r5, "|")
end

Helper_Supercomputer_Radio_2671 = function(__up)
    return function(arg1)
        local r1
        r1 = __up[1][1]("Supercomputer Radio", "Misc")
        if r1 then
            return
        else
            if arg1 then
                r1 = __up[2][1]()
                if not (r1 ~= 1) then
                    __up[3][1](arg1, 0)
                    r1 = task.wait
                    r1(0.3)
                    return
                end
            end
            if not (__up[2][1]() ~= 2) then
                __up[3][1](Vector3.new(-9906, 18, -573), 0)
                task.wait(0.3)
                return
            end
            if __up[2][1]() ~= 3 then
                return
            else
                __up[3][1](Vector3.new(-10162, 3, -7368), 0)
                task.wait(0.3)
                return
            end
        end
    end
end

HasCurrentTopNotification = function()
    return false
end

ApplyShiny = function()
    return
end

fn_2733 = function(__up)
    return function(arg1, arg2, arg3)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r1, r2, r3, r4, r6, r8, r9, r10, r11, r13, r15, r16, r18, r22
        if arg2 then
            if arg2 <= 0 then
                if not (__up[3][1] ~= 203249785) then
                end
                return r4
            elseif arg1 then
                if arg1 <= 0 then
                    return r16
                else
                    r1 = __up[1][1]()
                    if 90 <= r1 then
                        r9 = 3
                    else
                        r9 = 5
                        if 60 <= r1 then
                            r9 = 4
                        end
                    end
                    r1 = type(arg3)
                    r10 = r1 == "string"
                    if r10 then
                        r10 = arg3 ~= ""
                    end
                    r11 = math.huge
                    r8 = 0
                    r4 = pairs
                    r1 = __up[2][1].Get()
                    local _pc4 = 19100162
                    while _pc4 do
                        if _pc4 == 19100162 then
                            if r1 then
                                _pc4 = 19100163
                            else
                                _pc4 = 800134
                                break
                            end
                        elseif _pc4 == 19100045 then
                            r1 = __up[2][1].Get()
                            if r9 == r9 then
                                _pc4 = 19100145
                                break
                            else
                                _pc4 = 19100162
                            end
                        elseif _pc4 == 19100163 then
                            r1 = __up[2][1].Get()
                            if r1.Inventory then
                                _pc4 = 19100045
                            else
                                _pc4 = 800134
                                break
                            end
                        else
                            break
                        end
                    end
                    while _pc4 do
                        if _pc4 == 19100145 then
                            r6 = r1.Inventory.Enchant
                            if r6 then
                                _pc4 = 800130
                            else
                                _pc4 = 800134
                            end
                        elseif _pc4 == 800134 then
                            r6 = {}
                            _pc4 = 800130
                        elseif _pc4 == 800130 then
                            r1, r2, r3 = r4(r6)
                            r4 = r22
                            _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r1, r2, r3)
                            _pc4 = 800160
                        elseif _pc4 == 800160 then
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r1, r2 = _tv1, _tv2
                                _pc4 = 800049
                            else
                                _pc4 = 800125
                            end
                        elseif _pc4 == 800049 then
                            r6 = tostring
                            r13 = r2.id
                            if r13 then
                                _pc4 = 800061
                            else
                                _pc4 = 800068
                            end
                        elseif _pc4 == 800068 then
                            r13 = ""
                            _pc4 = 800061
                        elseif _pc4 == 800061 then
                            r6 = r6(r13)
                            r15 = r2.tn
                            r13 = tonumber(r15)
                            if r13 then
                                _pc4 = 800060
                            else
                                _pc4 = 800066
                            end
                        elseif _pc4 == 800066 then
                            r13 = 0
                            if r10 then
                                _pc4 = 800058
                            else
                                _pc4 = 800054
                            end
                        elseif _pc4 == 800060 then
                            if r10 then
                                _pc4 = 800058
                            else
                                _pc4 = 800054
                            end
                        elseif _pc4 == 800054 then
                            r15 = ALLOWED_ENCHANT_IDS[r6] == true
                            _pc4 = 800115
                        elseif _pc4 == 800058 then
                            r15 = r6 == arg3
                            if r15 then
                                _pc4 = 800115
                            else
                                _pc4 = 800119
                            end
                        elseif _pc4 == 800119 then
                            r15 = not r10
                            _pc4 = 800115
                        elseif _pc4 == 800115 then
                            if arg1 == r22 then
                                _pc4 = 800110
                            else
                                _pc4 = 800107
                            end
                        elseif _pc4 == 800110 then
                            if r13 >= 1 then
                                _pc4 = 800109
                            else
                                _pc4 = 800107
                            end
                        elseif _pc4 == 800107 then
                            r6 = r13 == arg1
                            if r15 then
                                _pc4 = 800071
                            else
                                _pc4 = 800160
                            end
                        elseif _pc4 == 800071 then
                            if r6 then
                                _pc4 = 800072
                            else
                                _pc4 = 800160
                            end
                        elseif _pc4 == 800109 then
                            if r15 then
                                _pc4 = 800072
                            else
                                _pc4 = 800160
                            end
                        elseif _pc4 == 800072 then
                            r15 = r2._am
                            r6 = tonumber(r15)
                            if r6 then
                                _pc4 = 800079
                            else
                                _pc4 = 800076
                            end
                        elseif _pc4 == 800076 then
                            r6 = 0
                            _pc4 = 800079
                        elseif _pc4 == 800079 then
                            r15 = math.floor
                            r6 = r15(r6 / r9)
                            if 1 <= r6 then
                                _pc4 = 800084
                            else
                                _pc4 = 800160
                            end
                        elseif _pc4 == 800084 then
                            if r13 < r11 then
                                _pc4 = 800086
                            else
                                _pc4 = 800088
                            end
                        elseif _pc4 == 800088 then
                            if r13 ~= r11 then
                                _pc4 = 800160
                            else
                                _pc4 = 800104
                            end
                        elseif _pc4 == 800104 then
                            if r8 < r6 then
                                _pc4 = 800094
                            else
                                _pc4 = 800160
                            end
                        elseif _pc4 == 800094 then
                            r4 = r1
                            r8 = r6
                            r11 = r13
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r1, r2 = _tv1, _tv2
                                _pc4 = 800049
                            else
                                _pc4 = 800125
                            end
                        elseif _pc4 == 800086 then
                            r4 = r1
                            r8 = r6
                            r11 = r13
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r1, r2 = _tv1, _tv2
                                _pc4 = 800049
                            else
                                _pc4 = 800125
                            end
                        elseif _pc4 == 800125 then
                            if r4 then
                                _pc4 = 800121
                            else
                                _pc4 = 800053
                            end
                        elseif _pc4 == 800053 then
                            return
                        elseif _pc4 == 800121 then
                            r18 = table.pack(math.min(r8, arg2))
                            return r4, table.unpack(r18, 1, r18.n)
                        else
                            break
                        end
                    end
                end
            else
                r1 = __up[1][1]()
                if 90 <= r1 then
                    r9 = 3
                else
                    r9 = 5
                    if 60 <= r1 then
                        r9 = 4
                    end
                end
                r1 = type(arg3)
                r10 = r1 == "string"
                if r10 then
                    r10 = arg3 ~= ""
                end
                r11 = math.huge
                r8 = 0
                r4 = pairs
                r1 = __up[2][1].Get()
                local _pc3 = 19100162
                while _pc3 do
                    if _pc3 == 19100162 then
                        if r1 then
                            _pc3 = 19100163
                        else
                            _pc3 = 800134
                            break
                        end
                    elseif _pc3 == 19100045 then
                        r1 = __up[2][1].Get()
                        if r9 == r9 then
                            _pc3 = 19100145
                            break
                        else
                            _pc3 = 19100162
                        end
                    elseif _pc3 == 19100163 then
                        r1 = __up[2][1].Get()
                        if r1.Inventory then
                            _pc3 = 19100045
                        else
                            _pc3 = 800134
                            break
                        end
                    else
                        break
                    end
                end
                while _pc3 do
                    if _pc3 == 19100145 then
                        r6 = r1.Inventory.Enchant
                        if r6 then
                            _pc3 = 800130
                        else
                            _pc3 = 800134
                        end
                    elseif _pc3 == 800134 then
                        r6 = {}
                        _pc3 = 800130
                    elseif _pc3 == 800130 then
                        r1, r2, r3 = r4(r6)
                        r4 = r22
                        _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r1, r2, r3)
                        _pc3 = 800160
                    elseif _pc3 == 800160 then
                        local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                        _tfor_var[1] = _tv1
                        if _tfor_var[1] ~= nil then
                            r1, r2 = _tv1, _tv2
                            _pc3 = 800049
                        else
                            _pc3 = 800125
                        end
                    elseif _pc3 == 800049 then
                        r6 = tostring
                        r13 = r2.id
                        if r13 then
                            _pc3 = 800061
                        else
                            _pc3 = 800068
                        end
                    elseif _pc3 == 800068 then
                        r13 = ""
                        _pc3 = 800061
                    elseif _pc3 == 800061 then
                        r6 = r6(r13)
                        r15 = r2.tn
                        r13 = tonumber(r15)
                        if r13 then
                            _pc3 = 800060
                        else
                            _pc3 = 800066
                        end
                    elseif _pc3 == 800066 then
                        r13 = 0
                        if r10 then
                            _pc3 = 800058
                        else
                            _pc3 = 800054
                        end
                    elseif _pc3 == 800060 then
                        if r10 then
                            _pc3 = 800058
                        else
                            _pc3 = 800054
                        end
                    elseif _pc3 == 800054 then
                        r15 = ALLOWED_ENCHANT_IDS[r6] == true
                        _pc3 = 800115
                    elseif _pc3 == 800058 then
                        r15 = r6 == arg3
                        if r15 then
                            _pc3 = 800115
                        else
                            _pc3 = 800119
                        end
                    elseif _pc3 == 800119 then
                        r15 = not r10
                        _pc3 = 800115
                    elseif _pc3 == 800115 then
                        if arg1 == r22 then
                            _pc3 = 800110
                        else
                            _pc3 = 800107
                        end
                    elseif _pc3 == 800110 then
                        if r13 >= 1 then
                            _pc3 = 800109
                        else
                            _pc3 = 800107
                        end
                    elseif _pc3 == 800107 then
                        r6 = r13 == arg1
                        if r15 then
                            _pc3 = 800071
                        else
                            _pc3 = 800160
                        end
                    elseif _pc3 == 800071 then
                        if r6 then
                            _pc3 = 800072
                        else
                            _pc3 = 800160
                        end
                    elseif _pc3 == 800109 then
                        if r15 then
                            _pc3 = 800072
                        else
                            _pc3 = 800160
                        end
                    elseif _pc3 == 800072 then
                        r15 = r2._am
                        r6 = tonumber(r15)
                        if r6 then
                            _pc3 = 800079
                        else
                            _pc3 = 800076
                        end
                    elseif _pc3 == 800076 then
                        r6 = 0
                        _pc3 = 800079
                    elseif _pc3 == 800079 then
                        r15 = math.floor
                        r6 = r15(r6 / r9)
                        if 1 <= r6 then
                            _pc3 = 800084
                        else
                            _pc3 = 800160
                        end
                    elseif _pc3 == 800084 then
                        if r13 < r11 then
                            _pc3 = 800086
                        else
                            _pc3 = 800088
                        end
                    elseif _pc3 == 800088 then
                        if r13 ~= r11 then
                            _pc3 = 800160
                        else
                            _pc3 = 800104
                        end
                    elseif _pc3 == 800104 then
                        if r8 < r6 then
                            _pc3 = 800094
                        else
                            _pc3 = 800160
                        end
                    elseif _pc3 == 800094 then
                        r4 = r1
                        r8 = r6
                        r11 = r13
                        local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                        _tfor_var[1] = _tv1
                        if _tfor_var[1] ~= nil then
                            r1, r2 = _tv1, _tv2
                            _pc3 = 800049
                        else
                            _pc3 = 800125
                        end
                    elseif _pc3 == 800086 then
                        r4 = r1
                        r8 = r6
                        r11 = r13
                        local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                        _tfor_var[1] = _tv1
                        if _tfor_var[1] ~= nil then
                            r1, r2 = _tv1, _tv2
                            _pc3 = 800049
                        else
                            _pc3 = 800125
                        end
                    elseif _pc3 == 800125 then
                        if r4 then
                            _pc3 = 800121
                        else
                            _pc3 = 800053
                        end
                    elseif _pc3 == 800053 then
                        return
                    elseif _pc3 == 800121 then
                        r18 = table.pack(math.min(r8, arg2))
                        return r4, table.unpack(r18, 1, r18.n)
                    else
                        break
                    end
                end
            end
        else
            return r1
        end
    end
end

fn_2739 = function()
    return
end

EnvCheck_RunService_2764 = function(__up)
    return function()
        task.wait(5)
        __up[1][1]:GetService("RunService"):Set3dRenderingEnabled(false)
    end
end

Helper_RainbowMachine_Activate_989 = function(__up)
    return function()
        return __up[1][1].Invoke("RainbowMachine_Activate", __up[2][1], __up[3][1])
    end
end

Loader_Fn_540 = function(__up)
    return function()
        local r2, r3, r5, r9
        r5 = pcall
        r9 = Helper_RainbowMachine_Activate_989({ __up[1], __up[2], __up[3] })
        r2, r3 = r5(r9)
        if r2 then
            r2 = r3 == true
        end
        __up[4][1] = r2
        task.wait(1)
    end
end

Helper_Doing_Quest_Type_41_2766 = function(__up)
    return function(arg1)
        local _C10 = { nil }
        local r1, r2, r3
        r3 = 1
        r1, r2 = __up[1][1](arg1, r3)
        if not r1 then
            return false
        else
            __up[2][1]("Doing Quest Type 41", 1)
            print("Doing Quest Type 41")
            _C10[1] = false
            __up[3][1](Vector3.new(658, 17, 1793), Loader_Fn_540({ __up[4], { r1 }, { r2 }, _C10 }))
            return _C10[1]
        end
    end
end

updateBreakable = function()
    return
end

fn_2790 = function(__up)
    return function(arg1, arg2)
        if arg2 ~= __up[1][1] then
            return
        elseif arg1 then
            if arg1.cpet then
                arg1.cpet:SetVisible(false)
                return
            else
                return
            end
        else
            return
        end
    end
end

Helper_Comet_2791 = function(__up)
    return function(arg1)
        local r2
        r2 = __up[1][1](69)
        if r2 then
            return false
        else
            r2 = __up[2][1]("Comet", "Misc")
            if r2 then
                r2 = __up[3][1]("Comet", "Misc")
                if r2 then
                    __up[4][1].Invoke("Comet_Spawn", r2)
                    return true
                else
                    return false
                end
            else
                return false
            end
        end
    end
end

EnvCheck_Fn_2800 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r8, r9, r10, r12, r14
        local _pc = 22000032
        while _pc do
            if _pc == 22000032 then
                r2 = task.wait(10)
                if r2 then
                    _pc = 22000040
                else
                    break
                end
            elseif _pc == 22000002 then
                r8 = pairs
                r8, r9, r10 = r8(__up[2][1])
                _tfor_fn[2], _tfor_st[2], _tfor_var[2] = __tfor_prep(r8, r9, r10)
                _pc = 22000021
            elseif _pc == 22000009 then
                r12 = {}
                r2 = pairs
                r2, r3, r4 = r2(r9)
                _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
                _pc = 22000027
            elseif _pc == 22000014 then
                __up[2][1][r8] = r14
                _tfor_var[2] = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                if _tfor_var[2] ~= nil then
                    r8 = _tfor_var[2]
                    _pc = 22000019
                else
                    _pc = 22000016
                end
            elseif _pc == 22000016 then
                _pc = 22000032
            elseif _pc == 22000019 then
                if r12[r8] then
                    _pc = 22000021
                else
                    _pc = 22000014
                end
            elseif _pc == 22000021 then
                _tfor_var[2] = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                if _tfor_var[2] ~= nil then
                    r8 = _tfor_var[2]
                    _pc = 22000019
                else
                    _pc = 22000016
                end
            elseif _pc == 22000023 then
                r8 = r3.UID
                r9 = true
                r12[r8] = r9
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 22000028
                else
                    _pc = 22000002
                end
            elseif _pc == 22000027 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 22000028
                else
                    _pc = 22000002
                end
            elseif _pc == 22000028 then
                if r3.UID then
                    _pc = 22000023
                else
                    _pc = 22000027
                end
            elseif _pc == 22000040 then
                r2 = getgenv()
                if r2.Config.AutoRank.Enable then
                    _pc = 22000051
                else
                    _pc = 22000032
                end
            elseif _pc == 22000048 then
                r9 = r9.Goals
                if r9 then
                    _pc = 22000009
                else
                    _pc = 22000032
                end
            elseif _pc == 22000051 then
                r2 = __up[1][1].Get
                r9 = r2()
                if r9 then
                    _pc = 22000048
                else
                    _pc = 22000032
                end
            else
                break
            end
        end
    end
end

playHitAnimation = function()
    return
end

fn_2805 = function(__up)
    return function(arg1, arg2, arg3)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r6, r7, r8, r10
        r7 = __up[1][1]()
        if r7 then
            r2 = tonumber
            r8 = r2(arg2)
            if not r8 then
                r8 = 0
            end
            r10 = arg3 == true
            r2 = ipairs
            r2, r3, r4 = r2(r7)
            _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
            local _pc2 = 19100013
            while _pc2 do
                if _pc2 == 19100013 then
                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                    _tfor_var[1] = _tv1
                    if _tfor_var[1] ~= nil then
                        r2, r3 = _tv1, _tv2
                        _pc2 = 19100014
                    else
                        _pc2 = 19100020
                        break
                    end
                elseif _pc2 == 19100014 then
                    if r3.category ~= "Pet" then
                        _pc2 = 19100013
                    else
                        _pc2 = 19100021
                    end
                elseif _pc2 == 19100021 then
                    if r3.configData then
                        _pc2 = 19100044
                    else
                        _pc2 = 19100013
                    end
                elseif _pc2 == 19100023 then
                    r6 = r3.configData.pt
                    r7 = r3.configData.sh
                    if not r6 then
                        r6 = 0
                    end
                    r7 = r10 == (r7 == true)
                    if r8 == r6 then
                        _pc2 = 19100036
                    else
                        _pc2 = 19100013
                    end
                elseif _pc2 == 19100036 then
                    if r7 then
                        _pc2 = 19100040
                        break
                    else
                        _pc2 = 19100013
                    end
                elseif _pc2 == 19100044 then
                    if r3.configData.id ~= arg1 then
                        _pc2 = 19100013
                    else
                        _pc2 = 19100023
                    end
                else
                    break
                end
            end
            if _pc2 == 19100020 then
                return "N/A"
            elseif _pc2 == 19100040 then
                r3 = r3.value
                r2 = tonumber(r3)
                if not r2 then
                    r2 = 0
                end
                return __up[2][1](r2)
            end
        else
            return "N/A"
        end
    end
end

Http_Fn_1804 = function(__up)
    return function()
        local r3
        r3 = __up[1][1]
        return r3.JSONEncode(r3, __up[2][1])
    end
end

Loader_Fn_2818 = function(__up)
    return function(arg1)
        local r1, r2, r4, r5
        r4 = pcall
        r5 = Http_Fn_1804({ __up[1], { arg1 } })
        r1, r2 = r4(r5)
        if r1 then
            if r2 then
                return r2
            else
                return "{}"
            end
        else
            return "{}"
        end
    end
end

Helper_HumanoidRootPart_2829 = function(__up)
    return function()
        local r10
        r10 = __up[1][1].Character
        if r10 then
            return r10:FindFirstChild("HumanoidRootPart")
        else
            return r10
        end
    end
end

Helper_Fire_Dojo_2835 = function(__up)
    return function(arg1, arg2, arg3)
        local r1, r2, r3, r6, r13, r40
        if arg1 ~= __up[1][1] then
            return
        elseif __up[2][1] then
            __up[2][1] = false
            __up[3][1] = r13
            if arg2 then
                r3 = __up[4][1].Zones[arg2]
                if r3 then
                    if r3.ZoneNumber then
                        r6 = {
                            Tiki = 1,
                            ["Fire Dojo"] = 2,
                            ["Haunted Forest"] = 3,
                            ["Rainbow Road"] = 4,
                            ["Frosted City"] = 5,
                            ["Alien Mothership"] = 6,
                            ["Dominus Lair"] = 7,
                            ["Void Spiral"] = 8,
                        }
                        r2 = 9
                        r6["Diamond Mega City"] = r2
                        r1 = r6[arg2]
                        if r1 then
                            __up[5][1].Invoke("Rebirth_Request", tostring(r1))
                            r2 = print
                            r2("Rebirth " .. r1 .. " done")
                            if not __up[6][1] then
                                return
                            end
                            if not (r1 ~= 1) then
                                r40 = __up[7][1]
                                arg3 = r40.GetService
                                arg3 = arg3(r40, "ReplicatedStorage")
                                arg3.Network.GuildCastle_UnlockGate:InvokeServer()
                            end
                        end
                        __up[9][1](__up[8][1](r3.ZoneNumber).Position, 0)
                        r3 = r3.ZoneNumber
                        r1 = string.format("Purchased Zone %d: %s", r3, arg2)
                        __up[10][1](r1, 1)
                        r2 = print
                        r2(r1)
                        r1 = task.wait
                        r1(1)
                        __up[11][1](arg2)
                        return
                    else
                        return
                    end
                else
                    return
                end
            else
                return
            end
        elseif arg2 then
            r3 = __up[4][1].Zones[arg2]
            if r3 then
                if r3.ZoneNumber then
                    r6 = {
                        Tiki = 1,
                        ["Fire Dojo"] = 2,
                        ["Haunted Forest"] = 3,
                        ["Rainbow Road"] = 4,
                        ["Frosted City"] = 5,
                        ["Alien Mothership"] = 6,
                        ["Dominus Lair"] = 7,
                        ["Void Spiral"] = 8,
                    }
                    r2 = 9
                    r6["Diamond Mega City"] = r2
                    r1 = r6[arg2]
                    if r1 then
                        __up[5][1].Invoke("Rebirth_Request", tostring(r1))
                        print("Rebirth " .. r1 .. " done")
                        if not __up[6][1] then
                            return
                        end
                        if not (r1 ~= 1) then
                            r40 = __up[7][1]
                            arg3 = r40.GetService
                            arg3 = arg3(r40, "ReplicatedStorage")
                            arg3.Network.GuildCastle_UnlockGate:InvokeServer()
                        end
                    end
                    __up[9][1](__up[8][1](r3.ZoneNumber).Position, 0)
                    r1 = string.format("Purchased Zone %d: %s", r3.ZoneNumber, arg2)
                    __up[10][1](r1, 1)
                    print(r1)
                    task.wait(1)
                    __up[11][1](arg2)
                    return
                else
                    return
                end
            else
                return
            end
        else
            return
        end
    end
end

Helper_Network_1928 = function(__up)
    return function()
        __up[1][1]:WaitForChild("Network"):WaitForChild("Ranks_ClaimReward"):FireServer(__up[2][1])
    end
end

fn_1932 = function()
    task.wait(3)
    _running = false
end

Crypto_error_claim_reward_2838 = function(__up)
    return function(arg1)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local _C16 = { nil }
        local _C21 = { nil }
        local r1, r2, r4, r5, r6, r7, r8, r9, r11, r17, r18, r20
        if _running then
            return
        else
            r1 = true
            _running = r1
            _C16[1] = 416088836
            task.defer(fn_1932)
            r1 = require(__up[1][1].Directory.Ranks)
            r2 = __up[2][1].Get
            r17 = r2()
            if r17 then
                r11 = r17.Rank
                r2 = __up[3][1].RankIDFromNumber(r11)
                if r2 then
                    r1 = r1[r2]
                    if r1 then
                        r18 = r17.RankStars
                        r2 = r1.Rewards
                        r20 = #r2
                        r6 = ipairs
                        r6, r7, r8 = r6(r2)
                        _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r6, r7, r8)
                        local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                        _tfor_var[1] = _tv1
                        if _tfor_var[1] ~= nil then
                            r6, r7 = _tv1, _tv2
                            local _pc6 = 800072
                            while _pc6 do
                                if _pc6 == 800072 then
                                    if arg1 then
                                        _pc6 = 800063
                                    else
                                        _pc6 = 800058
                                    end
                                elseif _pc6 == 800058 then
                                    r1 = tostring(r6)
                                    if not r17.RedeemedRankRewards[r1] then
                                        if r7.StarsRequired <= r18 then
                                            r4 = pcall
                                            r5 = Helper_Network_1928({ __up[4], { r6 } })
                                            _C21[1] = bit32.bxor(294562771, 3830095571 - 3789554203)
                                            r1, r2 = r4(r5)
                                            if r1 then
                                                r17 = __up[2][1].Get()
                                                r18 = r17.RankStars
                                                r1 = task.wait
                                                r4 = 0.2
                                                r1(r4)
                                            else
                                                r9 = warn
                                                r9("error claim reward", r11, "slot", r6, r2)
                                            end
                                        end
                                    end
                                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                                    _tfor_var[1] = _tv1
                                    if _tfor_var[1] ~= nil then
                                        r6, r7 = _tv1, _tv2
                                        _pc6 = 800072
                                    else
                                        break
                                    end
                                elseif _pc6 == 800063 then
                                    if r6 ~= r20 then
                                        _pc6 = 800058
                                    else
                                        _pc6 = 800070
                                    end
                                elseif _pc6 == 800070 then
                                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                                    _tfor_var[1] = _tv1
                                    if _tfor_var[1] ~= nil then
                                        r6, r7 = _tv1, _tv2
                                        _pc6 = 800063
                                    else
                                        break
                                    end
                                else
                                    break
                                end
                            end
                        end
                        _running = false
                        return
                    else
                        _running = false
                        return
                    end
                else
                    _running = false
                    return
                end
            else
                _running = false
                return
            end
        end
    end
end

fn_2862 = function(arg1, arg2, arg3)
    local _for_idx, _for_lim, _for_step = {}, {}, {}
    local r1, r2, r5, r7
    if not arg3 then
        arg3 = 100
    end
    r5 = #arg1
    r7 = 0
    if r7 < r5 then
        local _pc2 = 19100019
        while _pc2 do
            if _pc2 == 19100019 then
                while true do
                    r1 = math.min(arg3, r5 - r7)
                    _for_idx[1], _for_lim[1], _for_step[1] = 1 - 1, r1 + 0, 1 + 0
                    _for_idx[1] += _for_step[1]
                    if (if _for_step[1] <= 0 then _for_idx[1] >= _for_lim[1] else _for_idx[1] <= _for_lim[1]) then
                        r2 = _for_idx[1]
                        while true do
                            r2 = arg1[r7 + r2]
                            arg2(r2)
                            _for_idx[1] += _for_step[1]
                            if (if _for_step[1] <= 0 then _for_idx[1] >= _for_lim[1] else _for_idx[1] <= _for_lim[1]) then
                                r2 = _for_idx[1]
                            else
                                break
                            end
                        end
                    end
                    r7 = r7 + r1
                    r1 = task.wait
                    r1()
                    if not (r7 < r5) then
                        break
                    end
                end
                break
            else
                break
            end
        end
    end
end

fn_1549 = function(__up)
    return function()
        return __up[1][1].GetMaximumZone(__up[2][1])
    end
end

Loader_Fn_2875 = function(__up)
    return function()
        local r2, r3, r5, r9
        r5 = pcall
        r9 = fn_1549({ __up[1], __up[2] })
        r2, r3 = r5(r9)
        if r2 then
            if r3 then
                r2 = r3.ZoneNumber
                if r2 then
                    r3 = __up[3][1]()
                    if r3 then
                        if __up[4][1](r3) then
                            r2 = r3
                        end
                    end
                    r2 = __up[5][1](r2)
                    if r2 then
                        __up[6][1](r2.Position, 0)
                        return
                    else
                        return
                    end
                else
                    return
                end
            else
                return
            end
        else
            return
        end
    end
end

EnvCheck_NetworkReplicator_2884 = function(__up)
    return function(arg1)
        local r1, r15, r16, r18, r19, r20
        r16 = arg1
        r15 = r16:IsA("NetworkReplicator")
        if r15 then
            task.wait(60)
            r1 = print
            r1("rejoin")
            while true do
                r15 = __up[1][1]:GetService("TeleportService")
                arg1 = r15
                r16 = arg1.Teleport
                r20 = __up[1][1]
                r18 = __up[1][1].PlaceId
                r19 = r20:GetService("Players").LocalPlayer
                r16(arg1, r18, r19)
                r1 = task.wait
                r1(5)
            end
        else
            return
        end
    end
end

fn_2889 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r6, r8, r10
        r8 = __up[1][1]()
        r10 = {}
        r2 = ipairs
        r2, r3, r4 = r2(r8)
        _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
        local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
        _tfor_var[1] = _tv1
        if _tfor_var[1] ~= nil then
            r2, r3 = _tv1, _tv2
            local _pc2 = 19100024
            while _pc2 do
                if _pc2 == 19100024 then
                    while true do
                        r6 = r3.uid
                        r8 = r10[r6]
                        if not r8 then
                            r8 = 0
                        end
                        r8 = r8 + r3.amount
                        r10[r6] = r8
                        local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                        _tfor_var[1] = _tv1
                        if _tfor_var[1] ~= nil then
                            r2, r3 = _tv1, _tv2
                        else
                            break
                        end
                    end
                    break
                else
                    break
                end
            end
        end
        return r10
    end
end

Helper_r2_1_2898 = function(arg1)
    local r2, r3, r5, r6, r10, r12, r13, r15, r20
    if arg1 then
        r2 = tonumber(arg1)
        if r2 ~= r13 then
            r15 = tonumber(arg1)
            r2 = {}
            r6 = "B"
            r10 = "Sx"
            r12 = "Oc"
            r2[1] = ""
            r2[2] = "K"
            r2[3] = "M"
            r2[4] = r6
            r2[5] = "T"
            r2[6] = "Qd"
            r2[7] = "Qn"
            r2[8] = r10
            r2[9] = "Sp"
            r2[10] = r12
            r2[11] = "No"
            r3 = 1
            if 1000 <= r15 then
                local _pc4 = 800030
                while _pc4 do
                    if _pc4 == 800030 then
                        if r3 < #r2 then
                            _pc4 = 800001
                        else
                            break
                        end
                    elseif _pc4 == 800001 then
                        r15 = r15 / 1000
                        r3 = r3 + 1
                        if 1000 <= r15 then
                            _pc4 = 800030
                        else
                            break
                        end
                    else
                        break
                    end
                end
            end
            r5 = r2[r3]
            r2 = string.format("%.2f%s", r15, r5)
            r20 = r2
            return r20.gsub(r20, "%.00", "")
        else
            return "0"
        end
    else
        return "0"
    end
end

createPetGuiOLD = function()
end

Loader_Fn_2905 = function(__up)
    return function(arg1)
        local r1
        r1 = tick()
        if 0.1 <= r1 - __up[1][1] then
            __up[1][1] = r1
            pcall(__up[2][1])
            return
        else
            return
        end
    end
end

DynamicHook = function()
    return
end

fn_2395 = function(__up)
    return function()
        local r1, r3
        r1 = __up[1][1].Enroll
        r3 = {}
        r3[__up[2][1].uid] = __up[3][1]
        r1(r3)
    end
end

Crypto_Fn_2469 = function(arg1, arg2)
    local r1, r2
    r1 = arg2.sh == true
    r2 = arg2.pt
    local _pc = -1
    while _pc do
        if _pc == -1 then
            if r2 then
                _pc = 22000049
            else
                _pc = 22000052
            end
        elseif _pc == 19100003 then
            r1 = r2 == 1
            if r1 then
                return 3, 48985628
            else
                return 1, 48985628
            end
        elseif _pc == 19100054 then
            if not (r2 ~= 2) then
                return 5, 48985628
            end
            _pc = 19100003
        elseif _pc == 22000049 then
            if r1 then
                _pc = 22000060
            else
                _pc = 19100054
            end
        elseif _pc == 22000052 then
            r2 = 0
            if r1 then
                _pc = 22000060
            else
                _pc = 19100003
            end
        elseif _pc == 22000060 then
            if not (r2 ~= 2) then
                return 6, 48985628
            end
            if r2 ~= 1 then
                return 2, bit32.bxor(arg1, 460440320)
            else
                return 4, 48985628
            end
        else
            break
        end
    end
end

fn_3045 = function(__up)
    return function()
        local r2, r4
        r2 = __up[1][1].Enroll
        r4 = {}
        r4[__up[2][1].uid] = 1
        r2(r4)
    end
end

Helper_DaycareSlotVoucher_Consu_3171 = function(__up)
    return function()
        __up[1][1].Invoke("DaycareSlotVoucher_Consume")
    end
end

Crypto_ReplicatedStorage_2938 = function(__up)
    return function()
        local _for_idx, _for_lim, _for_step = {}, {}, {}
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local _C4 = { nil }
        local _C5 = { nil }
        local _C12 = { nil }
        local _C13 = { nil }
        local r1, r3, r6, r8, r9, r10, r11, r15, r16, r17, r18, r19, r20, r22, r24, r25
        _C4[1] = require
        r19 = __up[1][1]
        r18 = r19:GetService("ReplicatedStorage")
        _C5[1] = 4266781697 ~= 343510423
        r3 = r18.Library.Client.DaycareCmds
        r22 = _C4[1](r3)
        local _pc = 800413
        while _pc do
            if _pc == 800413 then
                _C4[1] = __up[2][1]
                r3 = r22.GetActive
                r8 = r3(_C4[1])
                if not r8 then
                    r8 = {}
                end
                _C4[1] = pairs
                _C5[1] = r8
                _C4[1], _C5[1], r6 = _C4[1](_C5[1])
                _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(_C4[1], _C5[1], r6)
                _pc = 800408
            elseif _pc == 800088 then
                if r24 < 30 then
                    _pc = 800119
                else
                    _pc = 800319
                end
            elseif _pc == 800090 then
                r3 = r22.Claim
                r3(_C4[1])
                _tfor_var[1] = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                if _tfor_var[1] ~= nil then
                    _C4[1] = _tfor_var[1]
                    _pc = 800358
                else
                    _pc = 800115
                end
            elseif _pc == 800094 then
                if _C4[1].Inventory then
                    _pc = 800387
                else
                    _pc = 800327
                end
            elseif _pc == 800096 then
                _C4[1] = _C4[1].Inventory.Misc
                r8 = pairs
                r8, r9, r10 = r8(_C4[1])
                _tfor_fn[3], _tfor_st[3], _tfor_var[3] = __tfor_prep(r8, r9, r10)
                _pc = 800325
            elseif _pc == 800106 then
                r9 = {}
                if _C5[1].EquippedPets then
                    _C4[1] = _C5[1].EquippedPets
                    _C12[1] = _C4[1]
                    r11 = ipairs
                    r11, _C12[1], _C13[1] = r11(_C12[1])
                    _tfor_fn[4], _tfor_st[4], _tfor_var[4] = __tfor_prep(r11, _C12[1], _C13[1])
                    local _tv1, _tv2 = _tfor_fn[4](_tfor_st[4], _tfor_var[4])
                    _tfor_var[4] = _tv1
                    if _tfor_var[4] ~= nil then
                        r11, _C12[1] = _tv1, _tv2
                        while true do
                            r9[_C12[1]] = true
                            local _tv1, _tv2 = _tfor_fn[4](_tfor_st[4], _tfor_var[4])
                            _tfor_var[4] = _tv1
                            if _tfor_var[4] ~= nil then
                                r11, _C12[1] = _tv1, _tv2
                            else
                                break
                            end
                        end
                    end
                end
                r10 = {}
                r3 = pairs
                _C4[1] = r22.GetActive(__up[2][1])
                if not _C4[1] then
                    _C4[1] = {}
                end
                r15, r16, r17 = r3(_C4[1])
                _tfor_fn[5], _tfor_st[5], _tfor_var[5] = __tfor_prep(r15, r16, r17)
                _pc = 800130
            elseif _pc == 800115 then
                r3 = r22.GetMaxSlots
                r24 = r3()
                if r24 then
                    _pc = 800088
                else
                    _pc = 800344
                end
            elseif _pc == 800119 then
                r3 = __up[3][1].Get
                _C4[1] = r3()
                r20 = 0
                if _C4[1] then
                    _pc = 800094
                else
                    _pc = 800327
                end
            elseif _pc == 800125 then
                if r16.Pet then
                    _pc = 800127
                else
                    _pc = 800130
                end
            elseif _pc == 800127 then
                if r16.Pet.uid then
                    _pc = 800131
                else
                    _pc = 800130
                end
            elseif _pc == 800130 then
                local _tv1, _tv2 = _tfor_fn[5](_tfor_st[5], _tfor_var[5])
                _tfor_var[5] = _tv1
                if _tfor_var[5] ~= nil then
                    r15, r16 = _tv1, _tv2
                    _pc = 800144
                else
                    _pc = 800136
                end
            elseif _pc == 800131 then
                _C4[1] = true
                r3 = r16.Pet.uid
                r10[r3] = _C4[1]
                local _tv1, _tv2 = _tfor_fn[5](_tfor_st[5], _tfor_var[5])
                _tfor_var[5] = _tv1
                if _tfor_var[5] ~= nil then
                    r15, r16 = _tv1, _tv2
                    _pc = 800144
                else
                    _pc = 800136
                end
            elseif _pc == 800136 then
                r11 = {
                    ["Wicked Kirin"] = 5,
                    ["Veil Horse"] = 4,
                    ["Knight Golem"] = 3,
                    ["Ruinous Angelus"] = 2,
                    ["Wisp Griffin"] = 1,
                }
                _C12[1] = 489279710
                r6 = Crypto_Fn_2469
                _C13[1] = r25
                _C4[1] = _C5[1].Inventory.Pet
                _C12[1] = 126863232
                r18 = pairs
                r18, r19, r20 = r18(_C4[1])
                _tfor_fn[6], _tfor_st[6], _tfor_var[6] = __tfor_prep(r18, r19, r20)
                _pc = 800274
            elseif _pc == 800144 then
                if r16 then
                    _pc = 800125
                else
                    _pc = 800130
                end
            elseif _pc == 800154 then
                _C4[1] = r9[r18]
                if not _C4[1] then
                    _pc = 800279
                else
                    _pc = 800274
                end
            elseif _pc == 800172 then
                _C5[1] = r19._am
                _C4[1] = _C5[1] > _C13[1].amount
                if _C4[1] then
                    _pc = 800284
                else
                    _pc = 800274
                end
            elseif _pc == 800185 then
                _C5[1] = _C13[1].petPriority
                _C4[1] = r15 == _C5[1]
                if _C4[1] then
                    _pc = 800231
                else
                    _pc = 800275
                end
            elseif _pc == 800216 then
                _C4[1] = 429569308
                _C5[1] = r19
                r3, _C4[1] = r6(_C4[1], _C5[1])
                r1 = _C4[1]
                _C4[1] = r1 + 476887633
                if _C4[1] ~= 525873261 then
                    _C4[1] = bit32.bxor(r1, 2598032243)
                end
                _C4[1] = not _C13[1]
                if _C4[1] then
                    _pc = 800284
                else
                    _pc = 800271
                end
            elseif _pc == 800231 then
                _C5[1] = _C13[1].tierPriority
                _C4[1] = r3 > _C5[1]
                if _C4[1] then
                    _pc = 800284
                else
                    _pc = 800275
                end
            elseif _pc == 800236 then
                if not r19._lk then
                    _pc = 800154
                else
                    _pc = 800274
                end
            elseif _pc == 800241 then
                r3 = r19.n
                if not r3 then
                    r3 = r19.name
                    if not r3 then
                        r3 = r19.id
                    end
                end
                r15 = r11[r3]
                if r15 then
                    _pc = 800236
                else
                    _pc = 800274
                end
            elseif _pc == 800245 then
                if _C13[1] then
                    _C4[1] = __up[2][1]
                    r3 = r22.GetUsedSlots(_C4[1])
                    if not r3 then
                        r3 = 0
                    end
                    r20 = r24 - r3
                    r19 = _C13[1].amount
                    r18 = math.min(r19, r20)
                    if 0 < r18 then
                        _C5[1] = fn_2395({ { r22 }, _C13, { r18 } })
                        _C4[1] = bit32.bxor(382925207, bit32.bor(4266781697 + 97371668, 0))
                        r3 = pcall(_C5[1])
                        if not r3 then
                            _for_idx[7], _for_lim[7], _for_step[7] = 1 - 1, r18 + 0, 1 + 0
                            _for_idx[7] += _for_step[7]
                            if (if _for_step[7] <= 0 then _for_idx[7] >= _for_lim[7] else _for_idx[7] <= _for_lim[7]) then
                                r3 = _for_idx[7]
                                while true do
                                    r6 = fn_3045({ { r22 }, _C13 })
                                    _C5[1] = bit32.bxor(506049722, bit32.bxor(146866029, 231121127))
                                    pcall(r6)
                                    r3 = task.wait
                                    r3(0.1)
                                    _for_idx[7] += _for_step[7]
                                    if (if _for_step[7] <= 0 then _for_idx[7] >= _for_lim[7] else _for_idx[7] <= _for_lim[7]) then
                                        r3 = _for_idx[7]
                                    else
                                        break
                                    end
                                end
                            end
                        end
                    end
                end
                _C13 = { _C13[1] }
                _pc = 800409
            elseif _pc == 800248 then
                _C4[1] = r19._am
                if not _C4[1] then
                    _C4[1] = 1
                end
                if _C4[1] > 150 then
                    _pc = 800216
                else
                    _pc = 800274
                end
            elseif _pc == 800271 then
                _C5[1] = _C13[1].petPriority
                _C4[1] = r15 > _C5[1]
                if _C4[1] then
                    _pc = 800284
                else
                    _pc = 800185
                end
            elseif _pc == 800274 then
                local _tv1, _tv2 = _tfor_fn[6](_tfor_st[6], _tfor_var[6])
                _tfor_var[6] = _tv1
                if _tfor_var[6] ~= nil then
                    r18, r19 = _tv1, _tv2
                    _pc = 800241
                else
                    _pc = 800245
                end
            elseif _pc == 800275 then
                _C5[1] = _C13[1].petPriority
                _C4[1] = r15 == _C5[1]
                if _C4[1] then
                    _pc = 800292
                else
                    _pc = 800274
                end
            elseif _pc == 800279 then
                _C4[1] = r10[r18]
                if not _C4[1] then
                    _pc = 800248
                else
                    _pc = 800274
                end
            elseif _pc == 800284 then
                _C13[1] = { uid = r18, pet = r19 }
                _C5[1] = r19._am
                _C13[1].amount = _C5[1]
                _C13[1].petPriority = r15
                _C13[1].tierPriority = r3
                local _tv1, _tv2 = _tfor_fn[6](_tfor_st[6], _tfor_var[6])
                _tfor_var[6] = _tv1
                if _tfor_var[6] ~= nil then
                    r18, r19 = _tv1, _tv2
                    _pc = 800241
                else
                    _pc = 800245
                end
            elseif _pc == 800292 then
                _C5[1] = _C13[1].tierPriority
                _C4[1] = r3 == _C5[1]
                if _C4[1] then
                    _pc = 800172
                else
                    _pc = 800274
                end
            elseif _pc == 800308 then
                if r8 <= 0 then
                    _pc = 800090
                else
                    _pc = 800408
                end
            elseif _pc == 800314 then
                _C4[1] = _C5[1].Inventory
                if _C4[1].Pet then
                    _pc = 800106
                else
                    _pc = 800409
                end
            elseif _pc == 800317 then
                if _C5[1].Inventory then
                    _pc = 800314
                else
                    _pc = 800409
                end
            elseif _pc == 800319 then
                r3 = __up[3][1].Get
                _C5[1] = r3()
                if _C5[1] then
                    _pc = 800317
                else
                    _pc = 800409
                end
            elseif _pc == 800325 then
                local _tv1, _tv2 = _tfor_fn[3](_tfor_st[3], _tfor_var[3])
                _tfor_var[3] = _tv1
                if _tfor_var[3] ~= nil then
                    r8, r9 = _tv1, _tv2
                    _pc = 800407
                else
                    _pc = 800404
                end
            elseif _pc == 800327 then
                r18 = math.min(30 - r24, r20)
                _for_idx[2], _for_lim[2], _for_step[2] = 1 - 1, r18 + 0, 1 + 0
                _for_idx[2] += _for_step[2]
                if (if _for_step[2] <= 0 then _for_idx[2] >= _for_lim[2] else _for_idx[2] <= _for_lim[2]) then
                    r3 = _for_idx[2]
                    while true do
                        _C4[1] = 105952454
                        _C5[1] = Helper_DaycareSlotVoucher_Consu_3171({ __up[4] })
                        _C4[1] = 341209674
                        pcall(_C5[1])
                        r3 = task.wait
                        r3(0.05)
                        _for_idx[2] += _for_step[2]
                        if (if _for_step[2] <= 0 then _for_idx[2] >= _for_lim[2] else _for_idx[2] <= _for_lim[2]) then
                            r3 = _for_idx[2]
                        else
                            break
                        end
                    end
                end
                _pc = 800319
            elseif _pc == 800344 then
                r24 = 0
                _pc = 800119
            elseif _pc == 800358 then
                r8 = r22.ComputeRemainingTime(_C4[1], r25, __up[2][1])
                r3 = type(r8)
                if r3 ~= "number" then
                    _pc = 800408
                else
                    _pc = 800308
                end
            elseif _pc == 800387 then
                if _C4[1].Inventory.Misc then
                    _pc = 800096
                else
                    _pc = 800327
                end
            elseif _pc == 800397 then
                r20 = r9._am
                if not r20 then
                    r20 = 1
                end
                _pc = 800404
            elseif _pc == 800401 then
                if r9.id == "Daycare Slot Voucher" then
                    _pc = 800397
                else
                    _pc = 800325
                end
            elseif _pc == 800404 then
                _pc = 800327
            elseif _pc == 800407 then
                if r9 then
                    _pc = 800401
                else
                    _pc = 800325
                end
            elseif _pc == 800408 then
                _tfor_var[1] = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                if _tfor_var[1] ~= nil then
                    _C4[1] = _tfor_var[1]
                    _pc = 800358
                else
                    _pc = 800115
                end
            elseif _pc == 800409 then
                r3 = task.wait
                r3(10)
                _pc = 800413
            else
                break
            end
        end
    end
end

fn_1611 = function(__up)
    return function()
        __up[1][1].UnreliableFire(__up[2][1].Tap, __up[3][1][1])
        __up[1][1].Fire(__up[2][1].Pet, __up[4][1])
    end
end

fn_2883 = function(__up)
    return function()
        return __up[1][1].EquippedPets()
    end
end

Crypto_Fn_2941 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local _C4 = { nil }
        local _C8 = { nil }
        local r2, r3, r6, r7, r10, r12, r14
        r2 = getgenv()
        if r2.isCollectingRelics then
            return
        elseif teleportMutex then
            return
        else
            if not (#__up[1][1] ~= 0) then
                _C4[1] = pcall
                r6 = fn_2883({ __up[2] })
                _C8[1] = bit32.bxor(92497995, bit32.bxor(1914847283, 1850525503))
                r2, r3 = _C4[1](r6)
                r6 = r3
                if r2 then
                    if r6 then
                        r2 = pairs
                        r2, r3, _C4[1] = r2(r6)
                        _tfor_fn[2], _tfor_st[2], _tfor_var[2] = __tfor_prep(r2, r3, _C4[1])
                        local _pc5 = 5100178
                        while _pc5 do
                            if _pc5 == 5100178 then
                                local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                                _tfor_var[2] = _tv1
                                if _tfor_var[2] ~= nil then
                                    r2, r3 = _tv1, _tv2
                                    _pc5 = 5100152
                                else
                                    break
                                end
                            elseif _pc5 == 5100134 then
                                r6 = table.insert
                                r6(__up[1][1], r3.euid)
                                r7 = r3.euid
                                r10 = true
                                __up[3][1][r7] = r10
                                local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                                _tfor_var[2] = _tv1
                                if _tfor_var[2] ~= nil then
                                    r2, r3 = _tv1, _tv2
                                    _pc5 = 5100152
                                else
                                    break
                                end
                            elseif _pc5 == 5100152 then
                                if r3.euid then
                                    _pc5 = 5100166
                                else
                                    _pc5 = 5100178
                                end
                            elseif _pc5 == 5100166 then
                                if __up[3][1][r3.euid] then
                                    _pc5 = 5100178
                                else
                                    _pc5 = 5100134
                                end
                            else
                                break
                            end
                        end
                    end
                end
            end
            _C4[1] = {}
            r6 = pairs
            r6, r7, _C8[1] = r6(__up[1][1])
            _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r6, r7, _C8[1])
            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
            _tfor_var[1] = _tv1
            if _tfor_var[1] ~= nil then
                r6, r7 = _tv1, _tv2
                while true do
                    r2 = table.insert
                    r2(_C4[1], r7)
                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                    _tfor_var[1] = _tv1
                    if not (_tfor_var[1] ~= nil) then break end
                    r6, r7 = _tv1, _tv2
                end
            end
            r2 = __up[4][1]()
            r3 = #_C4[1]
            r6 = #r2
            if r3 ~= 0 then
                if r6 ~= 0 then
                    r7 = {}
                    _C8[1] = 1
                    r10 = 1
                    if r10 <= r3 then
                        local _pc5 = 19100074
                        while _pc5 do
                            if _pc5 == 19100074 then
                                r12 = _C4[1][r10]
                                r14 = r2[_C8[1]]
                                r7[r12] = r14
                                r10 = r10 + 1
                                _C8[1] = _C8[1] + 1
                                if r6 < _C8[1] then
                                    _pc5 = 19100050
                                else
                                    _pc5 = 19100055
                                end
                            elseif _pc5 == 19100050 then
                                _C8[1] = 1
                                if r10 <= r3 then
                                    _pc5 = 19100074
                                else
                                    break
                                end
                            elseif _pc5 == 19100055 then
                                if r10 <= r3 then
                                    _pc5 = 19100074
                                else
                                    break
                                end
                            else
                                break
                            end
                        end
                    end
                    _C4[1] = (1749097629 + 309510742) == 303570707
                    r3 = next(r7)
                    if r3 then
                        _C4[1] = 528180735
                        r3 = pcall
                        r6 = fn_1611({ __up[5], __up[6], { r2 }, { r7 } })
                        _C4[1] = 381004052
                        r3(r6)
                        return
                    else
                        return
                    end
                else
                    return
                end
            else
                return
            end
        end
    end
end

performAnimation = function()
    return
end

Helper_GoldMachine_Activate_1952 = function(__up)
    return function()
        return __up[1][1].Invoke("GoldMachine_Activate", __up[2][1], __up[3][1])
    end
end

Build_arg1_2 = function(__up)
    return function()
        local r4, r5, r7, r9
        r7 = pcall
        r9 = Helper_GoldMachine_Activate_1952({ __up[1], __up[2], __up[3] })
        r4, r5 = r7(r9)
        if r4 then
            r4 = r5 == true
        end
        __up[4][1] = r4
        task.wait(1)
    end
end

Helper_Doing_Quest_Type_4_2964 = function(__up)
    return function(arg1)
        local _C13 = { nil }
        local r2, r9, r11
        r9, r11 = __up[1][1]()
        if not r9 then
            return false
        else
            __up[2][1]("Doing Quest Type 4", 1)
            print("Doing Quest Type 4")
            _C13[1] = false
            r2 = Vector3.new(336, 17, 1318)
            arg1 = Build_arg1_2({ __up[4], { r9 }, { r11 }, _C13 })
            __up[3][1](r2, arg1)
            return _C13[1]
        end
    end
end

Crypto_Fn_458 = function(__up)
    return function(arg1, arg2)
        arg1 = arg1 > arg2
        if __up[1][1] + 247787982 ~= 427258180 then
            arg2 = bit32.bxor(__up[1][1], 3279646345)
            __up[1][1] = arg2
            return arg1
        else
            return arg1
        end
    end
end

Crypto_Time_Trial_Session_Compl_2970 = function(__up)
    return function()
        local _for_idx, _for_lim, _for_step = {}, {}, {}
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local _C16 = { nil }
        local r2, r3, r4, r5, r6, r7, r8, r10, r12, r13, r14, r21
        r2 = getgenv()
        r10 = r2.Config.Webhook
        local _pc = -1
        while _pc do
            if _pc == -1 then
                if not r10 then
                    return
                end
                r10 = r10.TimeTrialWebhookURL
                if not r10 then
                    return
                end
                if r10 == "" then
                    return
                end
                r7 = __up[1][1]
                r12 = __up[1][1]()
                r13 = __up[2][1].Name
                r2 = getgenv()
                r14 = {}
                r6 = r2.Config.TimeTrials.OpenChests
                r14[1] = 0
                r14[2] = 0
                r14[3] = 0
                r8 = {}
                r2 = ipairs
                r2, r3, r4 = r2(r6)
                _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
                _pc = 5100081
            elseif _pc == 5100081 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 5100106
                else
                    _pc = 5100087
                end
            elseif _pc == 5100087 then
                while true do
                    _C16[1] = bit32.bor(1303520775 + 3398900775, 0)
                    r2 = table.sort
                    r3 = Crypto_Fn_458({ _C16 })
                    _C16[1] = bit32.bxor(_C16[1], bit32.bor(3298363437 + 1315058987, 0))
                    r2(r8, r3)
                    if not (not r7) then
                        break
                    end
                end
                r5 = ipairs
                r5, r6, r7 = r5(r8)
                _tfor_fn[2], _tfor_st[2], _tfor_var[2] = __tfor_prep(r5, r6, r7)
                r2 = r12
                local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                _tfor_var[2] = _tv1
                if _tfor_var[2] ~= nil then
                    r5, r6 = _tv1, _tv2
                    _pc = 5100098
                else
                    _pc = 19100170
                end
            elseif _pc == 5100098 then
                if r6 ~= 1 then
                    _pc = 5100193
                else
                    _pc = 5100197
                end
            elseif _pc == 5100104 then
                if 1 <= r5 then
                    _pc = 5100177
                else
                    _pc = 5100081
                end
            elseif _pc == 5100106 then
                r5 = tonumber(r3)
                if r5 then
                    _pc = 5100104
                else
                    _pc = 5100081
                end
            elseif _pc == 5100117 then
                r4 = math.floor(r2 / r3)
                if 0 < r4 then
                    _pc = 5100123
                else
                    _pc = 5100186
                end
            elseif _pc == 5100123 then
                r4 = r14[r6] + r4
                r14[r6] = r4
                r2 = r2 % r3
                local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                _tfor_var[2] = _tv1
                if _tfor_var[2] ~= nil then
                    r5, r6 = _tv1, _tv2
                    _pc = 5100098
                else
                    _pc = 19100170
                end
            elseif _pc == 5100168 then
                r6 = table.insert
                r6(r8, r5)
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 5100106
                else
                    _pc = 5100087
                end
            elseif _pc == 5100177 then
                if r5 <= 3 then
                    _pc = 5100168
                else
                    _pc = 5100081
                end
            elseif _pc == 5100182 then
                r3 = 5000
                _pc = 5100117
            elseif _pc == 5100184 then
                r3 = r21
                if r3 then
                    _pc = 5100117
                else
                    _pc = 5100186
                end
            elseif _pc == 5100186 then
                local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                _tfor_var[2] = _tv1
                if _tfor_var[2] ~= nil then
                    r5, r6 = _tv1, _tv2
                    _pc = 5100098
                else
                    _pc = 19100170
                end
            elseif _pc == 5100190 then
                if r6 ~= 3 then
                    _pc = 5100184
                else
                    _pc = 5100182
                end
            elseif _pc == 5100193 then
                if r6 ~= 2 then
                    _pc = 5100190
                else
                    _pc = 5100195
                end
            elseif _pc == 5100195 then
                r3 = 3000
                _pc = 5100117
            elseif _pc == 5100197 then
                r3 = 1000
                if r3 then
                    _pc = 5100117
                else
                    _pc = 5100186
                end
            elseif _pc == 19100109 then
                r14 = { content = "" }
                r7 = {}
                r8 = {
                    title = "Time Trial Session Completed",
                    color = 16777215,
                    timestamp = DateTime.now():ToIsoDate(),
                }
                r6 = {}
                r3 = {
                    name = "Player",
                    value = r13,
                    inline = true,
                }
                r4 = { name = "Total Points" }
                r13 = tostring
                r12 = r13(r12)
                r4.value = r12
                r4.inline = true
                r5 = {
                    name = "Chests to open",
                    value = r2,
                    inline = false,
                }
                r6[1] = r3
                r6[2] = r4
                r6[3] = r5
                r8.fields = r6
                r3 = { text = "Made by Eblans" }
                r8.footer = r3
                r7[1] = r8
                r14.embeds = r7
                __up[3][1](r10, r14)
                return
            elseif _pc == 19100138 then
                _for_idx[3] += _for_step[3]
                if (if _for_step[3] <= 0 then _for_idx[3] >= _for_lim[3] else _for_idx[3] <= _for_lim[3]) then
                    r4 = _for_idx[3]
                    _pc = 19100161
                else
                    _pc = 19100266
                end
            elseif _pc == 19100161 then
                if 0 < r14[r4] then
                    _pc = 19100270
                else
                    _pc = 19100138
                end
            elseif _pc == 19100170 then
                r7 = {}
                r4 = -1
                _for_idx[3], _for_lim[3], _for_step[3] = 3 - r4, 1 + 0, r4 + 0
                _pc = 19100138
            elseif _pc == 19100199 then
                r2 = "None"
                _pc = 19100109
            elseif _pc == 19100202 then
                r2 = table.concat(r7, ", ")
                if r2 then
                    _pc = 19100109
                else
                    _pc = 19100199
                end
            elseif _pc == 19100266 then
                if 0 < #r7 then
                    _pc = 19100202
                else
                    _pc = 19100199
                end
            elseif _pc == 19100270 then
                r8 = table.insert
                r5 = r14[r4]
                r2 = table.pack(string.format("Tier %d x%d", r4, r5))
                r8(r7, table.unpack(r2, 1, r2.n))
                _for_idx[3] += _for_step[3]
                if (if _for_step[3] <= 0 then _for_idx[3] >= _for_lim[3] else _for_idx[3] <= _for_lim[3]) then
                    r4 = _for_idx[3]
                    _pc = 19100161
                else
                    _pc = 19100266
                end
            else
                break
            end
        end
    end
end

enchants = function(arg1, arg2)
    local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
    local r2, r6, r7, r9, r10, r11, r13, r15
    r9 = arg2._uq
    if r9 then
        r9 = arg2._uq.ch
    end
    r13 = {}
    r15 = 0
    r2 = type(r9)
    if r2 ~= "table" then
        return false
    else
        arg2 = ipairs
        arg2, r6, r7 = arg2(r9)
        _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(arg2, r6, r7)
        local _pc2 = 5100020
        while _pc2 do
            if _pc2 == 5100020 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    arg2, r6 = _tv1, _tv2
                    _pc2 = 5100028
                else
                    break
                end
            elseif _pc2 == 5100028 then
                r2 = type(r6)
                if r2 ~= "table" then
                    _pc2 = 5100020
                else
                    _pc2 = 5100034
                end
            elseif _pc2 == 5100034 then
                if r6.id then
                    _pc2 = 5100077
                else
                    _pc2 = 5100020
                end
            elseif _pc2 == 5100077 then
                r2 = r6.id
                r9 = r6.tn
                if not r9 then
                    r9 = 1
                end
                r13[r2] = r9
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    arg2, r6 = _tv1, _tv2
                    _pc2 = 5100028
                else
                    break
                end
            else
                break
            end
        end
        r9 = ipairs
        r10 = arg1.Enchants
        r9, r10, r11 = r9(r10)
        _tfor_fn[2], _tfor_st[2], _tfor_var[2] = __tfor_prep(r9, r10, r11)
        local _pc2 = 19100057
        while _pc2 do
            if _pc2 == 19100057 then
                local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                _tfor_var[2] = _tv1
                if _tfor_var[2] ~= nil then
                    r9, r10 = _tv1, _tv2
                    _pc2 = 19100052
                else
                    break
                end
            elseif _pc2 == 19100036 then
                r15 = r15 + 1
                local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                _tfor_var[2] = _tv1
                if _tfor_var[2] ~= nil then
                    r9, r10 = _tv1, _tv2
                    _pc2 = 19100052
                else
                    break
                end
            elseif _pc2 == 19100041 then
                if r10.tn <= r2 then
                    _pc2 = 19100036
                else
                    _pc2 = 19100057
                end
            elseif _pc2 == 19100052 then
                r2 = r13[r10.id]
                if r2 then
                    _pc2 = 19100060
                else
                    _pc2 = 19100057
                end
            elseif _pc2 == 19100060 then
                if r10.tn then
                    _pc2 = 19100041
                else
                    _pc2 = 19100064
                end
            elseif _pc2 == 19100064 then
                r15 = r15 + 1
                local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                _tfor_var[2] = _tv1
                if _tfor_var[2] ~= nil then
                    r9, r10 = _tv1, _tv2
                    _pc2 = 19100052
                else
                    break
                end
            else
                break
            end
        end
        if arg1.AnyEnchant then
            r2 = r15 > 0
            if r2 then
                return r2
            else
                return r15 == #arg1.Enchants
            end
        else
            return r15 == #arg1.Enchants
        end
    end
end

kind = function(__up)
    return function(arg1)
        local r1, r8
        r1 = __up[1][1].Pets[arg1]
        if not (type(r1) ~= "table") then
            if r1.huge then
                return "Huge"
            end
        end
        if arg1:find("Huge") then
            return "Huge"
        else
            return r8
        end
    end
end

amount = function(arg1)
    local r1
    r1 = tonumber(arg1._am)
    if r1 then
        if 1 <= r1 then
            if r1 < 1000000000000000 then
                r1 = math.floor(r1)
                if r1 then
                    return r1
                else
                    return 1
                end
            else
                return 1
            end
        else
            return 1
        end
    else
        return 1
    end
end

rule = function(__up)
    return function(arg1)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r6, r7, r8, r10, r11, r12, r14, r16, r17, r19, r20, r22
        r2 = type(arg1)
        if r2 ~= "table" then
            return r4, "bad Item"
        else
            r3 = arg1.Item
            r2 = type(r3)
            if r2 ~= "string" then
                return r16, "bad Item"
            elseif arg1.Item ~= "" then
                r14 = {
                    Item = arg1.Item,
                    Tier = arg1.Tier,
                    Shiny = arg1.Shiny,
                    Golden = arg1.Golden,
                    Rainbow = arg1.Rainbow,
                    AnyEnchant = arg1.EnchantMode == "any",
                    Unlock = arg1.Unlock ~= false,
                }
                r3 = arg1.New == true
                if not r3 then
                    r3 = arg1.Item == "AnyNewHuges"
                end
                r14.New = r3
                r14.Amount = __up[1][1].num(arg1.Amount)
                r4 = arg1.MinAmount
                r3 = __up[1][1].num(r4)
                if not r3 then
                    r3 = 1
                end
                r14.Min = r3
                r4 = arg1.Keep
                r3 = __up[1][1].num(r4)
                if not r3 then
                    r3 = 0
                end
                r14.Keep = r3
                r6 = arg1.Limit
                r14.Limit = __up[1][1].num(r6)
                r4 = 0
                r14.Sent = r4
                r3 = {}
                r14.Bl = r3
                r3 = {}
                r14.Users = r3
                r3 = __up[2][1].KIND[arg1.Item]
                r14.Kind = r3
                if r14.Kind then
                    r3 = "Pet"
                else
                    r4 = __up[1][1].class
                    r6 = arg1.Class
                    r3 = r4(r6)
                end
                r14.Class = r3
                if r14.Class then
                    local _pc5 = -1
                    while _pc5 do
                        if _pc5 == -1 then
                            if not r14.Kind then
                                if arg1.Item ~= "Any" then
                                    r3 = arg1.Item
                                    r4 = r14.Class
                                    r2 = __up[1][1].name(r3, r4)
                                    r14.Item = r2
                                    if not r14.Item then
                                        return r22, arg1.Item .. " not found"
                                    end
                                end
                            end
                            r6 = ipairs
                            r7 = table.pack(__up[1][1].list(arg1.Blacklist))
                            r3 = r7
                            r2, r3, r4 = r6(table.unpack(r3, 1, r3.n))
                            _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r2, r3 = _tv1, _tv2
                                _pc5 = 19100269
                            else
                                _pc5 = 19100283
                            end
                        elseif _pc5 == 19100223 then
                            r6 = warn
                            r7 = table.pack(tostring(r3))
                            r6("[AutoMail] blacklist not found:", table.unpack(r7, 1, r7.n))
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r2, r3 = _tv1, _tv2
                                _pc5 = 19100269
                            else
                                _pc5 = 19100283
                            end
                        elseif _pc5 == 19100269 then
                            r8 = r14.Class
                            r6 = __up[1][1].name(r3, r8)
                            if r6 then
                                _pc5 = 19100301
                            else
                                _pc5 = 19100223
                            end
                        elseif _pc5 == 19100283 then
                            r3 = arg1.Enchants
                            r2 = type(r3)
                            if not (r2 ~= "table") then
                                if 0 < #arg1.Enchants then
                                    r3 = {}
                                    r14.Enchants = r3
                                    r6 = ipairs
                                    r7 = arg1.Enchants
                                    r6, r7, r8 = r6(r7)
                                    _tfor_fn[3], _tfor_st[3], _tfor_var[3] = __tfor_prep(r6, r7, r8)
                                    local _tv1, _tv2 = _tfor_fn[3](_tfor_st[3], _tfor_var[3])
                                    _tfor_var[3] = _tv1
                                    if _tfor_var[3] ~= nil then
                                        r6, r7 = _tv1, _tv2
                                        while true do
                                            r4 = tostring(r7)
                                            r3 = r4
                                            r2 = r3.match
                                            r10, r11 = r2(r3, "^(.+)%s+(%d+)$")
                                            if not r10 then
                                                r2 = tostring
                                                r10 = r2(r7)
                                            end
                                            r16 = table.insert
                                            r17 = r14.Enchants
                                            r19 = {}
                                            r2 = __up[1][1].name(r10, "Enchant")
                                            if not r2 then
                                                r2 = r10
                                            end
                                            r19.id = r2
                                            r3 = tonumber(r11)
                                            r19.tn = r3
                                            r16(r17, r19)
                                            local _tv1, _tv2 = _tfor_fn[3](_tfor_st[3], _tfor_var[3])
                                            _tfor_var[3] = _tv1
                                            if _tfor_var[3] ~= nil then
                                                r6, r7 = _tv1, _tv2
                                            else
                                                break
                                            end
                                        end
                                    end
                                end
                            end
                            r2 = ipairs
                            r4 = arg1.User
                            r3 = table.pack(__up[1][1].list(r4))
                            r11 = r3
                            r10, r11, r12 = r2(table.unpack(r11, 1, r11.n))
                            _tfor_fn[2], _tfor_st[2], _tfor_var[2] = __tfor_prep(r10, r11, r12)
                            while true do
                                local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                                _tfor_var[2] = _tv1
                                if _tfor_var[2] == nil then
                                    return r14
                                end
                                r10, r11 = _tv1, _tv2
                                while true do
                                    r2 = type(r11)
                                    if r2 ~= "string" then
                                        break
                                    end
                                    if r11 ~= "" then
                                        r2 = table.insert
                                        r3 = r14.Users
                                        r2(r3, r11)
                                        local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                                        _tfor_var[2] = _tv1
                                        if _tfor_var[2] == nil then
                                            return r14
                                        end
                                        r10, r11 = _tv1, _tv2
                                    else
                                        local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                                        _tfor_var[2] = _tv1
                                        if _tfor_var[2] == nil then
                                            return r14
                                        end
                                        r10, r11 = _tv1, _tv2
                                    end
                                end
                            end
                        elseif _pc5 == 19100301 then
                            r7 = r14.Bl
                            r7[r6] = true
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r2, r3 = _tv1, _tv2
                                _pc5 = 19100269
                            else
                                _pc5 = 19100283
                            end
                        else
                            break
                        end
                    end
                else
                    return r20, "unknown Class"
                end
            else
                return r20, "bad Item"
            end
        end
    end
end

users = function(__up)
    return function(arg1)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r6, r9
        r9 = {}
        r2 = ipairs
        r2, r3, r4 = r2(arg1)
        _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
        local _pc = 5100032
        while _pc do
            if _pc == 5100032 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 5100024
                else
                    break
                end
            elseif _pc == 5100006 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 5100024
                else
                    break
                end
            elseif _pc == 5100008 then
                if r3 ~= "" then
                    _pc = 5100013
                else
                    _pc = 5100006
                end
            elseif _pc == 5100011 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 5100024
                else
                    break
                end
            elseif _pc == 5100013 then
                r6 = r3:lower()
                if r6 ~= __up[1][1] then
                    _pc = 5100029
                else
                    _pc = 5100011
                end
            elseif _pc == 5100024 then
                r6 = type(r3)
                if r6 ~= "string" then
                    _pc = 5100032
                else
                    _pc = 5100008
                end
            elseif _pc == 5100029 then
                r6 = table.insert
                r6(r9, r3)
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 5100024
                else
                    break
                end
            else
                break
            end
        end
        return r9
    end
end

pick = function(__up)
    return function(arg1)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r1, r2, r3, r4, r6, r7, r8, r33
        if 0 < #arg1.Users then
            r1 = __up[1][1].users
            r2 = arg1.Users
            r6 = r1(r2)
            if r6 then
            else
                r6 = __up[2][1].users
            end
        else
            r6 = __up[2][1].users
        end
        r7 = {}
        r1 = ipairs
        r1, r2, r3 = r1(r6)
        _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r1, r2, r3)
        local _pc = 5100027
        while _pc do
            if _pc == 5100027 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r1, r2 = _tv1, _tv2
                    _pc = 5100017
                else
                    break
                end
            elseif _pc == 5100017 then
                r4 = __up[2][1].badUsers[r2]
                if not r4 then
                    r4 = 0
                end
                r8 = os.clock()
                if r4 <= r8 then
                    _pc = 5100083
                else
                    _pc = 5100027
                end
            elseif _pc == 5100083 then
                r4 = table.insert
                r4(r7, r2)
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r1, r2 = _tv1, _tv2
                    _pc = 5100017
                else
                    break
                end
            else
                break
            end
        end
        if #r7 ~= 0 then
            r6 = r7
        end
        if #r6 ~= 0 then
            r1 = __up[2][1]
            r3 = __up[2][1].turn % #r6 + 1
            r1.turn = r3
            return r6[__up[2][1].turn]
        else
            return r33
        end
    end
end

leaf = function(__up)
    return function(arg1, arg2, arg3)
        local _for_idx, _for_lim, _for_step = {}, {}, {}
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r1, r2, r3, r4, r6, r23, r25, r26
        r2 = arg2._id
        r1 = type(r2)
        local _pc = -1
        while _pc do
            if _pc == -1 then
                if r1 ~= "string" then
                    _pc = 22000044
                else
                    _pc = 22000213
                end
            elseif _pc == 5100037 then
                r26 = arg3
                break
            elseif _pc == 22000001 then
                r26 = arg2._id
                if r26 then
                    break
                else
                    _pc = 22000044
                end
            elseif _pc == 22000040 then
                if arg2.id ~= "" then
                    _pc = 22000071
                else
                    _pc = 22000062
                end
            elseif _pc == 22000044 then
                r2 = arg2.id
                r1 = type(r2)
                if r1 ~= "string" then
                    _pc = 5100037
                else
                    _pc = 22000040
                end
            elseif _pc == 22000062 then
                r26 = arg3
                break
            elseif _pc == 22000071 then
                r26 = arg2.id
                if r26 then
                    break
                else
                    _pc = 22000074
                end
            elseif _pc == 22000074 then
                r26 = arg3
                break
            elseif _pc == 22000213 then
                if arg2._id ~= "" then
                    _pc = 22000001
                else
                    _pc = 22000044
                end
            else
                break
            end
        end
        r1 = type
        r2 = r1(r26)
        if r2 ~= "string" then
            return
        elseif r26 ~= "" then
            __up[1][1].add(arg1, arg3, r26)
            r23 = __up[1][1].add
            r23(arg1, r26, r26)
            r1 = arg2.DisplayName
            r3 = type(r1)
            if r3 ~= "string" then
                r2 = type(r1)
                if r2 ~= "function" then
                else
                    r23 = __up[1][1].add
                    r25 = r1()
                    r23(arg1, r25, r26)
                    r2 = arg2.BaseTier
                    if not r2 then
                        r2 = 1
                    end
                    r3 = arg2.MaxTier
                    if not r3 then
                        r3 = arg2.BaseTier
                        if r3 then
                        else
                            r3 = 1
                        end
                    end
                    _for_idx[2], _for_lim[2], _for_step[2] = r2 - 1, r3 + 0, 1 + 0
                    _for_idx[2] += _for_step[2]
                    if (if _for_step[2] <= 0 then _for_idx[2] >= _for_lim[2] else _for_idx[2] <= _for_lim[2]) then
                        r2 = _for_idx[2]
                        while true do
                            r23 = __up[1][1].add
                            r25 = r1(r2)
                            r23(arg1, r25, r26)
                            _for_idx[2] += _for_step[2]
                            if not ((if _for_step[2] <= 0 then _for_idx[2] >= _for_lim[2] else _for_idx[2] <= _for_lim[2])) then break end
                            r2 = _for_idx[2]
                        end
                    end
                end
            else
                r23 = __up[1][1].add
                r23(arg1, r1, r26)
            end
            __up[1][1].add(arg1, arg2.Name, r26)
            r23 = __up[1][1].add
            r25 = arg2.name
            r23(arg1, r25, r26)
            r4 = ipairs
            r2 = arg2.Tiers
            r1 = type(r2)
            if r1 == "table" then
                r6 = arg2.Tiers
                if r6 then
                else
                    r6 = {}
                end
            else
                r6 = {}
            end
            r1, r2, r3 = r4(r6)
            _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r1, r2, r3)
            local _pc2 = 800077
            while _pc2 do
                if _pc2 == 800077 then
                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                    _tfor_var[1] = _tv1
                    if _tfor_var[1] ~= nil then
                        r1, r2 = _tv1, _tv2
                        _pc2 = 800086
                    else
                        break
                    end
                elseif _pc2 == 800086 then
                    r4 = type(r2)
                    if r4 ~= "table" then
                        _pc2 = 800077
                    else
                        _pc2 = 800105
                    end
                elseif _pc2 == 800105 then
                    __up[1][1].add(arg1, r2.Name, r26)
                    __up[1][1].add(arg1, r2.name, r26)
                    r23 = __up[1][1].add
                    r25 = r2.DisplayName
                    r23(arg1, r25, r26)
                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                    _tfor_var[1] = _tv1
                    if _tfor_var[1] ~= nil then
                        r1, r2 = _tv1, _tv2
                        _pc2 = 800086
                    else
                        break
                    end
                else
                    break
                end
            end
            return
        else
            return
        end
    end
end

mailFee = function(__up)
    return function()
        local r1, r2, r3, r5, r7, r9, r11
        r2 = __up[1][1].Keys.DiamondSink_MailboxFee_Mult
        r3 = __up[1][1].Get(r2)
        r1 = type(r3)
        if r1 ~= "number" then
            r3 = 1
        elseif r3 <= 0 then
            r3 = 1
        end
        r2 = __up[2][1].MailboxDiamondCost * r3
        r9 = math.floor(r2)
        r1 = __up[3][1].Get
        r11 = r1()
        if r11 then
            if r11.MailboxResetTime then
                r5 = r11.MailboxResetTime
                r1 = __up[4][1]:GetServerTimeNow()
                if r5 < r1 then
                    return r9
                else
                    r1 = r11.MailboxSendsSinceReset
                    if not r1 then
                        r1 = 0
                    end
                    r7 = math.min(math.floor(r9 * __up[5][1].DiamondCostGrowthRate ^ r1), math.floor(__up[5][1].DiamondCostCap * r3))
                    if r11.Gamepasses then
                        if r11.Gamepasses.VIP then
                            return r9
                        end
                    end
                    if not (__up[6][1]:GetAttribute("Partner")) then
                        return r7
                    end
                    return r9
                end
            else
                return r9
            end
        else
            return r9
        end
    end
end

add = function(arg1, arg2, arg3)
    if type(arg2) ~= "string" then
        return
    elseif arg2 ~= "" then
        if type(arg3) ~= "string" then
            return
        elseif arg3 ~= "" then
            arg1[arg2:lower()] = arg3
            return
        else
            return
        end
    end
end

name = function(__up)
    return function(arg1, arg2)
        local r1, r4, r5, r7, r17, r19, r20, r23, r25
        r1 = type(arg1)
        if r1 ~= "string" then
            return r7
        elseif arg1 ~= "" then
            if __up[1][1].CAT[arg2] then
                r4 = __up[2][1].cache[arg2]
                if r4 ~= r19 then
                    if not r4 then
                        return r17
                    end
                else
                    r1 = __up[3][1].build
                    r4 = r1(arg2)
                    if not r4 then
                        r4 = false
                    end
                    r1 = __up[2][1].cache
                    r1[arg2] = r4
                    if not r4 then
                        return r17
                    end
                end
                r1 = r4[arg1:lower()]
                if r1 then
                    return r1
                end
                r19 = arg1:gsub("^Shiny%s+", "")
                arg1 = r19
                r20 = arg1:gsub("^Golden%s+", "")
                arg2 = r20
                arg1 = arg2.gsub
                arg1 = arg1(arg2, "^Rainbow%s+", "")
                r23 = arg1
                arg2 = r23.gsub
                arg2 = arg2(r23, "%s*%[.-%]%s*$", "")
                r5 = r4[arg2:lower()]
                if r5 then
                    return r5
                else
                    return r4[arg2:gsub("%s+[IVXLCDM]+$", ""):lower()]
                end
            else
                return r19
            end
        else
            return r25
        end
    end
end

send = function(__up)
    return function(arg1)
        local r2, r3, r4, r6, r7, r8, r14, r24
        r7 = arg1.rule
        r2 = __up[1][1].pick
        r3 = arg1.rule
        r14 = r2(r3)
        if r14 then
            local _pc2 = -1
            while _pc2 do
                if _pc2 == -1 then
                    if r7.Class ~= "Currency" then
                        r3 = arg1.it
                        r4 = r7.Class
                        r2 = __up[1][1].tradable(r3, r4)
                        if not r2 then
                            return false, "untradable", r14
                        end
                    end
                    if arg1.it._lk then
                        _pc2 = 5100071
                    else
                        _pc2 = 19100026
                    end
                elseif _pc2 == 800063 then
                    r2 = __up[3][1].cooldown
                    r3 = arg1.uid
                    r4 = os.clock()
                    r2[r3] = r4 + 300
                    return false, "locked", r14
                elseif _pc2 == 5100056 then
                    r4 = arg1.uid
                    r2 = __up[2][1].Invoke("Locking_SetLocked", r4, false)
                    if r2 == false then
                        _pc2 = 800063
                    else
                        _pc2 = 19100085
                    end
                elseif _pc2 == 5100071 then
                    if r7.Unlock then
                        _pc2 = 5100056
                    else
                        _pc2 = 800063
                    end
                elseif _pc2 == 19100026 then
                    r6 = r7.Class
                    r7 = arg1.uid
                    r8 = arg1.amount
                    r2 = __up[2][1].Invoke
                    r3 = __up[4][1].SendMail
                    r2, r3 = r2(r3, r14, "", r6, r7, r8)
                    if r2 ~= false then
                        return true, r24, r14
                    end
                    r2 = tostring
                    if not r3 then
                        r3 = "rejected"
                    end
                    return false, r2(r3), r14
                elseif _pc2 == 19100085 then
                    r2 = task.wait
                    r3 = 0.5
                    r2(r3)
                    _pc2 = 19100026
                else
                    break
                end
            end
        else
            return false, "no recipient"
        end
    end
end

sync = function(__up)
    return function(arg1)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r7, r8, r9, r11, r13, r15
        r15 = __up[1][1].Get().Inventory
        r2 = pairs
        r3 = __up[2][1].classes
        r2, r3, r4 = r2(r3)
        _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
        _tfor_var[1] = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
        if _tfor_var[1] ~= nil then
            r2 = _tfor_var[1]
            local _pc2 = 19100029
            while _pc2 do
                if _pc2 == 19100029 then
                    r11 = pairs
                    r13 = r15[r2]
                    if not r13 then
                        r13 = {}
                    end
                    r7, r8, r9 = r11(r13)
                    _tfor_fn[2], _tfor_st[2], _tfor_var[2] = __tfor_prep(r7, r8, r9)
                    _pc2 = 19100016
                elseif _pc2 == 19100010 then
                    r13 = __up[2][1].baseline
                    r13[r7] = r11
                    local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                    _tfor_var[2] = _tv1
                    if _tfor_var[2] ~= nil then
                        r7, r8 = _tv1, _tv2
                        _pc2 = 19100022
                    else
                        _pc2 = 19100038
                    end
                elseif _pc2 == 19100016 then
                    local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                    _tfor_var[2] = _tv1
                    if _tfor_var[2] ~= nil then
                        r7, r8 = _tv1, _tv2
                        _pc2 = 19100022
                    else
                        _pc2 = 19100038
                    end
                elseif _pc2 == 19100019 then
                    if __up[2][1].baseline[r7] then
                        _pc2 = 19100025
                    else
                        _pc2 = 19100016
                    end
                elseif _pc2 == 19100022 then
                    r11 = __up[3][1].amount(r8)
                    if arg1 then
                        _pc2 = 19100032
                    else
                        _pc2 = 19100019
                    end
                elseif _pc2 == 19100025 then
                    if r11 < __up[2][1].baseline[r7] then
                        _pc2 = 19100010
                    else
                        _pc2 = 19100016
                    end
                elseif _pc2 == 19100032 then
                    r13 = __up[2][1].baseline
                    r13[r7] = r11
                    local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                    _tfor_var[2] = _tv1
                    if _tfor_var[2] ~= nil then
                        r7, r8 = _tv1, _tv2
                        _pc2 = 19100022
                    else
                        _pc2 = 19100038
                    end
                elseif _pc2 == 19100038 then
                    _tfor_var[1] = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                    if _tfor_var[1] ~= nil then
                        r2 = _tfor_var[1]
                        _pc2 = 19100029
                    else
                        break
                    end
                else
                    break
                end
            end
        end
    end
end

build = function(__up)
    return function(arg1)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r6, r7, r8, r10, r11, r13
        r10 = __up[1][1][__up[2][1].CAT[arg1]]
        r11 = {}
        r2 = type(r10)
        if r2 ~= "table" then
            return r13
        else
            r6 = pairs
            r6, r7, r8 = r6(r10)
            _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r6, r7, r8)
            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
            _tfor_var[1] = _tv1
            if _tfor_var[1] ~= nil then
                r6, r7 = _tv1, _tv2
                while true do
                    r10 = __up[3][1].walk
                    r2 = tostring
                    r13 = r2(r6)
                    arg1 = 0
                    r10(r11, r7, r13, arg1)
                    local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                    _tfor_var[1] = _tv1
                    if not (_tfor_var[1] ~= nil) then break end
                    r6, r7 = _tv1, _tv2
                end
            end
            return r11
        end
    end
end

fn_1191 = function(__up)
    return function()
        return __up[1][1].From(__up[2][1], __up[3][1])
    end
end

fn_1619 = function(__up)
    return function()
        local r5
        r5 = __up[1][1]
        return r5.IsTradableRaw(r5)
    end
end

tradable = function(__up)
    return function(arg1, arg2)
        local r1, r2, r3, r4, r5
        r3 = pcall
        r4 = fn_1191({ __up[1], { arg2 }, { arg1 } })
        r1, r2 = r3(r4)
        if not r1 then
            return true
        end
        if not r2 then
            return true
        end
        r1 = pcall
        r5 = fn_1619({ { r2 } })
        r3, r4 = r1(r5)
        if r3 then
            return r4 ~= false
        else
            return true
        end
    end
end

num = function(__up)
    return function(arg1)
        local r1, r26, r27, r28
        r1 = type(arg1)
        if r1 ~= "number" then
            r1 = type(arg1)
            if r1 ~= "string" then
                return r27
            else
                r1 = arg1:lower()
                r26 = r1:gsub("[%s,]", "")
                r28 = r26
                r27 = r28.match
                r27, r28 = r27(r28, "^(%d+%.?%d*)([a-z]+)$")
                if r27 then
                    r1 = __up[1][1].SUFFIX[r28]
                    if r1 then
                        return math.floor(tonumber(r27) * __up[1][1].SUFFIX[r28])
                    else
                        return r1
                    end
                else
                    return tonumber(r26)
                end
            end
        else
            return arg1
        end
    end
end

fn_633 = function(arg1, arg2)
    local r1, r2
    r1 = arg1.it._lk
    if r1 then
        r1 = 1
    else
        r1 = 0
    end
    if arg2.it._lk then
        r2 = 1
        if r2 then
            if not (r1 ~= r2) then
                return arg1.free > arg2.free
            end
            return not arg1.it._lk
        end
    end
    if not (r1 ~= 0) then
        return arg1.free > arg2.free
    end
    return not arg1.it._lk
end

queue = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local _C13 = { nil }
        local r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r15, r17, r19, r20, r22
        r19 = __up[1][1].Get().Inventory
        r20 = {}
        r22 = {}
        __up[2][1].sync(false)
        r2 = ipairs
        r3 = __up[3][1].rules
        r2, r3, r4 = r2(r3)
        _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
        local _pc = 19100062
        while _pc do
            if _pc == 19100062 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 19100066
                else
                    break
                end
            elseif _pc == 19100066 then
                r17 = {}
                r11 = 0
                r5 = pairs
                r9 = r19[r3.Class]
                if not r9 then
                    r9 = {}
                end
                r6, r7, r8 = r5(r9)
                r9 = 0
                _tfor_fn[2], _tfor_st[2], _tfor_var[2] = __tfor_prep(r6, r7, r8)
                _pc = 19100235
            elseif _pc == 19100106 then
                r5 = __up[3][1].cooldown[r6]
                if not r5 then
                    r5 = 0
                end
                _C13[1] = os.clock()
                if r5 <= _C13[1] then
                    _pc = 19100119
                else
                    _pc = 19100235
                end
            elseif _pc == 19100113 then
                _C13[1] = __up[3][1].baseline[r6]
                if not _C13[1] then
                    _C13[1] = 0
                end
                r10 = r5 - _C13[1]
                if r10 then
                    _pc = 19100121
                else
                    _pc = 19100116
                end
            elseif _pc == 19100116 then
                r10 = r5
                _pc = 19100121
            elseif _pc == 19100119 then
                r11 = r11 + r10
                _C13[1] = {}
                r5 = table.insert
                _C13[1].uid = r6
                _C13[1].it = r7
                _C13[1].free = r10
                r5(r17, _C13[1])
                local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                _tfor_var[2] = _tv1
                if _tfor_var[2] ~= nil then
                    r6, r7 = _tv1, _tv2
                    _pc = 19100225
                else
                    _pc = 19100209
                end
            elseif _pc == 19100121 then
                r9 = r9 + r5
                if 0 < r10 then
                    _pc = 19100106
                else
                    _pc = 19100235
                end
            elseif _pc == 19100148 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc = 19100066
                else
                    break
                end
            elseif _pc == 19100184 then
                if r7 <= 0 then
                    _pc = 19100148
                else
                    _pc = 19100186
                end
            elseif _pc == 19100186 then
                r5 = math.min(r10.free, r7)
                r7 = r7 - r5
                r6 = r10.uid
                r8 = r22[r10.uid]
                if not r8 then
                    r8 = 0
                end
                r22[r6] = r8 + r5
                r8 = {}
                r6 = table.insert
                r8.rule = r3
                r8.uid = r10.uid
                r15 = r10.it
                r8.it = r15
                r8.amount = r5
                r6(r20, r8)
                local _tv1, _tv2 = _tfor_fn[3](_tfor_st[3], _tfor_var[3])
                _tfor_var[3] = _tv1
                if _tfor_var[3] ~= nil then
                    r9, r10 = _tv1, _tv2
                    _pc = 19100184
                else
                    _pc = 19100148
                end
            elseif _pc == 19100194 then
                r5 = table.sort
                r6 = fn_633
                _C13[1] = bit32.bxor(159014340, bit32.bxor(2374864705, 2586354537))
                r5(r17, r6)
                r9 = ipairs
                r9, r10, r11 = r9(r17)
                _tfor_fn[3], _tfor_st[3], _tfor_var[3] = __tfor_prep(r9, r10, r11)
                local _tv1, _tv2 = _tfor_fn[3](_tfor_st[3], _tfor_var[3])
                _tfor_var[3] = _tv1
                if _tfor_var[3] ~= nil then
                    r9, r10 = _tv1, _tv2
                    _pc = 19100184
                else
                    _pc = 19100148
                end
            elseif _pc == 19100203 then
                if r7 > 0 then
                    _pc = 19100194
                else
                    _pc = 19100062
                end
            elseif _pc == 19100209 then
                r10 = r9 - r3.Keep
                r9 = math.min(r10, r11)
                if not (r3.Class ~= "Currency") then
                    if not (r3.Item ~= "Diamonds") then
                        r5 = __up[2][1].mailFee()
                        r9 = r9 - r5
                    end
                end
                if r3.Amount then
                    r10 = r3.Amount
                    r8 = math.min(r9, r10)
                else
                    r8 = r9
                end
                if r3.Limit then
                    r9 = r3.Limit - r3.Sent
                    r7 = math.min(r8, r9)
                else
                    r7 = r8
                end
                if r7 >= r3.Min then
                    _pc = 19100203
                else
                    _pc = 19100062
                end
            elseif _pc == 19100225 then
                _C13[1] = __up[2][1].match(r3, r7)
                if _C13[1] then
                    _pc = 19100230
                else
                    _pc = 19100235
                end
            elseif _pc == 19100230 then
                r5 = __up[2][1].amount(r7)
                r10 = r22[r6]
                if not r10 then
                    r10 = 0
                end
                r5 = r5 - r10
                if r3.New then
                    _pc = 19100113
                else
                    _pc = 19100116
                end
            elseif _pc == 19100235 then
                local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                _tfor_var[2] = _tv1
                if _tfor_var[2] ~= nil then
                    r6, r7 = _tv1, _tv2
                    _pc = 19100225
                else
                    _pc = 19100209
                end
            else
                break
            end
        end
        return r20
    end
end

match = function(__up)
    return function(arg1, arg2)
        local r1, r2, r3, r4, r9, r11, r15, r23, r27
        r1 = type(arg2)
        r2 = r1 == "table"
        if r2 then
            r2 = arg2.id
        end
        r3 = __up[1][1].SUPPORT[arg1.Class]
        if not r3 then
            r3 = {}
        end
        r4 = type(r2)
        if r4 ~= "string" then
            return false
        elseif arg1.Bl[r2] then
            return false
        elseif arg1.Kind then
            r4 = __up[2][1].kind(r2)
            if r4 ~= arg1.Kind then
                return false
            elseif arg1.Tier ~= r11 then
                if r3.pt then
                    r2 = arg2.pt
                    if r2 then
                    else
                        r2 = 0
                    end
                elseif r3.tn then
                    r2 = arg2.tn
                    if r2 then
                    else
                        r2 = 1
                    end
                else
                    r2 = arg1.Tier
                end
                if r2 ~= arg1.Tier then
                    return false
                elseif r3.sh then
                    local _pc5
                    if arg1.Shiny ~= r9 then
                        _pc5 = 19100208
                    else
                        _pc5 = 19100023
                    end
                    while _pc5 do
                        if _pc5 == 19100208 then
                            if arg2.sh == true ~= arg1.Shiny then
                                _pc5 = 800178
                            else
                                _pc5 = 19100023
                            end
                        elseif _pc5 == 19100023 then
                            if r3.pt then
                                _pc5 = 19100153
                            else
                                _pc5 = 19100090
                            end
                        elseif _pc5 == 19100153 then
                            if arg1.Golden ~= r23 then
                                _pc5 = 19100114
                            else
                                _pc5 = 19100134
                            end
                        elseif _pc5 == 19100114 then
                            r3 = arg1.Golden
                            r2 = arg2.pt == 1 ~= r3
                            r1 = r1 == "table"
                            if r1 then
                                _pc5 = 19100141
                            else
                                _pc5 = 19100023
                            end
                        elseif _pc5 == 19100141 then
                            if r2 then
                                _pc5 = 800144
                            else
                                _pc5 = 19100134
                            end
                        elseif _pc5 == 19100134 then
                            if arg1.Rainbow ~= r15 then
                                _pc5 = 19100103
                            else
                                _pc5 = 19100090
                            end
                        elseif _pc5 == 19100103 then
                            if arg2.pt == 2 ~= arg1.Rainbow then
                                _pc5 = 800127
                            else
                                _pc5 = 19100090
                            end
                        elseif _pc5 == 19100090 then
                            r2 = arg1.Enchants
                            r1 = not r2
                            if r2 then
                                _pc5 = 800098
                            else
                                _pc5 = 800095
                            end
                        elseif _pc5 == 800095 then
                            return r1
                        elseif _pc5 == 800098 then
                            return __up[2][1].enchants(arg1, arg2)
                        elseif _pc5 == 800127 then
                            return false
                        elseif _pc5 == 800144 then
                            return false
                        elseif _pc5 == 800178 then
                            return false
                        else
                            break
                        end
                    end
                else
                    local _pc5 = 19100023
                    while _pc5 do
                        if _pc5 == 19100023 then
                            if r3.pt then
                                _pc5 = 19100153
                            else
                                _pc5 = 19100090
                                break
                            end
                        elseif _pc5 == 19100153 then
                            if arg1.Golden ~= r23 then
                                _pc5 = 19100114
                            else
                                _pc5 = 19100134
                                break
                            end
                        elseif _pc5 == 19100114 then
                            r3 = arg1.Golden
                            r2 = arg2.pt == 1 ~= r3
                            r1 = r1 == "table"
                            if r1 then
                                _pc5 = 19100141
                                break
                            else
                                _pc5 = 19100023
                            end
                        else
                            break
                        end
                    end
                    while _pc5 do
                        if _pc5 == 19100141 then
                            if r2 then
                                _pc5 = 800144
                            else
                                _pc5 = 19100134
                            end
                        elseif _pc5 == 19100134 then
                            if arg1.Rainbow ~= r15 then
                                _pc5 = 19100103
                            else
                                _pc5 = 19100090
                            end
                        elseif _pc5 == 19100103 then
                            if arg2.pt == 2 ~= arg1.Rainbow then
                                _pc5 = 800127
                            else
                                _pc5 = 19100090
                            end
                        elseif _pc5 == 19100090 then
                            r2 = arg1.Enchants
                            r1 = not r2
                            if r2 then
                                _pc5 = 800098
                            else
                                _pc5 = 800095
                            end
                        elseif _pc5 == 800095 then
                            return r1
                        elseif _pc5 == 800098 then
                            return __up[2][1].enchants(arg1, arg2)
                        elseif _pc5 == 800127 then
                            return false
                        elseif _pc5 == 800144 then
                            return false
                        else
                            break
                        end
                    end
                end
            elseif r3.sh then
                local _pc4
                if arg1.Shiny ~= r9 then
                    _pc4 = 19100208
                else
                    _pc4 = 19100023
                end
                while _pc4 do
                    if _pc4 == 19100208 then
                        if arg2.sh == true ~= arg1.Shiny then
                            _pc4 = 800178
                        else
                            _pc4 = 19100023
                        end
                    elseif _pc4 == 19100023 then
                        if r3.pt then
                            _pc4 = 19100153
                        else
                            _pc4 = 19100090
                        end
                    elseif _pc4 == 19100153 then
                        if arg1.Golden ~= r23 then
                            _pc4 = 19100114
                        else
                            _pc4 = 19100134
                        end
                    elseif _pc4 == 19100114 then
                        r3 = arg1.Golden
                        r2 = arg2.pt == 1 ~= r3
                        r1 = r1 == "table"
                        if r1 then
                            _pc4 = 19100141
                        else
                            _pc4 = 19100023
                        end
                    elseif _pc4 == 19100141 then
                        if r2 then
                            _pc4 = 800144
                        else
                            _pc4 = 19100134
                        end
                    elseif _pc4 == 19100134 then
                        if arg1.Rainbow ~= r15 then
                            _pc4 = 19100103
                        else
                            _pc4 = 19100090
                        end
                    elseif _pc4 == 19100103 then
                        if arg2.pt == 2 ~= arg1.Rainbow then
                            _pc4 = 800127
                        else
                            _pc4 = 19100090
                        end
                    elseif _pc4 == 19100090 then
                        r2 = arg1.Enchants
                        r1 = not r2
                        if r2 then
                            _pc4 = 800098
                        else
                            _pc4 = 800095
                        end
                    elseif _pc4 == 800095 then
                        return r1
                    elseif _pc4 == 800098 then
                        return __up[2][1].enchants(arg1, arg2)
                    elseif _pc4 == 800127 then
                        return false
                    elseif _pc4 == 800144 then
                        return false
                    elseif _pc4 == 800178 then
                        return false
                    else
                        break
                    end
                end
            else
                local _pc4 = 19100023
                while _pc4 do
                    if _pc4 == 19100023 then
                        if r3.pt then
                            _pc4 = 19100153
                        else
                            _pc4 = 19100090
                            break
                        end
                    elseif _pc4 == 19100153 then
                        if arg1.Golden ~= r23 then
                            _pc4 = 19100114
                        else
                            _pc4 = 19100134
                            break
                        end
                    elseif _pc4 == 19100114 then
                        r3 = arg1.Golden
                        r2 = arg2.pt == 1 ~= r3
                        r1 = r1 == "table"
                        if r1 then
                            _pc4 = 19100141
                            break
                        else
                            _pc4 = 19100023
                        end
                    else
                        break
                    end
                end
                while _pc4 do
                    if _pc4 == 19100141 then
                        if r2 then
                            _pc4 = 800144
                        else
                            _pc4 = 19100134
                        end
                    elseif _pc4 == 19100134 then
                        if arg1.Rainbow ~= r15 then
                            _pc4 = 19100103
                        else
                            _pc4 = 19100090
                        end
                    elseif _pc4 == 19100103 then
                        if arg2.pt == 2 ~= arg1.Rainbow then
                            _pc4 = 800127
                        else
                            _pc4 = 19100090
                        end
                    elseif _pc4 == 19100090 then
                        r2 = arg1.Enchants
                        r1 = not r2
                        if r2 then
                            _pc4 = 800098
                        else
                            _pc4 = 800095
                        end
                    elseif _pc4 == 800095 then
                        return r1
                    elseif _pc4 == 800098 then
                        return __up[2][1].enchants(arg1, arg2)
                    elseif _pc4 == 800127 then
                        return false
                    elseif _pc4 == 800144 then
                        return false
                    else
                        break
                    end
                end
            end
        elseif arg1.Item ~= "Any" then
            if r2 ~= arg1.Item then
                return false
            elseif arg1.Tier ~= r11 then
                if r3.pt then
                    r2 = arg2.pt
                    if r2 then
                    else
                        r2 = 0
                    end
                elseif r3.tn then
                    r2 = arg2.tn
                    if r2 then
                    else
                        r2 = 1
                    end
                else
                    r2 = arg1.Tier
                end
                if r2 ~= arg1.Tier then
                    return false
                elseif r3.sh then
                    local _pc4
                    if arg1.Shiny ~= r9 then
                        _pc4 = 19100208
                    else
                        _pc4 = 19100023
                    end
                    while _pc4 do
                        if _pc4 == 19100208 then
                            if arg2.sh == true ~= arg1.Shiny then
                                _pc4 = 800178
                            else
                                _pc4 = 19100023
                            end
                        elseif _pc4 == 19100023 then
                            if r3.pt then
                                _pc4 = 19100153
                            else
                                _pc4 = 19100090
                            end
                        elseif _pc4 == 19100153 then
                            if arg1.Golden ~= r23 then
                                _pc4 = 19100114
                            else
                                _pc4 = 19100134
                            end
                        elseif _pc4 == 19100114 then
                            r3 = arg1.Golden
                            r2 = arg2.pt == 1 ~= r3
                            r1 = r1 == "table"
                            if r1 then
                                _pc4 = 19100141
                            else
                                _pc4 = 19100023
                            end
                        elseif _pc4 == 19100141 then
                            if r2 then
                                _pc4 = 800144
                            else
                                _pc4 = 19100134
                            end
                        elseif _pc4 == 19100134 then
                            if arg1.Rainbow ~= r15 then
                                _pc4 = 19100103
                            else
                                _pc4 = 19100090
                            end
                        elseif _pc4 == 19100103 then
                            if arg2.pt == 2 ~= arg1.Rainbow then
                                _pc4 = 800127
                            else
                                _pc4 = 19100090
                            end
                        elseif _pc4 == 19100090 then
                            r2 = arg1.Enchants
                            r1 = not r2
                            if r2 then
                                _pc4 = 800098
                            else
                                _pc4 = 800095
                            end
                        elseif _pc4 == 800095 then
                            return r1
                        elseif _pc4 == 800098 then
                            return __up[2][1].enchants(arg1, arg2)
                        elseif _pc4 == 800127 then
                            return false
                        elseif _pc4 == 800144 then
                            return false
                        elseif _pc4 == 800178 then
                            return false
                        else
                            break
                        end
                    end
                else
                    local _pc4 = 19100023
                    while _pc4 do
                        if _pc4 == 19100023 then
                            if r3.pt then
                                _pc4 = 19100153
                            else
                                _pc4 = 19100090
                                break
                            end
                        elseif _pc4 == 19100153 then
                            if arg1.Golden ~= r23 then
                                _pc4 = 19100114
                            else
                                _pc4 = 19100134
                                break
                            end
                        elseif _pc4 == 19100114 then
                            r3 = arg1.Golden
                            r2 = arg2.pt == 1 ~= r3
                            r1 = r1 == "table"
                            if r1 then
                                _pc4 = 19100141
                                break
                            else
                                _pc4 = 19100023
                            end
                        else
                            break
                        end
                    end
                    while _pc4 do
                        if _pc4 == 19100141 then
                            if r2 then
                                _pc4 = 800144
                            else
                                _pc4 = 19100134
                            end
                        elseif _pc4 == 19100134 then
                            if arg1.Rainbow ~= r15 then
                                _pc4 = 19100103
                            else
                                _pc4 = 19100090
                            end
                        elseif _pc4 == 19100103 then
                            if arg2.pt == 2 ~= arg1.Rainbow then
                                _pc4 = 800127
                            else
                                _pc4 = 19100090
                            end
                        elseif _pc4 == 19100090 then
                            r2 = arg1.Enchants
                            r1 = not r2
                            if r2 then
                                _pc4 = 800098
                            else
                                _pc4 = 800095
                            end
                        elseif _pc4 == 800095 then
                            return r1
                        elseif _pc4 == 800098 then
                            return __up[2][1].enchants(arg1, arg2)
                        elseif _pc4 == 800127 then
                            return false
                        elseif _pc4 == 800144 then
                            return false
                        else
                            break
                        end
                    end
                end
            elseif r3.sh then
                local _pc3
                if arg1.Shiny ~= r9 then
                    _pc3 = 19100208
                else
                    _pc3 = 19100023
                end
                while _pc3 do
                    if _pc3 == 19100208 then
                        if arg2.sh == true ~= arg1.Shiny then
                            _pc3 = 800178
                        else
                            _pc3 = 19100023
                        end
                    elseif _pc3 == 19100023 then
                        if r3.pt then
                            _pc3 = 19100153
                        else
                            _pc3 = 19100090
                        end
                    elseif _pc3 == 19100153 then
                        if arg1.Golden ~= r23 then
                            _pc3 = 19100114
                        else
                            _pc3 = 19100134
                        end
                    elseif _pc3 == 19100114 then
                        r3 = arg1.Golden
                        r2 = arg2.pt == 1 ~= r3
                        r1 = r1 == "table"
                        if r1 then
                            _pc3 = 19100141
                        else
                            _pc3 = 19100023
                        end
                    elseif _pc3 == 19100141 then
                        if r2 then
                            _pc3 = 800144
                        else
                            _pc3 = 19100134
                        end
                    elseif _pc3 == 19100134 then
                        if arg1.Rainbow ~= r15 then
                            _pc3 = 19100103
                        else
                            _pc3 = 19100090
                        end
                    elseif _pc3 == 19100103 then
                        if arg2.pt == 2 ~= arg1.Rainbow then
                            _pc3 = 800127
                        else
                            _pc3 = 19100090
                        end
                    elseif _pc3 == 19100090 then
                        r2 = arg1.Enchants
                        r1 = not r2
                        if r2 then
                            _pc3 = 800098
                        else
                            _pc3 = 800095
                        end
                    elseif _pc3 == 800095 then
                        return r1
                    elseif _pc3 == 800098 then
                        return __up[2][1].enchants(arg1, arg2)
                    elseif _pc3 == 800127 then
                        return false
                    elseif _pc3 == 800144 then
                        return false
                    elseif _pc3 == 800178 then
                        return false
                    else
                        break
                    end
                end
            else
                local _pc3 = 19100023
                while _pc3 do
                    if _pc3 == 19100023 then
                        if r3.pt then
                            _pc3 = 19100153
                        else
                            _pc3 = 19100090
                            break
                        end
                    elseif _pc3 == 19100153 then
                        if arg1.Golden ~= r23 then
                            _pc3 = 19100114
                        else
                            _pc3 = 19100134
                            break
                        end
                    elseif _pc3 == 19100114 then
                        r3 = arg1.Golden
                        r2 = arg2.pt == 1 ~= r3
                        r1 = r1 == "table"
                        if r1 then
                            _pc3 = 19100141
                            break
                        else
                            _pc3 = 19100023
                        end
                    else
                        break
                    end
                end
                while _pc3 do
                    if _pc3 == 19100141 then
                        if r2 then
                            _pc3 = 800144
                        else
                            _pc3 = 19100134
                        end
                    elseif _pc3 == 19100134 then
                        if arg1.Rainbow ~= r15 then
                            _pc3 = 19100103
                        else
                            _pc3 = 19100090
                        end
                    elseif _pc3 == 19100103 then
                        if arg2.pt == 2 ~= arg1.Rainbow then
                            _pc3 = 800127
                        else
                            _pc3 = 19100090
                        end
                    elseif _pc3 == 19100090 then
                        r2 = arg1.Enchants
                        r1 = not r2
                        if r2 then
                            _pc3 = 800098
                        else
                            _pc3 = 800095
                        end
                    elseif _pc3 == 800095 then
                        return r1
                    elseif _pc3 == 800098 then
                        return __up[2][1].enchants(arg1, arg2)
                    elseif _pc3 == 800127 then
                        return false
                    elseif _pc3 == 800144 then
                        return false
                    else
                        break
                    end
                end
            end
        elseif arg1.Tier ~= r11 then
            if r3.pt then
                r2 = arg2.pt
                if r2 then
                else
                    r2 = 0
                end
            elseif r3.tn then
                r2 = arg2.tn
                if r2 then
                else
                    r2 = 1
                end
            else
                r2 = arg1.Tier
            end
            if r2 ~= arg1.Tier then
                return false
            elseif r3.sh then
                local _pc3
                if arg1.Shiny ~= r9 then
                    _pc3 = 19100208
                else
                    _pc3 = 19100023
                end
                while _pc3 do
                    if _pc3 == 19100208 then
                        if arg2.sh == true ~= arg1.Shiny then
                            _pc3 = 800178
                        else
                            _pc3 = 19100023
                        end
                    elseif _pc3 == 19100023 then
                        if r3.pt then
                            _pc3 = 19100153
                        else
                            _pc3 = 19100090
                        end
                    elseif _pc3 == 19100153 then
                        if arg1.Golden ~= r23 then
                            _pc3 = 19100114
                        else
                            _pc3 = 19100134
                        end
                    elseif _pc3 == 19100114 then
                        r3 = arg1.Golden
                        r2 = arg2.pt == 1 ~= r3
                        r1 = r1 == "table"
                        if r1 then
                            _pc3 = 19100141
                        else
                            _pc3 = 19100023
                        end
                    elseif _pc3 == 19100141 then
                        if r2 then
                            _pc3 = 800144
                        else
                            _pc3 = 19100134
                        end
                    elseif _pc3 == 19100134 then
                        if arg1.Rainbow ~= r15 then
                            _pc3 = 19100103
                        else
                            _pc3 = 19100090
                        end
                    elseif _pc3 == 19100103 then
                        if arg2.pt == 2 ~= arg1.Rainbow then
                            _pc3 = 800127
                        else
                            _pc3 = 19100090
                        end
                    elseif _pc3 == 19100090 then
                        r2 = arg1.Enchants
                        r1 = not r2
                        if r2 then
                            _pc3 = 800098
                        else
                            _pc3 = 800095
                        end
                    elseif _pc3 == 800095 then
                        return r1
                    elseif _pc3 == 800098 then
                        r27 = __up[2][1].enchants(arg1, arg2)
                        return r27
                    elseif _pc3 == 800127 then
                        return false
                    elseif _pc3 == 800144 then
                        return false
                    elseif _pc3 == 800178 then
                        return false
                    else
                        break
                    end
                end
            else
                local _pc3 = 19100023
                while _pc3 do
                    if _pc3 == 19100023 then
                        if r3.pt then
                            _pc3 = 19100153
                        else
                            _pc3 = 19100090
                            break
                        end
                    elseif _pc3 == 19100114 then
                        r3 = arg1.Golden
                        r2 = arg2.pt == 1 ~= r3
                        r1 = r1 == "table"
                        if r1 then
                            _pc3 = 19100141
                            break
                        else
                            _pc3 = 19100023
                        end
                    elseif _pc3 == 19100153 then
                        if arg1.Golden ~= r23 then
                            _pc3 = 19100114
                        else
                            _pc3 = 19100134
                            break
                        end
                    else
                        break
                    end
                end
                while _pc3 do
                    if _pc3 == 19100141 then
                        if r2 then
                            _pc3 = 800144
                        else
                            _pc3 = 19100134
                        end
                    elseif _pc3 == 19100134 then
                        if arg1.Rainbow ~= r15 then
                            _pc3 = 19100103
                        else
                            _pc3 = 19100090
                        end
                    elseif _pc3 == 19100103 then
                        if arg2.pt == 2 ~= arg1.Rainbow then
                            _pc3 = 800127
                        else
                            _pc3 = 19100090
                        end
                    elseif _pc3 == 19100090 then
                        r2 = arg1.Enchants
                        r1 = not r2
                        if r2 then
                            _pc3 = 800098
                        else
                            _pc3 = 800095
                        end
                    elseif _pc3 == 800095 then
                        return r1
                    elseif _pc3 == 800098 then
                        r27 = __up[2][1].enchants(arg1, arg2)
                        return r27
                    elseif _pc3 == 800127 then
                        return false
                    elseif _pc3 == 800144 then
                        return false
                    else
                        break
                    end
                end
            end
        elseif r3.sh then
            local _pc2 = -1
            while _pc2 do
                if _pc2 == -1 then
                    if arg1.Shiny ~= r9 then
                        if arg2.sh == true ~= arg1.Shiny then
                            return false
                        end
                    end
                    _pc2 = 19100023
                elseif _pc2 == 19100023 then
                    if r3.pt then
                        _pc2 = 19100153
                    else
                        _pc2 = 19100090
                    end
                elseif _pc2 == 19100090 then
                    r2 = arg1.Enchants
                    r1 = not r2
                    if r2 then
                        r27 = __up[2][1].enchants(arg1, arg2)
                        return r27
                    else
                        return r1
                    end
                elseif _pc2 == 19100114 then
                    r3 = arg1.Golden
                    r2 = arg2.pt == 1 ~= r3
                    r1 = r1 == "table"
                    if r1 then
                        _pc2 = 19100141
                    else
                        _pc2 = 19100023
                    end
                elseif _pc2 == 19100134 then
                    if arg1.Rainbow ~= r15 then
                        if arg2.pt == 2 ~= arg1.Rainbow then
                            return false
                        end
                    end
                    _pc2 = 19100090
                elseif _pc2 == 19100141 then
                    if r2 then
                        return false
                    end
                    _pc2 = 19100134
                elseif _pc2 == 19100153 then
                    if arg1.Golden ~= r23 then
                        _pc2 = 19100114
                    else
                        _pc2 = 19100134
                    end
                else
                    break
                end
            end
        else
            local _pc2 = 19100023
            while _pc2 do
                if _pc2 == 19100023 then
                    if r3.pt then
                        _pc2 = 19100153
                    else
                        _pc2 = 19100090
                        break
                    end
                elseif _pc2 == 19100114 then
                    r3 = arg1.Golden
                    r2 = arg2.pt == 1 ~= r3
                    r1 = r1 == "table"
                    if r1 then
                        _pc2 = 19100141
                        break
                    else
                        _pc2 = 19100023
                    end
                elseif _pc2 == 19100153 then
                    if arg1.Golden ~= r23 then
                        _pc2 = 19100114
                    else
                        _pc2 = 19100134
                        break
                    end
                else
                    break
                end
            end
            while _pc2 do
                if _pc2 == 19100141 then
                    if r2 then
                        _pc2 = 800144
                    else
                        _pc2 = 19100134
                    end
                elseif _pc2 == 19100134 then
                    if arg1.Rainbow ~= r15 then
                        _pc2 = 19100103
                    else
                        _pc2 = 19100090
                    end
                elseif _pc2 == 19100103 then
                    if arg2.pt == 2 ~= arg1.Rainbow then
                        _pc2 = 800127
                    else
                        _pc2 = 19100090
                    end
                elseif _pc2 == 19100090 then
                    r2 = arg1.Enchants
                    r1 = not r2
                    if r2 then
                        _pc2 = 800098
                    else
                        _pc2 = 800095
                    end
                elseif _pc2 == 800095 then
                    return r1
                elseif _pc2 == 800098 then
                    r27 = __up[2][1].enchants(arg1, arg2)
                    return r27
                elseif _pc2 == 800127 then
                    return false
                elseif _pc2 == 800144 then
                    return false
                else
                    break
                end
            end
        end
    end
end

walk = function(__up)
    return function(arg1, arg2, arg3, arg4)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r6, r7, r8, r9, r20, r23, r25
        if 6 < arg4 then
            return
        else
            r2 = type(arg2)
            if r2 ~= "table" then
                return
            else
                r2 = arg2.DisplayName
                local _pc3 = -1
                while _pc3 do
                    if _pc3 == -1 then
                        if r2 ~= r25 then
                            r3 = type
                            r2 = r3(r2)
                            if r2 ~= "table" then
                                return __up[1][1].leaf(arg1, arg2, arg3)
                            end
                        end
                        r3 = arg2.Tiers
                        r2 = type(r3)
                        if not (r2 ~= "table") then
                            return __up[1][1].leaf(arg1, arg2, arg3)
                        end
                        r3 = arg2._id
                        r2 = type(r3)
                        if not (r2 ~= "string") then
                            return __up[1][1].leaf(arg1, arg2, arg3)
                        end
                        r3 = arg2.Icon
                        r2 = type(r3)
                        if not (r2 ~= "string") then
                            return __up[1][1].leaf(arg1, arg2, arg3)
                        end
                        r3 = arg2.icon
                        r2 = type(r3)
                        if not (r2 ~= "string") then
                            return __up[1][1].leaf(arg1, arg2, arg3)
                        end
                        r3 = arg2.BaseTier
                        r2 = type(r3)
                        if not (r2 ~= "number") then
                            return __up[1][1].leaf(arg1, arg2, arg3)
                        end
                        r2 = pairs
                        r2, r3, r4 = r2(arg2)
                        _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
                        _pc3 = 19100054
                    elseif _pc3 == 19100047 then
                        if r6 then
                            return __up[1][1].leaf(arg1, arg2, arg3)
                        end
                        r7 = pairs
                        r7, r8, r9 = r7(arg2)
                        _tfor_fn[2], _tfor_st[2], _tfor_var[2] = __tfor_prep(r7, r8, r9)
                        local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                        _tfor_var[2] = _tv1
                        if _tfor_var[2] ~= nil then
                            r7, r8 = _tv1, _tv2
                            while true do
                                r20 = __up[1][1].walk
                                r2 = tostring
                                r23 = r2(r7)
                                r20(arg1, r8, r23, arg4 + 1)
                                local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                                _tfor_var[2] = _tv1
                                if _tfor_var[2] ~= nil then
                                    r7, r8 = _tv1, _tv2
                                else
                                    break
                                end
                            end
                        end
                        return
                    elseif _pc3 == 19100054 then
                        r6 = true
                        local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                        _tfor_var[1] = _tv1
                        if _tfor_var[1] ~= nil then
                            r2, r3 = _tv1, _tv2
                            _pc3 = 19100069
                        else
                            _pc3 = 19100047
                        end
                    elseif _pc3 == 19100056 then
                        r6 = false
                        _pc3 = 19100047
                    elseif _pc3 == 19100069 then
                        r7 = type(r3)
                        if r7 ~= "table" then
                            _pc3 = 19100054
                        else
                            _pc3 = 19100056
                        end
                    else
                        break
                    end
                end
            end
        end
    end
end

class = function(__up)
    return function(arg1)
        local r2, r8, r12
        r2 = type(arg1)
        if r2 ~= "string" then
            return r12
        else
            r2 = arg1:lower():gsub("%s+", "")
            r8 = __up[1][1].CLASS[r2]
            if r8 then
                return r8
            else
                return __up[1][1].CLASS[r2:gsub("s$", "")]
            end
        end
    end
end

list = function(arg1)
    local r11, r13
    if type(arg1) ~= "table" then
        if arg1 ~= r13 then
            r11 = { arg1 }
            return r11
        else
            return {}
        end
    else
        return arg1
    end
end

Crypto_Pets_2998 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local _C34 = { nil }
        local _C35 = { nil }
        local _C36 = { nil }
        local _C37 = { nil }
        local r2, r3, r4, r5, r7, r8, r9, r11, r12, r13, r14, r15, r16, r17, r18, r19
        local r20, r22, r23, r25, r26, r28, r29, r30, r31, r32, r33
        r9 = __up[1][1].AutoMail
        r25 = __up[2][1].Name:lower()
        r26 = {}
        r28 = {}
        r4 = { Pet = "Pets" }
        r2 = bit32.bxor(bit32.bxor(465349582, 0), 4035132997)
        r4.Consumable = "Consumables"
        r4.Misc = "MiscItems"
        r4.Enchant = "Enchants"
        r4.Potion = "Potions"
        r4.Charm = "Charms"
        r4.Ultimate = "Ultimates"
        r4.Hoverboard = "Hoverboards"
        r4.Lootbox = "Lootboxes"
        r4.Box = "Boxes"
        r4.Seed = "Seeds"
        r4.Egg = "Eggs"
        r4.Fruit = "Fruits"
        r4.Booth = "Booths"
        r4.Card = "Cards"
        r4.Tool = "Tools"
        r4.Currency = "Currency"
        r28.CAT = r4
        r4 = {}
        r28.CLASS = r4
        r28.SUFFIX = {
            k = 1000,
            m = 1000000,
            b = 1000000000,
            t = 1000000000000,
            q = 1000000000000000,
        }
        r28.KIND = { AnyHuge = "Huge", AnyNewHuges = "Huge" }
        r4 = {
            Pet = { pt = true, sh = true },
            Card = { pt = true, sh = true },
            Hoverboard = { sh = true },
            Fruit = { sh = true },
            Misc = { tn = true },
        }
        r7 = {}
        r11 = true
        r7.tn = r11
        r4.Consumable = r7
        r4.Enchant = { tn = true }
        r4.Potion = { tn = true }
        r7 = { tn = true }
        r4.Charm = r7
        r28.SUPPORT = r4
        r29 = {}
        r4 = {}
        r29.rules = r4
        r4 = {}
        r29.classes = r4
        r4 = {}
        r29.baseline = r4
        r4 = {}
        r29.cooldown = r4
        r4 = {}
        r29.badUsers = r4
        r4 = {}
        r29.cache = r4
        r29.turn = 0
        r29.paused = 0
        r30 = require(__up[3][1].Library.Items.Types)
        r31 = require(__up[3][1].Library.Client.FFlags)
        r32 = require(__up[3][1].Library.Balancing.Constants)
        r33 = require(__up[3][1].Library.Types.Mailbox)
        r26.mailFee = mailFee({ { r31 }, { r32 }, __up[4], __up[5], { r33 }, __up[2] })
        r3 = pairs
        r4 = r28.CAT
        r3, r4, r5 = r3(r4)
        _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r3, r4, r5)
        _tfor_var[1] = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
        if _tfor_var[1] ~= nil then
            r3 = _tfor_var[1]
            while true do
                r11 = r28.CLASS
                r7 = r3:lower()
                r11[r7] = r3
                _tfor_var[1] = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                if not (_tfor_var[1] ~= nil) then break end
                r3 = _tfor_var[1]
            end
        end
        r26.list = list
        r26.num = num({ { r28 } })
        r26.amount = amount
        r26.class = class({ { r28 } })
        r2 = bit32.bxor(r2, 3624323582)
        r26.add = add
        r26.leaf = leaf({ { r26 } })
        _C34[1] = bit32.bxor(bit32.bxor(1093111937, 1253387432), bit32.bxor(r2, 604915358))
        r26.walk = walk({ { r26 } })
        r26.build = build({ __up[6], { r28 }, { r26 } })
        _C35[1] = bit32.bxor(1093111937 - 820771662, bit32.bxor(r2, 695980674))
        r26.name = name({ { r28 }, { r29 }, { r26 } })
        r26.rule = rule({ { r26 }, { r28 } })
        r26.users = users({ { r25 } })
        _C36[1] = bit32.bxor(bit32.bxor(r2, 986398675), bit32.bxor(3624323582, 3651642235))
        r26.pick = pick({ { r26 }, { r29 } })
        r26.kind = kind({ __up[6] })
        _C37[1] = bit32.bxor(bit32.bxor(3624323582, 3548068770), 1093111937 - 858313356)
        r26.tradable = tradable({ { r30 } })
        r26.enchants = enchants
        r26.match = match({ { r28 }, { r26 } })
        r26.sync = sync({ __up[4], { r29 }, { r26 } })
        r26.queue = queue({ __up[4], { r26 }, { r29 } })
        r3 = send({ { r26 }, __up[7], { r29 }, __up[8] })
        r26.send = r3
        r4 = r26.users
        r5 = r26.list
        r7 = r9.Users
        if not r7 then
            r7 = r9.User
        end
        r5 = table.pack(r5(r7))
        r29.users = r4(table.unpack(r5, 1, r5.n))
        r5 = #r29.users > 0
        r3 = pairs
        r4 = r9.Items
        if not r4 then
            r4 = {}
        end
        r7, r8, r9 = r3(r4)
        _tfor_fn[2], _tfor_st[2], _tfor_var[2] = __tfor_prep(r7, r8, r9)
        local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
        _tfor_var[2] = _tv1
        if _tfor_var[2] ~= nil then
            r7, r8 = _tv1, _tv2
            local _pc2 = 800260
            while _pc2 do
                if _pc2 == 800260 then
                    r3 = type(r7)
                    if r3 ~= "string" then
                        _pc2 = 800254
                    else
                        _pc2 = 800237
                    end
                elseif _pc2 == 800237 then
                    r3 = type(r8)
                    if r3 ~= "table" then
                        _pc2 = 800254
                    else
                        _pc2 = 800269
                    end
                elseif _pc2 == 800269 then
                    r4 = r8.Item
                    if r4 then
                        _pc2 = 800218
                    else
                        _pc2 = 800271
                    end
                elseif _pc2 == 800271 then
                    r4 = r7
                    _pc2 = 800218
                elseif _pc2 == 800218 then
                    r8.Item = r4
                    _pc2 = 800254
                elseif _pc2 == 800254 then
                    r13 = r26.rule
                    r13, r14 = r13(r8)
                    if r13 then
                        _pc2 = 800258
                    else
                        _pc2 = 800230
                    end
                elseif _pc2 == 800230 then
                    r12 = "[AutoMail] rule %s skipped: %s"
                    r3 = r12.format
                    r4 = warn
                    r13 = tostring(r7)
                    r11 = table.pack(r3(r12, r13, r14))
                    r4(table.unpack(r11, 1, r11.n))
                    local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                    _tfor_var[2] = _tv1
                    if _tfor_var[2] ~= nil then
                        r7, r8 = _tv1, _tv2
                        _pc2 = 800260
                    else
                        break
                    end
                elseif _pc2 == 800258 then
                    if r5 then
                        _pc2 = 800211
                    else
                        _pc2 = 800221
                    end
                elseif _pc2 == 800221 then
                    if #r13.Users == 0 then
                        _pc2 = 800243
                    else
                        _pc2 = 800211
                    end
                elseif _pc2 == 800243 then
                    r16 = "[AutoMail] rule %s skipped: no recipients"
                    r15 = r16.format
                    r4 = warn
                    r11 = tostring
                    r17 = table.pack(r11(r7))
                    r15 = table.pack(r15(r16, table.unpack(r17, 1, r17.n)))
                    r4(table.unpack(r15, 1, r15.n))
                    local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                    _tfor_var[2] = _tv1
                    if _tfor_var[2] ~= nil then
                        r7, r8 = _tv1, _tv2
                        _pc2 = 800260
                    else
                        break
                    end
                elseif _pc2 == 800211 then
                    table.insert(r29.rules, r13)
                    r3 = r29.classes
                    r4 = r13.Class
                    r11 = true
                    r3[r4] = r11
                    local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                    _tfor_var[2] = _tv1
                    if _tfor_var[2] ~= nil then
                        r7, r8 = _tv1, _tv2
                        _pc2 = 800260
                    else
                        break
                    end
                else
                    break
                end
            end
        end
        if #r29.rules ~= 0 then
            local _pc2 = 800456
            while _pc2 do
                if _pc2 == 800456 then
                    while true do
                        while true do
                            task.wait(0.5)
                            r3 = __up[4][1].Get()
                            if r3 then
                                break
                            end
                        end
                        r4 = __up[4][1].Get()
                        if r4.Inventory then
                            break
                        end
                    end
                    break
                else
                    break
                end
            end
            r26.sync(true)
            r3 = task.wait
            r3(5)
            local _pc2 = 800477
            while _pc2 do
                if _pc2 == 800477 then
                    r3 = os.clock()
                    if r29.paused <= r3 then
                        _pc2 = 800536
                    else
                        _pc2 = 800514
                    end
                elseif _pc2 == 800426 then
                    r23 = r5
                    r22 = r23:find("afford")
                    if r22 then
                        _pc2 = 800588
                    else
                        _pc2 = 800440
                    end
                elseif _pc2 == 800440 then
                    if r20 then
                        _pc2 = 800529
                    else
                        _pc2 = 800441
                    end
                elseif _pc2 == 800441 then
                    r3 = task.wait
                    r3(1)
                    local _tv1, _tv2 = _tfor_fn[3](_tfor_st[3], _tfor_var[3])
                    _tfor_var[3] = _tv1
                    if _tfor_var[3] ~= nil then
                        r11, r12 = _tv1, _tv2
                        _pc2 = 800489
                    else
                        _pc2 = 800556
                    end
                elseif _pc2 == 800447 then
                    r23 = r5
                    r22 = r23:find("invalid")
                    if r22 then
                        _pc2 = 800502
                    else
                        _pc2 = 800441
                    end
                elseif _pc2 == 800454 then
                    r4 = tostring
                    if r3 then
                        r5 = r3
                    else
                        r5 = "rejected"
                    end
                    r7 = r4(r5)
                    r5 = r7:lower()
                    if r5 ~= "untradable" then
                        r4 = r29.cooldown
                        r7 = r12.uid
                        r8 = os.clock()
                        r4[r7] = r8 + 60
                    else
                        r4 = r29.cooldown
                        r7 = r12.uid
                        r8 = os.clock()
                        r4[r7] = r8 + 3600
                    end
                    r15 = "[AutoMail] Failed %dx %s to %s: %s"
                    r14 = r15.format
                    r7 = warn
                    r16 = r12.amount
                    r17 = r12.it.id
                    r8 = tostring
                    r18 = r8(r20)
                    r14 = table.pack(r14(r15, r16, r17, r18, r3))
                    r7(table.unpack(r14, 1, r14.n))
                    r23 = r5
                    r22 = r23:find("diamond")
                    if r22 then
                        _pc2 = 800588
                    else
                        _pc2 = 800426
                    end
                elseif _pc2 == 800489 then
                    r18 = r26.send
                    r18, r19, r20 = r18(r12)
                    r3 = r19
                    if r18 then
                        _pc2 = 800595
                    else
                        _pc2 = 800454
                    end
                elseif _pc2 == 800502 then
                    r3 = r29.badUsers
                    r4 = os.clock()
                    r3[r20] = r4 + 60
                    _pc2 = 800441
                elseif _pc2 == 800514 then
                    r3 = task.wait
                    r3(15)
                    _pc2 = 800477
                elseif _pc2 == 800522 then
                    r23 = r5
                    r22 = r23:find("exist")
                    if r22 then
                        _pc2 = 800502
                    else
                        _pc2 = 800447
                    end
                elseif _pc2 == 800529 then
                    r23 = r5
                    r22 = r23:find("not found")
                    if r22 then
                        _pc2 = 800502
                    else
                        _pc2 = 800522
                    end
                elseif _pc2 == 800536 then
                    r3 = ipairs
                    r4 = table.pack(r26.queue())
                    r12 = r4
                    r11, r12, r13 = r3(table.unpack(r12, 1, r12.n))
                    _tfor_fn[3], _tfor_st[3], _tfor_var[3] = __tfor_prep(r11, r12, r13)
                    local _tv1, _tv2 = _tfor_fn[3](_tfor_st[3], _tfor_var[3])
                    _tfor_var[3] = _tv1
                    if _tfor_var[3] ~= nil then
                        r11, r12 = _tv1, _tv2
                        _pc2 = 800489
                    else
                        _pc2 = 800556
                    end
                elseif _pc2 == 800556 then
                    _pc2 = 800514
                elseif _pc2 == 800588 then
                    r4 = os.clock() + 30
                    r29.paused = r4
                    _pc2 = 800556
                elseif _pc2 == 800595 then
                    r4 = r12.rule
                    r7 = r12.rule.Sent + r12.amount
                    r4.Sent = r7
                    r17 = "[AutoMail] Sent %dx %s to %s"
                    r5 = print
                    r18 = r12.amount
                    r19 = r12.it.id
                    r16 = table.pack(r17:format(r18, r19, r20))
                    r5(table.unpack(r16, 1, r16.n))
                    _pc2 = 800441
                else
                    break
                end
            end
        else
            return warn("[AutoMail] no valid rules")
        end
    end
end

fn_3030 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r4, r5, r6, r7, r8, r9, r14, r15
        r8 = {}
        r9 = ipairs
        r7 = 2
        r8[1] = 1
        r8[2] = r7
        r4, r5, r6 = r9(r8)
        _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r4, r5, r6)
        local _pc = 5100026
        while _pc do
            if _pc == 5100026 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r4, r5 = _tv1, _tv2
                    _pc = 5100010
                else
                    return r15
                end
            elseif _pc == 5100010 then
                r14 = __up[2][1](r5)
                r9 = 0
                r7, r8 = __up[1][1](r14, r9, 100)
                if r7 then
                    _pc = 5100018
                else
                    _pc = 5100026
                end
            elseif _pc == 5100018 then
                r9 = math.floor
                r8 = r9(r8 / 10)
                if 1 <= r8 then
                    return r7, r8
                else
                    _pc = 5100026
                end
            else
                break
            end
        end
    end
end

Helper_Misc_3042 = function(__up)
    return function(arg1, arg2)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r6, r18
        if not arg2 then
            arg2 = "Misc"
        end
        r2 = __up[1][1].Get
        r6 = r2()
        if r6 then
            if r6.Inventory then
                r6 = r6.Inventory[arg2]
                if r6 then
                    r2 = pairs
                    r2, r3, r4 = r2(r6)
                    _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
                    local _pc4 = 800016
                    while _pc4 do
                        if _pc4 == 800016 then
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r2, r3 = _tv1, _tv2
                                _pc4 = 800033
                            else
                                return r18
                            end
                        elseif _pc4 == 800025 then
                            if r3.id ~= arg1 then
                                _pc4 = 800016
                            else
                                return r2
                            end
                        elseif _pc4 == 800033 then
                            if r3 then
                                _pc4 = 800025
                            else
                                _pc4 = 800016
                            end
                        else
                            break
                        end
                    end
                else
                    return r18
                end
            else
                return r18
            end
        else
            return r18
        end
    end
end

Helper_Diamonds_3049 = function(__up)
    return function(arg1)
        local r1
        r1 = __up[1][1].Get("Diamonds")
        if not r1 then
            r1 = 0
        end
        return r1 >= arg1
    end
end

Helper_Zones_RequestPurchase_2866 = function(__up)
    return function()
        __up[1][1]()
        task.wait(0.1)
        __up[2][1].Invoke("Zones_RequestPurchase", __up[3][1])
    end
end

Crypto_zoneBuyingInProgress_3051 = function(__up)
    return function()
        local _C9 = { nil }
        local r2, r4, r5, r6, r7, r8, r10, r12, r14, r16, r18
        r2 = bit32.bxor(196208845, 0)
        local _pc = 22000566
        while _pc do
            if _pc == 22000566 then
                while true do
                    while true do
                        task.wait(0.5)
                        r4 = __up[1][1].Get()
                        if r4 then
                            break
                        end
                    end
                    r5 = __up[1][1].Get()
                    if r5.UnlockedZones then
                        break
                    end
                end
                break
            else
                break
            end
        end
        r4 = not not __up[2][1]
        if r4 then
            r4 = __up[2][1]
        end
        r4()
        local _pc = 5100484
        while _pc do
            if _pc == 5100484 then
                while true do
                    while true do
                        while true do
                            while true do
                                r4 = getgenv()
                                if r4.Config.DEBUG then
                                    r4 = print
                                    r6 = tostring(getgenv().isCollectingRelics)
                                    r8 = tostring(teleportMutex)
                                    r5 = tostring
                                    r7 = __up[3][1]
                                    r10 = table.pack(r5(r7))
                                    _C9[1] = "| zoneBuyingInProgress="
                                    r4("[AutoBuyZones] Loop tick | isCollectingRelics=", r6, "| teleportMutex=", r8, _C9[1], table.unpack(r10, 1, r10.n))
                                end
                                r2 = bit32.bor(r2 + 1322533634, 0)
                                r4 = getgenv()
                                if not r4.isCollectingRelics then
                                    break
                                end
                                r4 = getgenv()
                                if r4.Config.DEBUG then
                                    r4 = print
                                    r4("[AutoBuyZones] Skipped: currently collecting relics")
                                end
                                r4 = task.wait
                                r4(1)
                                r2 = bit32.bor(r2 + 2972433662, 0)
                            end
                            if not teleportMutex then
                                break
                            end
                            r4 = getgenv()
                            if r4.Config.DEBUG then
                                r4 = print
                                r4("[AutoBuyZones] Skipped: teleportMutex active")
                            end
                            r4 = task.wait
                            r5 = 1
                            r4(r5)
                            r2 = bit32.bor(r2 + 2972433662, 0)
                        end
                        r5 = 1
                        task.wait(r5)
                        r4 = __up[1][1].Get()
                        if r4 then
                            break
                        end
                        r2 = bit32.bor(r2 + 2972433662, 0)
                    end
                    if r4.UnlockedZones then
                        break
                    end
                    r2 = bit32.bor(r2 + 2972433662, 0)
                end
                if __up[3][1] then
                    _pc = 5100049
                else
                    _pc = 5100067
                end
            elseif _pc == 5100049 then
                r4 = tick()
                if 2 < r4 - __up[4][1] then
                    _pc = 5100084
                else
                    _pc = 5100450
                end
            elseif _pc == 5100067 then
                r4 = __up[5][1].GetNextZone
                r10, r12 = r4()
                if not r10 then
                    _pc = 19100362
                    break
                else
                    _pc = 5100387
                end
            elseif _pc == 5100084 then
                r4 = getgenv()
                if r4.Config.DEBUG then
                    r4 = print
                    r4("[AutoBuyZones] zoneBuyingInProgress timed out, resetting")
                end
                __up[3][1] = false
                __up[4][1] = r18
                _pc = 5100067
            elseif _pc == 5100091 then
                r4 = getgenv()
                if r4.Config.DEBUG then
                    _C9[1] = print
                    r8 = string.format
                    r6 = tostring(r10)
                    r5 = r12.ZoneNumber
                    r7 = table.pack(tostring(r5))
                    r4 = table.pack(r8("[AutoBuyZones] Next zone: id=%s | ZoneNumber=%s", r6, table.unpack(r7, 1, r7.n)))
                    _C9[1](table.unpack(r4, 1, r4.n))
                end
                r4 = __up[7][1]()
                if r4 then
                    _pc = 5100111
                else
                    _pc = 5100357
                end
            elseif _pc == 5100104 then
                if r12.WorldNumber then
                    _pc = 5100106
                else
                    _pc = 5100091
                end
            elseif _pc == 5100106 then
                r4 = r12.WorldNumber
                r5 = __up[6][1]()
                if r5 < r4 then
                    _pc = 5100376
                else
                    _pc = 5100091
                end
            elseif _pc == 5100111 then
                if r4 < r12.ZoneNumber then
                    _pc = 5100114
                    break
                else
                    _pc = 5100357
                end
            elseif _pc == 5100135 then
                r4 = __up[9][1](r12.ZoneNumber)
                if r4 then
                    _pc = 5100174
                else
                    _pc = 5100317
                end
            elseif _pc == 5100174 then
                r4 = getgenv()
                if r4.Config.DEBUG then
                    _C9[1] = print
                    r8 = string.format
                    r6 = tostring(r12.ZoneNumber)
                    r4 = tostring
                    r5 = getgenv().Config.AutoRank
                    if r5 then
                        r7 = getgenv()
                        r5 = r7.Config.AutoRank.FastRank
                    end
                    r7 = table.pack(r4(r5))
                    r4 = table.pack(r8("[AutoBuyZones] Skipped: FastRankStop active (zoneNumber=%s, fastRank=%s)", r6, table.unpack(r7, 1, r7.n)))
                    _C9[1](table.unpack(r4, 1, r4.n))
                end
                r2 = bit32.bor(r2 + 2972433662, 0)
                _pc = 5100484
            elseif _pc == 5100234 then
                r5 = getgenv()
                if r5.Config.DEBUG then
                    _C9[1] = string.format
                    r16 = print
                    r7 = tostring(r10)
                    r6 = r12.ZoneNumber
                    r8 = table.pack(tostring(r6))
                    r5 = table.pack(_C9[1]("[AutoBuyZones] Attempting purchase of %s (ZoneNumber=%s)", r7, table.unpack(r8, 1, r8.n)))
                    r16(table.unpack(r5, 1, r5.n))
                    r2 = bit32.bor(bit32.bor(r2 + 1073557493, 0) + 3221409803, 0)
                end
                __up[3][1] = true
                __up[4][1] = tick()
                _C9[1] = bit32.bxor(r2, 1245025007)
                r7 = pcall
                r8 = Helper_Zones_RequestPurchase_2866({ __up[12], __up[13], { r10 } })
                _C9[1] = bit32.bxor(_C9[1], bit32.bxor(1322533634, 1464829411))
                r5, r6 = r7(r8)
                if r5 then
                    r5 = getgenv()
                    if r5.Config.DEBUG then
                        r5 = print
                        r5("[AutoBuyZones] Purchase invoke sent successfully")
                    end
                else
                    warn("Error buying zone:", r6)
                    r5 = getgenv()
                    if r5.Config.DEBUG then
                        r5 = print
                        r7 = tostring
                        r6 = table.pack(r7(r6))
                        r5("[AutoBuyZones] Purchase invoke failed:", table.unpack(r6, 1, r6.n))
                    end
                    __up[3][1] = false
                    __up[4][1] = r18
                end
                _pc = 5100286
            elseif _pc == 5100242 then
                r14 = __up[11][1]()
                r5 = getgenv()
                if r5.Config.DEBUG then
                    _pc = 5100276
                else
                    _pc = 5100301
                end
            elseif _pc == 5100271 then
                r5 = getgenv()
                if r5.Config.DEBUG then
                    _C9[1] = string.format
                    r12 = print
                    r6 = tostring(r14)
                    r7 = tostring(r4)
                    r5 = tostring
                    r8 = table.pack(r5(r4 - r14))
                    r4 = table.pack(_C9[1]("[AutoBuyZones] Skipped: not enough coins (have=%s, need=%s, missing=%s)", r6, r7, table.unpack(r8, 1, r8.n)))
                    r12(table.unpack(r4, 1, r4.n))
                end
                _pc = 5100286
            elseif _pc == 5100276 then
                _C9[1] = string.format
                r16 = print
                r7 = tostring(r14)
                r8 = table.pack(tostring(r4))
                r5 = table.pack(_C9[1]("[AutoBuyZones] Have: %s / Need: %s", r7, table.unpack(r8, 1, r8.n)))
                r16(table.unpack(r5, 1, r5.n))
                if r4 <= r14 then
                    _pc = 5100234
                else
                    _pc = 5100271
                end
            elseif _pc == 5100286 then
                r2 = bit32.bor(r2 + 2972433662, 0)
                _pc = 5100484
            elseif _pc == 5100296 then
                r4 = getgenv()
                if r4.Config.DEBUG then
                    r4 = print
                    r4("[AutoBuyZones] Skipped: GetGatePrice returned nil")
                end
                r2 = bit32.bor(r2 + 2972433662, 0)
                _pc = 5100484
            elseif _pc == 5100301 then
                if r4 <= r14 then
                    _pc = 5100234
                else
                    _pc = 5100271
                end
            elseif _pc == 5100317 then
                r5 = r12.ZoneNumber
                r6 = r12.WorldNumber
                r4 = __up[10][1](r5, r6)
                if r4 then
                    _pc = 5100242
                else
                    _pc = 5100296
                end
            elseif _pc == 5100341 then
                r4 = getgenv()
                if r4.Config.DEBUG then
                    r4 = print
                    r4("[AutoBuyZones] Skipped: already own zone", r10)
                end
                __up[2][1]()
                r2 = bit32.bor(r2 + 2972433662, 0)
                _pc = 5100484
            elseif _pc == 5100357 then
                r4 = __up[8][1](r10)
                if r4 then
                    _pc = 5100341
                else
                    _pc = 5100135
                end
            elseif _pc == 5100376 then
                r2 = bit32.bor(r2 + 2972433662, 0)
                _pc = 5100484
            elseif _pc == 5100387 then
                if r12 then
                    _pc = 5100104
                else
                    _pc = 19100362
                    break
                end
            elseif _pc == 5100450 then
                r4 = getgenv()
                if r4.Config.DEBUG then
                    r8 = print
                    r7 = string.format
                    r6 = tick() - __up[4][1]
                    r4 = table.pack(r7("[AutoBuyZones] Skipped: purchase in progress (%.2fs elapsed)", r6))
                    r8(table.unpack(r4, 1, r4.n))
                end
                r2 = bit32.bor(r2 + 2972433662, 0)
                _pc = 5100484
            else
                break
            end
        end
        while _pc do
            if _pc == 5100114 then
                r5 = getgenv()
                if r5.Config.DEBUG then
                    _pc = 5100116
                else
                    _pc = 800429
                end
            elseif _pc == 5100116 then
                r5 = print
                r5("[AutoBuyZones] Target zone reached:", r4)
                _pc = 800429
            elseif _pc == 19100362 then
                r4 = getgenv()
                if r4.Config.DEBUG then
                    _pc = 19100389
                else
                    _pc = 19100393
                end
            elseif _pc == 19100389 then
                r4 = print
                r4("[AutoBuyZones] No next zone returned, teleporting to best zone")
                _pc = 19100393
            elseif _pc == 19100393 then
                __up[2][1]()
                _pc = 800429
            elseif _pc == 800429 then
                r4 = getgenv()
                if r4.Config.DEBUG then
                    _pc = 800422
                else
                    _pc = 800441
                end
            elseif _pc == 800441 then
                return
            elseif _pc == 800422 then
                r4 = print
                r4("[AutoBuyZones] Loop ended: no more zones available")
                return
            else
                break
            end
        end
    end
end

new = function()
    local r6
    return r6
end

Crypto_Toggle_Setting_315 = function(__up)
    return function(arg1, arg2, arg3)
        if __up[1][1][arg1] ~= arg2 then
        else
            __up[2][1].Invoke("Toggle Setting", arg1)
        end
        return bit32.bxor(arg3, 201818013)
    end
end

Crypto_PotatoMode_3078 = function(__up)
    return function()
        local r7, r12
        r7 = __up[1][1].Get()
        if r7 then
            if r7.Settings then
                r12 = Crypto_Toggle_Setting_315({ { r7.Settings }, __up[2] })
                r7 = r12("PotatoMode", 2, bit32.bxor(r12("ReduceOrbs", 1, bit32.bxor(r12("ShowOtherPets", 1, 41397139), 201818013)), 201818013))
                return
            else
                return
            end
        else
            return
        end
    end
end

Auth_Fn_3118 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r4, r6, r7, r8, r12, r14
        r2 = require
        r12 = r2(__up[1][1].ReplicatedStorage.Library.Client.FruitCmds)
        r14 = { Apple = true, Banana = true }
        r3 = true
        r14.Rainbow = r3
        r14.Orange = true
        r14.Pineapple = true
        r14.Watermelon = true
        local _pc2 = 19100075
        while _pc2 do
            if _pc2 == 19100075 then
                r2 = task.wait(3)
                if r2 then
                    _pc2 = 19100058
                else
                    break
                end
            elseif _pc2 == 19100058 then
                r3 = __up[2][1].Keys.EatingFruits
                r2 = __up[2][1].Get(r3)
                if r2 then
                    _pc2 = 19100067
                else
                    _pc2 = 19100072
                end
            elseif _pc2 == 19100067 then
                r2 = __up[3][1].Get()
                if r2 then
                    r7 = r2.Inventory
                    if r7 then
                        r7 = r2.Inventory.Fruit
                    end
                else
                    r7 = r2
                end
                r2 = type(r7)
                if r2 ~= "table" then
                    _pc2 = 19100075
                else
                    _pc2 = 19100171
                end
            elseif _pc2 == 19100072 then
                r2 = __up[2][1].CanBypass()
                if r2 then
                    _pc2 = 19100067
                else
                    _pc2 = 19100075
                end
            elseif _pc2 == 19100106 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc2 = 19100175
                else
                    _pc2 = 19100147
                end
            elseif _pc2 == 19100109 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc2 = 19100175
                else
                    _pc2 = 19100147
                end
            elseif _pc2 == 19100113 then
                if r8 <= 0 then
                    _pc2 = 19100128
                else
                    _pc2 = 19100132
                end
            elseif _pc2 == 19100116 then
                r12.Consume(r2, math.min(r7, r8))
                r6 = task.wait
                r7 = 1
                r6(r7)
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc2 = 19100175
                else
                    _pc2 = 19100147
                end
            elseif _pc2 == 19100125 then
                if r7 <= 0 then
                    _pc2 = 19100137
                else
                    _pc2 = 19100116
                end
            elseif _pc2 == 19100128 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc2 = 19100175
                else
                    _pc2 = 19100147
                end
            elseif _pc2 == 19100132 then
                r6 = r12.GetMaxConsume
                r7 = r6(r2)
                if r7 then
                    _pc2 = 19100125
                else
                    _pc2 = 19100109
                end
            elseif _pc2 == 19100137 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc2 = 19100175
                else
                    _pc2 = 19100147
                end
            elseif _pc2 == 19100139 then
                r6 = tonumber
                r7 = r3._am
                if not r7 then
                    r7 = r3.am
                    if not r7 then
                        r7 = r3.Amount
                        if not r7 then
                            r7 = 1
                        end
                    end
                end
                r8 = r6(r7)
                if r8 then
                    _pc2 = 19100113
                else
                    _pc2 = 19100106
                end
            elseif _pc2 == 19100147 then
                _pc2 = 19100075
            elseif _pc2 == 19100159 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r2, r3 = _tv1, _tv2
                    _pc2 = 19100175
                else
                    _pc2 = 19100147
                end
            elseif _pc2 == 19100166 then
                r6 = r3.id
                if r6 then
                    _pc2 = 19100173
                else
                    _pc2 = 19100159
                end
            elseif _pc2 == 19100171 then
                r2 = pairs
                r2, r3, r4 = r2(r7)
                _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r2, r3, r4)
                _pc2 = 19100159
            elseif _pc2 == 19100173 then
                if r14[r6] then
                    _pc2 = 19100139
                else
                    _pc2 = 19100159
                end
            elseif _pc2 == 19100175 then
                if r3 then
                    _pc2 = 19100166
                else
                    _pc2 = 19100159
                end
            else
                break
            end
        end
    end
end

Helper_Relic_Found_1694 = function(__up)
    return function()
        __up[1][1].Invoke("Relic_Found", __up[2][1].Id)
    end
end

Crypto_Shiny_Relics_Collected_3133 = function(__up)
    return function(arg1)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local _C5 = { nil }
        local r2, r3, r4, r6, r7, r8, r10, r11, r12, r13, r15, r16, r23, r24
        local r26, r29, r30
        r2 = bit32.bxor(367079707, 0)
        r3 = getgenv()
        local _pc = -1
        while _pc do
            if _pc == -1 then
                if r3.Config then
                    r3 = getgenv()
                    if not (r3.Config.CollectShinyRelic ~= false) then
                        return
                    end
                end
                if not arg1 then
                    return
                end
                r3 = getgenv()
                if r3.isCollectingRelics then
                    return
                end
                if arg1 ~= 1 then
                    if arg1 ~= 2 then
                        if arg1 ~= 3 then
                            if arg1 ~= 4 then
                                return
                            end
                            r8 = 182
                            r11 = 200
                        else
                            r8 = 146
                            r11 = 181
                        end
                    else
                        _C5[1] = bit32.bor(412252742, r2)
                        _C5[1] = (r2 + 54647193) ~= 421726900
                        r11 = 145
                        r8 = 89
                    end
                else
                    r8 = 1
                    r11 = 88
                end
                r4 = getgenv()
                r4.isCollectingRelics = true
                r4 = getgenv()
                r3 = true
                r4.pauseGUIUpdate = r3
                r7 = __up[1][1]()
                _C5[1] = 577
                if r7 then
                    _pc = 5100134
                else
                    _pc = 5100147
                end
            elseif _pc == 800277 then
                r3 = getgenv()
                r3.isCollectingRelics = false
                r3 = getgenv()
                _C5[1] = false
                r3.pauseGUIUpdate = _C5[1]
                return
            elseif _pc == 800330 then
                r30 = r4.DiscordID
                r29 = r30:find("<@")
                if r29 then
                    _pc = 800344
                else
                    _pc = 800352
                end
            elseif _pc == 800344 then
                r8 = r4.DiscordID
                if r8 then
                    _pc = 800405
                else
                    _pc = 800352
                end
            elseif _pc == 800352 then
                _C5[1] = r4.DiscordID .. ">"
                r8 = "<@" .. _C5[1]
                _pc = 800405
            elseif _pc == 800405 then
                r10 = r4.RankWebhookURL
                r11 = { content = r8 }
                r7 = {}
                r8 = { title = "Shiny Relics Collected!", color = 16756782 }
                r13 = DateTime.now()
                r8.timestamp = r13:ToIsoDate()
                r3 = {}
                r4 = {
                    name = "Player",
                    value = "`" .. __up[7][1].Name .. "`",
                    inline = true,
                }
                _C5[1] = bit32.bor(412252742, 46221012)
                _C5[1] = {
                    name = "Relics",
                    value = "`" .. r6 .. "`",
                    inline = true,
                }
                r6 = {}
                r15 = "World"
                r6.name = r15
                r6.value = "`" .. arg1 .. "`"
                r6.inline = true
                r3[1] = r4
                r3[2] = _C5[1]
                r3[3] = r6
                r8.fields = r3
                r7[1] = r8
                r11.embeds = r7
                __up[6][1](r10, r11)
                _pc = 800277
            elseif _pc == 5100134 then
                r3 = next(r7)
                if r3 ~= r16 then
                    _pc = 5100142
                else
                    _pc = 5100147
                end
            elseif _pc == 5100142 then
                r10 = {}
                r3 = pairs
                r3, r4, _C5[1] = r3(r7)
                _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r3, r4, _C5[1])
                _pc = 5100154
            elseif _pc == 5100147 then
                r3 = getgenv()
                r3.isCollectingRelics = false
                r3 = getgenv()
                r3.pauseGUIUpdate = false
                return
            elseif _pc == 5100154 then
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r3, r4 = _tv1, _tv2
                    _pc = 5100168
                else
                    _pc = 5100535
                end
            elseif _pc == 5100168 then
                if r8 <= r3 then
                    _pc = 5100555
                else
                    _pc = 5100154
                end
            elseif _pc == 5100179 then
                r6 = __up[2][1](r3)
                if r6 then
                    _pc = 5100154
                else
                    _pc = 5100181
                end
            elseif _pc == 5100181 then
                r6 = table.insert
                r6(r10, r4)
                local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                _tfor_var[1] = _tv1
                if _tfor_var[1] ~= nil then
                    r3, r4 = _tv1, _tv2
                    _pc = 5100168
                else
                    _pc = 5100535
                end
            elseif _pc == 5100184 then
                if r4.ParentType ~= 1 then
                    _pc = 5100154
                else
                    _pc = 5100179
                end
            elseif _pc == 5100225 then
                r23 = print
                r23("Collected", r4, "relics in world", arg1)
                if _G.Title then
                    _C5[1] = _G.Title
                    r24 = string.format("Collected %d Shiny Relics in World %d", r4, arg1)
                    _C5[1].Text = r24
                end
                task.wait(2)
                r3 = __up[5][1].Get()
                if r3 then
                    _pc = 19100295
                else
                    _pc = 19100250
                end
            elseif _pc == 5100535 then
                if not (#r10 ~= 0) then
                    r3 = getgenv()
                    _C5[1] = 412252742 ~= 412252742
                    r3.isCollectingRelics = false
                    r3 = getgenv()
                    r3.pauseGUIUpdate = false
                    return
                end
                r26 = #r10
                r6 = ipairs
                r6, r7, r8 = r6(r10)
                r4 = 0
                _tfor_fn[2], _tfor_st[2], _tfor_var[2] = __tfor_prep(r6, r7, r8)
                local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                _tfor_var[2] = _tv1
                if _tfor_var[2] ~= nil then
                    r6, r7 = _tv1, _tv2
                    while true do
                        _C5[1] = r7.Position
                        if _C5[1] then
                            r13 = _C5[1].Position
                            r11 = _C5[1].LookVector.X
                            r12 = _C5[1].LookVector.Z
                            __up[3][1](r13, math.atan2(r11, r12))
                            task.wait(0.6)
                            r10 = Helper_Relic_Found_1694({ __up[4], { r7 } })
                            _C5[1] = bit32.bxor(412252742 - 219964168, 1905680531 - 1872299821)
                            r3 = pcall(r10)
                            if r3 then
                                r4 = r4 + 1
                                r3 = getgenv()
                                r11 = getgenv().totalRelicsCollected + 1
                                r3.totalRelicsCollected = r11
                                if _G.Title then
                                    r10 = _G.Title
                                    r23 = string.format("Collecting Shiny Relics: %d/%d (World %d)", r4, r26, arg1)
                                    r10.Text = r23
                                end
                            else
                                r3 = warn
                                r10 = r7.Id
                                r3("[Relics] Failed to collect", r10)
                            end
                            r3 = task.wait
                            r3(0.6)
                            r2 = bit32.bxor(bit32.bxor(r2, 295067795), 295067795)
                        end
                        local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                        _tfor_var[2] = _tv1
                        if _tfor_var[2] ~= nil then
                            r6, r7 = _tv1, _tv2
                        else
                            break
                        end
                    end
                end
                if 0 < r4 then
                    _pc = 5100225
                else
                    _pc = 800277
                end
            elseif _pc == 5100555 then
                if r3 <= r11 then
                    _pc = 5100184
                else
                    _pc = 5100154
                end
            elseif _pc == 19100231 then
                if r4.Enable then
                    _pc = 19100440
                else
                    _pc = 800277
                end
            elseif _pc == 19100250 then
                r6 = 0
                _pc = 19100479
            elseif _pc == 19100272 then
                r3 = getgenv()
                r4 = r3.Config.Webhook
                if r4 then
                    _pc = 19100231
                else
                    _pc = 800277
                end
            elseif _pc == 19100282 then
                r6 = #r3.ShinyRelics
                if r6 then
                    _pc = 19100479
                else
                    _pc = 19100250
                end
            elseif _pc == 19100295 then
                if r3.ShinyRelics then
                    _pc = 19100282
                else
                    _pc = 19100250
                end
            elseif _pc == 19100312 then
                r3 = type(r4.DiscordID)
                _C5[1] = "string"
                r8 = ""
                if r3 ~= _C5[1] then
                    _pc = 800405
                else
                    _pc = 19100435
                end
            elseif _pc == 19100415 then
                if r4.RankWebhookURL ~= "" then
                    _pc = 19100312
                else
                    _pc = 800277
                end
            elseif _pc == 19100435 then
                r8 = ""
                if r4.DiscordID ~= "" then
                    _pc = 800330
                else
                    _pc = 800405
                end
            elseif _pc == 19100440 then
                r3 = type(r4.RankWebhookURL)
                _C5[1] = "string"
                if r3 ~= _C5[1] then
                    _pc = 800277
                else
                    _pc = 19100415
                end
            elseif _pc == 19100479 then
                r3 = getgenv()
                if r3.Config then
                    _pc = 19100272
                else
                    _pc = 800277
                end
            else
                break
            end
        end
    end
end

GetTopContainerHeight = function()
    return 0
end

EnvCheck_Fn_3165 = function(__up)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r4, r5, r6, r8, r10
        r4 = getgenv()
        if r4.Config.AutoRank.Enable then
            r4 = __up[1][1].Get()
            if r4 then
                if r4.Goals then
                    r10 = r4.Goals
                    r4 = pairs
                    r4, r5, r6 = r4(r10)
                    _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r4, r5, r6)
                    local _pc4 = 19100016
                    while _pc4 do
                        if _pc4 == 19100016 then
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r4, r5 = _tv1, _tv2
                                _pc4 = 19100011
                            else
                                return false
                            end
                        elseif _pc4 == 19100011 then
                            r10 = r5.Type
                            r8 = tonumber(r10)
                            if r8 then
                                _pc4 = 19100017
                            else
                                _pc4 = 19100016
                            end
                        elseif _pc4 == 19100017 then
                            if __up[2][1][r8] then
                                _pc4 = 19100016
                            else
                                return true
                            end
                        else
                            break
                        end
                    end
                else
                    return false
                end
            else
                return false
            end
        else
            return false
        end
    end
end

fn_3168 = function(__up)
    return function()
        return __up[1][1]
    end
end

fn_3173 = function(__up)
    return function()
        __up[1][1]()
        return __up[2][1].points
    end
end

fn_3175 = function(__up)
    return function(arg1)
        local _for_idx, _for_lim, _for_step = {}, {}, {}
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r2, r3, r9, r10, r11, r12
        if arg1 then
            r9 = pairs
            r9, r10, r11 = r9(arg1)
            _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r9, r10, r11)
            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
            _tfor_var[1] = _tv1
            if _tfor_var[1] ~= nil then
                r2, r3 = _tv1, _tv2
                local _pc3 = 19100002
                while _pc3 do
                    if _pc3 == 19100002 then
                        _for_idx[2], _for_lim[2], _for_step[2] = #__up[1][1] - (-1), 1 + 0, -1 + 0
                        _pc3 = 19100008
                    elseif _pc3 == 19100008 then
                        _for_idx[2] += _for_step[2]
                        if (if _for_step[2] <= 0 then _for_idx[2] >= _for_lim[2] else _for_idx[2] <= _for_lim[2]) then
                            r9 = _for_idx[2]
                            _pc3 = 19100012
                        else
                            _pc3 = 19100015
                        end
                    elseif _pc3 == 19100010 then
                        r10 = table.remove
                        r10(__up[1][1], r9)
                        __up[2][1][r3] = r12
                        _pc3 = 19100015
                    elseif _pc3 == 19100012 then
                        if __up[1][1][r9] ~= r3 then
                            _pc3 = 19100008
                        else
                            _pc3 = 19100010
                        end
                    elseif _pc3 == 19100015 then
                        local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                        _tfor_var[1] = _tv1
                        if _tfor_var[1] ~= nil then
                            r2, r3 = _tv1, _tv2
                            _pc3 = 19100002
                        else
                            break
                        end
                    else
                        break
                    end
                end
            end
            return
        else
            return
        end
    end
end

Loader_Fn_3189 = function(arg1, arg2, arg3)
    local r2, r3
    r2 = pcall
    r2, r3 = r2(arg2)
    if r2 then
        if r3 then
            return r3
        else
            return arg3
        end
    else
        return arg3
    end
end

updateBuffs = function()
end

Helper_Eggs_RequestPurchase_1559 = function(__up)
    return function()
        return __up[1][1].Invoke("Eggs_RequestPurchase", __up[2][1], __up[3][1])
    end
end

Crypto_Fn_2039 = function(__up)
    return function(arg1, arg2)
        local r1
        r1 = __up[1][1]
        if __up[3][1] ~= 508905734 then
            __up[3][1] = bit32.bxor(__up[3][1], 1373106575)
            if r1 then
                __up[2][1] = true
                __up[1][1] = false
                return
            else
                return
            end
        elseif r1 then
            __up[2][1] = true
            __up[1][1] = false
            return
        else
            return
        end
    end
end

Crypto_TimeTrial_3205 = function(__up)
    return function()
        local _C6 = { nil }
        local _C8 = { nil }
        local _C11 = { nil }
        local _C15 = { nil }
        local _C17 = { nil }
        local r1, r2, r3, r4, r10, r12, r13, r18
        task.wait(1)
        _C6[1] = false
        _C8[1] = false
        r10 = 0
        r2 = __up[1][1].Event
        r1 = r2.Connect
        _C11[1] = 285402757
        r3 = Crypto_Fn_2039({ _C6, _C8, _C11 })
        _C11[1] = bit32.bxor(_C11[1], 23037093 + 234367710)
        r1(r2, r3)
        r12 = r18
        local _pc = 19100226
        while _pc do
            if _pc == 19100226 then
                while true do
                    while true do
                        while true do
                            while true do
                                while true do
                                    while true do
                                        r1 = getgenv()
                                        if not r1.isCollectingRelics then
                                            break
                                        end
                                        r1 = task.wait
                                        r1(1)
                                    end
                                    if not teleportMutex then
                                        break
                                    end
                                    r1 = task.wait
                                    r1(1)
                                end
                                r1 = __up[2][1].IsInInstance("TimeTrial")
                                if not r1 then
                                    break
                                end
                                r1 = task.wait
                                r1(2)
                            end
                            r1 = __up[3][1]()
                            r2 = __up[4][1].Zones[r1]
                            if r2 then
                                break
                            end
                            r1 = task.wait
                            r2 = 1
                            r1(r2)
                        end
                        r2 = r2.ZoneNumber
                        r13 = __up[5][1](r2)
                        if r13 ~= "Tech Ciruit Egg" then
                            break
                        end
                        r3 = task.wait
                        r3(2)
                    end
                    if not (not r13) then
                        break
                    end
                    r3 = task.wait
                    r3(5)
                end
                if r12 ~= r1 then
                    r10 = 0
                    r12 = r1
                end
                r1 = __up[6][1].GetNextZone
                r1, r3 = r1()
                r4 = __up[7][1]()
                r1 = r1 == r18
                if r1 then
                    _pc = 19100222
                else
                    _pc = 19100216
                end
            elseif _pc == 19100056 then
                _C17[1] = not r3
                if _C17[1] then
                    _pc = 19100076
                else
                    _pc = 19100073
                end
            elseif _pc == 19100061 then
                _C6[1] = false
                r2 = task.wait
                r2(2)
                _pc = 19100226
            elseif _pc == 19100066 then
                if r1 <= 0 then
                    _pc = 19100061
                else
                    _pc = 19100149
                end
            elseif _pc == 19100073 then
                if _C15[1] <= 0 then
                    _pc = 19100203
                else
                    _pc = 19100161
                end
            elseif _pc == 19100076 then
                _C17[1] = r4 < r2
                if _C17[1] then
                    _pc = 19100155
                else
                    _pc = 19100073
                end
            elseif _pc == 19100082 then
                if 50 <= r10 then
                    _pc = 19100199
                else
                    _pc = 19100194
                end
            elseif _pc == 19100088 then
                _C15[1] = tonumber
                r2 = _C15[1](r2)
                if not r2 then
                    r2 = 0
                end
                r1 = r2 >= r4
                if r3 then
                    _pc = 19100172
                else
                    _pc = 19100220
                end
            elseif _pc == 19100095 then
                _C17[1] = 468459713
                r3 = pcall
                r4 = Helper_Eggs_RequestPurchase_1559({ __up[12], { r13 }, _C15 })
                _C17[1] = 21023280
                r1, r2 = r3(r4)
                if r1 then
                    _pc = 19100147
                else
                    _pc = 19100116
                end
            elseif _pc == 19100102 then
                _C6[1] = false
                r1 = task.wait
                r1(0.1)
                _pc = 19100129
            elseif _pc == 19100107 then
                r2 = task.wait
                r2(0.1)
                _pc = 19100134
            elseif _pc == 19100116 then
                _C6[1] = false
                r1 = task.wait
                r1(0.5)
                _pc = 19100129
            elseif _pc == 19100121 then
                __up[13][1] = __up[13][1] + _C15[1]
                r10 = r10 + _C15[1]
                r1 = tick()
                _pc = 19100134
            elseif _pc == 19100129 then
                _C15 = { _C15[1] }
                _pc = 19100226
            elseif _pc == 19100132 then
                _C6[1] = false
                r1 = task.wait
                r1(2)
                _pc = 19100226
            elseif _pc == 19100134 then
                if not _C8[1] then
                    _pc = 19100140
                else
                    _pc = 19100102
                end
            elseif _pc == 19100140 then
                r3 = tick()
                if r3 - r1 < 5 then
                    _pc = 19100107
                else
                    _pc = 19100102
                end
            elseif _pc == 19100147 then
                if r2 == true then
                    _pc = 19100121
                else
                    _pc = 19100116
                end
            elseif _pc == 19100149 then
                r2 = __up[11][1]()
                if r2 < _C15[1] * r1 then
                    _pc = 19100132
                else
                    _pc = 19100095
                end
            elseif _pc == 19100155 then
                _C15[1] = r4
                if _C15[1] <= 0 then
                    _pc = 19100203
                else
                    _pc = 19100161
                end
            elseif _pc == 19100161 then
                _C6[1] = true
                _C8[1] = false
                r1 = __up[10][1](r13)
                if r1 then
                    _pc = 19100066
                else
                    _pc = 19100061
                end
            elseif _pc == 19100172 then
                r2 = r3.ZoneNumber
                r3 = __up[8][1](r2)
                if r3 then
                    _pc = 19100194
                else
                    _pc = 19100220
                end
            elseif _pc == 19100194 then
                r2 = __up[9][1]()
                if not r2 then
                    r2 = 1
                end
                r4 = 20 - r10
                _C15[1] = r2
                _C17[1] = not r1
                if r1 then
                    _pc = 19100073
                else
                    _pc = 19100056
                end
            elseif _pc == 19100199 then
                r2 = task.wait
                r2(2)
                _pc = 19100226
            elseif _pc == 19100203 then
                r1 = task.wait
                r1(2)
                _pc = 19100226
            elseif _pc == 19100216 then
                r1 = r4 ~= r18
                if r1 then
                    _pc = 19100088
                else
                    _pc = 19100222
                end
            elseif _pc == 19100220 then
                r3 = false
                if r1 then
                    _pc = 19100194
                else
                    _pc = 19100082
                end
            elseif _pc == 19100222 then
                if r3 then
                    _pc = 19100172
                else
                    _pc = 19100220
                end
            else
                break
            end
        end
    end
end

startGlowAnimationTask = function()
    return
end

fn_3209 = function(__up)
    return function()
        local r4, r6
        while true do
            r4 = __up[1][1]()
            if r4 then
                break
            end
            r6 = 3
            task.wait(r6)
            r4 = true
            __up[2][1](r4)
        end
        while true do
            __up[2][1](false)
            r4 = task.wait
            r4(12)
        end
    end
end

Helper_no_breakables_3237 = function(__up)
    return function(arg1, arg2, arg3)
        local r2, r3, r4, r13, r15
        if arg2 then
            if arg3 then
            else
                arg3 = 35
            end
        else
            arg2 = 300
            if arg3 then
            else
                arg3 = 35
            end
        end
        r2 = tick()
        r3 = r13
        local _pc = 19100032
        while _pc do
            if _pc == 19100032 then
                r4 = arg1()
                if r4 then
                    _pc = 800020
                    break
                else
                    _pc = 19100040
                end
            elseif _pc == 19100018 then
                if r3 then
                    _pc = 19100049
                else
                    _pc = 19100055
                end
            elseif _pc == 19100021 then
                r3 = r15
                _pc = 19100045
            elseif _pc == 19100026 then
                r4 = __up[1][1]()
                if r4 ~= 0 then
                    _pc = 19100021
                else
                    _pc = 19100018
                end
            elseif _pc == 19100040 then
                r4 = tick()
                if arg2 <= r4 - r2 then
                    _pc = 19100030
                    break
                else
                    _pc = 19100026
                end
            elseif _pc == 19100045 then
                r4 = task.wait
                r4(0.25)
                _pc = 19100032
            elseif _pc == 19100049 then
                r4 = tick()
                if arg3 <= r4 - r3 then
                    _pc = 19100034
                    break
                else
                    _pc = 19100045
                end
            elseif _pc == 19100055 then
                r4 = tick
                r3 = r4()
                _pc = 19100045
            else
                break
            end
        end
        if _pc == 19100034 then
            return false, "no_breakables"
        elseif _pc == 19100030 then
            return false, "overall"
        elseif _pc == 800020 then
            return true, "ended"
        end
    end
end

fn_3246 = function(__up)
    return function()
        local r1, r3, r5, r7
        local _pc = 22000037
        while _pc do
            if _pc == 22000037 then
                r1 = task.wait(1)
                if r1 then
                    _pc = 22000044
                else
                    break
                end
            elseif _pc == 22000004 then
                r7 = lastValidGPM
                gemsPerMin = r7
                _pc = 22000037
            elseif _pc == 22000011 then
                r7 = lastValidGPM
                gemsPerMin = r7
                if 60 <= r5 then
                    _pc = 22000031
                else
                    _pc = 22000037
                end
            elseif _pc == 22000015 then
                r7 = (r1 - __up[3][1]) * (60 / r5)
                if 0 <= r7 then
                    _pc = 22000023
                else
                    _pc = 22000011
                end
            elseif _pc == 22000023 then
                gemsPerMin = r7
                lastValidGPM = r7
                if 60 <= r5 then
                    _pc = 22000031
                else
                    _pc = 22000037
                end
            elseif _pc == 22000031 then
                __up[3][1] = r1
                __up[2][1] = r3
                _pc = 22000037
            elseif _pc == 22000044 then
                r1 = __up[1][1]()
                r3 = tick()
                r5 = r3 - __up[2][1]
                if r5 < 5 then
                    _pc = 22000004
                else
                    _pc = 22000015
                end
            else
                break
            end
        end
    end
end

ApplyBillboards = function()
    return
end

fn_3271 = function(__up)
    return function(arg1)
        local _for_idx, _for_lim, _for_step = {}, {}, {}
        local r2, r3, r34
        r2 = __up[1][1].GetMaximumEggNumber
        r3 = r2()
        _for_idx[1], _for_lim[1], _for_step[1] = 1 - 1, r3 + 0, 1 + 0
        local _pc = 5100034
        while _pc do
            if _pc == 5100034 then
                _for_idx[1] += _for_step[1]
                if (if _for_step[1] <= 0 then _for_idx[1] >= _for_lim[1] else _for_idx[1] <= _for_lim[1]) then
                    r2 = _for_idx[1]
                    _pc = 5100029
                else
                    return r34
                end
            elseif _pc == 5100026 then
                if r2.zoneNumber ~= arg1 then
                    _pc = 5100034
                else
                    return r2._id
                end
            elseif _pc == 5100029 then
                r3 = __up[1][1].GetByNumber
                r2 = r3(r2)
                if r2 then
                    _pc = 5100026
                else
                    _pc = 5100034
                end
            else
                break
            end
        end
    end
end

Play_2 = function()
    return
end

initParticleLoop = function()
    return
end

fn_3338 = function(__up)
    return function()
        local r3
        r3 = __up[1][1].Get()
        if r3 then
            if r3.Mastery then
                if r3.Mastery.Enchants then
                    return require(__up[2][1].Library.Types.Mastery).XPToLevel(r3.Mastery.Enchants)
                else
                    return 1
                end
            else
                return 1
            end
        else
            return 1
        end
    end
end

Helper_ReplicatedStorage_3348 = function(__up)
    return function()
        local r3
        r3 = __up[1][1]
        return getconstant(getproto(getsenv(r3.GetService(r3, "ReplicatedStorage").Library.Client.BreakableFrontend).checkBreakableClick, 1), 2)
    end
end

fn_3350 = function(__up)
    return function(arg1)
        local r2, r4
        if not __up[1][1][arg1] then
            r2 = {}
            r4 = {}
            r2.queue = r4
            r2.workerRunning = false
            __up[1][1][arg1] = r2
        end
        return __up[1][1][arg1]
    end
end

EnvCheck_Upgrades_Purchase_3355 = function(__up)
    return function(arg1)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local r1, r2, r3, r4, r5, r8, r9, r10, r11, r13, r15, r16, r18, r20, r21
        r1 = getgenv()
        if r1.Config.BuyUpgrades then
            r1 = getgenv()
            if r1.Config.BuyUpgrades.Enabled then
                if arg1 then
                    r15 = require(__up[1][1].Library.Directory.Upgrades)
                    require(__up[1][1].Library.Client.UpgradeCmds)
                    r1 = require(__up[1][1].Library.Client.Save)
                    r2 = tonumber
                    r3 = getgenv().Config.BuyUpgrades.MaxCosts
                    r16 = r2(r3)
                    if not r16 then
                        r16 = 1000000
                    end
                    r1 = r1.Get()
                    r18 = r1.UpgradesOwned
                    if not r18 then
                        r18 = {}
                    end
                    r1 = ipairs
                    r1, r2, r3 = r1(__up[2][1])
                    _tfor_fn[1], _tfor_st[1], _tfor_var[1] = __tfor_prep(r1, r2, r3)
                    local _pc4 = 800141
                    while _pc4 do
                        if _pc4 == 800141 then
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r1, r2 = _tv1, _tv2
                                _pc4 = 800054
                            else
                                break
                            end
                        elseif _pc4 == 800051 then
                            r13 = r2.id
                            r20 = r2.tier
                            r4 = r15[r13]
                            if r4 then
                                _pc4 = 800132
                            else
                                _pc4 = 800141
                            end
                        elseif _pc4 == 800054 then
                            if r2.zoneId ~= arg1 then
                                _pc4 = 800141
                            else
                                _pc4 = 800051
                            end
                        elseif _pc4 == 800061 then
                            r5 = r18[r13]
                            if not r5 then
                                r5 = {}
                            end
                            r21 = false
                            r8 = ipairs
                            r8, r9, r10 = r8(r5)
                            _tfor_fn[2], _tfor_st[2], _tfor_var[2] = __tfor_prep(r8, r9, r10)
                            _pc4 = 800065
                        elseif _pc4 == 800065 then
                            local _tv1, _tv2 = _tfor_fn[2](_tfor_st[2], _tfor_var[2])
                            _tfor_var[2] = _tv1
                            if _tfor_var[2] ~= nil then
                                r8, r9 = _tv1, _tv2
                                _pc4 = 800113
                            else
                                _pc4 = 800108
                            end
                        elseif _pc4 == 800072 then
                            if r16 < r11 then
                                _pc4 = 800110
                            else
                                _pc4 = 800097
                            end
                        elseif _pc4 == 800074 then
                            r9 = "Upgrades_Purchase"
                            r8 = __up[4][1].Invoke(r9, r13, arg1)
                            if r8 then
                                _pc4 = 800083
                            else
                                _pc4 = 800105
                            end
                        elseif _pc4 == 800081 then
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r1, r2 = _tv1, _tv2
                                _pc4 = 800054
                            else
                                break
                            end
                        elseif _pc4 == 800083 then
                            r5 = "Purchased " .. r13 .. " tier " .. r20
                            print(r5)
                            __up[5][1]("Purchased " .. r13 .. " tier " .. r20, 1)
                            r4 = task.wait
                            r4(0.5)
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r1, r2 = _tv1, _tv2
                                _pc4 = 800054
                            else
                                break
                            end
                        elseif _pc4 == 800097 then
                            r4 = __up[3][1]()
                            if r4 < r11 then
                                _pc4 = 800081
                            else
                                _pc4 = 800074
                            end
                        elseif _pc4 == 800102 then
                            r21 = true
                            _pc4 = 800108
                        elseif _pc4 == 800105 then
                            r4 = print
                            r4("Purchase Upgrade error")
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r1, r2 = _tv1, _tv2
                                _pc4 = 800054
                            else
                                break
                            end
                        elseif _pc4 == 800108 then
                            if r21 then
                                _pc4 = 800141
                            else
                                _pc4 = 800072
                            end
                        elseif _pc4 == 800110 then
                            local _tv1, _tv2 = _tfor_fn[1](_tfor_st[1], _tfor_var[1])
                            _tfor_var[1] = _tv1
                            if _tfor_var[1] ~= nil then
                                r1, r2 = _tv1, _tv2
                                _pc4 = 800054
                            else
                                break
                            end
                        elseif _pc4 == 800113 then
                            if r9 ~= r20 then
                                _pc4 = 800065
                            else
                                _pc4 = 800102
                            end
                        elseif _pc4 == 800120 then
                            r11 = r4.TierCosts[r20]
                            if r11 then
                                _pc4 = 800061
                            else
                                _pc4 = 800141
                            end
                        elseif _pc4 == 800132 then
                            if r4.TierCosts then
                                _pc4 = 800120
                            else
                                _pc4 = 800141
                            end
                        else
                            break
                        end
                    end
                    return
                else
                    return
                end
            else
                return
            end
        else
            return
        end
    end
end

fn_3359 = function(__up)
    return function()
        __up[1][1]()
        __up[2][1].Lighting:ClearAllChildren()
    end
end

Main = function(...)
    local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
    local _for_idx, _for_lim, _for_step = {}, {}, {}
    local _R = {}
    local _C = {}
    _C[6] = {nil}
    _C[7] = {nil}
    _C[8] = {nil}
    _C[9] = {nil}
    _C[10] = {nil}
    _C[11] = {nil}
    _C[12] = {nil}
    _C[14] = {nil}
    _C[15] = {nil}
    _C[16] = {nil}
    _C[19] = {nil}
    _C[24] = {nil}
    _C[25] = {nil}
    _C[26] = {nil}
    _C[41] = {nil}
    _C[43] = {nil}
    _C[44] = {nil}
    _C[45] = {nil}
    _C[48] = {nil}
    _C[53] = {nil}
    _C[55] = {nil}
    _C[56] = {nil}
    _C[66] = {nil}
    _C[67] = {nil}
    _C[69] = {nil}
    _C[74] = {nil}
    _C[78] = {nil}
    _C[100] = {nil}
    _C[102] = {nil}
    _C[111] = {nil}
    _C[146] = {nil}
    _C[149] = {nil}
    _C[150] = {nil}
    _C[155] = {nil}
    _C[160] = {nil}
    _C[163] = {nil}
    _C[172] = {nil}
    _C[176] = {nil}
    _C[178] = {nil}
    _C[185] = {nil}
    _C[193] = {nil}
    _C[194] = {nil}
    _C[198] = {nil}
    _C[199] = {nil}
    _C[200] = {nil}
    _C[202] = {nil}
    _R[3] = 1
    local _pc = 5109222
    while _pc do
        if _pc == 5109222 then
            _C[6][1] = print
            _C[6][1]("Config loaded")
            while true do
                _C[6][1] = task.wait
                _C[6][1]()
                _C[8][1] = game
                _C[6][1] = _C[8][1]:IsLoaded()
                if _C[6][1] then
                    break
                end
            end
            while true do
                _C[6][1] = task.wait
                _C[6][1]()
                _C[6][1] = game.Players.LocalPlayer.Character
                if _C[6][1] then
                    break
                end
            end
            while true do
                _C[6][1] = task.wait
                _C[6][1]()
                _C[6][1] = game:GetService("Players").LocalPlayer
                _R[137] = _C[6][1].PlayerGui
                _C[6][1] = _R[137].FindFirstChild
                _R[138] = "__INTRO"
                _R[136] = _C[6][1](_R[137], _R[138])
                if not _R[136] then
                    break
                end
            end
            _C[6][1] = getgenv()
            _C[6][1] = _C[6][1].Config
            _C[7][1] = not _C[6][1]
            if _C[6][1] then
                _pc = 5109627
            else
                _pc = 5110445
            end
        elseif _pc == 801638 then
            _R[64] = fn_1646({ { _R[170] } })
            _R[65] = Helper_Open_failed_1496({ { _C[7][1] }, { _R[64] }, { _R[169] } })
            _C[6][1] = task.spawn
            _C[9][1] = EnvCheck_MysteryStore_1117({ { _R[115] }, { _R[171] }, { _C[7][1] }, { _R[64] }, { _R[65] } })
            _C[6][1](_C[9][1])
            _C[6][1] = task.spawn
            _C[9][1] = bit32.bxor(3398462008, 3583314939)
            _C[66][1] = _C[9][1]
            _C[9][1] = Crypto_Mastery_Potions_2486({ { _R[141] }, { _R[115] }, { _R[120] }, { _R[114] } })
            _C[10][1] = bit32.band(3398462008, _R[3])
            _C[66][1] = bit32.bxor(_C[66][1], bit32.bxor(_R[3], 315829615))
            _C[6][1](_C[9][1])
            _C[6][1] = task.spawn
            _C[9][1] = Helper_Consume_1021({ { _R[115] }, { _R[113] }, { _R[121] }, { _R[114] } })
            _C[6][1](_C[9][1])
            _C[6][1] = task.spawn
            _C[9][1] = Auth_Fn_3118({ { _R[99] }, { _R[145] }, { _R[115] } })
            _C[6][1](_C[9][1])
            _C[6][1] = task.spawn
            _C[9][1] = Crypto_ReplicatedStorage_2938({ { _R[99] }, { _R[113] }, { _R[115] }, { _R[114] } })
            _C[6][1](_C[9][1])
            _C[6][1] = task.spawn
            _C[9][1] = Helper_ReplicatedStorage_2161({ { _R[99] }, { _R[115] }, { _R[127] }, { _R[114] } })
            _C[172][1] = bit32.bxor(3398462008 - 2987135703, bit32.bxor(8415768, 521517851))
            _C[6][1](_C[9][1])
            _R[173] = {}
            _R[174] = {}
            _C[6][1] = getgenv()
            _C[6][1].BreakableFrontendENV = getsenv(_R[142].Client.BreakableFrontend)
            _R[204] = _C[146][1]
            _R[203] = _R[204].WaitForChild
            _C[6][1] = _R[203]
            _R[203] = _R[203](_R[204], "Breakables")
            _R[203].Parent = _R[144]
            _C[6][1] = BreakableFrontendENV
            _C[146][1] = bit32.bxor(8415768, 420330964)
            _C[10][1] = Helper_Breakables_987({ { _R[144] } })
            _C[11][1] = bit32.bxor(_C[146][1], bit32.bxor(_R[3], 161545584))
            _C[146][1] = _C[11][1]
            _C[6][1].GetBreakableFolder = _C[10][1]
            _C[6][1] = print
            _C[6][1]("Fast Farm Starting...")
            _C[6][1] = getgenv()
            _C[6][1].BreakableFolder = _R[144].Breakables
            _R[175] = EnvCheck_TimeTrial_1725({ { _R[94] }, { _R[32] } })
            _C[6][1] = _R[114].Fired("Pets_LocalPetsUpdated")
            _C[10][1] = _C[6][1]
            _C[9][1] = _C[10][1].Connect
            _C[6][1] = fn_1860({ { _R[174] }, { _R[173] } })
            _C[9][1](_C[10][1], _C[6][1])
            _C[9][1] = 3398462008
            _C[6][1] = bit32.bxor(_C[9][1], 8415768)
            _C[6][1] = _R[114].Fired("Pets_LocalPetsUnequipped")
            _C[10][1] = _C[6][1]
            _C[9][1] = _C[10][1].Connect
            _C[6][1] = fn_3175({ { _R[173] }, { _R[174] } })
            _C[9][1](_C[10][1], _C[6][1])
            _C[6][1] = hookfunction
            _C[9][1] = _R[124].CalculateSpeedMultiplier
            _C[6][1](_C[9][1], fn_2198)
            _C[6][1] = bit32.bxor(8415768, 507527022)
            _C[176][1] = _C[6][1]
            _R[177] = Crypto_Fn_2941({ { _R[173] }, { _R[122] }, { _R[174] }, { _R[175] }, { _R[114] }, { _R[13] }, _C[176] })
            _C[178][1] = 0
            _C[9][1] = bit32.bxor(_R[3], 306817708)
            _C[9][1] = bit32.bxor(_C[176][1], _C[9][1])
            _C[176][1] = _C[9][1]
            _C[10][1] = _R[138].Heartbeat
            _C[9][1] = _C[10][1].Connect
            _C[6][1] = Loader_Fn_2905({ _C[178], { _R[177] } })
            _C[9][1](_C[10][1], _C[6][1])
            _C[6][1] = 8415768 ~= 8415768
            _R[179] = {
                points = 0,
                goalIndex = 0,
                runsUsed = 0,
            }
            _C[9][1] = 0
            _R[179].lastUpdate = _C[9][1]
            _R[180] = EnvCheck_Fn_227({ { _R[179] }, { _R[115] } })
            _R[181] = fn_3173({ { _R[180] }, { _R[179] } })
            _R[182] = fn_1345({ { _R[180] }, { _R[179] } })
            _R[184] = fn_1165({ { fn_1399({ { _R[180] }, { _R[179] } }) } })
            _C[6][1] = bit32.bor(8415768 - 4148228032, 0)
            _C[185][1] = _C[6][1]
            _R[186] = Helper_Breakables_1124({ { _R[144] } })
            _C[6][1] = bit32.bxor(_R[3], 90646266)
            _C[6][1] = bit32.bxor(_C[185][1], _C[6][1])
            _C[185][1] = _C[6][1]
            _R[188] = Loader_Fn_274({ { _R[258] } })
            _R[190] = Crypto_Instancing_FireCustomFro_1109({ { _R[258] }, { _R[188] }, { _R[151] }, { _R[143] }, { Helper_no_breakables_3237({ { _R[186] } }) }, { Loader_Fn_2081({ { _R[258] } }) } })
            _R[191] = Crypto_TimeTrials_OpenChest_2334({ { _R[151] }, { _R[181] }, { _R[114] }, { _R[179] }, { _R[39] } })
            _C[193][1] = false
            _C[194][1] = false
            _R[195] = Crypto_Fn_205({ _C[193], { _R[184] }, { _R[181] }, _C[194], { _R[39] }, { _R[182] }, { _R[190] }, { Crypto_Time_Trial_Session_Compl_2970({ { _R[181] }, { _R[113] }, { _R[108] } }) }, { _R[191] } })
            _C[6][1] = bit32.bxor(8415768, 4294967295)
            _C[6][1] = task.spawn
            _C[9][1] = EnvCheck_Fn_1002({ { _R[115] }, { _R[130] }, _C[193], { _R[184] }, { _R[195] }, { _R[181] }, { _R[191] } })
            _C[6][1](_C[9][1])
            _C[6][1] = getgenv()
            _C[6][1] = _C[6][1].Config.ConsumeFlag[1]
            if not _C[6][1] then
                _C[6][1] = "Fortune Flag"
            end
            FLAG_NAME = _C[6][1]
            _C[6][1] = false
            _C[9][1] = false
            _C[10][1] = {
                [33] = true,
                [34] = true,
                [4] = true,
                [40] = true,
                [5] = true,
                [41] = true,
                [15] = true,
                [14] = true,
                [13] = true,
                [12] = true,
            }
            _C[11][1] = Helper_Misc_3042({ { _R[115] } })
            _C[12][1] = fn_820({ { _R[130] }, { _R[113] }, { _R[35] }, { _R[257] } })
            _C[14][1] = fn_707({ { _R[115] } })
            _C[15][1] = fn_838({ { _C[14][1] }, { _C[12][1] } })
            _C[16][1] = fn_3030({ { _C[14][1] }, { _C[12][1] } })
            _R[17] = fn_1690({ { _R[115] } })
            _R[18] = fn_230({ { _R[115] }, { _R[141] } })
            _C[67][1] = bit32.bxor(_R[3], 347152556)
            _R[68] = fn_211({ { _R[115] }, { _R[141] } })
            _C[69][1] = {
                ["Treasure Hunter"] = true,
                ["Tap Power"] = true,
                ["Strong Pets"] = true,
                Walkspeed = true,
                Magnet = true,
                ["Lucky Eggs"] = true,
                Diamonds = true,
                Criticals = true,
                Coins = true,
            }
            ALLOWED_ENCHANT_IDS = _C[69][1]
            _C[69][1] = { Diamonds = true, Damage = true }
            _C[67][1] = bit32.bxor(_C[67][1], 0 + 169572361)
            _C[69][1]["Treasure Hunter"] = true
            _C[69][1].Lucky = true
            _C[69][1].Walkspeed = true
            _C[69][1].Coins = true
            ALLOWED_POTION_IDS = _C[69][1]
            _C[69][1] = bit32.bxor(_R[3], 441265308)
            _R[70] = fn_1170({ { _R[68] }, { _R[115] } })
            _R[71] = Helper_Diamonds_3049({ { _R[132] } })
            _R[72] = fn_1068({ { _R[18] }, { _R[115] } })
            _C[74][1] = bit32.bor(0 - 4215514751, 0)
            _R[75] = fn_2733({ { _R[18] }, { _R[115] }, _C[74] })
            _R[76] = fn_670({ { _R[68] }, { _R[115] } })
            _R[77] = Helper_Enchants_2116({ { _R[125] } })
            _C[78][1] = bit32.bor(0 - 3862397571, 0)
            _R[79] = Helper_Potions_1580({ { _R[125] } })
            _R[80] = {
                [31] = true,
                [32] = true,
                [33] = true,
                [37] = true,
                [38] = true,
                [43] = true,
                [44] = true,
            }
            _C[74][1] = bit32.bxor(_C[74][1], 4286551527 - 4093493186)
            _R[80][66] = true
            _R[80][67] = true
            _R[80][68] = true
            _R[80][69] = true
            _R[80][70] = true
            _C[78][1] = bit32.bxor(_C[78][1], bit32.bor(4286551527 + 75159678, 0))
            _R[80][71] = true
            _R[82] = fn_2361({ { _R[80] }, { fn_1910({ { _R[42] }, { _R[94] }, { _R[130] }, { _R[113] } }) } })
            _C[69][1] = bit32.bxor(_C[69][1], bit32.bor(0 - 3803263230, 0))
            _R[83] = Helper_Comet_2626({ { _R[82] }, { _R[148] }, { _R[159] }, { _R[75] }, { _R[76] }, { _R[70] }, { _R[72] }, { _R[115] }, { _R[17] }, { _C[16][1] }, { _C[15][1] } })
            _R[196] = {}
            _R[84] = {}
            _R[196][12] = Crypto_Doing_Quest_Type_12_2583({ _C[9], { _R[76] }, { _R[115] }, { _R[79] }, { _R[71] }, { _R[156] }, { _R[94] }, { _R[47] }, { _R[114] } })
            _R[196][13] = Crypto_Doing_Quest_Type_13_929({ _C[6], { _R[75] }, { _R[115] }, { _R[77] }, { _R[71] }, { _R[156] }, { _R[47] }, { _R[114] } })
            _R[196][14] = Crypto_Doing_Quest_Type_14_1166({ _C[9], { _R[70] }, { _R[115] }, { _R[79] }, { _R[71] }, { _R[156] }, { _R[47] }, { _R[114] } })
            _R[196][15] = Crypto_Doing_Quest_Type_15_1933({ _C[6], { _R[72] }, { _R[115] }, { _R[77] }, { _R[71] }, { _R[156] }, { _R[47] }, { _R[114] } })
            _C[198][1] = bit32.bxor(_R[3], 362884458)
            _C[199][1] = Helper_Basic_Coin_Jar_1110({ { _R[82] }, { _R[148] }, { _C[11][1] }, { _R[114] } })
            _C[200][1] = bit32.bor(0 - 3884331605, 0)
            _C[200][1] = bit32.bxor(_C[198][1], _C[200][1])
            _C[198][1] = _C[200][1]
            _R[196][31] = _C[199][1]
            _R[196][37] = Helper_Basic_Coin_Jar_2390({ { _R[82] }, { _R[148] }, { _C[11][1] }, { _R[114] } })
            _R[196][34] = Helper_Potions_Consume_1174({ { _R[17] }, { _R[114] } })
            _R[196][32] = Helper_Comet_1457({ { _R[82] }, { _R[148] }, { _C[11][1] }, { _R[114] } })
            _R[196][38] = Helper_Comet_1639({ { _R[82] }, { _R[148] }, { _C[11][1] }, { _R[114] } })
            _C[199][1] = bit32.bxor(_R[3], 237248549)
            _C[200][1] = Helper_FlexibleFlags_Consume_1758({ { _R[82] }, { _R[115] }, { _R[114] } })
            _C[199][1] = bit32.bxor(_C[199][1], bit32.bor(0 - 4197709432, 0))
            _R[196][33] = _C[200][1]
            _C[202][1] = 0
            _R[196][43] = Helper_Mini_Pinata_798({ { _R[82] }, { _R[148] }, { _C[11][1] }, { _R[114] } })
            _R[196][66] = Helper_Mini_Pinata_1245({ { _R[82] }, { _R[148] }, { _C[11][1] }, { _R[114] } })
            _R[196][44] = Helper_Mini_Lucky_Block_1818({ { _R[82] }, { _R[148] }, { _C[11][1] }, { _R[114] } })
            _R[196][67] = Helper_Mini_Lucky_Block_1370({ { _R[82] }, { _R[148] }, { _C[11][1] }, { _R[114] } })
            _R[196][68] = Helper_Basic_Coin_Jar_1782({ { _R[82] }, { _R[148] }, { _C[11][1] }, { _R[114] } })
            _R[196][69] = Helper_Comet_2791({ { _R[82] }, { _R[148] }, { _C[11][1] }, { _R[114] } })
            _C[200][1] = bit32.bxor(_R[3], 414822371)
            _R[201] = Helper_Mini_Pinata_345({ { _R[82] }, { _R[148] }, { _C[11][1] }, { _R[114] } })
            _C[202][1] = bit32.bor(0 - 4113440319, 0)
            _C[202][1] = bit32.bxor(_C[200][1], _C[202][1])
            _C[200][1] = _C[202][1]
            _R[196][70] = _R[201]
            _R[196][71] = Helper_Mini_Lucky_Block_236({ { _R[82] }, { _R[148] }, { _C[11][1] }, { _R[114] } })
            _R[196][4] = Helper_Doing_Quest_Type_4_2964({ { _C[16][1] }, { _R[156] }, { _R[47] }, { _R[114] } })
            _R[196][40] = Helper_Doing_Quest_Type_40_269({ { _C[16][1] }, { _R[156] }, { _R[47] }, { _R[114] } })
            _R[196][5] = Helper_Doing_Quest_Type_5_1923({ { _C[15][1] }, { _R[156] }, { _R[47] }, { _R[114] } })
            _R[196][41] = Helper_Doing_Quest_Type_41_2766({ { _C[15][1] }, { _R[156] }, { _R[47] }, { _R[114] } })
            _R[196][42] = Helper_Doing_Quest_Type_42_2165({ { _R[130] }, { _R[156] }, { _R[151] }, { _R[38] }, { _R[115] } })
            task.spawn(EnvCheck_Fn_2800({ { _R[115] }, { _R[84] } }))
            _R[201] = EnvCheck_Party_Box_1915({ { EnvCheck_Fn_3165({ { _R[115] }, { _C[10][1] } }) }, { _R[115] }, { _R[141] } })
            _C[202][1] = {}
            task.spawn(Crypto_Fn_2219({ { _R[115] }, { _C[10][1] }, { _R[196] }, { _R[83] }, { _C[202][1] } }))
            task.spawn(EnvCheck_Fn_138({ { _R[201] }, { _R[115] }, { _C[10][1] }, { _R[196] }, { _R[83] } }))
            _C[6] = { _C[6][1] }
            _C[9] = { _C[9][1] }
            _C[74] = { _C[74][1] }
            _C[198] = { _C[198][1] }
            _C[199] = { _C[199][1] }
            _C[200] = { _C[200][1] }
            _C[202] = { _C[202][1] }
            setthreadidentity(8)
            _C[6][1] = Instance.new("ScreenGui")
            ScreenGui = _C[6][1]
            _R[998] = ScreenGui
            _R[998].Name = "GUI"
            _C[6][1] = ScreenGui
            _C[6][1].ResetOnSpawn = false
            _C[6][1] = ScreenGui
            _C[6][1].IgnoreGuiInset = true
            _C[9][1] = ScreenGui
            _R[204] = _R[99]
            _R[203] = _R[204].GetService
            _C[6][1] = _R[203]
            _C[9][1].Parent = _R[203](_R[204], "CoreGui")
            _C[6][1] = Instance.new("Frame")
            Frame = _C[6][1]
            _C[9][1] = Frame
            _C[9][1].Size = UDim2.new(1, 0, 1, 0)
            _C[14][1] = Frame
            _C[14][1].BackgroundColor3 = Color3.fromRGB(10, 10, 10)
            _R[998] = Frame
            _R[998].BorderSizePixel = 0
            _R[998] = Frame
            _R[998].ZIndex = 100000
            _C[6][1] = Frame
            _C[6][1].Parent = ScreenGui
            _C[6][1] = Instance.new("Frame")
            Center = _C[6][1]
            _C[9][1] = Center
            _C[9][1].Size = UDim2.new(0, 800, 0, 600)
            _C[6][1] = bit32.bxor(0, _R[3])
            _C[12][1] = Center
            _C[12][1].AnchorPoint = Vector2.new(0.5, 0.5)
            _C[9][1] = Center
            _C[9][1].Position = UDim2.new(0.5, 0, 0.5, 0)
            _R[998] = Center
            _R[998].BackgroundTransparency = 1
            _R[998] = Center
            _R[998].ZIndex = 100001
            _C[6][1] = Center
            _C[6][1].Parent = ScreenGui
            _C[6][1] = Instance.new("UIListLayout")
            layout = _C[6][1]
            _C[6][1] = layout
            _C[6][1].SortOrder = Enum.SortOrder.LayoutOrder
            _C[6][1] = layout
            _C[6][1].HorizontalAlignment = Enum.HorizontalAlignment.Center
            _C[6][1] = layout
            _C[6][1].VerticalAlignment = Enum.VerticalAlignment.Center
            _C[12][1] = layout
            _C[12][1].Padding = UDim.new(0, 3)
            _C[6][1] = layout
            _C[6][1].Parent = Center
            _C[6][1] = Helper_TextLabel_2561
            _C[202][1] = _C[6][1](91602985, "Hatching: ??? Egg", 40)
            Title = _C[202][1]
            _R[998] = Title
            _R[998].LayoutOrder = 1
            _C[9][1] = bit32.bor(4286551527 + _R[3], 0)
            _C[9][1] = _G
            _C[9][1].Title = Title
            _C[9][1] = Instance.new("Frame")
            Line1 = _C[9][1]
            _C[10][1] = Line1
            _R[18] = 3
            _C[10][1].Size = UDim2.new(0.9, 0, 0, _R[18])
            _C[15][1] = Line1
            _C[15][1].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _R[998] = Line1
            _R[998].BorderSizePixel = 0
            _R[998] = Line1
            _R[998].LayoutOrder = 2
            _R[998] = Line1
            _R[998].ZIndex = 100002
            _C[9][1] = Line1
            _C[9][1].Parent = Center
            _C[9][1] = 4125213316 // 4133629085
            _C[202][1] = _C[6][1](91602985, "00:00", 36)
            Timer = _C[202][1]
            _R[998] = Timer
            _R[998].LayoutOrder = 3
            _C[9][1] = Line1:Clone()
            Line2 = _C[9][1]
            _R[998] = Line2
            _R[998].LayoutOrder = 4
            _C[9][1] = Line2
            _C[9][1].Parent = Center
            _C[202][1] = _C[6][1](91602985, "Coins: 0 | Gems: 0 | Gems/Min: 0", 28)
            Resources = _C[202][1]
            _R[998] = Resources
            _R[998].LayoutOrder = 5
            _R[205] = 28
            _C[202][1] = _C[6][1](91602985, "Rank: 1 | Stars: 0/0", _R[205])
            RankLine = _C[202][1]
            _R[998] = RankLine
            _R[998].LayoutOrder = 6
            _C[202][1] = _C[6][1](91602985, "Hatched Eggs: 0 (+1)", 30)
            HatchInfo = _C[202][1]
            _C[9][1] = HatchInfo
            _C[9][1].LayoutOrder = 7
            _C[202][1] = _C[6][1](91602985, "Made By Eblans | gg/eblans", 26)
            Footer = _C[202][1]
            _C[15][1] = Footer
            _C[15][1].TextColor3 = Color3.fromRGB(180, 180, 180)
            _C[9][1] = Footer
            _C[9][1].LayoutOrder = 8
            _C[202][1] = _C[6][1](91602985, "Quests: none", 30)
            QuestLabel = _C[202][1]
            _R[998] = QuestLabel
            _R[998].LayoutOrder = 9
            _C[14][1] = QuestLabel
            _C[14][1].TextColor3 = Color3.fromRGB(180, 180, 180)
            task.spawn(fn_569({ { os.clock() }, { fn_2453 } }))
            _C[198][1] = tick()
            _C[199][1] = _R[20]()
            _C[9][1] = table.pack(os.clock())
            _C[200][1] = math.ceil(table.unpack(_C[9][1], 1, _C[9][1].n))
            task.spawn(fn_3246({ { _R[20] }, _C[198], _C[199] }))
            _C[6][1] = bit32.bor(_R[3] + 496115864, 0)
            _C[9][1] = EnvCheck_Quests_none_768({ _C[200], { _R[27] }, { _R[265] }, { _R[20] }, { _R[115] }, { _R[32] }, { _R[127] }, { _R[116] }, _C[193], { _R[258] }, { _R[184] }, { _R[181] }, { _R[182] }, { EnvCheck_Hatching_1049({ { _R[32] }, { _R[127] }, { _R[35] } }) }, { _R[274] }, _C[111] })
            task.spawn(_C[9][1])
            _R[204] = _R[99]
            _R[203] = _R[204].GetService
            _C[6][1] = _R[203]
            _R[203] = _R[203](_R[204], "UserInputService")
            _C[202][1] = true
            _R[203].InputBegan:Connect(Auth_CoreGui_1905({ _C[202], { _R[99] } }))
            setthreadidentity(8)
            _C[6][1] = Instance.new("ScreenGui")
            toggleGuiButton = _C[6][1]
            _R[998] = toggleGuiButton
            _R[998].Name = "Hide/Show"
            _C[6][1] = toggleGuiButton
            _C[6][1].ResetOnSpawn = false
            _C[6][1] = toggleGuiButton
            _C[9][1] = bit32.bor(4133629085 + _R[3], 0)
            _C[6][1].IgnoreGuiInset = true
            _R[998] = toggleGuiButton
            _R[998].DisplayOrder = 2
            _C[9][1] = toggleGuiButton
            _R[204] = _R[99]
            _R[203] = _R[204].GetService
            _C[6][1] = _R[203]
            _R[203] = _R[203](_R[204], "CoreGui")
            _C[9][1].Parent = _R[203]
            _C[6][1] = Instance.new("TextButton")
            button = _C[6][1]
            _C[9][1] = button
            _R[17] = 0
            _C[9][1].Size = UDim2.new(0, 120, _R[17], 40)
            _C[12][1] = button
            _C[12][1].AnchorPoint = Vector2.new(0, 0.5)
            _C[9][1] = button
            _C[15][1] = 0
            _C[16][1] = 10
            _C[9][1].Position = UDim2.new(_C[15][1], _C[16][1], 0.8, 0)
            _C[14][1] = button
            _C[14][1].BackgroundColor3 = Color3.fromRGB(10, 10, 10)
            _C[14][1] = button
            _C[6][1] = bit32.bor(3972290874, 0)
            _C[12][1] = 1
            _C[14][1].TextColor3 = Color3.new(1, 1, _C[12][1])
            _R[998] = button
            _R[998].Text = "Hide GUI"
            _C[6][1] = button
            _C[6][1].Font = Enum.Font.GothamBold
            _R[998] = button
            _R[998].TextSize = 18
            _R[998] = button
            _R[998].BackgroundTransparency = 0.7
            _C[6][1] = button
            _C[10][1] = toggleGuiButton
            _C[6][1].Parent = _C[10][1]
            _C[11][1] = button.MouseButton1Click
            _C[11][1]:Connect(EnvCheck_CoreGui_1207({ { _R[99] }, _C[202], { _R[138] } }))
            _C[9][1] = AntiDebug_Fn_1814({ { _R[113] } })
            pcall(_C[9][1])
            _C[6][1] = _R[99].Lighting
            _C[6][1].ClockTime = 0
            _C[6][1] = getgenv().Config
            if _C[6][1] then
                _C[6][1] = getgenv()
                _C[6][1] = _C[6][1].Config.CPUSaver
                if _C[6][1] then
                    _C[6][1] = task.spawn
                    _C[9][1] = EnvCheck_RunService_2764({ { _R[99] } })
                    _C[6][1](_C[9][1])
                end
            end
            _C[6][1] = getgenv()
            _C[6][1] = _C[6][1].Config
            if _C[6][1] then
                _pc = 805069
            else
                _pc = 805527
            end
        elseif _pc == 805009 then
            _C[6][1] = _R[83].Disconnect
            if _C[6][1] then
                _pc = 806072
            else
                _pc = 805502
            end
        elseif _pc == 805051 then
            _C[6][1] = getconnections
            _C[9][1] = table.pack(_R[114].Fired("Achievement_FractionalProgress"))
            _C[6][1] = _C[6][1](table.unpack(_C[9][1], 1, _C[9][1].n))
            if _C[6][1] then
                _C[9][1] = #_C[6][1]
                if 0 < _C[9][1] then
                    _C[6][1] = _C[6][1][1]
                    _C[6][1]:Disconnect()
                end
            end
            _C[6][1] = getconnections
            _C[9][1] = table.pack(_R[114].Fired("Achievement_UpdateProgress"))
            _C[6][1] = _C[6][1](table.unpack(_C[9][1], 1, _C[9][1].n))
            if _C[6][1] then
                _C[9][1] = #_C[6][1]
                if 0 < _C[9][1] then
                    _C[6][1] = _C[6][1][1]
                    _C[6][1]:Disconnect()
                end
            end
            _C[6][1] = require
            _C[9][1] = _R[73].Alert
            _C[6][1] = _C[6][1](_C[9][1])
            _C[6][1].Message = Message
            _C[6][1] = require
            _C[9][1] = _R[73].BreakableFrontend
            _C[6][1](_C[9][1])
            _C[6][1] = getsenv
            _C[9][1] = _R[73].BreakableFrontend
            _C[6][1] = _C[6][1](_C[9][1])
            _C[11][1] = 0
            _C[10][1] = bit32.bor(_C[11][1] - 3972290874, 0)
            _C[6][1].playHitAnimation = playHitAnimation
            _C[6][1].bonusAnimation = bonusAnimation
            _C[6][1].AutoTapEffect = AutoTapEffect
            _C[6][1].updateBuffs = updateBuffs
            _C[6][1].startGlowAnimationTask = startGlowAnimationTask
            _C[6][1].updateBreakable = updateBreakable
            _C[6][1].destroyBreakable = destroyBreakable({ { _C[6][1] } })
            _C[10][1] = _C[6][1].renderZones
            _C[9][1] = type(_C[10][1])
            if not (_C[9][1] ~= "function") then
                _C[9][1] = pcall
                _C[10][1] = _C[6][1].renderZones
                _C[9][1](_C[10][1])
            end
            _C[6] = { _C[6][1] }
            _C[6][1] = getsenv
            _C[12][1] = _R[73].ConsoleCmds
            _C[9][1] = _C[6][1]
            _C[10][1] = _C[12][1]
            _C[9][1], _C[10][1], _C[11][1] = _C[9][1](_C[10][1])
            _C[67][1] = _C[9][1]
            _C[69][1] = _C[11][1]
            _tfor_fn[26], _tfor_st[26], _tfor_var[26] = __tfor_prep(_C[67][1], _C[10][1], _C[69][1])
            while true do
                local _tv1, _tv2 = _tfor_fn[26](_tfor_st[26], _tfor_var[26])
                _tfor_var[26] = _tv1
                if _tfor_var[26] ~= nil then
                    _C[67][1], _R[68] = _tv1, _tv2
                else
                    break
                end
            end
            _C[6][1] = getsenv
            _C[10][1] = 322676422
            _C[12][1] = _R[73].CustomCard
            _C[9][1] = _C[6][1]
            _C[10][1] = _C[12][1]
            _C[9][1], _C[10][1], _C[11][1] = _C[9][1](_C[10][1])
            _tfor_fn[27], _tfor_st[27], _tfor_var[27] = __tfor_prep(_C[9][1], _C[10][1], _C[11][1])
            while true do
                local _tv1, _tv2 = _tfor_fn[27](_tfor_st[27], _tfor_var[27])
                _tfor_var[27] = _tv1
                if _tfor_var[27] ~= nil then
                    _R[70], _R[71] = _tv1, _tv2
                else
                    break
                end
            end
            _C[6][1] = require
            _C[9][1] = _R[73].CustomPet
            _C[6][1](_C[9][1])
            _C[6][1] = getsenv
            _C[9][1] = _R[73].CustomPet
            _C[6][1] = _C[6][1](_C[9][1])
            _C[11][1] = bit32.bxor(3972290874, 4294967295)
            _C[6][1].ApplyShinyParticles = ApplyShinyParticles
            _C[6][1].ApplyBillboards = ApplyBillboards
            _C[6][1].ApplyShiny = ApplyShiny
            _C[6][1].initSerialFX = initSerialFX
            _C[6][1].SetupGlint = SetupGlint
            _C[6][1].CloneParticle = CloneParticle
            _C[6][1].CreateSketchParticle = CreateSketchParticle
            _C[6][1].initParticleLoop = initParticleLoop
            _C[6][1] = getsenv
            _C[9][1] = _R[73].DoodleBattleCmds
            _C[6][1] = _C[6][1](_C[9][1])
            _C[6][1].updateBoard = updateBoard
            _C[6][1].animatePet = animatePet
            _C[6][1].updateBoards = updateBoards
            _C[6][1] = getsenv
            _C[9][1] = _R[73].ExclusiveEggCmds
            _C[10][1] = 322676422 // _R[3]
            _C[6][1] = _C[6][1](_C[9][1])
            _C[6][1].performAnimation = performAnimation
            _C[6][1].createPetGui = createPetGui
            _C[6][1].createPetGuiOLD = createPetGuiOLD
            _C[6][1] = require
            _C[9][1] = _R[73].ExclusiveEggCmds.GargantuanHatch
            _C[6][1] = _C[6][1](_C[9][1])
            _C[6][1].Play = Play
            _C[6][1] = require
            _C[9][1] = _R[73].GUIFX.Confetti
            _C[6][1] = _C[6][1](_C[9][1])
            _C[6][1].Play = Play_2
            _C[6][1] = require
            _C[9][1] = _R[73].GUIFX.GUIParticles
            _C[6][1] = _C[6][1](_C[9][1])
            _C[6][1].New = New
            _C[6][1] = require
            _C[9][1] = _R[73].GUIFX.Rain
            _C[6][1] = _C[6][1](_C[9][1])
            _C[6][1].Play = Play_3
            _C[6][1] = getsenv
            _C[9][1] = _R[73].HackerSurgeCmds
            _C[6][1] = _C[6][1](_C[9][1])
            _C[6][1].CreateSurge = CreateSurge
            _C[9][1] = require
            _C[6][1] = _R[99]:GetService("ReplicatedStorage").Library
            _C[6][1] = _C[9][1](_C[6][1].Client.InfoOverlay)
            _C[6][1].Add = Add
            _C[6][1].DynamicHook = DynamicHook
            _C[6][1] = getsenv
            _C[9][1] = _R[73].Interact
            _C[6][1] = _C[6][1](_C[9][1])
            _C[11][1] = 0 + _R[3]
            _C[6][1].show = show
            _C[6][1] = require
            _C[9][1] = _R[73].ItemNotice
            _C[6][1] = _C[6][1](_C[9][1])
            _C[6][1].Add = Add_2
            _C[6][1] = require
            _C[9][1] = _R[73].LightingManager
            _C[6][1] = _C[6][1](_C[9][1])
            _C[6][1].SetLightning = SetLightning
            _C[6][1] = getconnections
            _C[9][1] = table.pack(_R[114].Fired("Likes_Update"))
            _C[6][1] = _C[6][1](table.unpack(_C[9][1], 1, _C[9][1].n))
            _C[6][1] = _C[6][1][1]
            _C[6][1]:Disconnect()
            _C[6][1] = require
            _C[9][1] = _R[73].LootMessage
            _C[6][1] = _C[6][1](_C[9][1])
            _C[6][1].Create = Create
            _C[6][1] = print
            _C[6][1]("432")
            _R[204] = _R[99]
            _R[203] = _R[204].GetService
            _C[6][1] = _R[203]
            _R[203] = _R[203](_R[204], "CoreGui")
            _C[6][1] = pairs
            _C[12][1] = table.pack(_R[203]:GetChildren())
            _C[9][1] = _C[6][1]
            _C[10][1] = _C[12][1]
            _C[9][1], _C[10][1], _C[11][1] = _C[9][1](table.unpack(_C[10][1], 1, _C[10][1].n))
            _C[74][1] = _C[10][1]
            _tfor_fn[28], _tfor_st[28], _tfor_var[28] = __tfor_prep(_C[9][1], _C[74][1], _C[11][1])
            local _tv1, _tv2 = _tfor_fn[28](_tfor_st[28], _tfor_var[28])
            _tfor_var[28] = _tv1
            if _tfor_var[28] ~= nil then
                _R[73], _C[74][1] = _tv1, _tv2
                _pc = 806062
            else
                _pc = 806311
            end
        elseif _pc == 805069 then
            _C[6][1] = getgenv()
            _C[6][1] = _C[6][1].Config.CPUSaver
            if _C[6][1] then
                _pc = 805051
            else
                _pc = 805527
            end
        elseif _pc == 805202 then
            _C[6][1] = task.wait
            _C[6][1]()
            _C[6][1] = _R[114].Fired("Inbox Updated")
            if not _C[6][1] then
                _C[6][1] = print
                _C[6][1]("Claim error")
                return
            end
            _C[9][1] = getconnections
            _C[9][1] = _C[9][1](_C[6][1])
            if _C[9][1] then
                _C[10][1] = #_C[9][1]
                if 0 < _C[10][1] then
                    _C[9][1] = _C[9][1][1]
                    if _C[9][1] then
                        _C[10][1] = _C[9][1].Function
                        if _C[10][1] then
                            _C[10][1] = hookfunction
                            _C[9][1] = _C[9][1].Function
                            _C[11][1] = fn_582({ { _R[13] }, { _R[114] } })
                            _C[10][1](_C[9][1], _C[11][1])
                            return
                        end
                    end
                    return
                end
            end
            _C[10][1] = _C[6][1]
            _C[9][1] = _C[10][1].Connect
            _C[6][1] = fn_2592({ { _R[13] }, { _R[114] } })
            _C[9][1](_C[10][1], _C[6][1])
            return
        elseif _pc == 805391 then
            local _tv1, _tv2 = _tfor_fn[28](_tfor_st[28], _tfor_var[28])
            _tfor_var[28] = _tv1
            if _tfor_var[28] ~= nil then
                _R[73], _C[74][1] = _tv1, _tv2
                _pc = 806062
            else
                _pc = 806311
            end
        elseif _pc == 805502 then
            local _tv1, _tv2 = _tfor_fn[25](_tfor_st[25], _tfor_var[25])
            _tfor_var[25] = _tv1
            if _tfor_var[25] ~= nil then
                _R[82], _R[83] = _tv1, _tv2
                _pc = 805806
            else
                _pc = 805202
            end
        elseif _pc == 805527 then
            _C[6][1] = print
            _C[6][1]("Script Loaded!")
            _R[205] = _R[99]
            _R[204] = _R[205].GetService
            _C[6][1] = _R[204]
            _R[204] = _R[204](_R[205], "NetworkClient")
            _C[10][1] = _R[204].ChildRemoved
            _C[9][1] = _C[10][1].Connect
            _C[6][1] = EnvCheck_NetworkReplicator_2884({ { _R[99] } })
            _C[9][1](_C[10][1], _C[6][1])
            _C[6][1] = _R[114].Fire
            _C[6][1]("Idle Tracking: Stop Timer")
            _C[6][1] = task.spawn
            _C[9][1] = Helper_Idle_Tracking_Stop_Timer_2112({ { _R[114] } })
            _C[6][1](_C[9][1])
            _C[6][1] = ipairs
            _C[9][1] = getconnections
            _C[12][1] = table.pack(_C[9][1](_R[113].Idled))
            _C[9][1] = _C[6][1]
            _C[10][1] = _C[12][1]
            _C[9][1], _C[10][1], _C[11][1] = _C[9][1](table.unpack(_C[10][1], 1, _C[10][1].n))
            _tfor_fn[25], _tfor_st[25], _tfor_var[25] = __tfor_prep(_C[9][1], _C[10][1], _C[11][1])
            _pc = 805502
        elseif _pc == 805716 then
            _C[6][1] = _C[74][1].Name
            if _C[6][1] ~= "Hide/Show" then
                _pc = 806220
            else
                _pc = 805391
            end
        elseif _pc == 805744 then
            local _tv1, _tv2 = _tfor_fn[28](_tfor_st[28], _tfor_var[28])
            _tfor_var[28] = _tv1
            if _tfor_var[28] ~= nil then
                _R[73], _C[74][1] = _tv1, _tv2
                _pc = 806062
            else
                _pc = 806311
            end
        elseif _pc == 805806 then
            _C[6][1] = _R[83].Disable
            if _C[6][1] then
                _pc = 806112
            else
                _pc = 805009
            end
        elseif _pc == 806062 then
            _C[6][1] = _C[74][1].Name
            if _C[6][1] ~= "GUI" then
                _pc = 805716
            else
                _pc = 805744
            end
        elseif _pc == 806072 then
            _C[6][1] = _R[83].Disconnect
            _C[6][1](_R[83])
            local _tv1, _tv2 = _tfor_fn[25](_tfor_st[25], _tfor_var[25])
            _tfor_var[25] = _tv1
            if _tfor_var[25] ~= nil then
                _R[82], _R[83] = _tv1, _tv2
                _pc = 805806
            else
                _pc = 805202
            end
        elseif _pc == 806112 then
            _C[6][1] = _R[83].Disable
            _C[6][1](_R[83])
            local _tv1, _tv2 = _tfor_fn[25](_tfor_st[25], _tfor_var[25])
            _tfor_var[25] = _tv1
            if _tfor_var[25] ~= nil then
                _R[82], _R[83] = _tv1, _tv2
                _pc = 805806
            else
                _pc = 805202
            end
        elseif _pc == 806220 then
            _C[74][1]:Destroy()
            local _tv1, _tv2 = _tfor_fn[28](_tfor_st[28], _tfor_var[28])
            _tfor_var[28] = _tv1
            if _tfor_var[28] ~= nil then
                _R[73], _C[74][1] = _tv1, _tv2
                _pc = 806062
            else
                _pc = 806311
            end
        elseif _pc == 806311 then
            _C[10][1] = _R[203].ChildAdded
            _C[9][1] = _C[10][1].Connect
            _C[6][1] = Helper_Hide_Show_1430
            _C[9][1](_C[10][1], _C[6][1])
            _C[6][1] = task.wait
            _C[6][1](3)
            _R[204] = _R[99]
            _R[203] = _R[204].GetService
            _C[6][1] = _R[203]
            _R[203] = _R[203](_R[204], "Workspace")
            _R[99]:GetService("ReplicatedStorage")
            _C[6][1] = _R[140].LocalPlayer
            _R[99]:GetService("RunService")
            _C[6][1] = pcall
            _C[9][1] = Helper_Color3Value_522({ { _R[203] }, { _R[137] } })
            _C[6][1](_C[9][1])
            _C[6][1] = ipairs
            _C[12][1] = table.pack(_R[99]:GetDescendants())
            _C[9][1] = _C[6][1]
            _C[10][1] = _C[12][1]
            _C[9][1], _C[10][1], _C[11][1] = _C[9][1](table.unpack(_C[10][1], 1, _C[10][1].n))
            _C[78][1] = _C[11][1]
            _tfor_fn[29], _tfor_st[29], _tfor_var[29] = __tfor_prep(_C[9][1], _C[10][1], _C[78][1])
            local _tv1, _tv2 = _tfor_fn[29](_tfor_st[29], _tfor_var[29])
            _tfor_var[29] = _tv1
            if _tfor_var[29] ~= nil then
                _R[76], _R[77] = _tv1, _tv2
                while true do
                    _C[6][1] = pcall
                    _C[9][1] = Helper_PostEffect_1673({ { _R[77] }, { _R[136] } })
                    _C[6][1](_C[9][1])
                    local _tv1, _tv2 = _tfor_fn[29](_tfor_st[29], _tfor_var[29])
                    _tfor_var[29] = _tv1
                    if _tfor_var[29] ~= nil then
                        _R[76], _R[77] = _tv1, _tv2
                    else
                        break
                    end
                end
            end
            _R[137].GlobalShadows = false
            _R[137].ShadowSoftness = 0
            _R[137].FogEnd = 999999
            _R[137].Brightness = 0
            _R[137].GeographicLatitude = 0
            _C[6][1] = Color3.fromRGB
            _C[11][1] = 128
            _C[9][1] = _C[6][1](128, _C[11][1], 128)
            _R[137].OutdoorAmbient = _C[9][1]
            _C[9][1] = 0
            _R[137].ClockTime = _C[9][1]
            _C[10][1] = bit32.rshift(322676421, 23)
            _R[137].ExposureCompensation = 0
            _C[6][1] = ipairs
            _C[12][1] = table.pack(_R[137]:GetChildren())
            _C[9][1] = _C[6][1]
            _C[10][1] = _C[12][1]
            _C[9][1], _C[10][1], _C[11][1] = _C[9][1](table.unpack(_C[10][1], 1, _C[10][1].n))
            _tfor_fn[30], _tfor_st[30], _tfor_var[30] = __tfor_prep(_C[9][1], _C[10][1], _C[11][1])
            local _tv1, _tv2 = _tfor_fn[30](_tfor_st[30], _tfor_var[30])
            _tfor_var[30] = _tv1
            if _tfor_var[30] ~= nil then
                _R[79], _R[80] = _tv1, _tv2
                while true do
                    _C[6][1] = pcall
                    _C[9][1] = Helper_PostEffect_620({ { _R[80] } })
                    _C[6][1](_C[9][1])
                    local _tv1, _tv2 = _tfor_fn[30](_tfor_st[30], _tfor_var[30])
                    _tfor_var[30] = _tv1
                    if _tfor_var[30] ~= nil then
                        _R[79], _R[80] = _tv1, _tv2
                    else
                        break
                    end
                end
            end
            _C[11][1] = {}
            _C[6][1] = bit32.bor(3847850587 + 600620850, 0)
            _C[12][1] = _C[6][1]
            _C[14][1] = Loader_THINGS_949({ { _R[203] }, { _C[11][1] } })
            _C[6][1] = task.wait
            _C[6][1](1)
            _C[15][1] = fn_2862
            _R[205] = _R[203]
            _R[204] = _R[205].FindFirstChild
            _C[6][1] = _R[204]
            _R[204] = _R[204](_R[205], "__THINGS")
            if _R[204] then
                _C[9][1] = bit32.bxor(_R[3], 4063083681)
                _C[9][1] = bit32.bxor(_C[12][1], _C[9][1])
                _C[12][1] = _C[9][1]
                _C[6][1] = _R[204]:GetDescendants()
                _C[15][1](_C[6][1], _C[14][1])
                _C[6][1] = _R[204].DescendantAdded
                _C[6][1]:Connect(_C[14][1])
            end
            _C[6][1] = fn_235
            destroyInBatch = _C[6][1]
            _C[6][1] = fn_931({ { _R[203] } })
            destroyPath = _C[6][1]
            _C[6][1] = Loader_Fn_944
            fullOptimize = _C[6][1]
            _C[6][1] = fn_1992({ { _R[203] }, { _C[15][1] } })
            scanAndOptimize = _C[6][1]
            _C[6][1] = task.wait
            _C[9][1] = bit32.bor(38, _R[3])
            _C[6][1](1)
            _C[6][1] = scanAndOptimize
            _C[6][1]()
            _C[10][1] = _R[203].DescendantAdded
            _C[9][1] = _C[10][1].Connect
            _C[6][1] = fullOptimize
            _C[9][1](_C[10][1], _C[6][1])
            _C[14][1] = {}
            _C[16][1] = {}
            _C[6][1] = Loader_Fn_1118({ { _C[14][1] }, { _C[16][1] } })
            disableIfHeavy = _C[6][1]
            _C[6][1] = pcall
            _C[9][1] = fn_612({ { _R[203] }, { _C[15][1] } })
            _C[6][1](_C[9][1])
            _R[205] = _R[137]
            _R[204] = _R[205].GetPropertyChangedSignal
            _C[6][1] = _R[204]
            _R[204] = _R[204](_R[205], "GlobalShadows")
            _C[10][1] = _R[204]
            _C[9][1] = _C[10][1].Connect
            _R[17] = fn_2601({ { _R[137] } })
            _C[6][1] = bit32.bxor(3847850623 - 3645265825, bit32.bxor(3847850587, 4021193873))
            _C[9][1](_C[10][1], _R[17])
            _C[9][1] = print
            _C[9][1]("1211")
            _C[6] = { _C[6][1] }
            _C[6][1] = bit32.bxor(3847850587, 3847850587)
            _C[6][1] = bit32.bxor(3847850623, 161338181)
            _pc = 805527
        elseif _pc == 807601 then
            _tfor_var[24] = _tfor_fn[24](_tfor_st[24], _tfor_var[24])
            if _tfor_var[24] ~= nil then
                _R[64] = _tfor_var[24]
                _pc = 809114
            else
                _pc = 801638
            end
        elseif _pc == 809114 then
            _C[6][1] = type(_R[64])
            _C[9][1] = "string"
            if _C[6][1] ~= _C[9][1] then
                _pc = 807601
            else
                _pc = 810557
            end
        elseif _pc == 809989 then
            _C[6][1] = table.insert
            _C[6][1](_R[171], _R[64])
            _tfor_var[24] = _tfor_fn[24](_tfor_st[24], _tfor_var[24])
            if _tfor_var[24] ~= nil then
                _R[64] = _tfor_var[24]
                _pc = 809114
            else
                _pc = 801638
            end
        elseif _pc == 810557 then
            _R[204] = _R[64]
            _R[203] = _R[204].find
            _C[6][1] = _R[203]
            _R[203] = _R[203](_R[204], "^MysteryStore")
            if _R[203] then
                _pc = 807601
            else
                _pc = 809989
            end
        elseif _pc == 5100071 then
            return
        elseif _pc == 5100451 then
            local _tv1, _tv2 = _tfor_fn[14](_tfor_st[14], _tfor_var[14])
            _tfor_var[14] = _tv1
            if _tfor_var[14] ~= nil then
                _R[18], _C[19][1] = _tv1, _tv2
                _pc = 5109927
            else
                _pc = 5101445
            end
        elseif _pc == 5100662 then
            _C[8][1] = pairs
            _C[6][1] = table.pack(_R[136]:GetChildren())
            _C[15][1] = _C[8][1]
            _C[16][1] = _C[6][1]
            _C[15][1], _C[16][1], _R[17] = _C[15][1](table.unpack(_C[16][1], 1, _C[16][1].n))
            _tfor_fn[11], _tfor_st[11], _tfor_var[11] = __tfor_prep(_C[15][1], _C[16][1], _R[17])
            _pc = 5104484
        elseif _pc == 5100803 then
            _C[149][1] = _C[16][1].Name
            _R[148] = _C[149][1].match
            _C[6][1] = _R[148]
            _C[150][1] = "^FlyBorder"
            _R[148] = _R[148](_C[149][1], _C[150][1])
            if _R[148] then
                _pc = 5104191
            else
                _pc = 5104484
            end
        elseif _pc == 5100991 then
            _R[13]:Destroy()
            _pc = 5100662
        elseif _pc == 5100995 then
            _C[149][1] = _R[13]
            _R[148] = _C[149][1].IsA
            _C[6][1] = _R[148]
            _C[150][1] = "Model"
            _R[148] = _R[148](_C[149][1], _C[150][1])
            if _R[148] then
                _pc = 5100991
            else
                _pc = 5104262
            end
        elseif _pc == 5101445 then
            _R[13] = {
                OpenLootbox = nil,
                ClaimMail = nil,
                SendMail = nil,
                Pet = nil,
                Tap = nil,
                Hide = nil,
                GetMail = nil,
            }
            _C[6][1] = Loader_Fn_3189
            _C[7][1] = 1576189184
            _C[149][1] = 67992860
            _R[13].Tap = _C[6][1](_C[149][1], Helper_ReplicatedStorage_3348({ { _R[99] } }), "Breakables_PlayerDealDamage")
            _C[149][1] = 67992860
            _R[13].Pet = _C[6][1](_C[149][1], Helper_ReplicatedStorage_832({ { _R[99] } }), "Breakables_JoinPetBulk")
            _C[149][1] = 67992860
            _R[13].Hide = _C[6][1](_C[149][1], Helper_ReplicatedStorage_554({ { _R[99] } }), "SM_Unmask")
            _C[7][1] = getsenv
            _C[150][1] = _R[99]
            _C[149][1] = _C[150][1].GetService
            _C[6][1] = _C[149][1]
            _C[149][1] = _C[149][1](_C[150][1], "Players")
            _C[6][1] = _C[7][1](_C[149][1].LocalPlayer.PlayerScripts.Scripts.GUIs.Mailbox)
            _C[9][1] = getupvalue
            _C[6][1] = _C[9][1](_C[6][1].show, 2)
            _C[7][1] = _C[6][1].Send
            _C[6][1] = getproto
            _C[9][1] = 1576189184
            _C[8][1] = __imul32(_C[9][1], 145408)
            _R[152] = 8
            _C[150][1] = _C[6][1](_C[7][1].Update, _R[152])
            _C[7][1] = getconstant
            _C[6][1] = getproto
            _C[149][1] = _C[6][1](_C[150][1], 3)
            _R[148] = _C[7][1](_C[149][1], 11)
            _R[13].SendMail = _R[148]
            _C[7][1] = getsenv
            _R[151] = _R[99]
            _C[150][1] = _R[151].GetService
            _C[6][1] = _C[150][1]
            _C[150][1] = _C[150][1](_R[151], "Players")
            _C[6][1] = _C[7][1](_C[150][1].LocalPlayer.PlayerScripts.Scripts.GUIs.Mailbox)
            _C[9][1] = debug.getupvalue
            _C[6][1] = _C[9][1](_C[6][1].show, 2)
            _C[8][1] = _C[6][1].Gifts.Update
            _C[6][1] = pcall
            _C[7][1] = fn_405({ { _C[8][1] } })
            _C[149][1] = _C[7][1]
            _R[148], _C[149][1] = _C[6][1](_C[149][1])
            if _R[148] then
                _pc = 5109951
            else
                _pc = 5108819
            end
        elseif _pc == 5101461 then
            _R[13].ClaimMail = _C[149][1]
            _C[9][1] = debug.getconstant
            _C[11][1] = getscriptclosure
            _R[151] = _R[99]
            _C[150][1] = _R[151].GetService
            _C[6][1] = _C[150][1]
            _C[150][1] = _C[150][1](_R[151], "ReplicatedStorage")
            _C[12][1] = bit32.bor(145408 - _R[3], 0)
            _C[6][1] = _C[150][1].Library.Client.LootboxCmds
            _C[149][1] = _C[9][1](debug.getproto(_C[11][1](_C[6][1]), 4), 23)
            _R[13].OpenLootbox = _C[149][1]
            _C[6][1] = debug.getconstant
            _C[9][1] = getsenv
            _C[9][1] = _C[9][1](_R[99].Players.LocalPlayer.PlayerScripts.Scripts.GUIs.Mailbox)
            _C[9][1] = _C[6][1](_C[9][1].init, 2)
            _R[13].GetMail = _C[9][1]
            _C[9][1] = getconstant
            _C[7][1] = getproto
            _C[11][1] = getscriptclosure
            _R[151] = _R[99].Players.LocalPlayer.PlayerScripts.Scripts.GUIs
            _C[6][1] = _R[151].FindFirstChild
            _C[150][1] = table.pack(_C[6][1](_R[151], "Welcome Back"))
            _C[149][1] = _C[9][1](_C[7][1](_C[11][1](table.unpack(_C[150][1], 1, _C[150][1].n)), 75), 9)
            _R[13].WelcomeGetOffer = _C[149][1]
            _C[9][1] = getconstant
            _C[7][1] = getproto
            _C[11][1] = getscriptclosure
            _R[151] = _R[99].Players.LocalPlayer.PlayerScripts.Scripts.GUIs
            _C[6][1] = _R[151].FindFirstChild
            _C[150][1] = table.pack(_C[6][1](_R[151], "Welcome Back"))
            _C[149][1] = _C[9][1](_C[7][1](_C[11][1](table.unpack(_C[150][1], 1, _C[150][1].n)), 67), 21)
            _R[13].WelcomeClaim = _C[149][1]
            _C[9][1] = getconstant
            _C[7][1] = getproto
            _C[11][1] = getscriptclosure
            _R[151] = _R[99].Players.LocalPlayer.PlayerScripts.Scripts.GUIs
            _C[6][1] = _R[151].FindFirstChild
            _C[150][1] = table.pack(_C[6][1](_R[151], "Welcome Back"))
            _C[149][1] = _C[9][1](_C[7][1](_C[11][1](table.unpack(_C[150][1], 1, _C[150][1].n)), 67), 44)
            _R[13].WelcomeRevealDone = _C[149][1]
            _C[9][1] = getconstant
            _C[7][1] = getproto
            _C[6][1] = 2472017920 // 4
            _C[11][1] = getscriptclosure
            _R[151] = _R[99].Players.LocalPlayer.PlayerScripts.Scripts.GUIs
            _C[150][1] = _R[151].FindFirstChild
            _C[6][1] = _C[150][1]
            _C[150][1] = table.pack(_C[150][1](_R[151], "Welcome Back"))
            _C[149][1] = _C[9][1](_C[7][1](_C[11][1](table.unpack(_C[150][1], 1, _C[150][1].n)), 55), 7)
            _R[13].WelcomePickup = _C[149][1]
            _C[6][1] = print
            _C[6][1](33)
            _C[6][1] = task.spawn
            _C[6][1](EnvCheck_Players_1671({ { _R[136] }, { _R[99] }, { _R[114] }, { _R[13] } }))
            _C[6][1] = print
            _C[6][1](213)
            _C[6][1] = Instance.new("BodyVelocity")
            antiGravity = _C[6][1]
            _C[7][1] = antiGravity
            _C[6][1] = Vector3.new
            _C[9][1] = _C[6][1](0, math.huge, 0)
            _C[7][1].MaxForce = _C[9][1]
            _C[7][1] = antiGravity
            _C[6][1] = Vector3.new
            _C[9][1] = _C[6][1](0, 0, 0)
            _C[7][1].Velocity = _C[9][1]
            _R[998] = antiGravity
            _R[998].Parent = _R[147]
            _C[6][1] = Vector3.new
            _C[9][1] = _C[6][1](0, 0, 0)
            _R[147].AssemblyLinearVelocity = _C[9][1]
            _C[6][1] = Vector3.new
            _C[10][1] = 0
            _C[11][1] = 0
            _C[12][1] = 0
            _C[9][1] = _C[6][1](_C[10][1], _C[11][1], _C[12][1])
            _R[147].AssemblyAngularVelocity = _C[9][1]
            _C[6][1] = require
            _C[7][1] = _R[99].ReplicatedStorage.Library.Client.HatchingCmds
            _C[9][1] = bit32.bor(618004480, _R[3])
            _C[7][1] = _C[6][1](_C[7][1])
            _R[151] = _R[99]
            _C[6][1] = _R[151].GetService
            _R[152] = "TextChatService"
            _C[150][1] = _C[6][1](_R[151], _R[152])
            _C[9][1] = fn_293
            _C[150][1].OnIncomingMessage = _C[9][1]
            _C[6][1] = _C[7][1].IsEnabled(1)
            if _C[6][1] then
                _C[6][1] = _C[7][1].Disable
                _C[6][1](1)
            end
            _C[9][1] = 2
            _C[6][1] = _C[7][1].IsEnabled(_C[9][1])
            if _C[6][1] then
                _C[6][1] = _C[7][1].Disable
                _C[6][1](2)
            end
            _C[6][1] = _C[7][1].IsEnabled
            _C[10][1] = 3021758832
            _C[9][1] = bit32.bxor(_C[10][1], 620668274)
            _C[6][1] = _C[6][1](3)
            if _C[6][1] then
                _C[6][1] = _C[7][1].Disable
                _C[6][1](3)
            end
            _C[12][1] = fn_2739
            _C[7][1] = ipairs
            _C[6][1] = {}
            _C[24][1] = "FlexibleFlags_Activate"
            _C[26][1] = "FlexibleFlags_AddTime"
            _C[25][1] = "FlexibleFlags_Deactivate"
            _C[41][1] = "LFH: Transition Init"
            _C[43][1] = "Pets_ReplicateChanges"
            _C[44][1] = "Vending Machines: Update Stock"
            _C[45][1] = "Random Events: Coin Jar Data"
            _R[30] = "Ornaments_Updated"
            _R[31] = "Ornaments_UpdateViews"
            _C[6][1][1] = _C[24][1]
            _C[6][1][2] = _C[25][1]
            _C[6][1][3] = _C[26][1]
            _C[6][1][4] = "Sprinklers: Activate"
            _C[6][1][5] = "Sprinklers: Deactivate"
            _C[6][1][6] = "Sprinklers: Add Time"
            _C[6][1][7] = _R[30]
            _C[6][1][8] = _R[31]
            _C[6][1][9] = "Ornaments_Placed"
            _C[6][1][10] = "Fireworks Animation"
            _C[6][1][11] = "Zones: Show Offer"
            _C[6][1][12] = "Notifications_Show"
            _C[6][1][13] = "Achievement_FractionalProgress"
            _C[6][1][14] = "Achievement_UpdateProgress"
            _C[6][1][15] = "Achievement Completed"
            _C[6][1][16] = "Open Giftbag"
            _C[6][1][17] = "Lootbox: Animation"
            _C[6][1][18] = _C[41][1]
            _C[6][1][19] = "LFH: Transition Cancel"
            _C[6][1][20] = _C[43][1]
            _C[6][1][21] = _C[44][1]
            _C[6][1][22] = _C[45][1]
            _R[22], _R[23], _C[24][1] = _C[7][1](_C[6][1])
            _tfor_fn[7], _tfor_st[7], _tfor_var[7] = __tfor_prep(_R[22], _R[23], _C[24][1])
            _pc = 19108399
        elseif _pc == 5101611 then
            _C[149][1] = _R[13].Name
            _R[148] = _C[149][1].match
            _C[6][1] = _R[148]
            _C[150][1] = "^ALWAYS"
            _R[148] = _R[148](_C[149][1], _C[150][1])
            if _R[148] then
                _pc = 5100995
            else
                _pc = 5104262
            end
        elseif _pc == 5101705 then
            _C[19][1]:Destroy()
            local _tv1, _tv2 = _tfor_fn[14](_tfor_st[14], _tfor_var[14])
            _tfor_var[14] = _tv1
            if _tfor_var[14] ~= nil then
                _R[18], _C[19][1] = _tv1, _tv2
                _pc = 5109927
            else
                _pc = 5101445
            end
        elseif _pc == 5101708 then
            _C[149][1] = _C[19][1]
            _C[6][1] = _C[149][1].IsA
            _C[150][1] = "Model"
            _R[148] = _C[6][1](_C[149][1], _C[150][1])
            if _R[148] then
                _pc = 5101705
            else
                _pc = 5100451
            end
        elseif _pc == 5103140 then
            _C[6][1] = getgenv()
            _R[98] = _C[6][1].Config
            _C[6][1] = setfpscap
            _C[6][1]((getgenv().Config).FPSCap)
            _C[6][1] = getgenv()
            _C[6][1].pauseGUIUpdate = false
            _C[6][1] = getgenv()
            _C[6][1].currentTitleTimer = nil
            _C[6][1] = task.wait
            _C[6][1](3)
            _R[99] = game
            _R[137] = _R[99]
            _R[136] = _R[137].GetService
            _C[6][1] = _R[136]
            _R[136] = _R[136](_R[137], "Workspace")
            _R[138] = _R[99]
            _R[137] = _R[138].GetService
            _C[6][1] = _R[137]
            _R[137] = _R[137](_R[138], "Lighting")
            _R[139] = _R[99]
            _R[138] = _R[139].GetService
            _C[6][1] = _R[138]
            _R[138] = _R[138](_R[139], "RunService")
            _R[140] = _R[99]
            _R[139] = _R[140].GetService
            _C[6][1] = _R[139]
            _R[139] = _R[139](_R[140], "HttpService")
            _C[6][1] = bit32.bxor(1176846146, 1235113188)
            _C[100][1] = _C[6][1]
            _R[101] = Helper_PostEffect_383({ { _R[137] } })
            _C[6][1] = bit32.bor(4252954615 + 53458990, 0)
            _C[6][1] = bit32.bxor(_C[100][1], _C[6][1])
            _C[100][1] = _C[6][1]
            _C[6][1] = pcall
            _C[102][1] = bit32.bxor(_R[3], 3793770601)
            _C[7][1] = fn_3359({ { _R[101] }, { _R[99] } })
            _C[102][1] = bit32.bxor(_C[102][1], bit32.bxor(1176846146, 1336071586))
            _C[6][1](_C[7][1])
            _C[6][1] = fn_1180
            _R[104] = Crypto_No_HTTP_request_function_1273({ { Loader_Fn_2818({ { _R[139] } }) }, { _R[139] } })
            _R[105] = {}
            _R[108] = Loader_Fn_2634({ { fn_3350({ { _R[105] } }) }, { _R[104] } })
            _R[110] = {
                party = _C[6][1](bit32.bxor(_R[3], 3964920175), 127881),
                sparkles = _C[6][1](4252954615 - 3852671346, 10024),
                check = _C[6][1](bit32.bxor(1176846146, 1375660487), 9989),
                warning = _C[6][1](400283269, 9888),
                gem = _C[6][1](400283269, 128142),
                coin = _C[6][1](400283269, 129689),
            }
            _R[142] = 128293
            _R[110].fire = _C[6][1](400283269, _R[142])
            _C[8][1] = bit32.bor(4252954615 + _R[3], 0)
            _R[140] = _C[6][1](400283269, 127808)
            _R[110].lucky = _R[140]
            _C[111][1] = 0
            _C[6][1] = task.spawn
            _C[6][1](EnvCheck_Fn_666)
            _C[15][1] = {}
            _R[17] = {}
            _C[6][1] = {}
            _C[7][1] = { name = "Gold Coins", value = 1 }
            _C[8][1] = { name = "Gold Bars", value = 1000000 }
            _C[9][1] = { name = "Platinum Coins", value = 1000000000000 }
            _C[10][1] = { name = "Platinum Bars" }
            _C[11][1] = bit32.bor(4177995745 + 414024200, 0) == 297052649
            _C[10][1].value = 1e+18
            _C[11][1] = { name = "Emerald Coins", value = 1e+24 }
            _C[12][1] = { name = "Emerald Bars", value = 1e+30 }
            _R[13] = { name = "Sapphire Coins", value = 1e+36 }
            _C[14][1] = {}
            _R[20] = "Sapphire Bars"
            _C[14][1].name = _R[20]
            _C[14][1].value = 1e+42
            _C[6][1][1] = _C[7][1]
            _C[6][1][2] = _C[8][1]
            _C[6][1][3] = _C[9][1]
            _C[6][1][4] = _C[10][1]
            _C[6][1][5] = _C[11][1]
            _C[6][1][6] = _C[12][1]
            _C[6][1][7] = _R[13]
            _C[6][1][8] = _C[14][1]
            _R[17].tiers = _C[6][1]
            _C[15][1][8737899170] = _R[17]
            _R[17] = {}
            _C[6][1] = {}
            _C[7][1] = { name = "Tech Coins", value = 1 }
            _C[8][1] = { name = "Tech Bars", value = 1000000 }
            _C[9][1] = { name = "Tech Gold Coins", value = 1000000000000 }
            _C[10][1] = { name = "Tech Gold Bars", value = 1e+18 }
            _C[11][1] = bit32.bor(1176846146 + 4177995745, 0)
            _C[11][1] = { name = "Tech Platinum Coins", value = 1e+24 }
            _C[12][1] = { name = "Tech Platinum Bars", value = 1e+30 }
            _R[13] = { name = "Tech Emerald Coins", value = 1e+36 }
            _C[14][1] = { name = "Tech Emerald Bars", value = 1e+42 }
            _C[6][1][1] = _C[7][1]
            _C[6][1][2] = _C[8][1]
            _C[6][1][3] = _C[9][1]
            _C[6][1][4] = _C[10][1]
            _C[6][1][5] = _C[11][1]
            _C[6][1][6] = _C[12][1]
            _C[6][1][7] = _R[13]
            _C[6][1][8] = _C[14][1]
            _R[17].tiers = _C[6][1]
            _C[15][1][16498369169] = _R[17]
            _R[17] = {}
            _C[6][1] = {}
            _C[7][1] = { name = "Void Gold Coins", value = 1 }
            _C[8][1] = { name = "Void Gold Bars", value = 1000000 }
            _C[9][1] = { name = "Void Platinum Coins", value = 1000000000000 }
            _C[10][1] = { name = "Void Platinum Bars", value = 1e+18 }
            _C[11][1] = { name = "Void Emerald Coins", value = 1e+24 }
            _C[12][1] = { name = "Void Emerald Bars", value = 1e+30 }
            _R[13] = {}
            _C[19][1] = 1108953293
            _R[13].name = "Void Sapphire Coins"
            _R[13].value = 1e+36
            _C[14][1] = { name = "Void Sapphire Bars", value = 1e+42 }
            _C[6][1][1] = _C[7][1]
            _C[6][1][2] = _C[8][1]
            _C[6][1][3] = _C[9][1]
            _C[6][1][4] = _C[10][1]
            _C[6][1][5] = _C[11][1]
            _C[6][1][6] = _C[12][1]
            _C[6][1][7] = _R[13]
            _C[6][1][8] = _C[14][1]
            _R[17].tiers = _C[6][1]
            _C[15][1][17503543197] = _R[17]
            _C[10][1] = {}
            _C[6][1] = {}
            _C[7][1] = { name = "Fantasy Coins", value = 1 }
            _C[8][1] = {}
            _R[13] = "Fantasy Bars"
            _C[8][1].name = _R[13]
            _C[8][1].value = 1000000
            _C[6][1][1] = _C[7][1]
            _C[6][1][2] = _C[8][1]
            _C[10][1].tiers = _C[6][1]
            _C[15][1][140403681187145] = _C[10][1]
            _C[6][1] = _C[15][1][_R[99].PlaceId]
            if _C[6][1] then
                _R[112] = _C[6][1]
            else
                _C[6][1] = _C[15][1][8737899170]
                _R[112] = _C[6][1]
            end
            _R[141] = _R[99]
            _R[140] = _R[141].GetService
            _C[6][1] = _R[140]
            _R[140] = _R[140](_R[141], "Players")
            _R[113] = _R[140].LocalPlayer
            _R[142] = _R[99]
            _R[141] = _R[142].GetService
            _C[6][1] = _R[141]
            _R[141] = _R[141](_R[142], "ReplicatedStorage")
            while true do
                while true do
                    _C[6][1] = task.wait
                    _C[6][1]()
                    _C[7][1] = _R[113].Character
                    if _C[7][1] then
                        break
                    end
                end
                _R[143] = _R[113].Character
                _C[6][1] = _R[143].FindFirstChild
                _R[144] = "HumanoidRootPart"
                _R[142] = _C[6][1](_R[143], _R[144])
                _C[7][1] = _R[142]
                if _C[7][1] then
                    break
                end
            end
            _R[143] = _R[141]
            _R[142] = _R[143].WaitForChild
            _C[6][1] = _R[142]
            _R[142] = _R[142](_R[143], "Library")
            _R[73] = _R[142].Client
            _R[144] = _R[141]
            _R[143] = _R[144].WaitForChild
            _C[6][1] = _R[143]
            _R[143] = _R[143](_R[144], "Network")
            _C[6][1] = require
            _R[46] = _C[6][1](_R[73].GUIFX)
            _C[6][1] = require
            _R[114] = _C[6][1](_R[73].Network)
            _C[6][1] = require
            _C[9][1] = 1108953293
            _C[8][1] = _C[9][1] // 1108953293
            _R[115] = _C[6][1](_R[73].Save)
            _C[6][1] = require
            _R[116] = _C[6][1](_R[141].Library.Util.RanksUtil)
            _C[6][1] = require
            _R[117] = _C[6][1](_R[141].Library.Util.EggSlotBundles)
            _C[6][1] = require
            _R[118] = _C[6][1](_R[73].ExistCountCmds)
            _C[6][1] = require
            _R[119] = _C[6][1](_R[142].Functions.FastJSON)
            _C[6][1] = require
            _R[120] = _C[6][1](_R[142].Client.PotionCmds)
            _C[6][1] = require
            _R[121] = _C[6][1](_R[142].Client.BuffCmds)
            _C[6][1] = require
            _C[6][1](_R[142].Client.DaycareCmds)
            _C[6][1] = require
            _R[122] = _C[6][1](_R[142].Client.PetNetworking)
            _C[6][1] = require
            _C[6][1](_R[73].BreakableFrontend)
            _C[6][1] = require
            _R[64] = _C[6][1](_R[73].OrbCmds.Orb)
            _C[6][1] = require
            _C[8][1] = 1 * 62824
            _R[123] = _C[6][1](_R[73].EggCmds)
            _C[6][1] = require
            _C[8][1] = _C[6][1](_R[142].Client.MapCmds)
            _C[6][1] = require
            _R[124] = _C[6][1](_R[141].Library.Client.PlayerPet)
            _C[6][1] = require
            _R[125] = _C[6][1](_R[99].ReplicatedStorage.Library.Client.MasteryCmds)
            _C[6][1] = require
            _R[126] = _C[6][1](_R[99].ReplicatedStorage.__DIRECTORY.Mastery["Mastery | Enchants"])
            _C[7][1] = require
            _C[6][1] = _R[99]:GetService("ReplicatedStorage").Library
            _C[6][1] = _C[6][1].Client.ExclusiveEggCmds
            _R[65] = _C[7][1](_C[6][1])
            _R[145] = _R[142]
            _R[144] = _R[145].WaitForChild
            _C[6][1] = _R[144]
            _R[144] = _R[144](_R[145], "Directory")
            _C[7][1] = require
            _C[146][1] = _R[144]
            _R[145] = _C[146][1].WaitForChild
            _C[6][1] = _R[145]
            _R[145] = table.pack(_R[145](_C[146][1], "Eggs"))
            _C[7][1](table.unpack(_R[145], 1, _R[145].n))
            _C[6][1] = require
            _R[127] = _C[6][1](_R[142].Directory)
            _C[6][1] = require
            _R[128] = _C[6][1](_R[142].Items.EnchantItem)
            _R[147] = _R[99]
            _C[146][1] = _R[147].GetService
            _C[6][1] = _C[146][1]
            _C[146][1] = table.pack(_C[146][1](_R[147], "ReplicatedStorage"))
            _R[144] = Instance.new("Folder", table.unpack(_C[146][1], 1, _C[146][1].n))
            _C[6][1] = require
            _R[129] = _C[6][1](_R[99].ReplicatedStorage.Library.Items)
            _R[144].Name = "trash"
            _C[6][1] = require
            _R[47] = _C[6][1](_R[142].Client.RandomEventCmds)
            _R[147] = _R[136]
            _C[146][1] = _R[147].WaitForChild
            _C[6][1] = _C[146][1]
            _C[146][1] = _C[146][1](_R[147], "__THINGS")
            _C[7][1] = _C[146][1]
            _C[6][1] = _C[7][1].WaitForChild
            _C[9][1] = "Breakables"
            _C[6][1](_C[7][1], _C[9][1])
            _R[148] = _R[113].Character
            _R[147] = _R[148].WaitForChild
            _C[6][1] = _R[147]
            _C[149][1] = "HumanoidRootPart"
            _R[147] = _R[147](_R[148], _C[149][1])
            _C[6][1] = require
            _R[130] = _C[6][1](_R[142].Client.ZoneCmds)
            _C[6][1] = require
            _R[131] = _C[6][1](_R[142].Util.ZonesUtil)
            _C[6][1] = require
            _R[132] = _C[6][1](_R[142].Client.CurrencyCmds)
            _C[6][1] = require
            _R[133] = _C[6][1](_R[142].Client.RankCmds)
            _C[6][1] = require
            _C[7][1] = _R[142].Client.Gamepasses
            _C[9][1] = __imul32(1108953293, _R[3])
            _R[134] = _C[6][1](_C[7][1])
            _C[6][1] = require
            _R[145] = _C[6][1](_R[142].Client.FFlags)
            _C[6][1] = require
            _R[254] = _C[6][1](_R[142].Balancing)
            _C[6][1] = require
            _R[255] = _C[6][1](_R[142].Util.WorldsUtil)
            _C[7][1] = require
            _C[149][1] = _R[99]
            _C[6][1] = _C[149][1]:GetService("ReplicatedStorage").Library
            _C[6][1] = _C[6][1].Balancing.CalcGatePrice
            _R[256] = _C[7][1](_C[6][1])
            _C[7][1] = require
            _C[149][1] = _R[99]
            _C[6][1] = _C[149][1]:GetService("ReplicatedStorage").Library
            _C[6][1] = _C[6][1].Client.AchievementCmds
            _C[7][1](_C[6][1])
            _C[6][1] = __imul32(3893469776, _R[3])
            _C[7][1] = require
            _C[149][1] = _R[99]
            _C[6][1] = _C[149][1]:GetService("ReplicatedStorage").Library
            _C[6][1] = _C[6][1].Util.EggsUtil
            _R[257] = _C[7][1](_C[6][1])
            _C[6][1] = require
            _C[66][1] = _C[6][1](_R[99].ReplicatedStorage.Library.Signal)
            _C[6][1] = require
            _R[258] = _C[6][1](_R[141].Library.Client.InstancingCmds)
            _C[7][1] = require
            _C[149][1] = _R[99]
            _C[6][1] = _C[149][1]:GetService("ReplicatedStorage").Library
            _C[6][1] = _C[6][1].Util.EggAnimPayload
            _R[259] = _C[7][1](_C[6][1])
            _C[7][1] = require
            _C[149][1] = _R[99]
            _C[6][1] = _C[149][1]:GetService("ReplicatedStorage").Library
            _C[6][1] = _C[6][1].Items.PetItem
            _R[260] = _C[7][1](_C[6][1])
            _C[7][1] = require
            _C[149][1] = _R[99]
            _C[6][1] = _C[149][1]:GetService("ReplicatedStorage").Library
            _C[6][1] = _C[6][1].Balancing.CalcEggPrice
            _R[261] = _C[7][1](_C[6][1])
            _C[6][1] = require
            _C[6][1](_R[142].Types.Lootboxes)
            _C[6][1] = require
            _C[6][1](_R[73].LootboxCmds.LocationFinder)
            _C[7][1] = require
            _C[149][1] = _R[99]
            _C[6][1] = _C[149][1]:GetService("ReplicatedStorage").Library
            _C[6][1] = _C[6][1].Client.FlexibleFlagCmds
            _R[262] = _C[7][1](_C[6][1])
            _C[6][1] = require
            _R[263] = _C[6][1](_R[141].Library.Client.UltimateCmds)
            _C[7][1] = require
            _C[149][1] = _R[99]
            _R[148] = _C[149][1].GetService
            _C[6][1] = _R[148]
            _C[150][1] = "ReplicatedStorage"
            _R[148] = _R[148](_C[149][1], _C[150][1])
            _C[6][1] = _R[148].Library.Client.SprinklerCmds
            _R[264] = _C[7][1](_C[6][1])
            _C[6][1] = print
            _C[6][1](1)
            _R[265] = Helper_r2_1_2898
            _R[267] = Helper_r1_1_930
            _R[268] = fn_470({ { _R[124] }, { _R[113] } })
            _R[268]()
            _C[7][1] = _R[124].Created
            _C[6][1] = _C[7][1].Connect
            _C[9][1] = fn_2790({ { _R[113] } })
            _C[6][1](_C[7][1], _C[9][1])
            _C[6][1] = bit32.bor(62824 - 1576189184, 0)
            _C[7][1] = _R[113].CharacterAdded
            _C[6][1] = _C[7][1].Connect
            _C[9][1] = fn_2315({ { _R[268] } })
            _C[6][1](_C[7][1], _C[9][1])
            _C[6][1] = getgenv()
            _C[6][1].CurrentZone = _C[8][1].GetCurrentZone()
            _C[6][1] = _R[114].Fired
            _C[7][1] = _C[6][1]("Map_ZoneChanged")
            _C[6][1] = _C[7][1].Connect
            _C[6][1](_C[7][1], EnvCheck_Fn_917({ { _R[113] } }))
            _C[6][1] = task.spawn
            _C[6][1](fn_601({ { fn_1770({ { _R[263] } }) } }))
            source = "local InstancingCmds = ...\r\nlocal Enterr = InstancingCmds.Enter\r\nfor i, v in pairs(debug.getupvalues(Enterr)) do\r\n    if typeof(v) == \"Instance\" and v.Name == \"Active\" then\r\n        debug.setupvalue(Enterr, i, nil)\r\n        break\r\n    end\r\nend\r\n"
            _C[6][1] = loadstring(source)
            _C[6][1](_R[258])
            _C[6][1] = print
            _C[6][1](2)
            _R[270] = Helper_rbxassetid_2319({ { _R[142] } })
            _R[271] = Auth_Fn_2645({ { _R[119] } })
            _R[273] = fn_2805({ { Http_Fn_1084({ { _R[139] } }) }, { _R[265] } })
            _R[274] = Crypto_Eggs_1130({ { _R[123] }, { _R[115] }, { _R[134] }, { _R[125] }, { _R[258] } })
            _C[6][1] = print
            _C[7][1] = 3
            _C[9][1] = 2718840936
            _C[8][1] = bit32.band(_C[9][1], 1576189184)
            _C[6][1](_C[7][1])
            _C[8][1] = pairs
            _C[6][1] = table.pack(_R[136]:GetChildren())
            _C[9][1] = _C[8][1]
            _C[10][1] = _C[6][1]
            _C[9][1], _C[10][1], _C[11][1] = _C[9][1](table.unpack(_C[10][1], 1, _C[10][1].n))
            _tfor_fn[6], _tfor_st[6], _tfor_var[6] = __tfor_prep(_C[9][1], _C[10][1], _C[11][1])
            _pc = 5103800
        elseif _pc == 5103800 then
            local _tv1, _tv2 = _tfor_fn[6](_tfor_st[6], _tfor_var[6])
            _tfor_var[6] = _tv1
            if _tfor_var[6] ~= nil then
                _C[9][1], _C[10][1] = _tv1, _tv2
                _pc = 5110190
            else
                _pc = 5108476
            end
        elseif _pc == 5104191 then
            _C[149][1] = _C[16][1]
            _R[148] = _C[149][1].IsA
            _C[6][1] = _R[148]
            _C[150][1] = "Model"
            _R[148] = _R[148](_C[149][1], _C[150][1])
            if _R[148] then
                _pc = 5107983
            else
                _pc = 5104484
            end
        elseif _pc == 5104262 then
            local _tv1, _tv2 = _tfor_fn[8](_tfor_st[8], _tfor_var[8])
            _tfor_var[8] = _tv1
            if _tfor_var[8] ~= nil then
                _C[12][1], _R[13] = _tv1, _tv2
                _pc = 5101611
            else
                _pc = 5100662
            end
        elseif _pc == 5104484 then
            local _tv1, _tv2 = _tfor_fn[11](_tfor_st[11], _tfor_var[11])
            _tfor_var[11] = _tv1
            if _tfor_var[11] ~= nil then
                _C[15][1], _C[16][1] = _tv1, _tv2
                _pc = 5100803
            else
                _pc = 5109200
            end
        elseif _pc == 5107983 then
            _C[16][1]:Destroy()
            local _tv1, _tv2 = _tfor_fn[11](_tfor_st[11], _tfor_var[11])
            _tfor_var[11] = _tv1
            if _tfor_var[11] ~= nil then
                _C[15][1], _C[16][1] = _tv1, _tv2
                _pc = 5100803
            else
                _pc = 5109200
            end
        elseif _pc == 5108476 then
            _C[8][1] = pairs
            _C[6][1] = table.pack(_R[136]:GetChildren())
            _C[12][1] = _C[8][1]
            _R[13] = _C[6][1]
            _C[12][1], _R[13], _C[14][1] = _C[12][1](table.unpack(_R[13], 1, _R[13].n))
            _tfor_fn[8], _tfor_st[8], _tfor_var[8] = __tfor_prep(_C[12][1], _R[13], _C[14][1])
            _pc = 5104262
        elseif _pc == 5108819 then
            _C[7][1] = debug.getconstant
            _C[6][1] = debug.getproto
            _C[150][1] = _C[6][1](_C[8][1], 2)
            _C[149][1] = _C[7][1](_C[150][1], 5)
            _pc = 5101461
        elseif _pc == 5109200 then
            _C[8][1] = pairs
            _C[6][1] = table.pack(_R[136]:GetChildren())
            _C[19][1] = _C[6][1]
            _R[18], _C[19][1], _R[20] = _C[8][1](table.unpack(_C[19][1], 1, _C[19][1].n))
            _tfor_fn[14], _tfor_st[14], _tfor_var[14] = __tfor_prep(_R[18], _C[19][1], _R[20])
            _pc = 5100451
        elseif _pc == 5109627 then
            _C[6][1] = getgenv()
            _C[6][1] = _C[6][1].Config
            if _C[6][1] ~= nil then
                _pc = 5103140
            else
                _pc = 5110445
            end
        elseif _pc == 5109927 then
            _C[149][1] = _C[19][1].Name
            _R[148] = _C[149][1].match
            _C[6][1] = _R[148]
            _C[150][1] = "^Border"
            _R[148] = _R[148](_C[149][1], _C[150][1])
            if _R[148] then
                _pc = 5101708
            else
                _pc = 5100451
            end
        elseif _pc == 5109951 then
            if _C[149][1] then
                _pc = 5101461
            else
                _pc = 5108819
            end
        elseif _pc == 5110190 then
            _C[149][1] = _C[10][1].Name
            _R[148] = _C[149][1].match
            _C[6][1] = _R[148]
            _C[150][1] = "^Map"
            _R[148] = _R[148](_C[149][1], _C[150][1])
            if _R[148] then
                _pc = 5110488
            else
                _pc = 5103800
            end
        elseif _pc == 5110445 then
            _C[6][1] = getgenv
            _R[18] = _C[6][1]()
            _R[20] = {
                FPSCap = 60,
                DEBUG = true,
                CPUSaver = true,
            }
            _C[6][1] = {
                "Criticals",
                "Tap Power",
                "Coins",
                "Criticals",
                "Treasure Hunter",
                "Lucky Eggs",
            }
            _R[20].Enchants = _C[6][1]
            _C[6][1] = {}
            _C[8][1] = "Large Gift Bag"
            _C[11][1] = "Enchant Bundle"
            _C[7][1] = "Charm Stone"
            _C[9][1] = "Gift Bag"
            _C[10][1] = "Potion Bundle"
            _C[12][1] = "Toy Bundle"
            _for_idx[0] += _for_step[0]
            if (if _for_step[0] <= 0 then _for_idx[0] >= _for_lim[0] else _for_idx[0] <= _for_lim[0]) then
                _R[1143] = _for_idx[0]
                _pc = 5100071
            else
                _pc = 5101445
            end
        elseif _pc == 5110482 then
            _C[10][1]:Destroy()
            _pc = 5108476
        elseif _pc == 5110488 then
            _C[149][1] = _C[10][1]
            _R[148] = _C[149][1].IsA
            _C[6][1] = _R[148]
            _C[150][1] = "Folder"
            _R[148] = _R[148](_C[149][1], _C[150][1])
            if _R[148] then
                _pc = 5110482
            else
                _pc = 5103800
            end
        elseif _pc == 19100293 then
            _R[152] = _C[150][1]
            _R[151] = _R[152].IsA
            _C[6][1] = _R[151]
            _R[151] = _R[151](_R[152], "RemoteEvent")
            if _R[151] then
                _pc = 19101714
            else
                _pc = 19108399
            end
        elseif _pc == 19100951 then
            _C[6][1] = _C[53][1].Name
            _C[7][1] = _R[113].Name
            if _C[6][1] ~= _C[7][1] then
                _pc = 19108425
            else
                _pc = 19107436
            end
        elseif _pc == 19101256 then
            _C[44][1]:Destroy()
            local _tv1, _tv2 = _tfor_fn[17](_tfor_st[17], _tfor_var[17])
            _tfor_var[17] = _tv1
            if _tfor_var[17] ~= nil then
                _C[43][1], _C[44][1] = _tv1, _tv2
                _pc = 19107213
            else
                _pc = 19103733
            end
        elseif _pc == 19101714 then
            _C[6][1] = ipairs
            _C[7][1] = getconnections
            _C[9][1] = _C[150][1].OnClientEvent
            _C[7][1] = table.pack(_C[7][1](_C[9][1]))
            _R[29] = _C[7][1]
            _R[28], _R[29], _R[30] = _C[6][1](table.unpack(_R[29], 1, _R[29].n))
            _tfor_fn[13], _tfor_st[13], _tfor_var[13] = __tfor_prep(_R[28], _R[29], _R[30])
            local _tv1, _tv2 = _tfor_fn[13](_tfor_st[13], _tfor_var[13])
            _tfor_var[13] = _tv1
            if _tfor_var[13] ~= nil then
                _R[28], _R[29] = _tv1, _tv2
                while true do
                    _C[6][1] = hookfunction
                    _C[7][1] = _R[29].Function
                    _C[6][1](_C[7][1], _C[12][1])
                    local _tv1, _tv2 = _tfor_fn[13](_tfor_st[13], _tfor_var[13])
                    _tfor_var[13] = _tv1
                    if _tfor_var[13] ~= nil then
                        _R[28], _R[29] = _tv1, _tv2
                    else
                        break
                    end
                end
            end
            _C[9][1] = _C[150][1].OnClientEvent
            _C[9][1]:Connect(_C[12][1])
            local _tv1, _tv2 = _tfor_fn[7](_tfor_st[7], _tfor_var[7])
            _tfor_var[7] = _tv1
            if _tfor_var[7] ~= nil then
                _R[22], _R[23] = _tv1, _tv2
                _pc = 19103872
            else
                _pc = 19108902
            end
        elseif _pc == 19102222 then
            _C[9][1] = ipairs
            _C[6][1] = table.pack(_R[99].Players.LocalPlayer.PlayerScripts.Scripts:GetChildren())
            _C[43][1] = _C[9][1]
            _C[44][1] = _C[6][1]
            _C[43][1], _C[44][1], _C[45][1] = _C[43][1](table.unpack(_C[44][1], 1, _C[44][1].n))
            _tfor_fn[17], _tfor_st[17], _tfor_var[17] = __tfor_prep(_C[43][1], _C[44][1], _C[45][1])
            local _tv1, _tv2 = _tfor_fn[17](_tfor_st[17], _tfor_var[17])
            _tfor_var[17] = _tv1
            if _tfor_var[17] ~= nil then
                _C[43][1], _C[44][1] = _tv1, _tv2
                _pc = 19107213
            else
                _pc = 19103733
            end
        elseif _pc == 19102319 then
            _C[6][1] = hookfunction
            _C[7][1] = Helper_Orbs_Collect_2539({ { _R[114] } })
            _C[6][1](_C[10][1], _C[7][1])
            local _tv1, _tv2 = _tfor_fn[22](_tfor_st[22], _tfor_var[22])
            _tfor_var[22] = _tv1
            if _tfor_var[22] ~= nil then
                _R[58], _R[59] = _tv1, _tv2
                _pc = 19103422
            else
                _pc = 19103401
            end
        elseif _pc == 19102533 then
            local _tv1, _tv2 = _tfor_fn[17](_tfor_st[17], _tfor_var[17])
            _tfor_var[17] = _tv1
            if _tfor_var[17] ~= nil then
                _C[43][1], _C[44][1] = _tv1, _tv2
                _pc = 19107213
            else
                _pc = 19103733
            end
        elseif _pc == 19102758 then
            _C[9][1] = _C[7][1][_R[34]]
            _C[6][1] = type(_C[9][1])
            if _C[6][1] ~= "function" then
                _pc = 19108510
            else
                _pc = 19110078
            end
        elseif _pc == 19102951 then
            _C[6][1] = ipairs
            _C[9][1] = _R[262].ActivateFlag
            _C[7][1] = table.pack(debug.getupvalues(_C[9][1]))
            _R[38] = _C[7][1]
            _R[37], _R[38], _R[39] = _C[6][1](table.unpack(_R[38], 1, _R[38].n))
            _tfor_fn[15], _tfor_st[15], _tfor_var[15] = __tfor_prep(_R[37], _R[38], _R[39])
            _pc = 19103641
        elseif _pc == 19103321 then
            _R[262].ActivateFlag = ActivateFlag
            _R[262].DeactivateFlag = DeactivateFlag
            _R[262].animateFlag = _C[12][1]
            _R[262].animateWind = _C[12][1]
            _R[262].updateBillboards = _C[12][1]
            _R[264].ActivateSprinkler = _C[12][1]
            _C[9][1] = bit32.bor(2262018 - 4124659043, 0)
            _C[9][1] = bit32.bxor(71214450 + 183181039, _C[9][1])
            _C[10][1] = _C[9][1]
            _R[264].DeactivateSprinkler = DeactivateSprinkler
            _R[264].UpdateBillboards = _C[12][1]
            _R[264].SpinAnimation = _C[12][1]
            _R[264].AnimateSprinkler = _C[12][1]
            _C[7][1] = require
            _C[6][1] = _R[99]:GetService("ReplicatedStorage").Library
            _C[6][1] = _C[7][1](_C[6][1].Client.EventFishingCmds)
            _C[6][1].storageTask = _C[12][1]
            _C[6][1] = require
            _C[7][1] = _R[141].Library
            _C[9][1] = bit32.bxor(71214450, 2262018)
            _C[6][1] = _C[6][1](_C[7][1].Client.ZoneOfferCmds)
            _C[6][1].GetOffer = _C[12][1]
            _C[6][1].ApplyPriceArm = ApplyPriceArm
            _C[7][1] = fn_1756({ { _C[12][1] } })
            _C[9][1] = require
            _C[6][1] = _R[99]:GetService("ReplicatedStorage").Library
            _C[6][1] = table.pack(_C[9][1](_C[6][1].Client.OrnamentCmds))
            _C[7][1](270901120, table.unpack(_C[6][1], 1, _C[6][1].n))
            _C[9][1] = require
            _C[6][1] = _R[99]:GetService("ReplicatedStorage").Library
            _C[6][1] = table.pack(_C[9][1](_C[6][1].Client.TutorialCmds))
            _C[7][1](270901120, table.unpack(_C[6][1], 1, _C[6][1].n))
            _C[9][1] = require
            _C[6][1] = _R[99]:GetService("ReplicatedStorage").Library
            _C[6][1] = table.pack(_C[9][1](_C[6][1].Client.InterfaceScaling))
            _C[7][1](270901120, table.unpack(_C[6][1], 1, _C[6][1].n))
            _C[9][1] = getsenv
            _R[152] = _R[99]
            _C[6][1] = _R[152].GetService
            _R[153] = "Players"
            _R[151] = _C[6][1](_R[152], _R[153])
            _C[6][1] = table.pack(_C[9][1](_R[151].LocalPlayer.PlayerScripts.Scripts.Game["Physical Eggs Frontend 2"]))
            _C[7][1](270901120, table.unpack(_C[6][1], 1, _C[6][1].n))
            _C[6][1] = task.wait
            _C[6][1]()
            _C[6][1] = require
            _C[7][1] = _R[141].Library.Client.TabController
            _C[11][1] = _C[6][1](_C[7][1])
            _C[6][1] = _C[11][1].Get()
            if not (_C[6][1] ~= "PaidPowerup") then
                _C[6][1] = _C[11][1].CloseTab
                _C[6][1]()
            end
            _C[9][1] = ipairs
            _C[6][1] = table.pack(_R[113].PlayerScripts:GetChildren())
            _C[41][1] = _C[6][1]
            _R[40], _C[41][1], _R[42] = _C[9][1](table.unpack(_C[41][1], 1, _C[41][1].n))
            _tfor_fn[16], _tfor_st[16], _tfor_var[16] = __tfor_prep(_R[40], _C[41][1], _R[42])
            local _tv1, _tv2 = _tfor_fn[16](_tfor_st[16], _tfor_var[16])
            _tfor_var[16] = _tv1
            if _tfor_var[16] ~= nil then
                _R[40], _C[41][1] = _tv1, _tv2
                _pc = 19106444
            else
                _pc = 19102222
            end
        elseif _pc == 19103401 then
            _C[6][1] = _R[98].DEBUG
            if not (_C[6][1] ~= true) then
                _C[6][1] = pairs
                _C[9][1] = _C[6][1]
                _C[10][1] = _R[13]
                _C[9][1], _C[10][1], _C[11][1] = _C[9][1](_C[10][1])
                _tfor_fn[23], _tfor_st[23], _tfor_var[23] = __tfor_prep(_C[9][1], _C[10][1], _C[11][1])
                local _tv1, _tv2 = _tfor_fn[23](_tfor_st[23], _tfor_var[23])
                _tfor_var[23] = _tv1
                if _tfor_var[23] ~= nil then
                    _R[61], _R[62] = _tv1, _tv2
                    while true do
                        _C[9][1] = print
                        _C[10][1] = _R[61]
                        _C[11][1] = "="
                        _C[12][1] = _R[62]
                        _C[9][1](_C[10][1], _C[11][1], _C[12][1])
                        local _tv1, _tv2 = _tfor_fn[23](_tfor_st[23], _tfor_var[23])
                        _tfor_var[23] = _tv1
                        if _tfor_var[23] ~= nil then
                            _R[61], _R[62] = _tv1, _tv2
                        else
                            break
                        end
                    end
                end
            end
            _C[6][1] = task.spawn
            _C[6][1](Helper_Pets_ToggleFavoriteMode_2136({ { _R[99] }, { _R[114] } }))
            _C[6][1] = print
            _C[6][1](5)
            _C[6][1] = task.wait
            _C[7][1] = _R[3]
            _C[6][1]()
            _R[20] = Helper_Diamonds_2069({ { _R[132] } })
            _R[147] = Helper_HumanoidRootPart_2829({ { _R[113] } })
            _R[148] = Loader_Misc_2650({ { _R[129] } })
            _C[149][1] = nil
            _C[6][1] = bit32.bxor(_R[3], 485631270)
            _C[150][1] = _C[6][1]
            _R[151] = Loader_Part_2194({ { _R[147] }, _C[149], { _R[136] } })
            _R[152] = fn_1289({ { _R[255] } })
            _R[153] = EnvCheck_Fn_1155
            _R[154] = fn_177({ { _R[130] }, { _R[153] } })
            _C[6][1] = task.spawn
            _C[7][1] = Helper_Pick_Starter_Pets_1861({ { _R[115] }, { _R[114] } })
            _C[9][1] = bit32.bxor(_R[3], 239937361)
            _C[9][1] = bit32.bxor(134304540 + 295716382, _C[9][1])
            _C[155][1] = _C[9][1]
            _C[6][1](_C[7][1])
            _R[156] = EnvCheck_Fn_767
            _R[158] = Loader_Failed_to_claim_last_rew_2635({ { _R[115] }, { _R[116] }, { _R[142] }, { _R[141] } })
            _C[6][1] = task.spawn
            _C[6][1](fn_3209({ { _R[154] }, { Crypto_error_claim_reward_2838({ { _R[142] }, { _R[115] }, { _R[116] }, { _R[141] } }) } }))
            _C[6][1] = task.wait
            _C[6][1]()
            _R[159] = fn_1379({ { _R[115] }, { _R[131] } })
            _R[22] = {}
            _R[23] = { id = "Diamonds", zoneId = "Green Forest" }
            _C[7][1] = 134304540 // 60
            _R[23].tier = 1
            _C[24][1] = {
                id = "Tap Damage",
                zoneId = "Backyard",
                tier = 1,
            }
            _C[25][1] = {
                id = "Diamonds",
                zoneId = "Mine",
                tier = 2,
            }
            _C[26][1] = {
                id = "Drops",
                zoneId = "Crimson Forest",
                tier = 1,
            }
            _R[27] = {
                id = "Diamonds",
                zoneId = "Beach",
                tier = 3,
            }
            _R[28] = {
                id = "Luck",
                zoneId = "Shipwreck",
                tier = 1,
            }
            _R[29] = {
                id = "Coins",
                zoneId = "Pirate Cove",
                tier = 1,
            }
            _R[30] = {
                id = "Tap Damage",
                zoneId = "Shanty Town",
                tier = 2,
            }
            _R[31] = { id = "Diamonds", zoneId = "Wild West" }
            _C[7][1] = 2238409 // _R[3]
            _R[31].tier = 4
            _R[32] = {
                id = "Pet Damage",
                zoneId = "Mountains",
                tier = 2,
            }
            _R[33] = {}
            _C[10][1] = 0
            _C[9][1] = bit32.bor(_C[10][1], 0)
            _R[33].id = "Coins"
            _R[33].zoneId = "Ski Town"
            _R[33].tier = 2
            _R[34] = {
                id = "Drops",
                zoneId = "Obsidian Cave",
                tier = 2,
            }
            _R[35] = {
                id = "Luck",
                zoneId = "Metal Dojo",
                tier = 2,
            }
            _R[36] = {
                id = "Pet Damage",
                zoneId = "Samurai Village",
                tier = 3,
            }
            _R[37] = { id = "Tap Damage" }
            _C[7][1] = 0 ~= 0
            _R[37].zoneId = "Zen Garden"
            _R[37].tier = 3
            _R[38] = {
                id = "Luck",
                zoneId = "Fairy Castle",
                tier = 3,
            }
            _C[6][1] = bit32.lshift(0, 15)
            _R[39] = {
                id = "Coins",
                zoneId = "Rainbow River",
                tier = 3,
            }
            _R[40] = {
                id = "Diamonds",
                zoneId = "Ice Castle",
                tier = 5,
            }
            _C[41][1] = {
                id = "Drops",
                zoneId = "Firefly Cold Forest",
                tier = 3,
            }
            _R[42] = {
                id = "Tap Damage",
                zoneId = "Witch Marsh",
                tier = 4,
            }
            _C[43][1] = {
                id = "Luck",
                zoneId = "Haunted Mansion",
                tier = 4,
            }
            _C[44][1] = {
                id = "Coins",
                zoneId = "Gummy Forest",
                tier = 4,
            }
            _C[45][1] = {
                id = "Pet Damage",
                zoneId = "Cloud Houses",
                tier = 4,
            }
            _R[46] = {
                id = "Diamonds",
                zoneId = "Colorful Clouds",
                tier = 6,
            }
            _R[47] = {}
            _C[7][1] = _R[3]
            _R[47].id = "Tap Damage"
            _R[47].zoneId = "Tech Spawn"
            _R[47].tier = 5
            _C[48][1] = { id = "Luck", zoneId = "Data Tree Farm" }
            _C[6][1] = bit32.bxor(0, 285182777)
            _C[6][1] = bit32.bxor(_C[150][1], _C[6][1])
            _C[150][1] = _C[6][1]
            _C[48][1].tier = 5
            _R[49] = {
                id = "Drops",
                zoneId = "Cyber Cove",
                tier = 4,
            }
            _R[50] = {
                id = "Diamonds",
                zoneId = "Forcefield Mine",
                tier = 7,
            }
            _R[51] = {
                id = "Ultimates",
                zoneId = "Nexus",
                tier = 1,
            }
            _R[52] = {
                id = "Coins",
                zoneId = "Mutated Forest",
                tier = 5,
            }
            _C[53][1] = {
                id = "Pet Damage",
                zoneId = "UFO Forest",
                tier = 5,
            }
            _R[54] = {
                id = "Luck",
                zoneId = "Mothership Circuit Board",
                tier = 6,
            }
            _C[55][1] = { id = "Tap Damage" }
            _C[9][1] = 217860544
            _C[7][1] = bit32.band(_C[9][1], 0)
            _C[55][1].zoneId = "Cyberpunk Road"
            _C[55][1].tier = 6
            _C[56][1] = {
                id = "Diamonds",
                zoneId = "Dark Tech Ruins",
                tier = 3,
            }
            _R[57] = {}
            _C[6][1] = bit32.lshift(0, 2)
            _R[57].id = "Drops"
            _R[57].zoneId = "Beach"
            _R[57].tier = 5
            _R[58] = {
                id = "Ultimates",
                zoneId = "Glitch Forest",
                tier = 2,
            }
            _R[59] = {
                id = "Diamonds",
                zoneId = "Void Fracture",
                tier = 8,
            }
            _R[60] = {
                id = "Coins",
                zoneId = "Prison Yard",
                tier = 6,
            }
            _R[61] = {
                id = "Luck",
                zoneId = "Hacker Lab",
                tier = 7,
            }
            _R[62] = {
                id = "Tap Damage",
                zoneId = "Stone Forts",
                tier = 7,
            }
            _R[63] = {
                id = "Drops",
                zoneId = "Kawaii Village",
                tier = 6,
            }
            _R[64] = {
                id = "Diamonds",
                zoneId = "Rocky Ridge",
                tier = 9,
            }
            _R[65] = {
                id = "Tap Damage",
                zoneId = "Flora Falls",
                tier = 8,
            }
            _C[66][1] = {
                id = "Drops",
                zoneId = "Windmill Point",
                tier = 7,
            }
            _C[67][1] = { id = "Coins" }
            _C[7][1] = "Starroot Highlands"
            _C[67][1].zoneId = _C[7][1]
            _C[9][1] = 0 + 2469809943
            _C[67][1].tier = 7
            _R[68] = {
                id = "Pet Damage",
                zoneId = "Scribes Terrace",
                tier = 7,
            }
            _C[69][1] = {
                id = "Coins",
                zoneId = "Faerie Hex Glade",
                tier = 8,
            }
            _R[22][1] = _R[23]
            _R[22][2] = _C[24][1]
            _R[22][3] = _C[25][1]
            _R[22][4] = _C[26][1]
            _R[22][5] = _R[27]
            _R[22][6] = _R[28]
            _R[22][7] = _R[29]
            _R[22][8] = _R[30]
            _R[22][9] = _R[31]
            _R[22][10] = _R[32]
            _R[22][11] = _R[33]
            _R[22][12] = _R[34]
            _R[22][13] = _R[35]
            _R[22][14] = _R[36]
            _R[22][15] = _R[37]
            _R[22][16] = _R[38]
            _R[22][17] = _R[39]
            _R[22][18] = _R[40]
            _R[22][19] = _C[41][1]
            _R[22][20] = _R[42]
            _R[22][21] = _C[43][1]
            _R[22][22] = _C[44][1]
            _R[22][23] = _C[45][1]
            _R[22][24] = _R[46]
            _R[22][25] = _R[47]
            _R[22][26] = _C[48][1]
            _R[22][27] = _R[49]
            _R[22][28] = _R[50]
            _R[22][29] = _R[51]
            _R[22][30] = _R[52]
            _R[22][31] = _C[53][1]
            _R[22][32] = _R[54]
            _R[22][33] = _C[55][1]
            _R[22][34] = _C[56][1]
            _R[22][35] = _R[57]
            _R[22][36] = _R[58]
            _R[22][37] = _R[59]
            _R[22][38] = _R[60]
            _R[22][39] = _R[61]
            _R[22][40] = _R[62]
            _R[22][41] = _R[63]
            _R[22][42] = _R[64]
            _R[22][43] = _R[65]
            _R[22][44] = _C[66][1]
            _R[22][45] = _C[67][1]
            _R[22][46] = _R[68]
            _R[22][47] = _C[69][1]
            _R[23] = EnvCheck_Upgrades_Purchase_3355({ { _R[141] }, { _R[22] }, { _R[20] }, { _R[114] }, { _R[156] } })
            _C[24][1] = fn_1731({ { _R[130] }, { _R[113] } })
            _C[25][1] = fn_1328({ { _R[153] }, { _C[24][1] } })
            _C[26][1] = Helper_Coins_134({ { _R[152] }, { _R[132] } })
            _R[27] = Helper_Coins_881({ { _C[26][1] }, { _R[112] }, { _R[265] } })
            while true do
                while true do
                    _C[6][1] = task.wait
                    _C[7][1] = 0.5
                    _C[6][1](_C[7][1])
                    _C[6][1] = _R[115].Get()
                    if _C[6][1] then
                        break
                    end
                end
                _C[7][1] = _R[115].Get()
                _C[6][1] = _C[7][1].UnlockedZones
                if _C[6][1] then
                    break
                end
            end
            _C[6][1] = _C[25][1]()
            _C[6][1] = _C[6][1] ~= _R[152]()
            _C[7][1] = 0 // 133
            if _C[6][1] then
                _C[7][1] = _R[114].Invoke
                _C[9][1] = "World%dTeleport"
                _R[204] = _C[9][1]
                _C[6][1] = _R[204].format
                _R[205] = table.pack(_C[25][1]())
                _R[203] = table.pack(_C[6][1](_R[204], table.unpack(_R[205], 1, _R[205].n)))
                _C[7][1](table.unpack(_R[203], 1, _R[203].n))
                return
            end
            _R[28] = Loader_Fn_1072({ { _R[114] } })
            _R[29] = fn_1210({ { _R[115] } })
            _C[6][1] = getgenv()
            _C[9][1] = false
            _C[6][1].isCollectingRelics = _C[9][1]
            _C[6][1] = getgenv()
            _C[6][1].totalRelicsCollected = 0
            _R[30] = Crypto_Shiny_Relics_Collected_3133({ { _R[28] }, { _R[29] }, { _R[151] }, { _R[114] }, { _R[115] }, { _R[108] }, { _R[113] } })
            _R[31] = EnvCheck_Fn_2402({ { _R[152] }, { _R[115] }, { _R[116] } })
            _R[32] = EnvCheck_Fn_1874
            _R[33] = fn_258({ { _R[115] } })
            _R[34] = fn_2435({ { _R[256] }, { _R[152] } })
            _R[35] = fn_3271({ { _R[257] } })
            _R[36] = fn_586({ { _R[257] }, { _R[261] }, { _R[152] } })
            _R[37] = {}
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](220, 16, -196)
            _R[37][1] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](372, 16, -193)
            _R[37][2] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](531, 16, -188)
            _R[37][3] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](731, 16, -229)
            _R[37][4] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](862, 16, -181)
            _R[37][5] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](869, 16, 13)
            _R[37][6] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](693, 16, 17)
            _R[37][7] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](491, 16, 53)
            _R[37][8] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = bit32.bxor(2469809943, 4294967295)
            _C[9][1] = _C[6][1](375, 16, 12)
            _R[37][9] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](244, 16, 111)
            _R[37][10] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](198, 16, 238)
            _R[37][11] = _C[9][1]
            _C[6][1] = bit32.bor(0 - 1825157352, 0)
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](375, 16, 278)
            _R[37][12] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](520, 16, 281)
            _R[37][13] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](685, 16, 283)
            _R[37][14] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](865, 16, 306)
            _R[37][15] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](818, 16, 525)
            _R[37][16] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](694, 16, 485)
            _R[37][17] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = (1825157352 + 182559348) == 437609188
            _C[9][1] = _C[6][1](544, 16, 486)
            _R[37][18] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](373, 16, 484)
            _R[37][19] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](251, 16, 529)
            _R[37][20] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](205, -34, 783)
            _R[37][21] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](413, -34, 758)
            _R[37][22] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](535, -34, 799)
            _R[37][23] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = bit32.band(2469809944, 481041845)
            _C[9][1] = _C[6][1](796, 16, 802)
            _R[37][24] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](983, 16, 826)
            _R[37][25] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](939, 16, 1040)
            _R[37][26] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](833, 16, 1009)
            _R[37][27] = _C[9][1]
            _C[6][1] = (1825157352 + 384412532) == 33662948
            _C[6][1] = CFrame.new
            _C[9][1] = bit32.bor(1825157352 + 3441880926, 0)
            _C[9][1] = _C[6][1](625, 16, 1046)
            _R[37][28] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](503, 16, 1004)
            _R[37][29] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](383, 16, 1098)
            _R[37][30] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](343, 16, 1239)
            _R[37][31] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](503, 16, 1276)
            _R[37][32] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](703, 16, 1232)
            _R[37][33] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](802, 16, 1277)
            _R[37][34] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](951, 16, 1272)
            _R[37][35] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1145, 16, 1335)
            _R[37][36] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1136, 16, 1470)
            _R[37][37] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](981, 16, 1481)
            _R[37][38] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](819, 16, 1477)
            _R[37][39] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](688, 16, 1575)
            _R[37][40] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](644, 16, 1708)
            _R[37][41] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](815, 16, 1746)
            _R[37][42] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](970, 16, 1750)
            _R[37][43] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1152, 16, 1707)
            _R[37][44] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1265, 16, 1752)
            _R[37][45] = _C[9][1]
            _C[6][1] = 1
            _C[7][1] = 270798096
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1426, 16, 1782)
            _R[37][46] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1433, 16, 1938)
            _R[37][47] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1434, 16, 2095)
            _R[37][48] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1215, 16, 2144)
            _R[37][49] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1100, 16, 2094)
            _C[6][1] = 270798097 ~= 270798097
            _R[37][50] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](693, 16, 2144)
            _R[37][51] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](575, 16, 2105)
            _R[37][52] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](376, 16, 2147)
            _R[37][53] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](243, 16, 2145)
            _R[37][54] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = __imul32(270798097, _R[3])
            _C[9][1] = _C[6][1](239, 16, 2312)
            _R[37][55] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](241, 16, 2471)
            _R[37][56] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](236, 16, 2633)
            _R[37][57] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](455, 16, 2640)
            _R[37][58] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](576, 16, 2678)
            _R[37][59] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](776, 16, 2643)
            _R[37][60] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](893, 16, 2681)
            _R[37][61] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1051, 16, 2680)
            _R[37][62] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1232, 16, 2688)
            _R[37][63] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1189, 16, 2863)
            _R[37][64] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1190, 16, 3014)
            _R[37][65] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1178, 16, 3237)
            _R[37][66] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1049, 16, 3204)
            _R[37][67] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](848, 16, 3243)
            _R[37][68] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](732, 16, 3205)
            _R[37][69] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](574, 16, 3202)
            _R[37][70] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](415, 16, 3200)
            _R[37][71] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](240, 16, 3245)
            _R[37][72] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](238, 16, 3411)
            _R[37][73] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = 1957911799
            _C[10][1] = 1957911799
            _C[9][1] = _C[6][1](283, 16, 3607)
            _R[37][74] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](242, 16, 3731)
            _R[37][75] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](413, 16, 3756)
            _R[37][76] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](615, 16, 3720)
            _R[37][77] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](909, -34, 3754)
            _R[37][78] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1090, -34, 3763)
            _R[37][79] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1054, -34, 3937)
            _R[37][80] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[10][1] = bit32.bxor(1957911799, _R[3])
            _C[9][1] = _C[6][1](1050, -34, 4095)
            _R[37][81] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1048, -34, 4253)
            _R[37][82] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](728, 16, 4272)
            _R[37][83] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](534, 16, 4312)
            _R[37][84] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](402, 16, 4275)
            _R[37][85] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](245, 16, 4276)
            _R[37][86] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](105, 16, 4274)
            _R[37][87] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-82, 16, 4316)
            _R[37][88] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-80, 16, 4488)
            _R[37][89] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-82, 116, 4840)
            _R[37][90] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-86, 116, 5008)
            _R[37][91] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = bit32.band(2832796830, 3915823598)
            _C[9][1] = _C[6][1](-89, 116, 5167)
            _R[37][92] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-43, 116, 5368)
            _R[37][93] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-88, 116, 5489)
            _R[37][94] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-83, 116, 5648)
            _R[37][95] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-84, 116, 5805)
            _R[37][96] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-85, 116, 5944)
            _R[37][97] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-45, 116, 6163)
            _R[37][98] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-88, 160, 6432)
            _R[37][99] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9842, 16, -407)
            _R[37][100] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9710, 16, -363)
            _R[37][101] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9568, 16, -362)
            _R[37][102] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9410, 16, -368)
            _R[37][103] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9252, 16, -366)
            _R[37][104] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9095, 16, -368)
            _R[37][105] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-8937, 16, -366)
            _R[37][106] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-8779, 16, -368)
            _R[37][107] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-8576, 16, -406)
            _C[6][1] = bit32.bor(2822768782 + _R[3], 0)
            _R[37][108] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-8463, 16, -370)
            _R[37][109] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-8324, 16, -359)
            _R[37][110] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-8320, 16, -188)
            _R[37][111] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-8325, 16, -31)
            _R[37][112] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-8316, -34, 242)
            _R[37][113] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-8575, 15, 250)
            _R[37][114] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-8775, 15, 294)
            _R[37][115] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-8883, 15, 248)
            _R[37][116] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = bit32.band(3840234557, 2225756407)
            _C[9][1] = _C[6][1](-9052, 15, 251)
            _R[37][117] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9212, 15, 256)
            _R[37][118] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9371, 15, 253)
            _R[37][119] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9514, 15, 253)
            _R[37][120] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = (2225098805 + 486553476) == 523385040
            _C[9][1] = _C[6][1](-9774, 58, 251)
            _R[37][121] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9938, 58, 249)
            _R[37][122] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9956, 126, 619)
            _R[37][123] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9986, 126, 776)
            _R[37][124] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = bit32.bor(2225098805 - 2225756407, 0)
            _C[9][1] = _C[6][1](-9986, 126, 979)
            _R[37][125] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9690, 58, 1018)
            _R[37][126] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9426, 15, 1019)
            _R[37][127] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9225, 15, 984)
            _R[37][128] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[11][1] = 2225756407
            _C[9][1] = _C[6][1](-9119, 15, 1018)
            _R[37][129] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-8949, 15, 1023)
            _R[37][130] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-8802, 15, 1012)
            _R[37][131] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-8772, 15, 1160)
            _R[37][132] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-8771, 15, 1307)
            _R[37][133] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-8775, 15, 1478)
            _R[37][134] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-8774, 15, 1637)
            _R[37][135] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-8771, 15, 1795)
            _R[37][136] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-8770, 15, 1955)
            _R[37][137] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-8772, 15, 2114)
            _R[37][138] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-8778, 15, 2259)
            _R[37][139] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-8950, 15, 2253)
            _C[6][1] = 69554887
            _R[37][140] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9149, 15, 2289)
            _R[37][141] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9252, 15, 2254)
            _R[37][142] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9412, 15, 2251)
            _R[37][143] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9584, 15, 2255)
            _R[37][144] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9730, 15, 2255)
            _R[37][145] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9902, 15, 2254)
            _R[37][146] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10060, 15, 2255)
            _R[37][147] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10259, 15, 2291)
            _R[37][148] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10366, 15, 2253)
            _R[37][149] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10547, 15, 2258)
            _R[37][150] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10592, 15, 2428)
            _C[6][1] = bit32.lshift(69554887, 11)
            _R[37][151] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10582, 15, 2587)
            _R[37][152] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10601, 15, 2759)
            _R[37][153] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10427, 15, 2795)
            _R[37][154] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10283, 15, 2794)
            _R[37][155] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10124, 15, 2794)
            _R[37][156] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9953, 15, 2793)
            _R[37][157] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9776, 15, 2780)
            _C[6][1] = bit32.bor(110498523, 714487808)
            _R[37][158] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9760, 15, 2991)
            _R[37][159] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9800, 15, 3110)
            _R[37][160] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9790, 15, 3264)
            _R[37][161] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-9935, 15, 3268)
            _R[37][162] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10096, 15, 3270)
            _R[37][163] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10255, 15, 3269)
            _R[37][164] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10414, 15, 3269)
            _R[37][165] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10561, 15, 3266)
            _R[37][166] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = bit32.bxor(714487808, _R[3])
            _C[9][1] = _C[6][1](-10729, 15, 3267)
            _R[37][167] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10931, 15, 3302)
            _R[37][168] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-11047, 15, 3267)
            _R[37][169] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-11218, 15, 3258)
            _R[37][170] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-11259, 15, 3426)
            _R[37][171] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-11255, 15, 3582)
            _R[37][172] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-11254, 15, 3740)
            _R[37][173] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-11252, 15, 3898)
            _R[37][174] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-11253, 15, 4069)
            _R[37][175] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-11078, 15, 4104)
            _R[37][176] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10933, 15, 4106)
            _R[37][177] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10779, 15, 4102)
            _R[37][178] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10610, 15, 4105)
            _R[37][179] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10454, 15, 4107)
            _R[37][180] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10241, 15, 4066)
            _R[37][181] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10111, 15, 4101)
            _R[37][182] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10100, 15, 4246)
            _R[37][183] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10097, 15, 4406)
            _R[37][184] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10098, 15, 4578)
            _R[37][185] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10242, 15, 4591)
            _C[6][1] = bit32.bxor(781597403, 3537585)
            _R[37][186] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10401, 15, 4592)
            _R[37][187] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10560, 15, 4592)
            _R[37][188] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10761, 15, 4628)
            _R[37][189] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-10878, 15, 4594)
            _R[37][190] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-11049, 15, 4591)
            _R[37][191] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-11083, 15, 4761)
            _R[37][192] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-11085, 15, 4919)
            _R[37][193] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = bit32.bor(782483562, _R[3])
            _C[9][1] = _C[6][1](-11084, 15, 5078)
            _R[37][194] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-11085, 15, 5236)
            _R[37][195] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-11083, 15, 5394)
            _R[37][196] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-11082, 15, 5553)
            _R[37][197] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-11046, 15, 5753)
            _R[37][198] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-11080, 15, 5871)
            _R[37][199] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-2810, 16, -8504)
            _R[37][200] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-2632, 16, -8504)
            _R[37][201] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-2468, 16, -8504)
            _R[37][202] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-2262, 17, -8530)
            _R[37][203] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-2142, 17, -8506)
            _R[37][204] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-2684, 234, -12950)
            _R[37][205] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-3304, 294, -12949)
            _R[37][206] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-3894, 413, -12977)
            _R[37][207] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-4296, 595, -12928)
            _R[37][208] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-4775, 705, -12956)
            _R[37][209] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-2674, 224, -22086)
            _R[37][210] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-2296, 200, -22084)
            _R[37][211] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-2690, 200, -21714)
            _R[37][212] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-3021, 198, -22086)
            _R[37][213] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-2678, 197, -22480)
            _R[37][214] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](780, 16, -14326)
            _R[37][215] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](983, 16, -14331)
            _R[37][216] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1104, 16, -14326)
            _R[37][217] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1265, 16, -14327)
            _R[37][218] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1427, 16, -14321)
            _R[37][219] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](761, 16, -36328)
            _R[37][220] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](984, 16, -36331)
            _R[37][221] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1104, 16, -36325)
            _R[37][222] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = bit32.rshift(455015933, 27)
            _C[9][1] = _C[6][1](1265, 16, -36327)
            _R[37][223] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1427, 16, -36319)
            _R[37][224] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](780, 16, -24964)
            _R[37][225] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](984, 16, -24974)
            _R[37][226] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1104, 16, -24964)
            _R[37][227] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1265, 16, -24966)
            _R[37][228] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](1427, 16, -24966)
            _R[37][229] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](5457, 16, -20587)
            _R[37][230] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](5806, 101, -20588)
            _R[37][231] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](6156, 197, -20585)
            _R[37][232] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](6606, 316, -20583)
            _R[37][233] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](6987, 416, -20578)
            _R[37][234] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](8685, 211, -11335)
            _R[37][235] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](8855, 211, -11333)
            _R[37][236] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](9023, 211, -11333)
            _R[37][237] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](9183, 211, -11332)
            _C[6][1] = 3 + 0
            _R[37][238] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](9345, 211, -11331)
            _R[37][239] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-15715, 16, -396)
            _R[37][240] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-15513, 16, -408)
            _R[37][241] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-15397, 16, -397)
            _R[37][242] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-15239, 16, -396)
            _R[37][243] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-15081, 16, -399)
            _R[37][244] = _C[9][1]
            _C[6][1] = bit32.bxor(0, _R[3])
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14881, 16, -409)
            _R[37][245] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14766, 16, -396)
            _R[37][246] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14608, 16, -398)
            _R[37][247] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14449, 16, -396)
            _R[37][248] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14291, 16, -381)
            _R[37][249] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14279, 16, -188)
            _R[37][250] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14279, 16, -30)
            _R[37][251] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14269, 16, 171)
            _R[37][252] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14281, 16, 286)
            _R[37][253] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14278, 16, 456)
            _R[37][254] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14451, 16, 495)
            _R[37][255] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14610, 16, 495)
            _R[37][256] = _C[9][1]
            _C[6][1] = 268496356
            _C[7][1] = 3
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14767, 16, 498)
            _R[37][257] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14924, 16, 493)
            _R[37][258] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-15084, 16, 482)
            _R[37][259] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-15070, 16, 677)
            _R[37][260] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-15070, 16, 835)
            _R[37][261] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-15066, 16, 993)
            _R[37][262] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-15066, 16, 1152)
            _R[37][263] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-15077, 16, 1314)
            _R[37][264] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14886, 17, 1301)
            _R[37][265] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14727, 17, 1300)
            _R[37][266] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14526, 17, 1291)
            _R[37][267] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14409, 17, 1299)
            _R[37][268] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14252, 16, 1314)
            _R[37][269] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14233, 16, 1509)
            _R[37][270] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = bit32.bor(268496356 - 1699231004, 0)
            _C[9][1] = _C[6][1](-14236, 16, 1667)
            _R[37][271] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14228, 16, 1864)
            _R[37][272] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14240, 16, 1983)
            _R[37][273] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14251, 16, 2169)
            _R[37][274] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14411, 16, 2192)
            _R[37][275] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14569, 16, 2190)
            _R[37][276] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14727, 16, 2189)
            _R[37][277] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[9][1] = _C[6][1](-14885, 16, 2186)
            _R[37][278] = _C[9][1]
            _C[6][1] = CFrame.new
            _C[11][1] = 16
            _C[10][1] = -15045
            _C[12][1] = 2182
            _C[9][1] = _C[6][1](_C[10][1], _C[11][1], _C[12][1])
            _R[37][279] = _C[9][1]
            _C[6][1] = getgenv()
            _C[6][1] = _C[6][1].Config.ConsumeFlag
            if _C[6][1] then
                _C[6][1] = task.spawn
                _C[7][1] = fn_1550({ { _R[115] }, { _R[32] }, { _R[114] }, { _R[262] }, { _R[156] } })
                _C[6][1](_C[7][1])
            end
            _C[6][1] = getgenv()
            _C[6][1] = _C[6][1].Config.UseSprinkler
            if _C[6][1] then
                _C[6][1] = task.spawn
                _C[7][1] = fn_2289({ { _R[115] }, { _R[32] }, { _R[264] }, { _R[156] } })
                _C[6][1](_C[7][1])
            end
            _R[38] = fn_595({ { _R[37] } })
            _R[39] = Loader_Fn_2875({ { _R[130] }, { _R[113] }, { _R[153] }, { _R[159] }, { _R[38] }, { _R[151] } })
            _C[41][1] = false
            _C[6][1] = task.spawn
            _R[40] = {}
            _C[6][1](Loader_Fn_769({ { _R[152] }, { _C[25][1] }, { _R[130] }, { _R[40] }, { _R[30] }, { _R[39] }, _C[41], { _R[114] } }))
            _R[42] = fn_1312({ { _R[32] }, { _R[127] } })
            _C[43][1] = false
            _C[44][1] = nil
            _C[9][1] = Crypto_zoneBuyingInProgress_3051({ { _R[115] }, { _R[39] }, _C[43], _C[44], { _R[130] }, { _R[152] }, { _R[153] }, { _R[33] }, { _R[31] }, { _R[34] }, { _C[26][1] }, { _R[158] }, { _R[114] } })
            _C[6][1] = _R[114].Fired
            _C[7][1] = _C[6][1]("Zones_PurchaseComplete")
            _C[6][1] = _C[7][1].Connect
            _C[10][1] = Helper_Fire_Dojo_2835({ { _R[113] }, _C[43], _C[44], { _R[127] }, { _R[114] }, { _R[94] }, { _R[99] }, { _R[38] }, { _R[151] }, { _R[156] }, { _R[23] } })
            _C[6][1](_C[7][1], _C[10][1])
            _C[6][1] = task.spawn
            _C[6][1](_C[9][1])
            _C[6][1] = bit32.bxor(_R[3], 429405502)
            _R[46] = Helper_Supercomputer_Radio_2671({ { _R[148] }, { _R[152] }, { _R[151] } })
            teleportMutex = false
            _C[45][1] = bit32.bxor(_C[6][1], bit32.bxor(1699231004, 2067086556))
            teleportMutexTime = 0
            _R[47] = Loader_Supercomputer_Radio_221({ { _R[148] }, { _R[46] }, { _R[39] } })
            _C[48][1] = false
            _R[49] = Loader_Diamonds_2065({ _C[48], { _R[115] }, { _R[133] }, { _R[254] }, { _R[132] }, { _R[114] }, { _R[156] } })
            _R[50] = fn_2288({ { _R[254] } })
            _R[51] = Crypto_Diamonds_2625({ _C[48], { _R[115] }, { _R[133] }, { _R[113] }, { _R[94] }, { _R[117] }, { _R[50] }, { _R[132] }, { _R[47] }, { _R[114] }, { _R[156] } })
            _C[6][1] = 1699231004 * 2
            _R[52] = Crypto_PotatoMode_3078({ { _R[115] }, { _R[114] } })
            _C[6][1] = task.spawn
            _C[53][1] = bit32.bxor(_R[3], 270781002)
            _C[7][1] = fn_1896({ { _R[52] }, { _R[49] }, { _R[51] } })
            _C[9][1] = bit32.bxor(_C[53][1], 3398462008 - 3117979382)
            _C[53][1] = _C[9][1]
            _C[6][1](_C[7][1])
            _C[6][1] = getgenv()
            _C[6][1] = _C[6][1].Config.HatchEgg
            if _C[6][1] ~= false then
                _C[6][1] = Instance.new
                _C[9][1] = _C[6][1]("BindableEvent")
                _C[6][1] = _R[114].Fired
                _C[7][1] = _C[6][1]("Eggs_PlayOpenAnimation")
                _C[6][1] = _C[7][1].Connect
                _C[10][1] = fn_1218({ { _R[259] }, { _R[260] }, { _R[114] }, { _R[13] }, { _C[9][1] } })
                _C[6][1](_C[7][1], _C[10][1])
                _C[6][1] = task.spawn
                _C[7][1] = Crypto_TimeTrial_3205({ { _C[9][1] }, { _R[258] }, { _R[32] }, { _R[127] }, { _R[35] }, { _R[130] }, { _R[153] }, { _R[31] }, { _R[274] }, { _R[36] }, { _C[26][1] }, { _R[114] }, _C[111] })
                _C[6][1](_C[7][1])
                _C[9] = { _C[9][1] }
            end
            _C[6][1] = task.spawn
            _C[7][1] = EnvCheck_Ultra_Mastery_1058({ { _R[148] }, { _R[114] } })
            _C[6][1](_C[7][1])
            _C[6][1] = getgenv()
            _C[6][1] = _C[6][1].Config
            if _C[6][1] then
                _C[6][1] = getgenv()
                _C[6][1] = _C[6][1].Config.Webhook
                if _C[6][1] then
                    _C[6][1] = task.spawn
                    _C[6][1](EnvCheck_up_3_1_Name_2332({ { _R[115] }, { _R[130] }, { _R[113] }, { _R[108] } }))
                    _C[6][1] = task.spawn
                    _C[7][1] = EnvCheck_Items_Update_539({ { _R[115] }, { _R[270] }, { _R[271] }, { _R[118] }, { _R[110] }, { _R[267] }, { _R[108] }, { _R[265] }, { _R[20] }, { _R[273] }, { _R[113] }, { _R[114] } })
                    _C[6][1](_C[7][1])
                end
            end
            _C[6][1] = _R[98].AutoMail
            if _C[6][1] then
                _C[6][1] = _R[98].AutoMail.Enable
                if _C[6][1] then
                    _C[6][1] = task.spawn
                    _C[7][1] = Crypto_Pets_2998({ { _R[98] }, { _R[113] }, { _R[141] }, { _R[115] }, { _R[136] }, { _R[127] }, { _R[114] }, { _R[13] } })
                    _C[6][1](_C[7][1])
                end
            end
            _R[54] = {
                [8] = "Eight",
                [9] = "Nine",
                [10] = "Ten",
            }
            _C[55][1] = {}
            _C[56][1] = {}
            _R[57] = fn_825({ { _R[115] }, { _R[128] } })
            _R[58] = fn_3338({ { _R[115] }, { _R[141] } })
            _R[59] = Helper_Tier_sEquip_332({ { _R[57] }, { _R[58] }, { _R[125] }, { _R[54] }, { _R[126] } })
            _R[60] = fn_2075({ { _R[59] } })
            _R[61] = Helper_Enchant_Save_data_not_fo_1453({ { _R[115] }, { _R[95] } })
            _R[62] = fn_2889({ { _R[57] } })
            _R[63] = fn_2179({ { _R[115] }, { _R[128] } })
            _C[6][1] = bit32.bxor(_R[3], 38142942)
            _C[160][1] = _C[6][1]
            _R[162] = Loader_Fn_2563({ { _R[114] } })
            _C[6][1] = bit32.bor(2864232648 + 1483567605, 0)
            _C[163][1] = _C[6][1]
            _R[164] = Crypto_Enchant_Failed_to_equip_689({ { _R[61] }, { _R[62] }, { _R[59] }, { _R[114] }, _C[163] })
            _C[6][1] = bit32.bxor(3398462008, 3393437615)
            _C[6][1] = bit32.bxor(_C[160][1], _C[6][1])
            _C[160][1] = _C[6][1]
            _R[165] = fn_207({ { _R[63] }, { fn_2670 }, _C[55], { _R[57] }, _C[56] })
            _C[6][1] = bit32.bxor(_R[3], 311732813)
            _C[6][1] = bit32.bxor(_C[163][1], _C[6][1])
            _C[163][1] = _C[6][1]
            _R[166] = fn_1326({ { _R[57] }, _C[56] })
            _R[167] = fn_2510({ { _R[63] }, _C[55], { _R[166] } })
            _R[168] = EnvCheck_Fn_441({ { _R[165] }, { _R[61] }, { _R[162] }, { _R[164] }, { _R[166] }, { _R[63] }, _C[55] })
            _C[6][1] = task.defer
            _C[6][1](EnvCheck_Fn_1024({ { _R[99] }, { _R[115] } }))
            _C[6][1] = task.spawn
            _C[6][1](Crypto_ReplicatedStorage_2160({ { _R[99] }, { _R[115] } }))
            _C[6][1] = require
            _C[6][1] = _C[6][1](_R[99].ReplicatedStorage.Library.Client.LootboxCmds.LocationFinder)
            _C[9][1] = Crypto_HumanoidRootPart_2570({ { _R[140] } })
            _C[6][1].ComputePositions = _C[9][1]
            _C[6][1] = require
            _R[169] = _C[6][1](_R[73].LootboxCmds)
            _C[6][1] = require
            _R[170] = _C[6][1](_R[142].Items.LootboxItem)
            _C[6][1] = require
            _C[7][1] = _C[6][1](_R[141].Library.Directory.Lootboxes)
            _R[171] = {}
            _C[6][1] = pairs
            _C[9][1] = _C[6][1]
            _C[10][1] = _C[7][1]
            _C[9][1], _C[10][1], _C[11][1] = _C[9][1](_C[10][1])
            _C[66][1] = _C[11][1]
            _tfor_fn[24], _tfor_st[24], _tfor_var[24] = __tfor_prep(_C[9][1], _C[10][1], _C[66][1])
            _pc = 807601
        elseif _pc == 19103422 then
            _C[10][1] = _R[59].Function
            if not _C[10][1] then
                _C[10][1] = _R[59].fn
                if not _C[10][1] then
                    _C[10][1] = _R[59].func
                end
            end
            _C[6][1] = type(_C[10][1])
            if _C[6][1] ~= "function" then
                _pc = 19104427
            else
                _pc = 19106949
            end
        elseif _pc == 19103555 then
            _C[41][1]:Destroy()
            local _tv1, _tv2 = _tfor_fn[16](_tfor_st[16], _tfor_var[16])
            _tfor_var[16] = _tv1
            if _tfor_var[16] ~= nil then
                _R[40], _C[41][1] = _tv1, _tv2
                _pc = 19106444
            else
                _pc = 19102222
            end
        elseif _pc == 19103558 then
            _C[6][1] = _C[41][1].Name
            _C[7][1] = "Scripts"
            if _C[6][1] ~= _C[7][1] then
                _pc = 19103555
            else
                _pc = 19103563
            end
        elseif _pc == 19103563 then
            local _tv1, _tv2 = _tfor_fn[16](_tfor_st[16], _tfor_var[16])
            _tfor_var[16] = _tv1
            if _tfor_var[16] ~= nil then
                _R[40], _C[41][1] = _tv1, _tv2
                _pc = 19106444
            else
                _pc = 19102222
            end
        elseif _pc == 19103641 then
            local _tv1, _tv2 = _tfor_fn[15](_tfor_st[15], _tfor_var[15])
            _tfor_var[15] = _tv1
            if _tfor_var[15] ~= nil then
                _R[37], _R[38] = _tv1, _tv2
                _pc = 19110257
            else
                _pc = 19103321
            end
        elseif _pc == 19103733 then
            _C[9][1] = ipairs
            _C[6][1] = table.pack(_R[99].Players.LocalPlayer.PlayerScripts.Scripts.GUIs:GetChildren())
            _R[47] = _C[6][1]
            _R[46], _R[47], _C[48][1] = _C[9][1](table.unpack(_R[47], 1, _R[47].n))
            _tfor_fn[18], _tfor_st[18], _tfor_var[18] = __tfor_prep(_R[46], _R[47], _C[48][1])
            local _tv1, _tv2 = _tfor_fn[18](_tfor_st[18], _tfor_var[18])
            _tfor_var[18] = _tv1
            if _tfor_var[18] ~= nil then
                _R[46], _R[47] = _tv1, _tv2
                _pc = 19110080
            else
                _pc = 19110121
            end
        elseif _pc == 19103872 then
            _C[6][1] = _R[114].Fired
            _C[7][1] = _C[6][1](_R[23])
            if _C[7][1] then
                _C[6][1] = ipairs
                _C[9][1] = getconnections
                _C[7][1] = table.pack(_C[9][1](_C[7][1]))
                _C[25][1] = _C[6][1]
                _C[26][1] = _C[7][1]
                _C[25][1], _C[26][1], _R[27] = _C[25][1](table.unpack(_C[26][1], 1, _C[26][1].n))
                _tfor_fn[10], _tfor_st[10], _tfor_var[10] = __tfor_prep(_C[25][1], _C[26][1], _R[27])
                local _tv1, _tv2 = _tfor_fn[10](_tfor_st[10], _tfor_var[10])
                _tfor_var[10] = _tv1
                if _tfor_var[10] ~= nil then
                    _C[25][1], _C[26][1] = _tv1, _tv2
                    while true do
                        _C[6][1] = hookfunction
                        _C[7][1] = _C[26][1].Function
                        _C[6][1](_C[7][1], _C[12][1])
                        local _tv1, _tv2 = _tfor_fn[10](_tfor_st[10], _tfor_var[10])
                        _tfor_var[10] = _tv1
                        if _tfor_var[10] ~= nil then
                            _C[25][1], _C[26][1] = _tv1, _tv2
                        else
                            break
                        end
                    end
                end
            end
            _R[151] = _R[143]
            _C[150][1] = _R[151].FindFirstChild
            _C[6][1] = _C[150][1]
            _C[150][1] = _C[150][1](_R[151], _R[23])
            if _C[150][1] then
                _pc = 19100293
            else
                _pc = 19108399
            end
        elseif _pc == 19104079 then
            _C[7][1] = require
            _R[204] = _R[99]
            _R[203] = _R[204].GetService
            _C[6][1] = _R[203]
            _R[203] = _R[203](_R[204], "ReplicatedStorage")
            _C[9][1] = 68952432
            _C[6][1] = _R[203].Library.Functions.CreateParticleHost
            _C[7][1](_C[6][1])
            _R[204] = _R[99]
            _R[203] = _R[204].GetService
            _C[6][1] = _R[203]
            _R[203] = _R[203](_R[204], "ReplicatedStorage")
            _C[9][1] = _R[203].Library.Client.GoalCmds.Modules
            _C[6][1] = _C[9][1]:GetChildren()
            _C[7][1] = 14
            _C[9][1] = _C[6][1][_C[7][1]]
            if _C[9][1] then
                _pc = 19107646
            else
                _pc = 19104255
            end
        elseif _pc == 19104255 then
            _C[7][1] = require
            _C[6][1] = _R[99]:GetService("ReplicatedStorage").Library
            _C[6][1] = _C[7][1](_C[6][1].Client.WorldFX.Fireworks)
            _C[7][1] = bit32.bxor(4160662755, 4294967295)
            _C[6][1].Celebration = _C[12][1]
            _C[6][1].Explosion = _C[12][1]
            _C[6][1].Launch = _C[12][1]
            _C[6][1] = 68952432 == 191903596
            _R[65].PerformOpen = _C[12][1]
            _R[65].performAnimation = _C[12][1]
            _C[7][1] = require
            _R[204] = _R[99]
            _C[6][1] = _R[204].GetService
            _R[205] = "ReplicatedStorage"
            _R[203] = _C[6][1](_R[204], _R[205])
            _C[6][1] = _C[7][1](_R[203].Library.Client.NotificationCmds.NotificationInstance)
            _C[9][1] = bit32.bor(68952432 - 4055886765, 0)
            _C[19][1] = bit32.bor(134304540 - 4101358352, 0)
            _C[19][1] = bit32.bxor(_C[9][1], _C[19][1])
            _C[9][1] = _C[19][1]
            _C[6][1].new = new
            _C[6][1].HasCurrentTopNotification = HasCurrentTopNotification
            _C[6][1].GetTopContainerHeight = GetTopContainerHeight
            _R[18] = fn_654
            _C[6][1].GetBottomRenders = _R[18]
            _C[11][1].IsOpen = _C[12][1]
            _C[7][1] = _C[66][1].Invoke
            _C[11][1] = Helper_Hoverboard_IsEquipped_920({ { _C[7][1] } })
            _C[66][1].Invoke = _C[11][1]
            _C[6][1] = _R[98].CPUSaver
            if _C[6][1] then
                _C[11][1] = require
                _R[204] = _R[99]
                _R[203] = _R[204].GetService
                _C[6][1] = _R[203]
                _R[203] = _R[203](_R[204], "ReplicatedStorage")
                _C[6][1] = _C[11][1](_R[203].Library.Util.BreakablesUtil)
                _C[6][1].GetCircumference = _C[12][1]
                _R[151].Parent = _R[141]
            end
            _C[6][1] = task.wait
            _C[6][1]()
            _C[9] = { _C[9][1] }
            _C[6][1] = print
            _C[6][1](4)
            _C[6][1] = task.spawn
            _C[19][1] = 68952432 + 448898422
            _C[7][1] = Crypto_ReplicatedStorage_1930({ { _R[99] }, { _R[114] }, _C[19] })
            _C[9][1] = 134304540
            _C[10][1] = 68952432
            _C[19][1] = bit32.bxor(_C[19][1], bit32.bor(134304540 - 4080978202, 0))
            _C[6][1](_C[7][1])
            _C[11][1] = -math.huge
            _C[12][1] = math.huge
            _C[14][1] = math.huge
            _C[15][1] = math.huge
            _R[64].CombineDelay = _C[11][1]
            _R[64].CollectDistance = _C[12][1]
            _R[64].DefaultPickupDistance = _C[14][1]
            _R[64].CombineDistance = _C[15][1]
            _C[6][1] = ipairs
            _C[7][1] = getconnections
            _C[9][1] = table.pack(_R[114].Fired("Orbs: Create"))
            _C[7][1] = table.pack(_C[7][1](table.unpack(_C[9][1], 1, _C[9][1].n)))
            _C[9][1] = _C[6][1]
            _C[10][1] = _C[7][1]
            _C[9][1], _C[10][1], _C[11][1] = _C[9][1](table.unpack(_C[10][1], 1, _C[10][1].n))
            _tfor_fn[22], _tfor_st[22], _tfor_var[22] = __tfor_prep(_C[9][1], _C[10][1], _C[11][1])
            _pc = 19104427
        elseif _pc == 19104427 then
            local _tv1, _tv2 = _tfor_fn[22](_tfor_st[22], _tfor_var[22])
            _tfor_var[22] = _tv1
            if _tfor_var[22] ~= nil then
                _R[58], _R[59] = _tv1, _tv2
                _pc = 19103422
            else
                _pc = 19103401
            end
        elseif _pc == 19104597 then
            _R[204] = _C[53][1]
            _R[203] = _R[204].IsA
            _C[6][1] = _R[203]
            _R[203] = _R[203](_R[204], "Model")
            if _R[203] then
                _pc = 19100951
            else
                _pc = 19108716
            end
        elseif _pc == 19106444 then
            _C[6][1] = _C[41][1].Name
            if _C[6][1] ~= "Parallel Pet Actors" then
                _pc = 19110648
            else
                _pc = 19107114
            end
        elseif _pc == 19106559 then
            _pc = 19104255
        elseif _pc == 19106562 then
            _C[6][1] = require
            _C[6][1] = _C[6][1](_R[203])
            _C[6][1].Callback = _C[12][1]
            local _tv1, _tv2 = _tfor_fn[21](_tfor_st[21], _tfor_var[21])
            _tfor_var[21] = _tv1
            if _tfor_var[21] ~= nil then
                _C[55][1], _C[56][1] = _tv1, _tv2
                _pc = 19106566
            else
                _pc = 19106559
            end
        elseif _pc == 19106566 then
            _R[204] = _C[9][1]
            _R[203] = _R[204].FindFirstChild
            _C[6][1] = _R[203]
            _R[203] = _R[203](_R[204], _C[56][1])
            if _R[203] then
                _pc = 19106562
            else
                _pc = 19106572
            end
        elseif _pc == 19106572 then
            local _tv1, _tv2 = _tfor_fn[21](_tfor_st[21], _tfor_var[21])
            _tfor_var[21] = _tv1
            if _tfor_var[21] ~= nil then
                _C[55][1], _C[56][1] = _tv1, _tv2
                _pc = 19106566
            else
                _pc = 19106559
            end
        elseif _pc == 19106949 then
            _C[6][1] = debug.info
            _C[11][1] = "s"
            _C[9][1] = _C[6][1](_C[10][1], _C[11][1])
            if _C[9][1] ~= "ReplicatedStorage.Library.Client.OrbCmds" then
                _pc = 19104427
            else
                _pc = 19102319
            end
        elseif _pc == 19107022 then
            _C[6][1] = {}
            _C[7][1] = bit32.bxor(68952432, _R[3])
            _C[7][1] = (189731440 + 240864361) == 18648475
            _C[178][1] = "FarmEggs"
            _C[193][1] = "Sounds"
            _C[202][1] = "XMASPILLARS"
            _C[155][1] = "RenderedEggs"
            _C[160][1] = "Lootables"
            _C[163][1] = "BalloonGifts"
            _C[172][1] = "Cannons"
            _C[176][1] = "ExclusiveEggPets"
            _C[185][1] = "MagicOrbs"
            _C[194][1] = "Tiles"
            _C[198][1] = "TowerDefenseTowers"
            _C[199][1] = "Tycoons"
            _C[200][1] = "Ultimates"
            _R[162] = "Eggs"
            _R[166] = "Sprinklers"
            _R[170] = "Boats"
            _R[174] = "EventFishingPOIs"
            _R[186] = "MasteryCapes"
            _R[188] = "PaintSplotches"
            _R[203] = "CustomEggs"
            _C[6][1][1] = _C[155][1]
            _C[6][1][2] = "ZoneEggs"
            _C[6][1][3] = "VictoryScene"
            _C[6][1][4] = "InfinityEggs"
            _C[6][1][5] = "HiddenPresents"
            _C[6][1][6] = _C[160][1]
            _C[6][1][7] = "Ornaments"
            _C[6][1][8] = _R[162]
            _C[6][1][9] = _C[163][1]
            _C[6][1][10] = "Flags"
            _C[6][1][11] = "Plots"
            _C[6][1][12] = _R[166]
            _C[6][1][13] = "AnimatedCards"
            _C[6][1][14] = "BalloonGifts"
            _C[6][1][15] = "BlockWorlds"
            _C[6][1][16] = _R[170]
            _C[6][1][17] = "Booths"
            _C[6][1][18] = _C[172][1]
            _C[6][1][19] = "CardPacks"
            _C[6][1][20] = _R[174]
            _C[6][1][21] = "EventFishingSpots"
            _C[6][1][22] = _C[176][1]
            _C[6][1][23] = "ExclusiveEggs"
            _C[6][1][24] = _C[178][1]
            _C[6][1][25] = "Hoverboards"
            _C[6][1][26] = "Hunt"
            _C[6][1][27] = "Islands"
            _C[6][1][28] = "Items"
            _C[6][1][29] = "Lootbags"
            _C[6][1][30] = "Lootboxes"
            _C[6][1][31] = _C[185][1]
            _C[6][1][32] = _R[186]
            _C[6][1][33] = "Orbs"
            _C[6][1][34] = _R[188]
            _C[6][1][35] = "PetCubes"
            _C[6][1][36] = "Pickaxes"
            _C[6][1][37] = "PrisonFriends"
            _C[6][1][38] = "Ski Chairs"
            _C[6][1][39] = _C[193][1]
            _C[6][1][40] = _C[194][1]
            _C[6][1][41] = "TowerDefenseEnemies"
            _C[6][1][42] = "TowerDefenseMaps"
            _C[6][1][43] = "TowerDefenseProjectiles"
            _C[6][1][44] = _C[198][1]
            _C[6][1][45] = _C[199][1]
            _C[6][1][46] = _C[200][1]
            _C[6][1][47] = "VFX"
            _C[6][1][48] = _C[202][1]
            _C[6][1][49] = _R[203]
            _C[6][1][50] = "HiddenPresents"
            _C[6][1][51] = "ShinyRelics"
            _C[7][1] = ipairs
            _R[153], _R[154], _C[155][1] = _C[7][1](_C[6][1])
            _tfor_fn[19], _tfor_st[19], _tfor_var[19] = __tfor_prep(_R[153], _R[154], _C[155][1])
            _pc = 19109307
        elseif _pc == 19107073 then
            local _tv1, _tv2 = _tfor_fn[18](_tfor_st[18], _tfor_var[18])
            _tfor_var[18] = _tv1
            if _tfor_var[18] ~= nil then
                _R[46], _R[47] = _tv1, _tv2
                _pc = 19110080
            else
                _pc = 19110121
            end
        elseif _pc == 19107114 then
            local _tv1, _tv2 = _tfor_fn[16](_tfor_st[16], _tfor_var[16])
            _tfor_var[16] = _tv1
            if _tfor_var[16] ~= nil then
                _R[40], _C[41][1] = _tv1, _tv2
                _pc = 19106444
            else
                _pc = 19102222
            end
        elseif _pc == 19107213 then
            _C[6][1] = _C[44][1].Name
            if _C[6][1] ~= "GUIs" then
                _pc = 19101256
            else
                _pc = 19102533
            end
        elseif _pc == 19107436 then
            local _tv1, _tv2 = _tfor_fn[20](_tfor_st[20], _tfor_var[20])
            _tfor_var[20] = _tv1
            if _tfor_var[20] ~= nil then
                _R[52], _C[53][1] = _tv1, _tv2
                _pc = 19104597
            else
                _pc = 19104079
            end
        elseif _pc == 19107646 then
            _C[7][1] = ipairs
            _C[6][1] = {}
            _C[56][1] = _C[6][1]
            _R[58] = "Gold Machine"
            _R[61] = "Rebirth Shrines"
            _C[56][1][1] = "Egg Slots"
            _C[56][1][2] = _R[58]
            _C[56][1][3] = "Pet Slots"
            _C[56][1][4] = "Rainbow Machine"
            _C[56][1][5] = _R[61]
            _C[56][1][6] = "Upgrade Enchants Machine"
            _C[56][1][7] = "Upgrade Potions Machine"
            _C[55][1] = _C[7][1]
            _C[56][1] = _C[6][1]
            _C[55][1], _C[56][1], _R[57] = _C[55][1](_C[56][1])
            _tfor_fn[21], _tfor_st[21], _tfor_var[21] = __tfor_prep(_C[55][1], _C[56][1], _R[57])
            _pc = 19106572
        elseif _pc == 19108357 then
            local _tv1, _tv2 = _tfor_fn[16](_tfor_st[16], _tfor_var[16])
            _tfor_var[16] = _tv1
            if _tfor_var[16] ~= nil then
                _R[40], _C[41][1] = _tv1, _tv2
                _pc = 19106444
            else
                _pc = 19102222
            end
        elseif _pc == 19108399 then
            local _tv1, _tv2 = _tfor_fn[7](_tfor_st[7], _tfor_var[7])
            _tfor_var[7] = _tv1
            if _tfor_var[7] ~= nil then
                _R[22], _R[23] = _tv1, _tv2
                _pc = 19103872
            else
                _pc = 19108902
            end
        elseif _pc == 19108425 then
            _C[53][1]:Destroy()
            local _tv1, _tv2 = _tfor_fn[20](_tfor_st[20], _tfor_var[20])
            _tfor_var[20] = _tv1
            if _tfor_var[20] ~= nil then
                _R[52], _C[53][1] = _tv1, _tv2
                _pc = 19104597
            else
                _pc = 19104079
            end
        elseif _pc == 19108510 then
            _tfor_var[12] = _tfor_fn[12](_tfor_st[12], _tfor_var[12])
            if _tfor_var[12] ~= nil then
                _R[34] = _tfor_var[12]
                _pc = 19102758
            else
                _pc = 19102951
            end
        elseif _pc == 19108716 then
            local _tv1, _tv2 = _tfor_fn[20](_tfor_st[20], _tfor_var[20])
            _tfor_var[20] = _tv1
            if _tfor_var[20] ~= nil then
                _R[52], _C[53][1] = _tv1, _tv2
                _pc = 19104597
            else
                _pc = 19104079
            end
        elseif _pc == 19108902 then
            _C[6][1] = task.wait
            _C[6][1](1)
            _C[14][1] = {}
            _C[15][1] = _R[47].AddBeginListener
            _C[16][1] = bit32.bor(2430780418 + 1927052531, 0)
            _C[7][1] = fn_2125({ { _C[15][1] }, { _C[14][1] } })
            _C[9][1] = bit32.bxor(_R[3], 174077776)
            _C[9][1] = bit32.bxor(_C[16][1], _C[9][1])
            _C[16][1] = _C[9][1]
            _R[47].AddBeginListener = _C[7][1]
            _R[47].AddEndListener = AddEndListener
            _R[47].FireInitialEvents = _C[12][1]
            _R[47].Ready = Ready
            _C[6][1] = _R[3]
            _R[258].initUI = _C[12][1]
            _R[258].initInteracts = _C[12][1]
            _R[258].GetShowCurrency = _C[12][1]
            source1 = "    local RunService = ...\r\n    for _, conn in ipairs(getconnections(RunService.RenderStepped)) do\r\n        local ok, info = pcall(debug.getinfo, conn.Function)\r\n        if ok and info and info.source and string.find(info.source, \"Random Event Manager\") then\r\n            conn:Disable()\r\n        end\r\n    end\r\n    "
            _C[6][1] = loadstring(source1)
            _C[6][1](_R[138])
            _C[6][1] = task.wait
            _C[6][1]()
            _C[6][1] = print
            _C[6][1](11)
            _R[46].CreateDial = _C[12][1]
            _C[6][1] = _R[46].Confetti
            _C[6][1].Play = _C[12][1]
            _R[46].Flash = _C[12][1]
            _R[46].Transition = Transition
            _C[6][1] = require
            _C[7][1] = _C[6][1](_R[141].Library.Client.WorldFX)
            _C[6][1] = pairs
            _R[31], _R[32], _R[33] = _C[6][1](_C[7][1])
            _tfor_fn[9], _tfor_st[9], _tfor_var[9] = __tfor_prep(_R[31], _R[32], _R[33])
            _tfor_var[9] = _tfor_fn[9](_tfor_st[9], _tfor_var[9])
            if _tfor_var[9] ~= nil then
                _R[31] = _tfor_var[9]
                while true do
                    _C[7][1][_R[31]] = _C[12][1]
                    _tfor_var[9] = _tfor_fn[9](_tfor_st[9], _tfor_var[9])
                    if _tfor_var[9] ~= nil then
                        _R[31] = _tfor_var[9]
                    else
                        break
                    end
                end
            end
            _C[6][1] = require
            _C[6][1] = _C[6][1](_R[141].Library.Client.GUI)
            _R[17] = Instance.new("ScreenGui")
            _R[17].Name = "DummyGui"
            _R[17].Enabled = false
            _R[17].Parent = _R[113].PlayerGui
            _C[9][1] = "Frame"
            _C[7][1] = Instance.new(_C[9][1])
            _C[7][1].Name = "Main"
            _C[7][1].Parent = _R[17]
            _C[7][1] = Instance.new("Frame")
            _C[7][1].Name = "Frame"
            _C[7][1].Parent = _R[17]
            _C[6][1].ProgressBars = ProgressBars({ { _R[17] } })
            _C[9][1] = fn_3168({ { _R[17] } })
            _C[6][1].Get = _C[9][1]
            _C[6][1] = require
            _C[6][1] = _C[6][1](_R[141].Library.Client.Message)
            _C[6][1].New = _C[12][1]
            _C[6][1] = require
            _C[7][1] = _R[141].Library
            _C[11][1] = 2430780418
            _C[10][1] = bit32.band(_C[11][1], 71214450)
            _C[7][1] = _C[6][1](_C[7][1].Client.AchievementCmds)
            _C[6][1] = pairs
            _R[34], _R[35], _R[36] = _C[6][1](_C[7][1])
            _tfor_fn[12], _tfor_st[12], _tfor_var[12] = __tfor_prep(_R[34], _R[35], _R[36])
            _pc = 19108510
        elseif _pc == 19109191 then
            _C[6][1] = print
            _C[7][1] = 22
            _C[6][1](_C[7][1])
            _C[6][1] = task.wait
            _C[6][1]()
            _C[9][1] = ipairs
            _C[6][1] = table.pack(_R[136]:GetChildren())
            _C[53][1] = _C[6][1]
            _R[52], _C[53][1], _R[54] = _C[9][1](table.unpack(_C[53][1], 1, _C[53][1].n))
            _tfor_fn[20], _tfor_st[20], _tfor_var[20] = __tfor_prep(_R[52], _C[53][1], _R[54])
            _pc = 19108716
        elseif _pc == 19109300 then
            _C[6][1] = bit32.bxor(189731440, 257110784)
            _pc = 19109191
        elseif _pc == 19109307 then
            local _tv1, _tv2 = _tfor_fn[19](_tfor_st[19], _tfor_var[19])
            _tfor_var[19] = _tv1
            if _tfor_var[19] ~= nil then
                _R[49], _R[50] = _tv1, _tv2
                _pc = 19109308
            else
                _pc = 19109300
            end
        elseif _pc == 19109308 then
            _R[204] = _R[151]
            _R[203] = _R[204].FindFirstChild
            _C[6][1] = _R[203]
            _R[203] = _R[203](_R[204], _R[50])
            if _R[203] then
                _pc = 19109330
            else
                _pc = 19109307
            end
        elseif _pc == 19109330 then
            _R[203]:Destroy()
            local _tv1, _tv2 = _tfor_fn[19](_tfor_st[19], _tfor_var[19])
            _tfor_var[19] = _tv1
            if _tfor_var[19] ~= nil then
                _R[49], _R[50] = _tv1, _tv2
                _pc = 19109308
            else
                _pc = 19109300
            end
        elseif _pc == 19110078 then
            _C[7][1][_R[34]] = _C[12][1]
            _tfor_var[12] = _tfor_fn[12](_tfor_st[12], _tfor_var[12])
            if _tfor_var[12] ~= nil then
                _R[34] = _tfor_var[12]
                _pc = 19102758
            else
                _pc = 19102951
            end
        elseif _pc == 19110080 then
            _C[6][1] = _R[47].Name
            if _C[6][1] ~= "Mailbox" then
                _pc = 19110680
            else
                _pc = 19107073
            end
        elseif _pc == 19110121 then
            _R[152] = _R[136]
            _R[151] = _R[152].FindFirstChild
            _C[6][1] = _R[151]
            _R[151] = _R[151](_R[152], "__THINGS")
            if _R[151] then
                _pc = 19107022
            else
                _pc = 19109191
            end
        elseif _pc == 19110249 then
            _C[6][1] = debug.info
            _C[10][1] = _R[38]
            _C[11][1] = "n"
            _C[9][1] = _C[6][1](_C[10][1], _C[11][1])
            _C[6][1] = "updateBillboards"
            if _C[9][1] ~= _C[6][1] then
                _pc = 19103641
            else
                _pc = 19110251
            end
        elseif _pc == 19110251 then
            _C[6][1] = hookfunction
            _C[7][1] = fn_411
            _C[6][1](_R[38], _C[7][1])
            local _tv1, _tv2 = _tfor_fn[15](_tfor_st[15], _tfor_var[15])
            _tfor_var[15] = _tv1
            if _tfor_var[15] ~= nil then
                _R[37], _R[38] = _tv1, _tv2
                _pc = 19110257
            else
                _pc = 19103321
            end
        elseif _pc == 19110257 then
            _C[6][1] = type(_R[38])
            if _C[6][1] ~= "function" then
                _pc = 19103641
            else
                _pc = 19110249
            end
        elseif _pc == 19110648 then
            _C[6][1] = _C[41][1].Name
            _C[7][1] = "ParallelPetExport"
            if _C[6][1] ~= _C[7][1] then
                _pc = 19103558
            else
                _pc = 19108357
            end
        elseif _pc == 19110680 then
            _R[47]:Destroy()
            local _tv1, _tv2 = _tfor_fn[18](_tfor_st[18], _tfor_var[18])
            _tfor_var[18] = _tv1
            if _tfor_var[18] ~= nil then
                _R[46], _R[47] = _tv1, _tv2
                _pc = 19110080
            else
                _pc = 19110121
            end
        else
            break
        end
    end
end

return Main(...)
