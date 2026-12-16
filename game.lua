-- This file was deobfuscated by Nexus Deobfuscator | https://discord.gg/FxB7RpF4vn
local v1 = "R7E38"

for v2 = 0, 10 do
    if v2 == 0 then
        if v1 ~= "R7E38" then
            while true do

            end

            break
        end

        v1 = false
        continue
    end

    if v2 == 1 then

    elseif v2 == 2 then
        v1 = true
    else
        if v2 == 3 then
            if v1 == true then
                continue
            end

            while true do

            end

            break
        end

        if v2 == 4 then
            v1 = true
        else
            if v2 == 5 then
                if v1 == true then
                    continue
                end

                while true do

                end

                break
            end

            if v2 == 6 then
                v1 = false
            else
                if v2 == 7 then
                    if v1 == false then
                        continue
                    end

                    while true do

                    end

                    break
                end

                if v2 == 8 then
                    v1 = true
                else
                    if v2 == 9 then
                        if v1 == true then
                            continue
                        end

                        while true do

                        end

                        break
                    end

                    if v2 == 10 then
                        v1 = true
                    end
                end
            end
        end
    end
end

v1 = true

local function v3()
    error("Tamper Detected!")
end

local function v4()

end

pcall(v4)

local v5 = table and table.unpack
local v6 = v5 or unpack
v5 = math.random(3, 65)
local v7 = 0
local v8 = v5

local function v9()
    return "DsRvG5fS2" / (3083071 - "VC5hC8xn" ^ 9408403)
end

v5 = 0
local v10 = ({pcall(v9)})[2]
v9 = tonumber(string.gmatch(tostring(v10), ":(%d*):")())
local v11 = v9

for v12 = 1, v8 do
    local v13 = math.random(1, 100)
    local v14 = math.random(0, 255)
    local v15 = math.random(1, v13)
    local v16 = math.random(1, 2) == 1
    local v17 = v10:gsub(":(%d*):", ":" .. tostring(math.random(0, 10000)) .. ":")
    local v21 = {pcall(function()
        local v18 = math.random(1, 2) == 1 or v12 == v8

        if v18 then
            v18 = tonumber(string.gmatch(tostring(({pcall(function()
                return "wcq6S" / (1841764 - "dGAHArO" ^ 9455932)
            end)})[2]), ":(%d*):")())
            v1 = v1 and v11 == v18
        end

        if v16 then
            error(v17, 0)
        end

        local v19 = {}

        for v20 = 1, v13 do
            v19[v20] = math.random(0, 255)
        end

        v19[v15] = v14
        return v6(v19)
    end)}

    if v16 then
        v1 = v1 and (v21[1] == false and v21[2] == v17)
    else
        v1 = v1 and v21[1]
        v5 = (v5 + v21[v15 + 1]) % 256
        v7 = (v7 + v14) % 256
    end
end

v1 = v1 and v5 == v7

if v1 then
    local v22 = {SCAN_DURATION = 6, COORDINATOR_URL = "https://scantravel-production.up.railway.app", API_KEY = "anhman123", API_TIMEOUT = 10, MAX_RETRY = 3, WATCHDOG_TIMEOUT = 30, YEN_MIN_VALUE = 1000, LESTER_ENABLED = true, TARGET_GANGS = {"NoFind"}, BOSS_NORMAL = {"Yakuza Kyodai"}, BOSS_SUPER = {"Zun", "Wakamo Juria", "Hino Ushio", "Hiroshi Ryu", "Ryu Ken", "Nouchimaku Ipo", "Brekdak", "Kwan Jin-soo", "Andre Araújo"}}
    local v23 = game:GetService("Players")
    local v24 = game:GetService("TeleportService")
    local v25 = game:GetService("HttpService")

    repeat
        task.wait()
    until v23.LocalPlayer

    local v26 = v23.LocalPlayer
    v4 = getgenv()
    v4.__merchantScannerGen = (getgenv().__merchantScannerGen or 0) + 1
    local v27

    function v5()
        return getgenv().__merchantScannerGen ~= v27
    end

    v27 = getgenv().__merchantScannerGen
    local v28 = v5

    if getgenv().__merchantScannerTeleportConn then
        pcall(function()
            getgenv().__merchantScannerTeleportConn:Disconnect()
        end)
        getgenv().__merchantScannerTeleportConn = nil
    end

    local function v29()
        local function v30(v31)
            if not v31 or v31 == "" then
                return nil
            end

            local v32 = v31:lower()

            for v33, v34 in ipairs(v22.BOSS_SUPER or {}) do
                if v32:find(v34:lower(), 1, true) then
                    return v34, "super"
                end
            end

            for v35, v36 in ipairs(v22.BOSS_NORMAL or {}) do
                if v32:find(v36:lower(), 1, true) then
                    return v36, "normal"
                end
            end

            return nil
        end

        local v37 = {}
        local v38

        local function v39()
            for v40, v41 in ipairs(workspace:GetDescendants()) do
                if v41:IsA("Model") then
                    local v42, v43 = v30(v41.Name)

                    if not v42 then
                        local v44 = v41:FindFirstChildOfClass("Humanoid")

                        if v44 then
                            local v45 = {v30(v44.DisplayName)}
                            local v46 = v45[2]
                            v42 = v45[1]
                            v43 = v46
                        end
                    end

                    if v42 and not v38[v42] then
                        v38[v42] = true
                        table.insert(v37, {name = v42, type = v43})
                    end
                end
            end
        end

        v38 = {}
        pcall(v39)
        return v37
    end

    local function v47()
        if not v22.TARGET_GANGS or # v22.TARGET_GANGS == 0 then
            return nil
        end

        local v48
        pcall(function()
            for v49, v50 in ipairs(workspace:GetDescendants()) do
                if v50:IsA("TextLabel") and (v50.Parent and v50.Parent:IsA("SurfaceGui")) then
                    local v51 = v50.Text

                    if v51:lower():find("gym") then
                        local v52 = v51:gsub("'s GYM", ""):gsub("'S GYM", ""):gsub("'s Gym", ""):gsub("'S gym", ""):gsub("^%s+", ""):gsub("%s+$", "")

                        for v53, v54 in ipairs(v22.TARGET_GANGS) do
                            if v52:lower():find(v54:lower()) then
                                v48 = v52
                                return 
                            end
                        end
                    end
                end
            end
        end)
        return v48
    end

    local function v55()
        for v56, v57 in ipairs(workspace:GetDescendants()) do
            if v57:IsA("ProximityPrompt") then
                local v58 = (v57.ObjectText .. " " .. v57.ActionText .. " " .. v57.Name):lower()

                if v58:find("traveler") or v58:find("merchant") then
                    return v57
                end

                continue
            end
        end

        return nil
    end

    local v59 = os.clock()

    local function v60()
        v59 = os.clock()
    end

    local function v61()
        print("📖 [ĐỌC DỮ LIỆU] Đang phân tích giao diện mua bán...")
        local v62 = {}
        local v63 = v26:FindFirstChild("PlayerGui")

        if not v63 then
            return v62
        end

        task.wait(0.5)
        local v64 = v63:FindFirstChild("Merchant", true)

        if not v64 then
            warn("❌ Không tìm thấy Merchant GUI")
            return v62
        end

        print("✅ Merchant GUI: " .. v64:GetFullName())
        local v65 = {}
        local v66

        for v67, v68 in ipairs(v64:GetDescendants()) do
            if v68:IsA("TextLabel") or v68:IsA("TextButton") then
                local v69 = (v68.Text or ""):gsub("<[^>]+>", ""):match("^%s*(.-)%s*$")
                local v70 = v69 or ""

                if v70 ~= "" then
                    if v70:match("^[xX]%d+$") then
                        v66 = {type = "quantity", value = v70:match("%d+")}
                    elseif v70:find("¥") then
                        v69 = v70:match("¥%s*(%d+)")
                        v66 = {type = "yen", value = v69 and "¥ " .. v69 or v70}
                    elseif v70:match("^%d+$") then
                        local v71 = tonumber(v70)
                        v66 = v71 and v71 >= v22.YEN_MIN_VALUE and {type = "yen", value = "¥ " .. v70} or {type = "ac_coin", value = v70}
                    else
                        v66 = {type = "name", value = v70}
                    end

                    table.insert(v65, v66)

                    if v66.type == "yen" then
                        print(string.format("[Yên] %s", v66.value))
                    elseif v66.type == "ac_coin" then
                        print(string.format("[AC Coin] %s", v66.value))
                    else
                        print(string.format("[%s] %s", v66.type, v66.value))
                    end
                end
            end
        end

        print("📊 [SPY] Đã thu thập " .. # v65 .. " nhãn dữ liệu.")
        local v72 = {"TRAVELING WARES", "X", "BUY", "MUA", "CLOSE", "ĐÓNG"}

        local function v73(v74)
            local v75 = v74:upper()

            for v76, v77 in ipairs(v72) do
                if v75 == v77 then
                    return true
                end
            end

            return # v74 <= 2
        end

        local v78

        for v79, v80 in ipairs(v65) do
            if v80.type == "quantity" then
                if v78 and v78.name ~= "" then
                    table.insert(v62, v78)
                    print(string.format("✅ ITEM: name=%s | qty=x%s | Yên=%s | AC Coin=%s", v78.name, v78.quantity, v78.yen ~= "" and v78.yen or "N/A", v78.ac_coin ~= "" and v78.ac_coin or "N/A"))
                end

                v78 = {name = "", quantity = v80.value, yen = "", ac_coin = ""}
            elseif v80.type == "yen" then
                if v78 then
                    v78.yen = v80.value
                end
            elseif v80.type == "ac_coin" then
                if v78 then
                    v78.ac_coin = v80.value
                end
            elseif v80.type == "name" then
                if v78 and (v78.name == "" and not v73(v80.value)) then
                    v78.name = v80.value
                end
            end
        end

        if v78 and v78.name ~= "" then
            table.insert(v62, v78)
            print(string.format("✅ ITEM: name=%s | qty=x%s | Yên=%s | AC Coin=%s", v78.name, v78.quantity, v78.yen ~= "" and v78.yen or "N/A", v78.ac_coin ~= "" and v78.ac_coin or "N/A"))
        end

        print("=" .. string.rep("=", 40))

        for v81, v82 in ipairs(v62) do
            print(string.format("[quantity] x%s", v82.quantity))
            print(string.format("[name] %s", v82.name))
            print(string.format("[Yên] %s", v82.yen ~= "" and v82.yen or "N/A"))
            print(string.format("[AC Coin] %s", v82.ac_coin ~= "" and v82.ac_coin or "N/A"))
            print("---")
        end

        print("📊 [TỔNG KẾT] Đã thu thập " .. # v62 .. " sản phẩm")
        return v62
    end

    local function v83(v84)
        if not v84 or not v84.Parent then
            return 
        end

        local function v85(v86)
            local v87 = v86:WaitForChild("Head", 5)

            if not v87 then
                return 
            end

            local v88 = v87:FindFirstChild("LesterESP")

            if v88 then
                v88:Destroy()
            end

            local v89 = v86:FindFirstChild("LesterHighlight")

            if v89 then
                v89:Destroy()
            end

            local v90 = Instance.new("BillboardGui")
            v90.Name = "LesterESP"
            v90.Adornee = v87
            v90.Size = UDim2.new(0, 200, 0, 50)
            v90.StudsOffset = Vector3.new(0, 3, 0)
            v90.AlwaysOnTop = true
            v90.Parent = v87
            local v91 = Instance.new("TextLabel")
            v91.Size = UDim2.new(1, 0, 1, 0)
            v91.BackgroundTransparency = 1
            v91.TextColor3 = Color3.fromRGB(255, 50, 50)
            v91.TextStrokeTransparency = 0
            v91.TextScaled = true
            v91.Text = "🎯 " .. v84.DisplayName
            v91.Font = Enum.Font.GothamBold
            v91.Parent = v90
            local v92 = Instance.new("Highlight")
            v92.Name = "LesterHighlight"
            v92.FillColor = Color3.fromRGB(255, 0, 0)
            v92.OutlineColor = Color3.fromRGB(255, 255, 0)
            v92.FillTransparency = 0.5
            v92.OutlineTransparency = 0
            v92.Parent = v86
        end

        if v84.Character then
            v85(v84.Character)
        end

        v84.CharacterAdded:Connect(v85)
    end

    local v93

    local function v94()
        if # v93 == 0 then
            return {}
        end

        local v95 = {}
        local v96 = {}

        for v97, v98 in ipairs(v23:GetPlayers()) do
            if not v96[v98] then
                for v99, v100 in ipairs(v93) do
                    if v98.Name:lower() == v100:lower() or v98.DisplayName:lower() == v100:lower() then
                        v96[v98] = true
                        table.insert(v95, v98)
                        break
                    end
                end
            end
        end

        return v95
    end

    local v101 = v22.COORDINATOR_URL
    local v102 = v101.gsub

    local function v103(v104)
        if not v104 then
            return nil
        end

        local v105, v106 = v104:match("(%d+):(%d+)")

        if not (v105 and v106) then
            return nil
        end

        return tonumber(v105) * 60 + tonumber(v106)
    end

    local v107 = v102(v101, "/+$", "")
    local v108
    local v109
    local v110
    local v111

    local function v112()
        local v113 = v60()

        for v114 = 1, v22.MAX_RETRY do
            v113 = v108("GET", "/claim")
            local v115 = v113

            if v113 then
                local v116 = {pcall(function()
                    return v25:JSONDecode(v115)
                end)}
                v113 = v116[1]
                local v117 = v116[2]

                if v113 then
                    v113 = v117 and v117.jobId
                end

                if v113 then
                    v109 = v117.jobId
                    v110 = v117.index
                    v111 = v117.total
                    print(string.format("🎯 [CLAIM] Nhận JobID [%d/%d]: %s", v110, v111, v109))
                    return v109
                end

                warn(string.format("⚠️ [CLAIM] Thử lần %d/%d thất bại, thử lại...", v114, v22.MAX_RETRY))
                task.wait(1.5)
                continue
            end

            warn(string.format("⚠️ [CLAIM] Thử lần %d/%d thất bại, thử lại...", v114, v22.MAX_RETRY))
            task.wait(1.5)
        end

        warn("❌ [CLAIM] Không nhận được JobID sau " .. v22.MAX_RETRY .. " lần thử!")
        return nil
    end

    local function v118(v119, v120, v121)
        local v122 = {["Content-Type"] = "application/json"}

        if v22.API_KEY ~= "" then
            v122["X-Api-Key"] = v22.API_KEY
        end

        for v123 = 1, 4 do
            local v124 = false
            local v125
            local v126
            local v129 = task.spawn(function()
                local v127 = {pcall(function()
                    return request({Url = v107 .. v120, Method = v119, Headers = v122, Body = v121 and v25:JSONEncode(v121) or nil, Timeout = v22.API_TIMEOUT})
                end)}
                local v128 = v127[2]
                v125 = v127[1]
                v126 = v128
                v124 = true
            end)
            local v130 = 0

            while true do
                if not v124 and v130 < v22.API_TIMEOUT then
                    task.wait(0.1)
                    v130 = v130 + 0.1
                    continue
                end

                break
            end

            if not v124 then
                pcall(function()
                    task.cancel(v129)
                end)
                warn(string.format("⏳ [API] Timeout sau %ds (%s), thử lại (lần %d/4)...", v22.API_TIMEOUT, v120, v123))
            else
                if not v125 then
                    warn("❌ [API] Request lỗi: " .. tostring(v126))
                    return nil
                end

                if v126.StatusCode == 200 then
                    return v126.Body
                end

                if v126.StatusCode == 429 then
                    local v131 = tonumber(v126.Headers and v126.Headers["retry-after"]) or v123 * 1.5 + math.random()
                    warn(string.format("⏳ [API] 429 Too Many Requests (%s), đợi %.1fs (lần %d/4)", v120, v131, v123))
                    task.wait(v131)
                    continue
                end

                warn(string.format("❌ [API] HTTP %d: %s", v126.StatusCode, tostring(v126.Body)))
                return nil
            end
        end

        warn(string.format("❌ [API] Vẫn lỗi (429/timeout) sau nhiều lần thử (%s), bỏ qua.", v120))
        return nil
    end

    local function v132(v133)
        if not v133 then
            return 
        end

        local v134 = v108("POST", "/skip/" .. v133)
        local v135 = v134

        if v134 then
            local v136 = {pcall(function()
                return v25:JSONDecode(v135)
            end)}
            v134 = v136[1]
            local v137 = v136[2]

            if v134 then
                v134 = v137 and v137.success
            end

            if v134 then
                print(string.format("📌 [SKIP] Đã đánh dấu skip: %s (%d/%d tổng skip)", v133, v137.skipCount or 0, v137.total or 0))
            end
        end
    end

    v108 = v118

    local function v138(v139)
        local v140 = v139 and v139:match("(%d+):(%d+)")
        local v141 = v140

        if v140 then
            v140 = nil
        end

        if v140 then
            local v142 = tonumber(v141) * 60 + tonumber(nil)
            local v143 = math.floor((v142 + 10) / 90)

            if v143 > 0 then
                local v144 = v143 * 90

                if v142 >= v144 - 10 and v142 < v144 then
                    print("🌀 [LESTER] Rift sắp xuất hiện trong ~" .. v144 - v142 .. " phút (Server Age: " .. v139 .. ")")
                elseif v142 >= v144 and v142 <= v144 + 10 then
                    print("🌀 [LESTER] Rift đã xuất hiện ~" .. v142 - v144 .. " phút trước (Server Age: " .. v139 .. ")")
                end
            end
        end

        pcall(function()
            local v145 = {"rift", "portal", "anomaly", "dimension"}

            for v146, v147 in ipairs(workspace:GetDescendants()) do
                for v148, v149 in ipairs(v145) do
                    if v147.Name:lower():find(v149) and (v147:IsA("Model") or v147:IsA("Folder")) then
                        local v150 = {}
                        print("🌀 [LESTER] Phát hiện Rift trong workspace: " .. v147.Name)
                        return unpack(v150)
                    end
                end
            end
        end)
    end

    local function v151()
        local v152 = v108("GET", "/lester/targets")
        local v153 = v152

        if not v152 then
            warn("⚠️ [LESTER] Không lấy được danh sách target player từ cPanel, dùng cache cũ.")
            return 
        end

        local v154 = {pcall(function()
            return v25:JSONDecode(v153)
        end)}
        v152 = v154[1]
        local v155 = v154[2]

        if v152 then
            v152 = v155 and type(v155.targets) == "table"
        end

        if v152 then
            v93 = v155.targets
        end
    end

    local v156

    local function v157()
        task.spawn(function()
            while true do
                task.wait(5)

                if v28() then
                    print("🛑 [WATCHDOG] Phát hiện bản chạy mới hơn → dừng watchdog cũ.")
                    return 
                end

                local v158 = os.clock() - v59

                if v158 >= v22.WATCHDOG_TIMEOUT then
                    warn(string.format("⏰ [WATCHDOG] Không hoạt động %.0fs (>= %ds) → tự động hop lại!", v158, v22.WATCHDOG_TIMEOUT))
                    v60()

                    if v156 then
                        v156()
                    end
                end
            end
        end)
    end

    local function v159(v160, v161)
        local v162 = v108("POST", "/scan", {jobId = game.JobId, placeId = tostring(game.PlaceId), position = {x = v161.X, y = v161.Y, z = v161.Z}, items = v160})
        local v163 = v162

        if not v162 then
            warn("❌ [SCAN] Gửi dữ liệu quét về coordinator thất bại.")
            return 
        end

        local v164 = {pcall(function()
            return v25:JSONDecode(v163)
        end)}
        v162 = v164[1]
        local v165 = v164[2]

        if v162 then
            v162 = v165
        end

        if v162 then
            if v165.matched and v165.matched > 0 then
                print(string.format("🎯 [SCAN] Khớp target (%d món): %s", v165.matched, table.concat(v165.items or {}, ", ")))
            else
                print("ℹ️ [SCAN] Đã gửi dữ liệu, không có món nào khớp target.")
            end
        end
    end

    local function v166(v167, v168, v169)
        v108("POST", "/lester/report", {jobId = game.JobId, ageMinutes = v167, gang = v168, bosses = v169})
    end

    local function v170()
        local v171 = v26:FindFirstChild("PlayerGui")
        local v172 = v171

        if v171 then
            local v175 = {pcall(function()
                local v173 = v172:FindFirstChild("Main")

                if v173 then
                    local v174 = v173:FindFirstChild("LabelAge", true)

                    if v174 and v174.Text then
                        v173 = v174.Text:match("%d+:%d+:%d+")

                        if v173 then
                            return v173
                        end

                        return nil
                    end
                end

                return nil
            end)}
            local v176 = v175[2]

            if v175[1] and v176 then
                return v176
            end

            local v177
            pcall(function()
                for v178, v179 in ipairs(v172:GetDescendants()) do
                    local v180 = v179:IsA("TextLabel") and v179.Text:match("%d+:%d+:%d+")

                    if v180 then
                        v180 = v179.Text:match("%d+:%d+:%d+")
                        v177 = v180
                        break
                    end
                end
            end)

            if v177 then
                return v177
            end

            return nil
        end

        return nil
    end

    local function v181()
        local v182
        pcall(function()
            for v183, v184 in ipairs(workspace:GetDescendants()) do
                if v184:IsA("TextLabel") and (v184.Parent and v184.Parent:IsA("SurfaceGui")) then
                    local v185 = v184.Text

                    if v185:lower():find("gym") then
                        local v186 = v185:gsub("'s GYM", ""):gsub("'S GYM", ""):gsub("'s Gym", ""):gsub("'S gym", ""):gsub("^%s+", ""):gsub("%s+$", "")

                        if v186 ~= "" then
                            v182 = v186
                            break
                        end

                        continue
                    end
                end
            end
        end)
        return v182
    end

    local function v187(v188)
        local v189 = v188 and v188:match("(%d+):(%d+)")
        local v190 = v189

        if v189 then
            v189 = nil
        end

        if v189 then
            v189 = tonumber(v190)
            local v191 = tonumber(nil)

            if v189 % 2 ~= 0 and v191 >= 55 then
                print("⏰ [LESTER] Boss sắp xuất hiện trong ~5 phút (Server Age: " .. v188 .. ")")
            end
        end
    end

    local function v192(v193, v194)
        v108("POST", "/lester/report-find", {type = v193, jobId = game.JobId, players = v193 == "player" and v194 or nil, name = v193 == "gang" and v194 or nil, bosses = v193 == "boss" and v194 or nil})
    end

    v93 = {}

    local function v195()
        local v196 = v22.LESTER_ENABLED

        if not v196 then
            return 
        end

        if v28() then
            return 
        end

        v151()
        v196 = v170()
        local v197 = v196
        v196 = v103(v196)
        local v198 = v196
        v196 = v181()
        local v199 = v196
        v196 = v29()
        local v200 = v196

        if v198 then
            v166(v198, v199, v196)
            print(string.format("📡 [LESTER] Đã báo cáo tuổi server (%s) + gang (%s) + %d boss", v197, tostring(v199), # v196))
        end

        if v197 then
            v187(v197)
            v138(v197)
        end

        v196 = v94()

        if # v196 > 0 then
            local v201 = {}

            for v202, v203 in ipairs(v196) do
                table.insert(v201, v203.Name)
                v83(v203)
            end

            print(string.format("🎯 [LESTER] Tìm thấy %d target player: %s", # v196, table.concat(v201, ", ")))
            v192("player", v201)
        end

        local v204 = v47()

        if v204 then
            print("🎯 [LESTER] Tìm thấy target gang: " .. v204)
            v192("gang", v204)
        end

        if # v200 > 0 then
            local v205 = {}

            for v206, v207 in ipairs(v200) do
                table.insert(v205, (v207.type == "super" and "SUPER BOSS " or "BOSS ") .. v207.name)
            end

            print(string.format("👹 [LESTER] Phát hiện %d boss: %s", # v200, table.concat(v205, ", ")))
            v192("boss", v200)
        end
    end

    local function v208(v209)
        print("🎯 [BƯỚC 4] Đang kích hoạt ProximityPrompt để mở UI...")

        if not v209 or not v209.Parent then
            warn("❌ [LỖI] ProximityPrompt không còn tồn tại!")
            return nil
        end

        local v210 = Vector3.new(0, 0, 0)

        if v209.Parent:IsA("BasePart") then
            v210 = v209.Parent.Position
        elseif v209.Parent:FindFirstChildWhichIsA("BasePart") then
            v210 = v209.Parent:FindFirstChildWhichIsA("BasePart").Position
        end

        print("📍 Vị trí NPC: " .. tostring(v210))
        local v211 = v209.MaxActivationDistance
        v209.MaxActivationDistance = math.huge
        task.wait(0.2)

        if fireproximityprompt then
            fireproximityprompt(v209)
            print("⚡ [KÍCH HOẠT] fireproximityprompt thành công!")
        else
            v209:InputHoldBegin()
            task.wait(v209.HoldDuration + 0.05)
            v209:InputHoldEnd()
        end

        print("⏳ Đang chờ UI load...")
        task.wait(2)
        local v212 = v61()

        if # v212 > 0 then
            v159(v212, v210)
        else
            warn("⚠️ Không đọc được hàng, thử lại lần 2...")
            task.wait(2)
            local v213 = v61()

            if # v213 > 0 then
                v159(v213, v210)
            else
                warn("❌ Vẫn không đọc được sau 2 lần thử, bỏ qua NPC này.")
            end
        end

        task.spawn(function()
            task.wait(1)

            if v209 and v209.Parent then
                v209.MaxActivationDistance = v211
            end
        end)
        print("🎉 [THÀNH CÔNG] Đã hoàn tất quy trình!")
        return v210
    end

    function v156()
        local v214 = v28()

        if v214 then
            print("🛑 [HOP] Bản chạy này đã cũ (có bản mới hơn) → không hop nữa.")
            return 
        end

        v60()
        v214 = v108("GET", "/lester/join")
        local v215 = v214

        if v214 then
            v214 = v214 ~= "" and v214 ~= "NONE"
        end

        if v214 then
            local v216 = v215:gsub("%s+", "")
            print("🕵️ [LESTER] Dashboard yêu cầu nhảy thẳng tới: " .. v216)
            pcall(function()
                v24:TeleportToPlaceInstance(game.PlaceId, v216, v26)
            end)
            return 
        end

        v214 = v112()
        local v217 = v214

        if not v214 then
            warn("❌ [HOP] Không claim được JobID, thử lại sau 3 giây...")
            task.wait(3)
            v214 = v112()
            v217 = v214

            if not v214 then
                warn("❌ [HOP] Coordinator không phản hồi, dừng!")
                return 
            end

            print(string.format("🌍 [HOP] Đang chuyển tới [%d/%d]: %s", v110 or 0, v111 or 0, v214))
            pcall(function()
                v24:TeleportToPlaceInstance(game.PlaceId, v217, v26)
            end)
            return 
        end

        print(string.format("🌍 [HOP] Đang chuyển tới [%d/%d]: %s", v110 or 0, v111 or 0, v217))
        pcall(function()
            v24:TeleportToPlaceInstance(game.PlaceId, v217, v26)
        end)
    end

    getgenv().__merchantScannerTeleportConn = v24.TeleportInitFailed:Connect(function(v218, v219, v220)
        if v28() then
            return 
        end

        warn("⚠️ Teleport thất bại: " .. tostring(v220))
        task.wait(1.5)
        v156()
    end)
    task.spawn(function()
        if not game:IsLoaded() then
            game.Loaded:Wait()
        end

        task.wait(1)

        if v28() then
            print("🛑 [START] Có bản chạy mới hơn khi vừa khởi động → thoát, không chạy song song.")
            return 
        end

        print("=" .. string.rep("=", 50))
        print("🚀 [START] BẮT ĐẦU CHẾ ĐỘ TÌM KIẾM THƯƠNG NHÂN")
        print("🌐 Coordinator: " .. v22.COORDINATOR_URL)
        print(string.format("⏰ Watchdog: ép hop lại nếu im lặng quá %ds", v22.WATCHDOG_TIMEOUT))
        print("=" .. string.rep("=", 50))
        v60()
        v157()
        task.spawn(function()
            if v28() then
                return 
            end

            task.wait(1)
            pcall(v195)
        end)
        local v221 = 0
        local v222
        local v223

        while true do
            if v221 < v22.SCAN_DURATION then
                if v28() then
                    print("🛑 [QUÉT] Có bản chạy mới hơn → dừng vòng quét cũ.")
                    return 
                end

                print(string.format("⏳ [QUÉT] Đang tìm kiếm... (%.1f/%d giây)", v221, v22.SCAN_DURATION))
                local v224 = v55()
                v223 = v224

                if v224 then
                    break
                end

                task.wait(0.5)
                v221 = v221 + 0.5
                continue
            end

            if v28() then
                print("🛑 [QUÉT] Có bản chạy mới hơn sau vòng quét → dừng, không hop nữa.")
                return 
            end

            if false and v223 then
                print("=" .. string.rep("=", 50))
                print("🎉 [BƯỚC 1] ĐÃ TÌM THẤY TRAVELING MERCHANT!")
                print("📍 Vị trí: " .. v223:GetFullName())
                print("=" .. string.rep("=", 50))

                for v225 = 1, 3 do
                    print("\7")
                    task.wait(0.3)
                end

                v132(game.JobId)
                print("⏳ [BƯỚC 2] Đợi 1 giây...")
                task.wait(1)
                print("🔍 [BƯỚC 3] Quét lại ProximityPrompt...")
                v222 = v55() or v223

                if v222 and v222.Parent then
                    print("✅ Dùng prompt: " .. v222:GetFullName())
                    v208(v222)
                    print("🔄 [TIẾP TỤC] Đã xử lý NPC, tiếp tục tìm server mới...")
                    task.wait(2)
                    v156()
                    return 
                end

                warn("❌ Prompt đã mất, hop server...")
                v156()
                return 
            end

            print("=" .. string.rep("=", 50))
            print("❌ Không tìm thấy NPC sau " .. v22.SCAN_DURATION .. " giây → Hop server")
            print("=" .. string.rep("=", 50))
            v156()
            return 
        end

        if v28() then
            print("🛑 [QUÉT] Có bản chạy mới hơn sau vòng quét → dừng, không hop nữa.")
            return 
        end

        v222 = true

        if true then
            v222 = v223
        end

        if v222 then
            print("=" .. string.rep("=", 50))
            print("🎉 [BƯỚC 1] ĐÃ TÌM THẤY TRAVELING MERCHANT!")
            print("📍 Vị trí: " .. v223:GetFullName())
            print("=" .. string.rep("=", 50))

            for v226 = 1, 3 do
                print("\7")
                task.wait(0.3)
            end

            v132(game.JobId)
            print("⏳ [BƯỚC 2] Đợi 1 giây...")
            task.wait(1)
            print("🔍 [BƯỚC 3] Quét lại ProximityPrompt...")
            v222 = v55() or v223

            if v222 and v222.Parent then
                print("✅ Dùng prompt: " .. v222:GetFullName())
                v208(v222)
                print("🔄 [TIẾP TỤC] Đã xử lý NPC, tiếp tục tìm server mới...")
                task.wait(2)
                v156()
                return 
            end

            warn("❌ Prompt đã mất, hop server...")
            v156()
            return 
        end

        print("=" .. string.rep("=", 50))
        print("❌ Không tìm thấy NPC sau " .. v22.SCAN_DURATION .. " giây → Hop server")
        print("=" .. string.rep("=", 50))
        v156()
    end)
    return 
end

return (function()
    while true do
        local v227 = getfenv().l2
        local v228 = getfenv().l1
        getfenv().l1 = v227
        getfenv().l2 = v228
        v3()
    end
end)()
