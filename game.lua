local CONFIG = {
	SCAN_DURATION = 6,
	COORDINATOR_URL = "https://scantravel-production.up.railway.app",
	API_KEY = "anhman123",
	API_TIMEOUT = 10,
	MAX_RETRY = 3,
	WATCHDOG_TIMEOUT = 30,
	YEN_MIN_VALUE = 1000,
	LESTER_ENABLED = true,
	TARGET_GANGS = { "NoFind" },
	BOSS_NORMAL = { "Yakuza Kyodai" },
	BOSS_SUPER = {
		"Zun",
		"Wakamo Juria",
		"Hino Ushio",
		"Hiroshi Ryu",
		"Ryu Ken",
		"Nouchimaku Ipo",
		"Brekdak",
		"Kwan Jin-soo",
		"Andre Araújo",
	},
}

local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")

repeat
	task.wait()
until Players.LocalPlayer

local LocalPlayer = Players.LocalPlayer
local env = getgenv()
env.__merchantScannerGen = (env.__merchantScannerGen or 0) + 1
local currentGen = env.__merchantScannerGen

local function isSuperseded()
	return env.__merchantScannerGen ~= currentGen
end

if env.__merchantScannerTeleportConn then
	pcall(function()
		env.__merchantScannerTeleportConn:Disconnect()
	end)
	env.__merchantScannerTeleportConn = nil
end

local function scanBosses()
	local function matchBoss(nameStr)
		if not nameStr or nameStr == "" then
			return nil
		end
		local lower = nameStr:lower()

		for _, bossName in ipairs(CONFIG.BOSS_SUPER or {}) do
			if lower:find(bossName:lower(), 1, true) then
				return bossName, "super"
			end
		end

		for _, bossName in ipairs(CONFIG.BOSS_NORMAL or {}) do
			if lower:find(bossName:lower(), 1, true) then
				return bossName, "normal"
			end
		end

		return nil
	end

	local found = {}
	local seen = {}

	pcall(function()
		for _, obj in ipairs(workspace:GetDescendants()) do
			if obj:IsA("Model") then
				local bossName, bossType = matchBoss(obj.Name)
				if not bossName then
					local hum = obj:FindFirstChildOfClass("Humanoid")
					if hum then
						bossName, bossType = matchBoss(hum.DisplayName)
					end
				end

				if bossName and not seen[bossName] then
					seen[bossName] = true
					table.insert(found, { name = bossName, type = bossType })
				end
			end
		end
	end)

	return found
end

local function findTargetGang()
	if not CONFIG.TARGET_GANGS or #CONFIG.TARGET_GANGS == 0 then
		return nil
	end

	local matchedGang
	pcall(function()
		for _, obj in ipairs(workspace:GetDescendants()) do
			if obj:IsA("TextLabel") and obj.Parent and obj.Parent:IsA("SurfaceGui") then
				local txt = obj.Text or ""
				if txt:lower():find("gym") then
					local clean = txt
						:gsub("'s GYM", "")
						:gsub("'S GYM", "")
						:gsub("'s Gym", "")
						:gsub("'S gym", "")
						:gsub("^%s+", "")
						:gsub("%s+$", "")

					for _, target in ipairs(CONFIG.TARGET_GANGS) do
						if clean:lower():find(target:lower(), 1, true) then
							matchedGang = clean
							return
						end
					end
				end
			end
		end
	end)

	return matchedGang
end

local function findMerchantPrompt()
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("ProximityPrompt") then
			local info = (tostring(obj.ObjectText) .. " " .. tostring(obj.ActionText) .. " " .. tostring(obj.Name)):lower()
			if info:find("traveler") or info:find("merchant") then
				return obj
			end
		end
	end
	return nil
end

local lastActivity = os.clock()
local function touchActivity()
	lastActivity = os.clock()
end

local function parseMerchantGui()
	print("📖 [ĐỌC DỮ LIỆU] Đang phân tích giao diện mua bán...")
	local items = {}
	local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
	if not playerGui then
		return items
	end

	task.wait(0.5)
	local merchantGui = playerGui:FindFirstChild("Merchant", true)
	if not merchantGui then
		warn("❌ Không tìm thấy Merchant GUI")
		return items
	end

	print("✅ Merchant GUI: " .. merchantGui:GetFullName())
	local rawEntries = {}

	for _, desc in ipairs(merchantGui:GetDescendants()) do
		if desc:IsA("TextLabel") or desc:IsA("TextButton") then
			local cleaned = (desc.Text or ""):gsub("<[^>]+>", ""):match("^%s*(.-)%s*$") or ""
			if cleaned ~= "" then
				local entry
				if cleaned:match("^[xX]%d+$") then
					entry = { type = "quantity", value = cleaned:match("%d+") }
				elseif cleaned:find("¥") then
					local yenNum = cleaned:match("¥%s*(%d+)")
					entry = { type = "yen", value = yenNum and ("¥ " .. yenNum) or cleaned }
				elseif cleaned:match("^%d+$") then
					local num = tonumber(cleaned)
					if num and num >= CONFIG.YEN_MIN_VALUE then
						entry = { type = "yen", value = "¥ " .. cleaned }
					else
						entry = { type = "ac_coin", value = cleaned }
					end
				else
					entry = { type = "name", value = cleaned }
				end

				table.insert(rawEntries, entry)
				if entry.type == "yen" then
					print(string.format("[Yên] %s", entry.value))
				elseif entry.type == "ac_coin" then
					print(string.format("[AC Coin] %s", entry.value))
				else
					print(string.format("[%s] %s", entry.type, entry.value))
				end
			end
		end
	end

	print("📊 [SPY] Đã thu thập " .. #rawEntries .. " nhãn dữ liệu.")
	local ignoreLabels = { "TRAVELING WARES", "X", "BUY", "MUA", "CLOSE", "ĐÓNG" }

	local function isIgnoredName(val)
		local upper = val:upper()
		for _, ignored in ipairs(ignoreLabels) do
			if upper == ignored then
				return true
			end
		end
		return #val <= 2
	end

	local currentItem
	for _, entry in ipairs(rawEntries) do
		if entry.type == "quantity" then
			if currentItem and currentItem.name ~= "" then
				table.insert(items, currentItem)
			end
			currentItem = { name = "", quantity = entry.value, yen = "", ac_coin = "" }
		elseif entry.type == "yen" then
			if currentItem then
				currentItem.yen = entry.value
			end
		elseif entry.type == "ac_coin" then
			if currentItem then
				currentItem.ac_coin = entry.value
			end
		elseif entry.type == "name" then
			if currentItem and currentItem.name == "" and not isIgnoredName(entry.value) then
				currentItem.name = entry.value
			end
		end
	end

	if currentItem and currentItem.name ~= "" then
		table.insert(items, currentItem)
	end

	print(string.rep("=", 41))
	for _, item in ipairs(items) do
		print(string.format("[quantity] x%s", item.quantity))
		print(string.format("[name] %s", item.name))
		print(string.format("[Yên] %s", item.yen ~= "" and item.yen or "N/A"))
		print(string.format("[AC Coin] %s", item.ac_coin ~= "" and item.ac_coin or "N/A"))
		print("---")
	end
	print("📊 [TỔNG KẾT] Đã thu thập " .. #items .. " sản phẩm")
	return items
end

local function attachEsp(plr)
	if not plr or not plr.Parent then
		return
	end

	local function onCharacter(char)
		local head = char:WaitForChild("Head", 5)
		if not head then
			return
		end

		local oldGui = head:FindFirstChild("LesterESP")
		if oldGui then
			oldGui:Destroy()
		end

		local oldHl = char:FindFirstChild("LesterHighlight")
		if oldHl then
			oldHl:Destroy()
		end

		local gui = Instance.new("BillboardGui")
		gui.Name = "LesterESP"
		gui.Adornee = head
		gui.Size = UDim2.new(0, 200, 0, 50)
		gui.StudsOffset = Vector3.new(0, 3, 0)
		gui.AlwaysOnTop = true
		gui.Parent = head

		local label = Instance.new("TextLabel")
		label.Size = UDim2.new(1, 0, 1, 0)
		label.BackgroundTransparency = 1
		label.TextColor3 = Color3.fromRGB(255, 50, 50)
		label.TextStrokeTransparency = 0
		label.TextScaled = true
		label.Text = "🎯 " .. plr.DisplayName
		label.Font = Enum.Font.GothamBold
		label.Parent = gui

		local hl = Instance.new("Highlight")
		hl.Name = "LesterHighlight"
		hl.FillColor = Color3.fromRGB(255, 0, 0)
		hl.OutlineColor = Color3.fromRGB(255, 255, 0)
		hl.FillTransparency = 0.5
		hl.OutlineTransparency = 0
		hl.Parent = char
	end

	if plr.Character then
		onCharacter(plr.Character)
	end
	plr.CharacterAdded:Connect(onCharacter)
end

local targetPlayers = {}

local function findTargetPlayers()
	if #targetPlayers == 0 then
		return {}
	end

	local matched = {}
	local seen = {}

	for _, plr in ipairs(Players:GetPlayers()) do
		if not seen[plr] then
			for _, targetName in ipairs(targetPlayers) do
				if plr.Name:lower() == targetName:lower() or plr.DisplayName:lower() == targetName:lower() then
					seen[plr] = true
					table.insert(matched, plr)
					break
				end
			end
		end
	end

	return matched
end

local baseUrl = CONFIG.COORDINATOR_URL:gsub("/+$", "")

local function apiRequest(method, path, bodyTable)
	local headers = { ["Content-Type"] = "application/json" }
	if CONFIG.API_KEY ~= "" then
		headers["X-Api-Key"] = CONFIG.API_KEY
	end

	for attempt = 1, 4 do
		local done = false
		local ok, res
		local thread = task.spawn(function()
			ok, res = pcall(function()
				return request({
					Url = baseUrl .. path,
					Method = method,
					Headers = headers,
					Body = bodyTable and HttpService:JSONEncode(bodyTable) or nil,
					Timeout = CONFIG.API_TIMEOUT,
				})
			end)
			done = true
		end)

		local elapsed = 0
		while not done and elapsed < CONFIG.API_TIMEOUT do
			task.wait(0.1)
			elapsed += 0.1
		end

		if not done then
			pcall(function()
				task.cancel(thread)
			end)
			warn(string.format("⏳ [API] Timeout sau %ds (%s), thử lại (lần %d/4)...", CONFIG.API_TIMEOUT, path, attempt))
		elseif not ok then
			warn("❌ [API] Request lỗi: " .. tostring(res))
			return nil
		elseif res.StatusCode == 200 then
			return res.Body
		elseif res.StatusCode == 429 then
			local retryAfter = tonumber(res.Headers and res.Headers["retry-after"]) or (attempt * 1.5 + math.random())
			warn(string.format("⏳ [API] 429 Too Many Requests (%s), đợi %.1fs (lần %d/4)", path, retryAfter, attempt))
			task.wait(retryAfter)
		else
			warn(string.format("❌ [API] HTTP %d: %s", res.StatusCode, tostring(res.Body)))
			return nil
		end
	end

	warn(string.format("❌ [API] Vẫn lỗi (429/timeout) sau nhiều lần thử (%s), bỏ qua.", path))
	return nil
end

local claimedJobId, claimedIndex, claimedTotal

local function claimJob()
	touchActivity()
	for attempt = 1, CONFIG.MAX_RETRY do
		local body = apiRequest("GET", "/claim")
		if body then
			local ok, decoded = pcall(function()
				return HttpService:JSONDecode(body)
			end)
			if ok and decoded and decoded.jobId then
				claimedJobId = decoded.jobId
				claimedIndex = decoded.index
				claimedTotal = decoded.total
				print(string.format("🎯 [CLAIM] Nhận JobID [%d/%d]: %s", claimedIndex or 0, claimedTotal or 0, claimedJobId))
				return claimedJobId
			end
		end
		warn(string.format("⚠️ [CLAIM] Thử lần %d/%d thất bại, thử lại...", attempt, CONFIG.MAX_RETRY))
		task.wait(1.5)
	end

	warn("❌ [CLAIM] Không nhận được JobID sau " .. CONFIG.MAX_RETRY .. " lần thử!")
	return nil
end

local function markSkip(jobId)
	if not jobId then
		return
	end
	local body = apiRequest("POST", "/skip/" .. jobId)
	if body then
		local ok, decoded = pcall(function()
			return HttpService:JSONDecode(body)
		end)
		if ok and decoded and decoded.success then
			print(string.format("📌 [SKIP] Đã đánh dấu skip: %s (%d/%d tổng skip)", jobId, decoded.skipCount or 0, decoded.total or 0))
		end
	end
end

local function parseAgeMinutes(ageStr)
	if not ageStr then
		return nil
	end
	local h, m = ageStr:match("^(%d+):(%d+):%d+$")
	if h and m then
		return tonumber(h) * 60 + tonumber(m)
	end
	local mm, ss = ageStr:match("^(%d+):(%d+)$")
	if mm and ss then
		return tonumber(mm)
	end
	return nil
end

local function checkRift(ageStr)
	local totalMin = parseAgeMinutes(ageStr)
	if totalMin then
		local cycle = math.floor((totalMin + 10) / 90)
		if cycle > 0 then
			local targetMin = cycle * 90
			if totalMin >= targetMin - 10 and totalMin < targetMin then
				print("🌀 [LESTER] Rift sắp xuất hiện trong ~" .. (targetMin - totalMin) .. " phút (Server Age: " .. ageStr .. ")")
			elseif totalMin >= targetMin and totalMin <= targetMin + 10 then
				print("🌀 [LESTER] Rift đã xuất hiện ~" .. (totalMin - targetMin) .. " phút trước (Server Age: " .. ageStr .. ")")
			end
		end
	end

	pcall(function()
		local keywords = { "rift", "portal", "anomaly", "dimension" }
		for _, obj in ipairs(workspace:GetDescendants()) do
			if obj:IsA("Model") or obj:IsA("Folder") then
				local lower = obj.Name:lower()
				for _, kw in ipairs(keywords) do
					if lower:find(kw, 1, true) then
						print("🌀 [LESTER] Phát hiện Rift trong workspace: " .. obj.Name)
						return
					end
				end
			end
		end
	end)
end

local function fetchTargets()
	local body = apiRequest("GET", "/lester/targets")
	if not body then
		warn("⚠️ [LESTER] Không lấy được danh sách target player từ cPanel, dùng cache cũ.")
		return
	end
	local ok, decoded = pcall(function()
		return HttpService:JSONDecode(body)
	end)
	if ok and decoded and type(decoded.targets) == "table" then
		targetPlayers = decoded.targets
	end
end

local hopServer

local function startWatchdog()
	task.spawn(function()
		while true do
			task.wait(5)
			if isSuperseded() then
				print("🛑 [WATCHDOG] Phát hiện bản chạy mới hơn → dừng watchdog cũ.")
				return
			end
			local idle = os.clock() - lastActivity
			if idle >= CONFIG.WATCHDOG_TIMEOUT then
				warn(string.format("⏰ [WATCHDOG] Không hoạt động %.0fs (>= %ds) → tự động hop lại!", idle, CONFIG.WATCHDOG_TIMEOUT))
				touchActivity()
				if hopServer then
					hopServer()
				end
			end
		end
	end)
end

local function sendScanResult(items, pos)
	local body = apiRequest("POST", "/scan", {
		jobId = game.JobId,
		placeId = tostring(game.PlaceId),
		position = { x = pos.X, y = pos.Y, z = pos.Z },
		items = items,
	})
	if not body then
		warn("❌ [SCAN] Gửi dữ liệu quét về coordinator thất bại.")
		return
	end
	local ok, decoded = pcall(function()
		return HttpService:JSONDecode(body)
	end)
	if ok and decoded then
		if decoded.matched and decoded.matched > 0 then
			print(string.format("🎯 [SCAN] Khớp target (%d món): %s", decoded.matched, table.concat(decoded.items or {}, ", ")))
		else
			print("ℹ️ [SCAN] Đã gửi dữ liệu, không có món nào khớp target.")
		end
	end
end

local function reportLester(ageMinutes, gang, bosses)
	apiRequest("POST", "/lester/report", {
		jobId = game.JobId,
		ageMinutes = ageMinutes,
		gang = gang,
		bosses = bosses,
	})
end

local function getServerAgeText()
	local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
	if not playerGui then
		return nil
	end

	local ok, found = pcall(function()
		local main = playerGui:FindFirstChild("Main")
		if main then
			local labelAge = main:FindFirstChild("LabelAge", true)
			if labelAge and labelAge.Text then
				return labelAge.Text:match("%d+:%d+:%d+")
			end
		end
		return nil
	end)
	if ok and found then
		return found
	end

	local fallback
	pcall(function()
		for _, desc in ipairs(playerGui:GetDescendants()) do
			if desc:IsA("TextLabel") then
				local match = desc.Text:match("%d+:%d+:%d+")
				if match then
					fallback = match
					break
				end
			end
		end
	end)
	return fallback
end

local function getGymOwner()
	local owner
	pcall(function()
		for _, obj in ipairs(workspace:GetDescendants()) do
			if obj:IsA("TextLabel") and obj.Parent and obj.Parent:IsA("SurfaceGui") then
				local txt = obj.Text or ""
				if txt:lower():find("gym") then
					local clean = txt
						:gsub("'s GYM", "")
						:gsub("'S GYM", "")
						:gsub("'s Gym", "")
						:gsub("'S gym", "")
						:gsub("^%s+", "")
						:gsub("%s+$", "")
					if clean ~= "" then
						owner = clean
						break
					end
				end
			end
		end
	end)
	return owner
end

local function checkBossSoon(ageStr)
	if not ageStr then
		return
	end
	local h, m = ageStr:match("^(%d+):(%d+):%d+$")
	local hours = tonumber(h)
	local mins = tonumber(m)
	if hours and mins and (hours % 2 ~= 0) and mins >= 55 then
		print("⏰ [LESTER] Boss sắp xuất hiện trong ~5 phút (Server Age: " .. ageStr .. ")")
	end
end

local function reportFind(kind, value)
	apiRequest("POST", "/lester/report-find", {
		type = kind,
		jobId = game.JobId,
		players = kind == "player" and value or nil,
		name = kind == "gang" and value or nil,
		bosses = kind == "boss" and value or nil,
	})
end

local function runLesterScan()
	if not CONFIG.LESTER_ENABLED or isSuperseded() then
		return
	end

	fetchTargets()
	local ageText = getServerAgeText()
	local ageMinutes = parseAgeMinutes(ageText)
	local gang = getGymOwner()
	local bosses = scanBosses()

	if ageMinutes then
		reportLester(ageMinutes, gang, bosses)
		print(string.format("📡 [LESTER] Đã báo cáo tuổi server (%s) + gang (%s) + %d boss", tostring(ageText), tostring(gang), #bosses))
	end

	if ageText then
		checkBossSoon(ageText)
		checkRift(ageText)
	end

	local playersFound = findTargetPlayers()
	if #playersFound > 0 then
		local names = {}
		for _, plr in ipairs(playersFound) do
			table.insert(names, plr.Name)
			attachEsp(plr)
		end
		print(string.format("🎯 [LESTER] Tìm thấy %d target player: %s", #playersFound, table.concat(names, ", ")))
		reportFind("player", names)
	end

	local gangFound = findTargetGang()
	if gangFound then
		print("🎯 [LESTER] Tìm thấy target gang: " .. gangFound)
		reportFind("gang", gangFound)
	end

	if #bosses > 0 then
		local labels = {}
		for _, b in ipairs(bosses) do
			table.insert(labels, (b.type == "super" and "SUPER BOSS " or "BOSS ") .. b.name)
		end
		print(string.format("👹 [LESTER] Phát hiện %d boss: %s", #bosses, table.concat(labels, ", ")))
		reportFind("boss", bosses)
	end
end

local function interactWithMerchant(prompt)
	print("🎯 [BƯỚC 4] Đang kích hoạt ProximityPrompt để mở UI...")
	if not prompt or not prompt.Parent then
		warn("❌ [LỖI] ProximityPrompt không còn tồn tại!")
		return nil
	end

	local pos = Vector3.new(0, 0, 0)
	if prompt.Parent:IsA("BasePart") then
		pos = prompt.Parent.Position
	elseif prompt.Parent:FindFirstChildWhichIsA("BasePart") then
		pos = prompt.Parent:FindFirstChildWhichIsA("BasePart").Position
	end

	print("📍 Vị trí NPC: " .. tostring(pos))
	local oldDist = prompt.MaxActivationDistance
	prompt.MaxActivationDistance = math.huge
	task.wait(0.2)

	if fireproximityprompt then
		fireproximityprompt(prompt)
		print("⚡ [KÍCH HOẠT] fireproximityprompt thành công!")
	else
		prompt:InputHoldBegin()
		task.wait(prompt.HoldDuration + 0.05)
		prompt:InputHoldEnd()
	end

	print("⏳ Đang chờ UI load...")
	task.wait(2)
	local items = parseMerchantGui()
	if #items > 0 then
		sendScanResult(items, pos)
	else
		warn("⚠️ Không đọc được hàng, thử lại lần 2...")
		task.wait(2)
		items = parseMerchantGui()
		if #items > 0 then
			sendScanResult(items, pos)
		else
			warn("❌ Vẫn không đọc được sau 2 lần thử, bỏ qua NPC này.")
		end
	end

	task.spawn(function()
		task.wait(1)
		if prompt and prompt.Parent then
			prompt.MaxActivationDistance = oldDist
		end
	end)

	print("🎉 [THÀNH CÔNG] Đã hoàn tất quy trình!")
	return pos
end

hopServer = function()
	if isSuperseded() then
		print("🛑 [HOP] Bản chạy này đã cũ (có bản mới hơn) → không hop nữa.")
		return
	end

	touchActivity()
	local directJoin = apiRequest("GET", "/lester/join")
	if directJoin and directJoin ~= "" and directJoin ~= "NONE" then
		local targetJob = directJoin:gsub("%s+", "")
		print("🕵️ [LESTER] Dashboard yêu cầu nhảy thẳng tới: " .. targetJob)
		pcall(function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, targetJob, LocalPlayer)
		end)
		return
	end

	local nextJob = claimJob()
	if not nextJob then
		warn("❌ [HOP] Không claim được JobID, thử lại sau 3 giây...")
		task.wait(3)
		nextJob = claimJob()
		if not nextJob then
			warn("❌ [HOP] Coordinator không phản hồi, dừng!")
			return
		end
	end

	print(string.format("🌍 [HOP] Đang chuyển tới [%d/%d]: %s", claimedIndex or 0, claimedTotal or 0, nextJob))
	pcall(function()
		TeleportService:TeleportToPlaceInstance(game.PlaceId, nextJob, LocalPlayer)
	end)
end

env.__merchantScannerTeleportConn = TeleportService.TeleportInitFailed:Connect(function(_, _, errMsg)
	if isSuperseded() then
		return
	end
	warn("⚠️ Teleport thất bại: " .. tostring(errMsg))
	task.wait(1.5)
	hopServer()
end)

task.spawn(function()
	if not game:IsLoaded() then
		game.Loaded:Wait()
	end
	task.wait(1)

	if isSuperseded() then
		print("🛑 [START] Có bản chạy mới hơn khi vừa khởi động → thoát, không chạy song song.")
		return
	end

	print(string.rep("=", 51))
	print("🚀 [START] BẮT ĐẦU CHẾ ĐỘ TÌM KIẾM THƯƠNG NHÂN")
	print("🌐 Coordinator: " .. CONFIG.COORDINATOR_URL)
	print(string.format("⏰ Watchdog: ép hop lại nếu im lặng quá %ds", CONFIG.WATCHDOG_TIMEOUT))
	print(string.rep("=", 51))

	touchActivity()
	startWatchdog()

	task.spawn(function()
		if isSuperseded() then
			return
		end
		task.wait(1)
		pcall(runLesterScan)
	end)

	local elapsed = 0
	local foundPrompt

	while elapsed < CONFIG.SCAN_DURATION do
		if isSuperseded() then
			print("🛑 [QUÉT] Có bản chạy mới hơn → dừng vòng quét cũ.")
			return
		end

		print(string.format("⏳ [QUÉT] Đang tìm kiếm... (%.1f/%d giây)", elapsed, CONFIG.SCAN_DURATION))
		foundPrompt = findMerchantPrompt()
		if foundPrompt then
			break
		end

		task.wait(0.5)
		elapsed += 0.5
	end

	if isSuperseded() then
		print("🛑 [QUÉT] Có bản chạy mới hơn sau vòng quét → dừng, không hop nữa.")
		return
	end

	if foundPrompt then
		print(string.rep("=", 51))
		print("🎉 [BƯỚC 1] ĐÃ TÌM THẤY TRAVELING MERCHANT!")
		print("📍 Vị trí: " .. foundPrompt:GetFullName())
		print(string.rep("=", 51))

		for _ = 1, 3 do
			print("\7")
			task.wait(0.3)
		end

		markSkip(game.JobId)
		print("⏳ [BƯỚC 2] Đợi 1 giây...")
		task.wait(1)
		print("🔍 [BƯỚC 3] Quét lại ProximityPrompt...")
		local activePrompt = findMerchantPrompt() or foundPrompt

		if activePrompt and activePrompt.Parent then
			print("✅ Dùng prompt: " .. activePrompt:GetFullName())
			interactWithMerchant(activePrompt)
			print("🔄 [TIẾP TỤC] Đã xử lý NPC, tiếp tục tìm server mới...")
			task.wait(2)
			hopServer()
			return
		end

		warn("❌ Prompt đã mất, hop server...")
		hopServer()
		return
	end

	print(string.rep("=", 51))
	print("❌ Không tìm thấy NPC sau " .. CONFIG.SCAN_DURATION .. " giây → Hop server")
	print(string.rep("=", 51))
	hopServer()
end)
