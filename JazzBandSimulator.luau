--!nonstrict
--[[
    TEMPO - Jazz Band Simulator autoplay + improvised solos
    Place: 115705328300641 (Jazz Band Simulator)
    Made by Penguin Mafia (discord: thepenguinmafia)
    Load: loadstring(game:HttpGet("https://raw.githubusercontent.com/ThePenguinMafia/JazzBandSimulator/main/JazzBandSimulator.luau"))()
    Hotkey: RightShift shows/hides the window. "-" minimizes to a "T" icon. "x" unloads.
    Normal band autoplay uses the same lane clicks as Sakizu AutoPlay.
    During your own solos (practice "Improv only" and live "Improvised") the script plays
    a generated solo for your instrument from ImprovData_1..4.luau (same repo).
    UI shell from Sakizu AutoPlay by Sakizu (XuYuwan): github.com/XuYuwan/Sakizu
]]

local LOGIC = {}
LOGIC.PLACE_ID = 115705328300641
LOGIC.WEIGHT = { Perfect = 1, Great = 0.75, Good = 0.5, Bad = 0.25, Miss = 0 }
LOGIC.FLAWLESS_MIN_MS = -14
LOGIC.FLAWLESS_MAX_MS = 11

function LOGIC.tierOf(deltaMs)
	local a = math.abs(deltaMs)
	if a <= 33 then return "Perfect" end
	if a <= 65 then return "Great" end
	if a <= 100 then return "Good" end
	if a <= 140 then return "Bad" end
	return "Miss"
end

function LOGIC.gapCaps(prevGap, nextGap)
	local early = 0.135
	local late = 0.135
	if prevGap then early = math.min(early, math.max(0, prevGap * 0.5 - 0.005)) end
	if nextGap then late = math.min(late, math.max(0, nextGap * 0.5 - 0.005)) end
	return early, late
end

function LOGIC.nextDrift(drift, rand)
	drift = drift + (rand * 2 - 1) * 4
	if drift > 8 then drift = 16 - drift end
	if drift < -8 then drift = -16 - drift end
	return math.clamp(drift, -8, 8)
end

function LOGIC.bandMagnitude(tier, rand)
	if tier == "Great" then return 42 + rand * 18 end
	if tier == "Good" then return 74 + rand * 20 end
	if tier == "Bad" then return 110 + rand * 22 end
	return 0
end

function LOGIC.presetPlan(params, roll, signRand, magRand, driftMs, gaussMs)
	local missP = math.clamp(params.Miss or 0, 0, 100) / 100
	local greatP = math.clamp(params.Great or 0, 0, 100) / 100
	local goodP = math.clamp(params.Good or 0, 0, 100) / 100
	local offset = params.Offset or 0
	if roll < missP then
		return "Miss", nil
	elseif roll < missP + greatP then
		local mag = LOGIC.bandMagnitude("Great", magRand)
		return "Great", (signRand < 0.5 and -mag or mag) + offset
	elseif roll < missP + greatP + goodP then
		local mag = LOGIC.bandMagnitude("Good", magRand)
		return "Good", (signRand < 0.5 and -mag or mag) + offset
	end
	local jitter = math.clamp(params.Jitter or 0, 0, 30)
	local target = driftMs + gaussMs * (jitter / 3) + offset
	return "Perfect", math.clamp(target, -30, 30)
end

function LOGIC.flawlessTarget(driftMs, gaussMs, jitterMs)
	local target = driftMs + gaussMs * (math.clamp(jitterMs or 6, 0, 30) / 3)
	return math.clamp(target, LOGIC.FLAWLESS_MIN_MS, LOGIC.FLAWLESS_MAX_MS)
end

function LOGIC.scoreTier(requiredAvg, roll)
	local avg = math.clamp(requiredAvg, 0, 1)
	local bands = {
		{ hi = 1, lo = 0.75, a = "Perfect", b = "Great" },
		{ hi = 0.75, lo = 0.5, a = "Great", b = "Good" },
		{ hi = 0.5, lo = 0.25, a = "Good", b = "Bad" },
		{ hi = 0.25, lo = 0, a = "Bad", b = "Miss" },
	}
	for _, band in ipairs(bands) do
		if avg >= band.lo then
			local pA = (avg - band.lo) / (band.hi - band.lo)
			if roll < pA then return band.a end
			return band.b
		end
	end
	return "Miss"
end

function LOGIC.scoreTarget(tier, signRand, magRand, driftMs, gaussMs)
	if tier == "Miss" then return nil end
	if tier == "Perfect" then
		return math.clamp(driftMs + gaussMs * 2, -24, 24)
	end
	local mag = LOGIC.bandMagnitude(tier, magRand)
	return signRand < 0.5 and -mag or mag
end

function LOGIC.noteWeight(tier, isHold)
	local head = LOGIC.WEIGHT[tier] or 0
	if not isHold then return head end
	if tier == "Miss" then return 0 end
	return 0.4 * head + 0.6
end

function LOGIC.requiredAvg(mid, total, actualWeight, remaining)
	if remaining <= 0 then return 0 end
	return math.clamp((mid * total - actualWeight) / remaining, 0, 1)
end

function LOGIC.noteIdentity(note)
	return string.format("%.4f|%d|%.4f|%s|%s|%s|%s", note.T or 0, note.Lane or 0,
		note.Hold or 0, tostring(note.Chord), tostring(note.Flick),
		tostring(note.Solo), tostring(note.Expr))
end

function LOGIC.improvDue(noteTime, judged, lead)
	return noteTime < judged + lead + 0.2
end

function LOGIC.inWindow(windows, t)
	if type(windows) ~= "table" then return false end
	for _, w in ipairs(windows) do
		if type(w) == "table" and w.StartT and w.EndT and t >= w.StartT and t < w.EndT then
			return true
		end
	end
	return false
end

function LOGIC.pressServerTime(startTime, noteT, lead, audioOffset, delta)
	return startTime + noteT - (lead or 0) + (audioOffset or 0) + (delta or 0)
end

function LOGIC.holdReleaseDelta(holdLen, rand)
	return holdLen + 0.04 + rand * 0.03
end

function LOGIC.tapReleaseDelta(nextSameLaneGap, holdTailRemaining)
	local rel = 0.06
	if holdTailRemaining and holdTailRemaining > 0 then
		rel = math.max(rel, holdTailRemaining + 0.04)
	end
	if nextSameLaneGap then
		rel = math.min(rel, math.max(0.03, nextSameLaneGap - 0.06))
	end
	return math.max(0.03, rel)
end

function LOGIC.durationText(seconds)
	seconds = math.max(0, math.floor(seconds + 0.5))
	return string.format("%d:%02d", math.floor(seconds / 60), seconds % 60)
end

function LOGIC.countdownText(seconds)
	if seconds <= 0 then return "0:00" end
	return LOGIC.durationText(seconds)
end

function LOGIC.songDuration(song)
	if type(song) ~= "table" then return nil end
	local data = song.Data or song
	local bars = data.Bars or song.Bars
	local meter = data.Meter or song.Meter
	local bpm = data.BPM or song.BPM
	if type(bars) == "number" and type(meter) == "number" and type(bpm) == "number" and bpm > 0 then
		return bars * meter * 60 / bpm
	end
	return nil
end

function LOGIC.assignTargets(entries, opts)
	local total, doneCount, doneWeight = 0, 0, 0
	for _, e in ipairs(entries) do
		if not e.standin and not e.improv then
			total += 1
			if e.done then
				doneCount += 1
				doneWeight += e.weight or 0
			end
		end
	end
	local remaining = total - doneCount
	local drift = opts.drift or 0
	for _, e in ipairs(entries) do
		if not e.done and not e.standin and not e.improv then
			drift = LOGIC.nextDrift(drift, opts.rand())
			local tier, targetMs
			if opts.preset == "FLAWLESS" then
				tier = "Perfect"
				targetMs = LOGIC.flawlessTarget(drift, opts.gauss(), opts.params.Jitter)
			elseif opts.preset == "SCORE" then
				local avg = LOGIC.requiredAvg(opts.mid, total, doneWeight, remaining)
				tier = LOGIC.scoreTier(avg, opts.rand())
				targetMs = LOGIC.scoreTarget(tier, opts.rand(), opts.rand(), drift, opts.gauss())
			else
				tier, targetMs = LOGIC.presetPlan(opts.params, opts.rand(), opts.rand(), opts.rand(), drift, opts.gauss())
			end
			if targetMs then
				local earlyCap, lateCap = LOGIC.gapCaps(e.prevGap, e.nextGap)
				targetMs = math.clamp(targetMs, -earlyCap * 1000, lateCap * 1000)
				tier = LOGIC.tierOf(targetMs)
			end
			e.tier = tier
			e.targetMs = targetMs
			e.weight = LOGIC.noteWeight(tier, (e.note.Hold or 0) > 0)
			doneWeight += e.weight
			remaining -= 1
		end
	end
	return total, doneCount, drift
end

function LOGIC.runKey(sessionId, songId, chair, startTime)
	return table.concat({ tostring(sessionId), tostring(songId), tostring(chair),
		string.format("%.3f", startTime or 0) }, "|")
end

function LOGIC.findWindowSlot(slots, startBeat, endBeat)
	if type(slots) ~= "table" or type(startBeat) ~= "number" or type(endBeat) ~= "number" then
		return nil
	end
	local bestIndex, bestStart, bestScore = nil, nil, 0
	for i, s in ipairs(slots) do
		if type(s) == "table" and type(s.StartBeat) == "number" and type(s.EndBeat) == "number" then
			local lo = math.max(startBeat, s.StartBeat)
			local hi = math.min(endBeat, s.EndBeat)
			local overlap = hi - lo
			if overlap > 1e-6 then
				local covers = s.StartBeat <= startBeat + 1e-3 and s.EndBeat >= endBeat - 1e-3
				local score = overlap + (covers and 1000000 or 0)
				if score > bestScore then
					bestScore = score
					bestIndex = s.Index or i
					bestStart = s.StartBeat
				end
			end
		end
	end
	return bestIndex, bestStart
end

function LOGIC.chartLength(songDuration, startTime, endTime, sheetEndT)
	local length = nil
	local function consider(value)
		if type(value) == "number" and value > 0 and (length == nil or value > length) then
			length = value
		end
	end
	consider(songDuration)
	if type(startTime) == "number" and type(endTime) == "number" then
		consider(endTime - startTime)
	end
	consider(sheetEndT)
	return length
end

function LOGIC.isPastEnd(judged, songLength)
	return songLength ~= nil and judged ~= nil and judged > songLength + 1.5
end

function LOGIC.schedulerPastEnd(kind, judged, songLength)
	return (kind == "Live" or kind == "Fallback")
		and LOGIC.isPastEnd(judged, songLength)
end

function LOGIC.latchDecision(latchKey, runKey, kind, phase, judged, songLength, runEnded)
	if LOGIC.schedulerPastEnd(kind, judged, songLength) then
		return true, false
	end
	local withinLength = judged ~= nil and songLength ~= nil and judged < songLength
	if runEnded and not (phase == "Performing" and withinLength) then
		return true, false
	end
	local phaseAllow = { Reveal = true, Prepare = true, Performing = true, EncoreIntro = true }
	if (kind == "Live" or kind == "Fallback") and phase ~= nil
		and not phaseAllow[phase] then
		return true, false
	end
	if latchKey ~= nil and latchKey == runKey
		and phase == "Performing" and songLength == nil then
		return true, false
	end
	return false, latchKey ~= nil
end

if typeof(game) == "nil" then
	return LOGIC
end
if game.PlaceId ~= LOGIC.PLACE_ID then
	return LOGIC
end
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local ContextActionService = game:GetService("ContextActionService")
local LocalPlayer = Players.LocalPlayer

local RAW_BASE = "https://raw.githubusercontent.com/ThePenguinMafia/JazzBandSimulator/main/"
local IMPROV_PARTS = 4
local DATA_TAG = "v8"
local IMPROV_KEYS = {
	Enum.KeyCode.A, Enum.KeyCode.S, Enum.KeyCode.D, Enum.KeyCode.F,
	Enum.KeyCode.J, Enum.KeyCode.K, Enum.KeyCode.L, Enum.KeyCode.Semicolon,
}
local POLY_INSTS = { Piano = true, EPiano = true, Organ = true, Accordion = true, JazzGuitar = true, Vibraphone = true }

local genv = (getgenv and getgenv()) or _G
if genv.JBS_TEMPO and genv.JBS_TEMPO.cleanup then
	pcall(genv.JBS_TEMPO.cleanup)
end

local DEFAULT_LANE_KEYS = { Enum.KeyCode.D, Enum.KeyCode.F, Enum.KeyCode.J, Enum.KeyCode.K }

local Engine = { state = "IDLE" }
local State = {
	alive = true,
	autoPlay = false,
	connections = {},
	chart = nil,
	sheetRef = nil,
	windows = {},
	startTime = nil,
	endTime = nil,
	songId = nil,
	chair = nil,
	difficulty = nil,
	kind = nil,
	runKey = nil,
	runRef = nil,
	releases = {},
	laneDown = {},
	laneToken = {},
	tokenSeq = 0,
	frameEma = 1 / 60,
	drift = 0,
	laneKeys = nil,
	capturedInputs = {},
	callRoute = {},
	route = "none",
	modules = { Config = nil, Songs = nil, Charts = nil, Arranger = nil, SoloCast = nil, Progression = nil, Chairs = nil, Input = nil, Gameplay = nil, State = nil, Clock = nil, Settings = nil, Actions = nil },
	modulesReady = false,
	profile = nil,
	songTitle = nil,
	songLength = nil,
	endedLatch = nil,
	fallbackCache = nil,
	vimDown = {},
	improv = nil,
	setAutoPlay = nil,
	cleanup = nil,
}
genv.JBS_TEMPO = State

local WHITE = Color3.fromRGB(237, 237, 237)
local GREY = Color3.fromRGB(138, 138, 138)
local DARK = Color3.fromRGB(13, 13, 13)
local HEAD = Color3.fromRGB(22, 22, 22)
local ROWHL = Color3.fromRGB(30, 30, 30)
local LINE = Color3.fromRGB(58, 58, 58)
local PX = Enum.Font.Arcade

local PRESET_NAMES = { "FLAWLESS", "CLEAN", "HUMAN", "CUSTOM" }
local PRESETS = {
	FLAWLESS = { Great = 0, Good = 0, Miss = 0, Jitter = 6, Offset = 0 },
	CLEAN = { Great = 10, Good = 3, Miss = 0, Jitter = 15, Offset = 0 },
	HUMAN = { Great = 18, Good = 7, Miss = 2, Jitter = 24, Offset = 0 },
}
local LIMITS = {
	Great = { 0, 30 },
	Good = { 0, 30 },
	Miss = { 0, 15 },
	Jitter = { 0, 30 },
	Offset = { -30, 30 },
}
local SETTING_DEFS = {
	{ key = "Great", label = "GREAT", y = 76, format = function(v) return v .. "%" end },
	{ key = "Good", label = "GOOD", y = 104, format = function(v) return v .. "%" end },
	{ key = "Miss", label = "MISS", y = 132, format = function(v) return v .. "%" end },
	{ key = "Jitter", label = "JITTER", y = 160, format = function(v) return v .. "ms" end },
	{ key = "Offset", label = "OFFSET", y = 188, format = function(v) return (v > 0 and "+" or "") .. v .. "ms" end },
}

local CONFIG_PATH = "JAZZ/config.json"
local CONFIG_FALLBACK = "jazz_config.json"
local config = {
	autoplay = false,
	preset = "FLAWLESS",
	custom = { Great = 8, Good = 2, Miss = 0, Jitter = 12, Offset = 0 },
	panicKey = "RightControl",
	autoSave = true,
}
local configLoadFailed = false
local lastSavedConfig = nil

local function clampParam(key, v)
	local lim = LIMITS[key]
	return math.clamp(math.floor(v + 0.5), lim[1], lim[2])
end

local function keyCodeFromName(name)
	if type(name) ~= "string" then return nil end
	local ok, kc = pcall(function() return Enum.KeyCode[name] end)
	if ok and typeof(kc) == "EnumItem" then return kc end
	return nil
end

local function writeConfigFile(encoded)
	if makefolder then
		pcall(function()
			if not isfolder or not isfolder("JAZZ") then makefolder("JAZZ") end
		end)
	end
	if pcall(writefile, CONFIG_PATH, encoded) then return true end
	return pcall(writefile, CONFIG_FALLBACK, encoded)
end

local function saveConfig(force)
	if not writefile or configLoadFailed then return end
	if not config.autoSave and not force then return end
	local ok, encoded = pcall(function() return HttpService:JSONEncode(config) end)
	if not ok or encoded == lastSavedConfig then return end
	if writeConfigFile(encoded) then
		lastSavedConfig = encoded
	end
end

local savePending = false
local function queueSave()
	if savePending or not config.autoSave then return end
	savePending = true
	task.delay(0.4, function()
		savePending = false
		saveConfig()
	end)
end

local function loadConfig()
	if not isfile or not readfile then
		configLoadFailed = true
		return
	end
	local raw = nil
	for _, path in ipairs({ CONFIG_PATH, CONFIG_FALLBACK }) do
		local okFile, exists = pcall(isfile, path)
		if okFile and exists == true then
			local okRead, text = pcall(readfile, path)
			if okRead and type(text) == "string" and #text > 0 and #text <= 16384 then
				raw = text
				break
			end
		end
	end
	if not raw then return end
	local ok, decoded = pcall(HttpService.JSONDecode, HttpService, raw)
	if not ok or type(decoded) ~= "table" then
		return
	end
	if type(decoded.autoplay) == "boolean" then config.autoplay = decoded.autoplay end
	if decoded.preset == "FLAWLESS" or decoded.preset == "CLEAN"
		or decoded.preset == "HUMAN" or decoded.preset == "CUSTOM" then
		config.preset = decoded.preset
	end
	if type(decoded.custom) == "table" then
		for key in pairs(LIMITS) do
			if type(decoded.custom[key]) == "number" then
				config.custom[key] = clampParam(key, decoded.custom[key])
			end
		end
	end
	if type(decoded.autoSave) == "boolean" then config.autoSave = decoded.autoSave end
	if type(decoded.panicKey) == "string" then
		local kc = keyCodeFromName(decoded.panicKey)
		if kc and kc ~= Enum.KeyCode.Unknown then
			config.panicKey = decoded.panicKey
		end
	end
end
loadConfig()

local function currentParams()
	if config.preset == "CUSTOM" then return config.custom end
	return PRESETS[config.preset] or PRESETS.FLAWLESS
end

local gui = Instance.new("ScreenGui")
gui.Name = "JazzTempoUI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
local parentOk = false
pcall(function()
	local hosts = {}
	if gethui then
		local ok, hui = pcall(gethui)
		if ok and hui then table.insert(hosts, hui) end
	end
	local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 5)
	if playerGui and playerGui ~= hosts[1] then table.insert(hosts, playerGui) end
	for _, host in ipairs(hosts) do
		local old = host:FindFirstChild("JazzTempoUI")
		while old do
			old:Destroy()
			old = host:FindFirstChild("JazzTempoUI")
		end
	end
	for _, host in ipairs(hosts) do
		local ok = pcall(function() gui.Parent = host end)
		if ok and gui.Parent == host then
			parentOk = true
			break
		end
	end
end)
if not parentOk then
	State.alive = false
	return LOGIC
end

local connections = {}
local function connect(conn)
	table.insert(connections, conn)
	return conn
end
local alive = true
local cleaned = false
local footerTween = nil
local cleanup = nil
local UI = {}
local function uiBase(class, parent, x, y, w, h, defaults, p)
	local o = Instance.new(class)
	if w then
		o.Size = UDim2.fromOffset(w, h)
	end
	if x then
		o.Position = UDim2.fromOffset(x, y)
	end
	for k, v in pairs(defaults) do
		o[k] = v
	end
	for k, v in pairs(p or {}) do
		o[k] = v
	end
	o.Parent = parent
	return o
end
function UI.new(class, parent, p)
	return uiBase(class, parent, nil, nil, nil, nil, {}, p)
end
function UI.frame(parent, x, y, w, h, p)
	return uiBase("Frame", parent, x, y, w, h, { BorderSizePixel = 0 }, p)
end
function UI.label(parent, text, x, y, w, h, p)
	return uiBase("TextLabel", parent, x, y, w, h,
		{ BackgroundTransparency = 1, Text = text, Font = PX, TextSize = 12, TextColor3 = WHITE }, p)
end
function UI.button(parent, x, y, w, h, p)
	return uiBase("TextButton", parent, x, y, w, h,
		{ BackgroundColor3 = DARK, BorderColor3 = LINE, BorderSizePixel = 1, Text = "",
			Font = PX, TextSize = 12, TextColor3 = WHITE, AutoButtonColor = false }, p)
end
function UI.checkbox(parent, x, y, on)
	local box = UI.frame(parent, x, y, 18, 18,
		{ BackgroundColor3 = on and WHITE or DARK, BorderColor3 = Color3.fromRGB(120, 120, 120), BorderSizePixel = 2 })
	local inner = UI.frame(box, 5, 5, 8, 8,
		{ BackgroundColor3 = Color3.fromRGB(10, 10, 10), Visible = on })
	return box, inner
end
function UI.toggle(parent, text, y, initial, opts)
	opts = opts or {}
	local on = initial == true
	local row = UI.button(parent, 10, y, 260, 24, {
		Size = UDim2.new(1, -20, 0, 24),
		BackgroundColor3 = ROWHL, BackgroundTransparency = on and 0 or 1, BorderSizePixel = 0 })
	local accent = UI.frame(row, 0, 0, 3, 24, { BackgroundColor3 = WHITE, Visible = on })
	local box, inner = UI.checkbox(row, 8, 3, on)
	UI.label(row, text, 34, 0, 150, 24, {
		Size = UDim2.new(1, -90, 1, 0),
		TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = WHITE })
	local stateLbl = UI.label(row, on and "ON" or "OFF", 210, 0, 40, 24, {
		Position = UDim2.new(1, -50, 0, 0),
		TextXAlignment = Enum.TextXAlignment.Right,
		TextColor3 = on and WHITE or Color3.fromRGB(120, 120, 120) })
	local function set(v, fire)
		on = v == true
		if fire and opts.onSet then
			opts.onSet(on)
		end
		accent.Visible = on
		inner.Visible = on
		row.BackgroundTransparency = on and 0 or 1
		box.BackgroundColor3 = on and WHITE or DARK
		stateLbl.Text = on and "ON" or "OFF"
		stateLbl.TextColor3 = on and WHITE or Color3.fromRGB(120, 120, 120)
	end
	row.Activated:Connect(function()
		set(not on, true)
	end)
	return set
end
function UI.slider(parent, x, y, w, frac, opts, onRel)
	local track = UI.button(parent, x, y, w, 24, {
		BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false })
	local rail = UI.frame(track, 6, 10, nil, 3,
		{ Size = UDim2.new(1, -12, 0, 3), BackgroundColor3 = ROWHL, BorderSizePixel = 0 })
	local fill = UI.frame(rail, nil, nil, nil, nil,
		{ Size = UDim2.fromScale(frac, 1), BackgroundColor3 = WHITE, BorderSizePixel = 0 })
	local knob = UI.frame(rail, nil, nil, 8, 14,
		{ AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(frac, 0, 0.5, 0),
			BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 3 })
	local function setFrac(f)
		fill.Size = UDim2.fromScale(f, 1)
		knob.Position = UDim2.new(f, 0, 0.5, 0)
	end
	local active = nil
	local function setFromX(px)
		local inset = 6 * opts.scale()
		local rel = math.clamp((px - track.AbsolutePosition.X - inset) / math.max(1, track.AbsoluteSize.X - inset * 2), 0, 1)
		setFrac(rel)
		onRel(rel)
	end
	connect(RunService.RenderStepped:Connect(function()
		if active and active.UserInputType == Enum.UserInputType.MouseButton1 then
			if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
				setFromX(UserInputService:GetMouseLocation().X)
			else
				active = nil
			end
		end
		if active and active.UserInputType == Enum.UserInputType.Touch then
			setFromX(active.Position.X)
		end
	end))
	track.InputBegan:Connect(function(inp)
		if active then
			return
		end
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			active = inp
			setFromX(inp.Position.X)
		end
	end)
	connect(UserInputService.InputChanged:Connect(function(inp)
		if not active then
			return
		end
		if active.UserInputType == Enum.UserInputType.MouseButton1
			and not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
			active = nil
			return
		end
		local mouseMove = active.UserInputType == Enum.UserInputType.MouseButton1
			and inp.UserInputType == Enum.UserInputType.MouseMovement
		if inp == active or mouseMove then
			setFromX(inp.Position.X)
		end
	end))
	connect(UserInputService.InputEnded:Connect(function(inp)
		if inp == active then
			active = nil
		end
	end))
	connect(UserInputService.WindowFocusReleased:Connect(function()
		active = nil
	end))
	return { track = track, fill = fill, knob = knob, set = function(f)
		setFrac(f)
	end }
end

local FOOTER_TARGETS = { "Made by Penguin Mafia", "discord: thepenguinmafia", "UI by Sakizu (XuYuwan)" }
function UI.footer(root)
	local sep = UI.frame(root, nil, nil, nil, 1, {
		Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -32),
		BackgroundColor3 = WHITE })
	local grad = UI.new("UIGradient", sep, {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.5, 0),
			NumberSequenceKeypoint.new(1, 1),
		}),
		Offset = Vector2.new(-1, 0) })
	local tween = TweenService:Create(grad,
		TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1),
		{ Offset = Vector2.new(1, 0) })
	tween:Play()
	footerTween = tween
	local footer = UI.label(root, FOOTER_TARGETS[1], nil, nil, nil, 18, {
		Size = UDim2.new(1, 0, 0, 18), Position = UDim2.new(0, 0, 1, -24),
		Font = Enum.Font.Code, TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Center,
		TextColor3 = WHITE })
	task.spawn(function()
		local chars = "!<>-_\\\\/[]{}=+*^?#01"
		local index = 1
		local shown = FOOTER_TARGETS[1]
		local function noiseChar()
			local r = math.random(1, #chars)
			return string.sub(chars, r, r)
		end
		while alive do
			local holdUntil = os.clock() + 6
			while alive and os.clock() < holdUntil do
				task.wait(0.1)
			end
			if not alive then
				return
			end
			index = index % #FOOTER_TARGETS + 1
			local target = FOOTER_TARGETS[index]
			local len = math.max(#shown, #target)
			local revealStart = math.floor(len * 0.55)
			local lastStep = revealStart + len * 2
			for step = 0, lastStep do
				if not alive then
					return
				end
				local noiseFront = math.min(step, len)
				local revealFront = 0
				if step > revealStart then
					revealFront = math.min(len, math.floor((step - revealStart) / 2))
				end
				local out = {}
				for i = 1, len do
					if i <= revealFront then
						out[i] = string.sub(target, i, i)
					elseif i <= noiseFront then
						out[i] = noiseChar()
					else
						out[i] = string.sub(shown, i, i)
					end
				end
				footer.Text = table.concat(out)
				task.wait(0.06)
			end
			footer.Text = target
			shown = target
		end
	end)
end

local ROOT_W = 224
local ROOT_H = 308
local root = UI.frame(gui, 20, 90, ROOT_W, ROOT_H,
	{ BackgroundColor3 = DARK, BorderColor3 = LINE, BorderSizePixel = 2, Active = true, ZIndex = 10 })
local rootScale = UI.new("UIScale", root)
local iconBtn = nil
local function fitScale()
	local vp = gui.AbsoluteSize
	if vp.X > 0 and vp.Y > 0 then
		rootScale.Scale = math.clamp(math.min((vp.X - 16) / ROOT_W, (vp.Y - 16) / ROOT_H), 0.5, 1)
		local maxX = math.max(0, vp.X - ROOT_W * rootScale.Scale)
		local maxY = math.max(0, vp.Y - ROOT_H * rootScale.Scale)
		root.Position = UDim2.fromOffset(
			math.clamp(root.Position.X.Offset, 0, maxX),
			math.clamp(root.Position.Y.Offset, 0, maxY))
		if iconBtn then
			iconBtn.Position = UDim2.fromOffset(
				math.clamp(iconBtn.Position.X.Offset, 0, math.max(0, vp.X - 44)),
				math.clamp(iconBtn.Position.Y.Offset, 0, math.max(0, vp.Y - 44)))
		end
	end
end
UI.frame(root, 0, 0, nil, 2, { Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = WHITE })
local header = UI.frame(root, 0, 2, nil, 30,
	{ Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = HEAD, Active = true })
UI.frame(header, 10, 11, 8, 8, { BackgroundColor3 = WHITE })
UI.label(header, "TEMPO", 24, 0, nil, 30,
	{ Size = UDim2.new(1, -80, 0, 30), TextXAlignment = Enum.TextXAlignment.Left })
local function titleBtn(text, x)
	return UI.button(header, nil, 3, 24, 24,
		{ Position = UDim2.new(1, x, 0, 3), Text = text, TextSize = 15, TextColor3 = GREY })
end
local minBtn = titleBtn("-", -62)
local closeBtn = titleBtn("x", -34)
iconBtn = UI.button(gui, 20, 90, 44, 44,
	{ Name = "FloatIcon", BorderSizePixel = 2, Text = "T", TextSize = 20, Visible = false, ZIndex = 10 })
UI.frame(iconBtn, 0, 0, nil, 2, { Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = WHITE })
UI.footer(root)

local mainPage = UI.frame(root, 0, 60, ROOT_W, 216, { BackgroundTransparency = 1 })
local statusPage = UI.frame(root, 0, 60, ROOT_W, 216, { BackgroundTransparency = 1, Visible = false })
local configPage = UI.frame(root, 0, 60, ROOT_W, 216, { BackgroundTransparency = 1, Visible = false })
local tabBtns = {}
local setTab
local setDropdown = function() end
tabBtns.MAIN = UI.button(root, 8, 34, 66, 22, { Text = "MAIN", BackgroundColor3 = WHITE, TextColor3 = DARK })
tabBtns.STATUS = UI.button(root, 79, 34, 66, 22, { Text = "STATUS" })
tabBtns.CONFIG = UI.button(root, 150, 34, 66, 22, { Text = "CONFIG" })
local pages = { MAIN = mainPage, STATUS = statusPage, CONFIG = configPage }
setTab = function(name)
	if not pages[name] then name = "MAIN" end
	for key, page in pairs(pages) do
		page.Visible = key == name
	end
	for key, btn in pairs(tabBtns) do
		local on = key == name
		btn.BackgroundColor3 = on and WHITE or DARK
		btn.TextColor3 = on and DARK or WHITE
	end
	setDropdown(false)
end
for name, btn in pairs(tabBtns) do
	btn.Activated:Connect(function()
		setTab(name)
	end)
end

local autoPlayVisual
autoPlayVisual = UI.toggle(mainPage, "AUTO PLAY", 6, config.autoplay,
	{ onSet = function(v)
		if State.setAutoPlay then
			State.setAutoPlay(v, true)
		else
			config.autoplay = v == true
		end
	end })
State.setAutoPlayVisual = function(on)
	if autoPlayVisual then autoPlayVisual(on == true, false) end
end

local refreshSlidersHook = nil
local refreshPresetVisual = function() end
local dropdownOpen = false
local presetOptions = {}
local presetMarkers = {}

local presetRow = UI.button(mainPage, 10, 38, 260, 28,
	{ Size = UDim2.new(1, -20, 0, 28), BackgroundColor3 = HEAD, BorderSizePixel = 0, Active = true, AutoButtonColor = false })
UI.new("UIStroke", presetRow, { Color = LINE, Thickness = 1 })
UI.label(presetRow, "PRESET", 10, 0, 70, 28,
	{ TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = GREY })
local presetValue = UI.label(presetRow, config.preset, 0, 0, 120, 28,
	{ Position = UDim2.new(1, -146, 0, 0), Size = UDim2.fromOffset(112, 28),
		TextXAlignment = Enum.TextXAlignment.Right, TextColor3 = WHITE })
local presetArrow = UI.label(presetRow, "v", 0, 0, 28, 28,
	{ Position = UDim2.new(1, -28, 0, 0), Size = UDim2.fromOffset(28, 28),
		BackgroundColor3 = ROWHL, BackgroundTransparency = 0,
		TextXAlignment = Enum.TextXAlignment.Center, TextColor3 = WHITE })
local presetShadow = UI.frame(mainPage, 14, 72, nil, 120, {
	Size = UDim2.new(1, -20, 0, 120), BackgroundColor3 = Color3.fromRGB(0, 0, 0),
	BackgroundTransparency = 0.45, BorderSizePixel = 0, Visible = false, ZIndex = 19 })

setDropdown = function(open)
	dropdownOpen = open == true
	presetArrow.Text = dropdownOpen and "^" or "v"
	for _, option in ipairs(presetOptions) do
		option.Visible = dropdownOpen
	end
	if presetShadow then
		presetShadow.Visible = dropdownOpen
	end
	if not dropdownOpen and refreshSlidersHook then
		refreshSlidersHook()
	end
end

refreshPresetVisual = function()
	presetValue.Text = config.preset
	for j, other in ipairs(presetOptions) do
		local selected = PRESET_NAMES[j] == config.preset
		other.BackgroundColor3 = selected and ROWHL or HEAD
		presetMarkers[j].Visible = selected
		local lbl = other:FindFirstChildOfClass("TextLabel")
		if lbl then
			lbl.TextColor3 = selected and WHITE or GREY
		end
	end
end

for i, name in ipairs(PRESET_NAMES) do
	local option = UI.button(mainPage, 10, 38 + i * 30, 260, 28, {
		Size = UDim2.new(1, -20, 0, 28), Visible = false,
		BackgroundColor3 = config.preset == name and ROWHL or HEAD, BorderSizePixel = 0,
		ZIndex = 20, Active = true, AutoButtonColor = false })
	UI.new("UIStroke", option, { Color = LINE, Thickness = 1 })
	local marker = UI.frame(option, 10, 11, 6, 6, {
		BackgroundColor3 = WHITE, Visible = config.preset == name, ZIndex = 21 })
	UI.label(option, name, 26, 0, 160, 28, {
		Size = UDim2.new(1, -36, 1, 0), ZIndex = 21,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = config.preset == name and WHITE or GREY })
	option.MouseEnter:Connect(function()
		if config.preset ~= name then
			option.BackgroundColor3 = ROWHL
		end
	end)
	option.MouseLeave:Connect(function()
		option.BackgroundColor3 = config.preset == name and ROWHL or HEAD
	end)
	option.Activated:Connect(function()
		config.preset = name
		refreshPresetVisual()
		setDropdown(false)
		if refreshSlidersHook then
			refreshSlidersHook()
		end
		saveConfig()
	end)
	presetOptions[#presetOptions + 1] = option
	presetMarkers[#presetMarkers + 1] = marker
end
presetRow.Activated:Connect(function()
	setDropdown(not dropdownOpen)
end)
connect(UserInputService.InputBegan:Connect(function(inp)
	if not dropdownOpen or not root.Visible then return end
	if inp.UserInputType ~= Enum.UserInputType.MouseButton1 and inp.UserInputType ~= Enum.UserInputType.Touch then return end
	local relX = (inp.Position.X - root.AbsolutePosition.X) / rootScale.Scale
	local relY = (inp.Position.Y - root.AbsolutePosition.Y) / rootScale.Scale
	if relX < 8 or relX > 216 or relY < 96 or relY > 250 then
		setDropdown(false)
	end
end))

local settingSliders = {}
local function refreshSliders()
	local params = currentParams()
	for _, setting in ipairs(settingSliders) do
		local value = params[setting.key]
		setting.slider.set((value - setting.min) / (setting.max - setting.min))
		setting.valueLabel.Text = setting.format(value)
	end
end

local function makeSetting(def)
	local minValue, maxValue = LIMITS[def.key][1], LIMITS[def.key][2]
	local labelLabel = UI.label(mainPage, def.label, 10, def.y, 44, 24,
		{ TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = GREY })
	local valueLabel = UI.label(mainPage, "", 0, def.y, 44, 24,
		{ Position = UDim2.new(1, -54, 0, def.y), Size = UDim2.fromOffset(44, 24),
			TextXAlignment = Enum.TextXAlignment.Right, TextColor3 = WHITE })
	local entry = { key = def.key, min = minValue, max = maxValue, format = def.format,
		labelLabel = labelLabel, valueLabel = valueLabel }
	local params = currentParams()
	local slider = UI.slider(mainPage, 54, def.y, 112, (params[def.key] - minValue) / (maxValue - minValue),
		{ scale = function() return rootScale.Scale end }, function(rel)
			if dropdownOpen then
				refreshSliders()
				return
			end
			local value = math.floor(entry.min + rel * (entry.max - entry.min) + 0.5)
			local switched = false
			if config.preset ~= "CUSTOM" then
				local base = currentParams()
				config.custom = { Great = base.Great, Good = base.Good, Miss = base.Miss,
					Jitter = base.Jitter, Offset = base.Offset }
				config.preset = "CUSTOM"
				switched = true
				refreshPresetVisual()
				refreshSliders()
			end
			if switched or config.custom[entry.key] ~= value then
				config.custom[entry.key] = value
				queueSave()
			end
			valueLabel.Text = entry.format(value)
		end)
	entry.slider = slider
	settingSliders[#settingSliders + 1] = entry
end
for _, def in ipairs(SETTING_DEFS) do
	makeSetting(def)
end
refreshSliders()
refreshSlidersHook = refreshSliders

local panicListening = false
local KEY_LABELS = {
	RightControl = "RIGHT CTRL", LeftControl = "LEFT CTRL",
	RightShift = "RIGHT SHIFT", LeftShift = "LEFT SHIFT",
	Backspace = "BACKSPACE", Return = "ENTER", Escape = "ESC",
	Up = "UP", Down = "DOWN", Left = "LEFT", Right = "RIGHT",
}
local function keyDisplayName(name)
	if not keyCodeFromName(name) then return "NONE" end
	return KEY_LABELS[name] or string.upper(name)
end

local panicRow = UI.button(configPage, 10, 6, 260, 28,
	{ Size = UDim2.new(1, -20, 0, 28), BackgroundColor3 = HEAD, BorderSizePixel = 0, Active = true, AutoButtonColor = false })
UI.new("UIStroke", panicRow, { Color = LINE, Thickness = 1 })
UI.label(panicRow, "PANIC KEY", 10, 0, 90, 28,
	{ TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = GREY })
local panicValue = UI.label(panicRow, "", 0, 0, 126, 28,
	{ Position = UDim2.new(1, -136, 0, 0), Size = UDim2.fromOffset(126, 28),
		TextXAlignment = Enum.TextXAlignment.Right, TextColor3 = WHITE })
UI.label(configPage, "TURNS AUTO PLAY OFF AND RELEASES KEYS", 10, 40, 204, 14,
	{ Size = UDim2.new(1, -20, 0, 14), Font = Enum.Font.Code, TextSize = 10,
		TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = GREY })
local panicHint = UI.label(configPage, "", 10, 58, 204, 14,
	{ Size = UDim2.new(1, -20, 0, 14), Font = Enum.Font.Code, TextSize = 10,
		TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = GREY })

local function refreshPanicVisual()
	if panicListening then
		panicValue.Text = "PRESS A KEY..."
		panicValue.TextColor3 = GREY
		panicRow.BackgroundColor3 = ROWHL
		panicHint.Text = "ESC CANCELS. LANE KEYS BLOCKED."
	else
		panicValue.Text = keyDisplayName(config.panicKey)
		panicValue.TextColor3 = WHITE
		panicRow.BackgroundColor3 = HEAD
		panicHint.Text = "CLICK PANIC KEY TO CHANGE."
	end
end
panicRow.Activated:Connect(function()
	panicListening = not panicListening
	refreshPanicVisual()
end)
refreshPanicVisual()

local autoSaveVisual
autoSaveVisual = UI.toggle(configPage, "AUTO SAVE", 92, config.autoSave, {
	onSet = function(v)
		config.autoSave = v == true
		saveConfig(true)
		autoSaveVisual(config.autoSave, false)
	end,
})
UI.label(configPage, "SAVES PRESET, SLIDERS, AUTO PLAY AND PANIC KEY TO JAZZ/config.json", 10, 128, 204, 40,
	{ Size = UDim2.new(1, -20, 0, 40), Font = Enum.Font.Code, TextSize = 10,
		TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top, TextColor3 = GREY })

local statusValues = {}
local function addStatusRow(y, label, compact)
	local row = UI.frame(statusPage, 10, y, 204, 18, { BackgroundColor3 = HEAD })
	UI.new("UIStroke", row, { Color = LINE, Thickness = 1 })
	UI.label(row, label, 8, 0, 58, 18,
		{ TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = GREY })
	local valueWidth = compact and 148 or 132
	local value = UI.label(row, "-", 0, 0, valueWidth, 18,
		{ Position = UDim2.new(1, -(valueWidth + 6), 0, 0), Size = UDim2.fromOffset(valueWidth, 18),
			TextSize = 10, TextTruncate = Enum.TextTruncate.AtEnd,
			TextXAlignment = Enum.TextXAlignment.Right, TextColor3 = WHITE })
	return value
end
local statusOrder = {
	{ key = "engine", label = "ENGINE" },
	{ key = "run", label = "RUN" },
	{ key = "song", label = "SONG", compact = true },
	{ key = "mode", label = "MODE" },
	{ key = "solo", label = "SOLO", compact = true },
	{ key = "notes", label = "NOTES" },
	{ key = "data", label = "DATA", compact = true },
	{ key = "preset", label = "PRESET" },
	{ key = "timing", label = "TIMING" },
	{ key = "hotkey", label = "HOTKEY" },
}
for i, def in ipairs(statusOrder) do
	statusValues[def.key] = addStatusRow(2 + (i - 1) * 19, def.label, def.compact)
end

local function refreshStatus()
	local autoOn = State.autoPlay == true and State.alive
	statusValues.engine.Text = autoOn and "AUTOPLAY ON" or "OFF"
	local kind = State.kind
	statusValues.run.Text = kind and string.upper(tostring(kind)) or "-"
	statusValues.song.Text = State.songTitle and string.upper(string.sub(State.songTitle, 1, 20)) or "-"
	local mode = State.modules.Input and State.modules.Input.Mode
	local clock = State.modules.Clock
	local lead = clock and type(clock.Lead) == "number" and clock.Lead or 0
	local audioOffset = clock and type(clock.AudioOffset) == "number" and clock.AudioOffset or 0
	local t = nil
	if type(State.startTime) == "number" then
		t = workspace:GetServerTimeNow() - State.startTime + lead - audioOffset
	end
	local inWindow = t ~= nil and LOGIC.inWindow(State.windows, t)
	if mode == "Improv" or inWindow then
		statusValues.mode.Text = "IMPROV"
	elseif State.chart then
		statusValues.mode.Text = mode == "Rhythm" and "CHART" or "WAIT"
	else
		statusValues.mode.Text = "-"
	end
	local imp = State.improv
	if imp and imp.inst then
		statusValues.solo.Text = string.upper(tostring(imp.inst))
		statusValues.notes.Text = tostring(imp.pressed or 0) .. " / " .. tostring(imp.total or 0)
	else
		statusValues.solo.Text = "-"
		statusValues.notes.Text = "-"
	end
	if imp and imp.parts then
		statusValues.data.Text = "READY"
	elseif imp and imp.loading then
		statusValues.data.Text = "LOADING"
	elseif imp and (imp.loadFails or 0) > 0 then
		statusValues.data.Text = "RETRY " .. tostring(imp.loadFails)
	else
		statusValues.data.Text = "LOADING"
	end
	statusValues.preset.Text = config.preset
	local driftMs = math.floor((State.drift or 0) + 0.5)
	statusValues.timing.Text = (driftMs > 0 and "+" or "") .. tostring(driftMs) .. "ms"
	statusValues.hotkey.Text = "R-SHIFT"
end

local function makeDraggable(handle, target)
	local active, dragStart, frameStart = nil, nil, nil
	handle.InputBegan:Connect(function(inp)
		if active then return end
		if inp.UserInputType ~= Enum.UserInputType.MouseButton1 and inp.UserInputType ~= Enum.UserInputType.Touch then return end
		active = inp
		dragStart = inp.Position
		frameStart = target.Position
	end)
	connect(UserInputService.InputChanged:Connect(function(inp)
		if not active then return end
		if active.UserInputType == Enum.UserInputType.MouseButton1
			and not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
			active = nil
			return
		end
		local sameTouch = inp == active
		local mouseMove = active.UserInputType == Enum.UserInputType.MouseButton1
			and inp.UserInputType == Enum.UserInputType.MouseMovement
		if not sameTouch and not mouseMove then return end
		local d = inp.Position - dragStart
		local vp = gui.AbsoluteSize
		local maxX = math.max(0, vp.X - target.AbsoluteSize.X)
		local maxY = math.max(0, vp.Y - target.AbsoluteSize.Y)
		target.Position = UDim2.fromOffset(
			math.clamp(frameStart.X.Offset + d.X, 0, maxX),
			math.clamp(frameStart.Y.Offset + d.Y, 0, maxY))
	end))
	connect(UserInputService.InputEnded:Connect(function(inp)
		if inp == active then active = nil end
	end))
	connect(UserInputService.WindowFocusReleased:Connect(function()
		active = nil
	end))
end
makeDraggable(header, root)
makeDraggable(iconBtn, iconBtn)

local iconDownPos = nil
iconBtn.InputBegan:Connect(function(inp)
	if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
		iconDownPos = iconBtn.AbsolutePosition
	end
end)
iconBtn.Activated:Connect(function()
	local moved = iconDownPos and (iconBtn.AbsolutePosition - iconDownPos).Magnitude or 0
	iconDownPos = nil
	if moved < 8 then
		root.Position = iconBtn.Position
		iconBtn.Visible = false
		root.Visible = true
		fitScale()
	end
end)

minBtn.Activated:Connect(function()
	setDropdown(false)
	iconBtn.Position = root.Position
	root.Visible = false
	iconBtn.Visible = true
end)

local function laneKeySet()
	local set = {}
	for _, k in ipairs(State.laneKeys or DEFAULT_LANE_KEYS) do
		if k and k.Name then set[k.Name] = true end
	end
	return set
end
local shiftIsLaneKey = laneKeySet().RightShift == true

connect(UserInputService.InputBegan:Connect(function(input, processed)
	if panicListening then
		if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode ~= Enum.KeyCode.Unknown then
			if input.KeyCode == Enum.KeyCode.Escape then
				panicListening = false
				refreshPanicVisual()
			else
				local kname = input.KeyCode.Name
				if laneKeySet()[kname] then
					panicHint.Text = "LANE KEY - PICK ANOTHER."
				else
					panicListening = false
					config.panicKey = kname
					refreshPanicVisual()
					saveConfig()
				end
			end
		end
		return
	end
	if not shiftIsLaneKey and not processed and input.KeyCode == Enum.KeyCode.RightShift then
		if iconBtn.Visible then
			iconBtn.Visible = false
			root.Visible = true
			fitScale()
		else
			root.Visible = not root.Visible
		end
		if not root.Visible then
			setDropdown(false)
		end
	end
	if not processed and input.KeyCode == keyCodeFromName(config.panicKey) then
		if config.autoplay and State.setAutoPlay then
			State.setAutoPlay(false, true)
		end
	end
end))

connect(gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitScale))
fitScale()

cleanup = function()
	if cleaned then return end
	cleaned = true
	alive = false
	State.alive = false
	for _, c in ipairs(connections) do
		pcall(function() c:Disconnect() end)
	end
	table.clear(connections)
	if State.releaseAll then
		pcall(State.releaseAll)
	end
	saveConfig()
	if footerTween then
		pcall(function() footerTween:Cancel() end)
	end
	if gui then
		pcall(function() gui:Destroy() end)
	end
	if shared.__JazzTempoUnload == cleanup then
		shared.__JazzTempoUnload = nil
	end
	if genv.JBS_TEMPO == State then
		genv.JBS_TEMPO = nil
	end
end
State.cleanup = cleanup
shared.__JazzTempoUnload = cleanup
gui.Destroying:Connect(function()
	if not cleaned then cleanup() end
end)
closeBtn.Activated:Connect(function()
	cleanup()
end)
local vim = nil
pcall(function() vim = game:GetService("VirtualInputManager") end)

local function gauss()
	local u1 = math.max(math.random(), 1e-9)
	local u2 = math.random()
	return math.sqrt(-2 * math.log(u1)) * math.cos(2 * math.pi * u2)
end

local function leadNow()
	local clock = State.modules.Clock
	if clock and type(clock.Lead) == "number" then return clock.Lead end
	return 0
end
local function audioOffsetNow()
	local clock = State.modules.Clock
	if clock and type(clock.AudioOffset) == "number" then return clock.AudioOffset end
	return 0
end
local function judgedNow()
	if not State.startTime then return -math.huge end
	return workspace:GetServerTimeNow() - State.startTime + leadNow() - audioOffsetNow()
end

-- ---------------------------------------------------------------- improv engine

local Improv = {
	parts = nil,
	loading = false,
	loadFails = 0,
	key = nil,
	winsRef = nil,
	entries = {},
	slotCache = {},
	mono = true,
	octaveDir = 0,
	laneDown = {},
	laneTokens = {},
	tokenSeq = 0,
	releases = {},
	inst = nil,
	total = 0,
	pressed = 0,
	prevBeat = nil,
	windows = 0,
	missing = false,
}
State.improv = Improv

local function parseChunk(src)
	local loadFn = loadstring or load
	if type(loadFn) ~= "function" then return nil end
	local ok, chunk = pcall(loadFn, src)
	if not ok or type(chunk) ~= "function" then return nil end
	local ok2, result = pcall(chunk)
	if ok2 and type(result) == "table" then return result end
	return nil
end

local function loadImprovData()
	if Improv.parts or Improv.loading then return end
	if Improv.lastTry and os.clock() - Improv.lastTry < 5 then return end
	Improv.lastTry = os.clock()
	local cached = genv.JBS_TEMPO_DATA
	if type(cached) == "table" and cached.tag == DATA_TAG and type(cached.songs) == "table" then
		Improv.parts = cached.songs
		return
	end
	Improv.loading = true
	task.spawn(function()
		local songs = {}
		local okAll = true
		local gotAny = false
		for i = 1, IMPROV_PARTS do
			if not State.alive then break end
			local url = RAW_BASE .. "ImprovData_" .. i .. ".luau?v=" .. DATA_TAG
			local ok, body = pcall(function() return game:HttpGet(url) end)
			local part = nil
			if ok and type(body) == "string" and #body > 0 then
				part = parseChunk(body)
			end
			if part then
				gotAny = true
				for sid, insts in pairs(part) do songs[sid] = insts end
			else
				okAll = false
			end
		end
		if not State.alive then
			Improv.loading = false
			return
		end
		if okAll and gotAny then
			Improv.parts = songs
			Improv.loadFails = 0
			genv.JBS_TEMPO_DATA = { tag = DATA_TAG, songs = songs }
		else
			Improv.loadFails = (Improv.loadFails or 0) + 1
		end
		Improv.loading = false
	end)
end

local function decodeSolo(str)
	local out = {}
	local prev = 0
	for i = 1, #str, 5 do
		local d = tonumber(string.sub(str, i, i + 1), 36)
		local code = tonumber(string.sub(str, i + 2, i + 2), 36)
		local du = tonumber(string.sub(str, i + 3, i + 4), 36)
		if d and code and du then
			prev += d
			local oct = 0
			local lane = code + 1
			if code >= 16 then
				oct = -1
				lane = code - 16 + 1
			elseif code >= 8 then
				oct = 1
				lane = code - 8 + 1
			end
			table.insert(out, { off = prev / 100, lane = lane, dur = math.max(0.06, du / 100), oct = oct })
		end
	end
	return out
end

local function improvPressNow(lane, stamp)
	local inputMod = State.modules.Input
	if inputMod and type(inputMod.AutoPress) == "function" then
		local ok = pcall(inputMod.AutoPress, "Improv", lane, stamp)
		if ok then return true end
	end
	if vim and IMPROV_KEYS[lane] then
		local ok = pcall(function() vim:SendKeyEvent(true, IMPROV_KEYS[lane], false, game) end)
		return ok
	end
	return false
end

local function improvReleaseNow(lane, stamp)
	local inputMod = State.modules.Input
	if inputMod and type(inputMod.AutoRelease) == "function" then
		local ok = pcall(inputMod.AutoRelease, "Improv", lane, stamp)
		if ok then return true end
	end
	if vim and IMPROV_KEYS[lane] then
		local ok = pcall(function() vim:SendKeyEvent(false, IMPROV_KEYS[lane], false, game) end)
		return ok
	end
	return false
end

local function improvRemoveRelease(lane, token)
	for i = #Improv.releases, 1, -1 do
		local r = Improv.releases[i]
		if r.lane == lane and r.token == token then
			table.remove(Improv.releases, i)
		end
	end
end

local function improvSetOctave(dir)
	dir = dir or 0
	if Improv.octaveDir == dir then return end
	local prev = Improv.octaveDir or 0
	local inputMod = State.modules.Input
	Improv.octaveDir = dir
	if inputMod and type(inputMod.SetOctaveTouch) == "function" then
		if prev ~= 0 then pcall(inputMod.SetOctaveTouch, prev, false) end
		if dir ~= 0 then pcall(inputMod.SetOctaveTouch, dir, true) end
	end
end

local function improvPanic()
	local now = workspace:GetServerTimeNow()
	for lane in pairs(Improv.laneDown) do
		pcall(improvReleaseNow, lane, now)
	end
	Improv.laneDown = {}
	Improv.laneTokens = {}
	Improv.releases = {}
	improvSetOctave(0)
end

local function improvReset()
	improvPanic()
	Improv.key = nil
	Improv.winsRef = nil
	Improv.entries = {}
	Improv.slotCache = {}
	Improv.inst = nil
	Improv.total = 0
	Improv.pressed = 0
	Improv.prevBeat = nil
	Improv.windows = 0
	Improv.missing = false
end

local function improvDeltaMs()
	local params = currentParams()
	local roll, signRand, magRand = math.random(), math.random(), math.random()
	local missP = math.clamp(params.Miss or 0, 0, 100) / 100
	local greatP = math.clamp(params.Great or 0, 0, 100) / 100
	local goodP = math.clamp(params.Good or 0, 0, 100) / 100
	local offset = params.Offset or 0
	if roll < missP then return false end
	if roll < missP + greatP then
		local mag = 42 + magRand * 18
		return (signRand < 0.5 and -mag or mag) + offset
	elseif roll < missP + greatP + goodP then
		local mag = 74 + magRand * 20
		return (signRand < 0.5 and -mag or mag) + offset
	end
	local jitter = math.clamp(params.Jitter or 0, 0, 30)
	State.drift = LOGIC.nextDrift(State.drift or 0, math.random())
	return math.clamp(State.drift + gauss() * (jitter / 3) + offset, -30, 35)
end

local function improvRebuild(key, songId, instId, wins, plan)
	local sameKey = Improv.key == key
	if not sameKey then
		improvPanic()
		Improv.slotCache = {}
		Improv.pressed = 0
		Improv.prevBeat = nil
	end
	local prevBeat = Improv.prevBeat
	Improv.key = key
	Improv.winsRef = wins
	Improv.inst = instId
	Improv.mono = not POLY_INSTS[instId]
	Improv.entries = {}
	Improv.total = 0
	Improv.windows = 0
	Improv.missing = false
	local song = Improv.parts and Improv.parts[songId]
	local instMap = song and song[instId]
	if type(instMap) ~= "table" then
		Improv.missing = true
		return
	end
	for _, w in ipairs(wins) do
		if type(w) == "table" and w.Slot ~= nil and type(w.StartBeat) == "number" and type(w.EndBeat) == "number" then
			local slotKey = tostring(w.Slot)
			local enc = instMap[slotKey]
			local slotStart = w.SlotStart or 0
			if type(enc) ~= "string" or #enc == 0 then
				local slotIndex, slotBeat = LOGIC.findWindowSlot(plan and plan.Slots, w.StartBeat, w.EndBeat)
				if slotIndex ~= nil then
					slotKey = tostring(slotIndex)
					enc = instMap[slotKey]
					if type(slotBeat) == "number" then slotStart = slotBeat end
				end
			end
			if type(enc) == "string" and #enc > 0 then
				local notes = Improv.slotCache[slotKey]
				if not notes then
					notes = decodeSolo(enc)
					Improv.slotCache[slotKey] = notes
				end
				local rel0 = w.StartBeat - slotStart
				local rel1 = w.EndBeat - slotStart
				local added = 0
				for _, n in ipairs(notes) do
					if n.off >= rel0 - 1e-4 and n.off < rel1 - 1e-4 then
						table.insert(Improv.entries, {
							beat = slotStart + n.off, lane = n.lane, dur = n.dur, oct = n.oct or 0,
							done = sameKey and prevBeat ~= nil and (slotStart + n.off) < prevBeat - 0.05 or false,
						})
						added += 1
					end
				end
				if added > 0 then
					Improv.windows += 1
					Improv.total += added
				end
			end
		end
	end
	table.sort(Improv.entries, function(a, b)
		if a.beat == b.beat then return a.lane < b.lane end
		return a.beat < b.beat
	end)
end

local function improvPressEntry(e, secPerBeat)
	local deltaSec = (e.deltaMs or 0) / 1000
	local baseSrv = State.startTime + e.beat * secPerBeat + deltaSec
	local stamp = baseSrv - leadNow() + audioOffsetNow()
	for lane, tok in pairs(Improv.laneTokens) do
		if lane == e.lane or Improv.mono then
			pcall(improvReleaseNow, lane, stamp - 0.02)
			Improv.laneDown[lane] = nil
			Improv.laneTokens[lane] = nil
			improvRemoveRelease(lane, tok)
		end
	end
	improvSetOctave(e.oct or 0)
	if not improvPressNow(e.lane, stamp) then
		return false
	end
	Improv.tokenSeq += 1
	local tok = Improv.tokenSeq
	Improv.laneDown[e.lane] = true
	Improv.laneTokens[e.lane] = tok
	local relBase = baseSrv + e.dur * secPerBeat
	local relStamp = relBase - leadNow() + audioOffsetNow()
	table.insert(Improv.releases, { lane = e.lane, token = tok, at = relStamp, abs = relBase })
	Improv.pressed += 1
	return true
end

local function improvStep(dt, judged, inputMod)
	if not State.autoPlay then return end
	local run = State.runRef
	if not run or not run.Plan then return end
	if type(State.startTime) ~= "number" then return end
	if not ((inputMod and type(inputMod.AutoPress) == "function") or vim) then return end
	if not Improv.parts then
		loadImprovData()
		return
	end
	local secPerBeat = run.Plan.SecPerBeat
	if type(secPerBeat) ~= "number" or secPerBeat <= 0 then return end
	local songId = run.Session and run.Session.SongId
	local instId = nil
	local parts = run.Plan.Parts
	local part = parts and run.Chair and parts[run.Chair]
	if part and type(part.Instrument) == "string" then instId = part.Instrument end
	if not instId then
		local localRun = State.modules.Gameplay and State.modules.Gameplay.Local
		if localRun and localRun.Run == run and type(localRun.InstId) == "string" then instId = localRun.InstId end
	end
	if not instId then
		local chairs = State.modules.Chairs
		local ch = chairs and chairs.ById and run.Chair and chairs.ById[run.Chair]
		if ch then instId = ch.Default end
	end
	local wins = State.windows
	if type(wins) ~= "table" then wins = run.Windows or {} end
	if not songId or not instId then return end
	local key = tostring(songId) .. "|" .. tostring(run.Chair) .. "|" .. tostring(instId)
	if Improv.key ~= key or State.windows ~= Improv.winsRef then
		improvRebuild(key, songId, instId, wins, run.Plan)
	end
	if #Improv.entries == 0 then return end
	local judgedBeat = judged / secPerBeat
	if Improv.prevBeat and judgedBeat < Improv.prevBeat - 0.5 then
		for _, e in ipairs(Improv.entries) do
			e.done = e.beat < judgedBeat - 0.25
			e.deltaMs = nil
		end
		Improv.pressed = 0
	end
	Improv.prevBeat = judgedBeat
	local lead = math.clamp(State.frameEma * 0.9, 0.0045, 0.014)
	for _, e in ipairs(Improv.entries) do
		if e.beat > judgedBeat + 4 then break end
		if not e.done and LOGIC.improvDue(e.beat * secPerBeat, judged, lead) then
			if e.deltaMs == nil then
				e.deltaMs = improvDeltaMs()
			end
			if e.deltaMs == false then
				if judged >= e.beat * secPerBeat + 0.05 then e.done = true end
			else
				local pressAt = e.beat * secPerBeat + e.deltaMs / 1000
				if judged + lead >= pressAt then
					if judged > pressAt + 0.18 then
						e.done = true
					elseif improvPressEntry(e, secPerBeat) then
						e.done = true
					end
				end
			end
		end
	end
end

local function improvReleasesStep()
	local srvNow = workspace:GetServerTimeNow()
	for i = #Improv.releases, 1, -1 do
		local r = Improv.releases[i]
		if srvNow >= r.at - 0.012 or srvNow > r.at + 1.5 then
			table.remove(Improv.releases, i)
			if Improv.laneTokens[r.lane] == r.token then
				pcall(improvReleaseNow, r.lane, r.at)
				Improv.laneDown[r.lane] = nil
				Improv.laneTokens[r.lane] = nil
			end
		end
	end
	if next(Improv.laneDown) == nil and (Improv.octaveDir or 0) ~= 0 then
		improvSetOctave(0)
	end
end

-- ---------------------------------------------------------------- normal autoplay input

local function refreshLaneKeys()
	local keys = nil
	local settings = State.modules.Settings
	local current = nil
	if settings and type(settings.Get) == "function" then
		local ok, result = pcall(settings.Get)
		if ok and type(result) == "table" then current = result end
	end
	local lanes = current and type(current.Keys) == "table" and current.Keys.Lanes
	if type(lanes) == "table" then
		keys = {}
		for i = 1, 4 do
			local name = lanes[i]
			if type(name) ~= "string" and name ~= nil then
				keys[i] = name
			else
				local ok, code = pcall(function() return Enum.KeyCode[name] end)
				keys[i] = (ok and code) or DEFAULT_LANE_KEYS[i]
			end
		end
	end
	keys = keys or { DEFAULT_LANE_KEYS[1], DEFAULT_LANE_KEYS[2], DEFAULT_LANE_KEYS[3], DEFAULT_LANE_KEYS[4] }
	if State.laneKeys and table.concat({ tostring(State.laneKeys[1]), tostring(State.laneKeys[2]), tostring(State.laneKeys[3]), tostring(State.laneKeys[4]) }, ",") ~= table.concat({ tostring(keys[1]), tostring(keys[2]), tostring(keys[3]), tostring(keys[4]) }, ",") then
		State.capturedInputs = {}
		State.callRoute = {}
		State.route = "none"
	end
	State.laneKeys = keys
end
State.laneKeys = { DEFAULT_LANE_KEYS[1], DEFAULT_LANE_KEYS[2], DEFAULT_LANE_KEYS[3], DEFAULT_LANE_KEYS[4] }

table.insert(State.connections, UserInputService.InputBegan:Connect(function(input)
	if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
	for lane = 1, 4 do
		if State.laneKeys and input.KeyCode == State.laneKeys[lane] then
			if State.capturedInputs[lane] ~= input then
				State.capturedInputs[lane] = input
			end
		end
	end
end))

local function inputIsDown(lane)
	local inputMod = State.modules.Input
	if inputMod and type(inputMod.IsDown) == "function" then
		local ok, down = pcall(inputMod.IsDown, "Rhythm", lane)
		if ok then return down == true end
	end
	return nil
end

local function pressLane(lane, stamp)
	local inputMod = State.modules.Input
	if inputIsDown(lane) and inputMod and type(inputMod.AutoRelease) == "function" then
		pcall(inputMod.AutoRelease, "Rhythm", lane, stamp)
	end
	local pressed = false
	if inputMod and type(inputMod.AutoPress) == "function" and State.route ~= "callfn" and State.route ~= "vim" then
		local ok = pcall(inputMod.AutoPress, "Rhythm", lane, stamp)
		if ok then
			if State.route ~= "autopress" then
				State.route = "autopress"
			end
			pressed = true
		else
			State.route = "callfn"
		end
	end
	if not pressed then
		local captured = State.capturedInputs[lane]
		if captured and State.callRoute[lane] ~= false then
			local ok, result = pcall(function()
				return ContextActionService:CallFunction("JBS_Lanes", Enum.UserInputState.Begin, captured)
			end)
			if ok and result == Enum.ContextActionResult.Sink then
				if State.route ~= "callfn" then
					State.route = "callfn"
				end
				pressed = true
			else
				State.callRoute[lane] = false
				State.capturedInputs[lane] = nil
			end
		end
	end
	if not pressed then
		if not vim then
			return false
		end
		local key = State.laneKeys[lane]
		local ok = pcall(function() vim:SendKeyEvent(true, key, false, game) end)
		if ok then
			if State.route ~= "vim" then
				State.route = "vim"
			end
			State.vimDown = State.vimDown or {}
			State.vimDown[lane] = true
			pressed = true
		end
	end
	if pressed then
		local down = inputIsDown(lane)
		if down == false then
			return false
		end
	end
	return pressed
end

local function releaseLane(lane, stamp)
	local released = false
	local inputMod = State.modules.Input
	if inputMod and type(inputMod.AutoRelease) == "function" then
		local ok = pcall(inputMod.AutoRelease, "Rhythm", lane, stamp)
		if ok then
			released = true
		end
	end
	if State.vimDown and State.vimDown[lane] and vim then
		local key = State.laneKeys[lane]
		local ok = pcall(function() vim:SendKeyEvent(false, key, false, game) end)
		State.vimDown[lane] = nil
		released = released or ok
	end
	if not released then
		local captured = State.capturedInputs[lane]
		if captured and State.callRoute[lane] ~= false then
			local ok, result = pcall(function()
				return ContextActionService:CallFunction("JBS_Lanes", Enum.UserInputState.End, captured)
			end)
			if ok and result == Enum.ContextActionResult.Sink then return true end
			State.callRoute[lane] = false
		end
		if vim then
			local key = State.laneKeys[lane]
			local ok = pcall(function() vim:SendKeyEvent(false, key, false, game) end)
			if State.vimDown then State.vimDown[lane] = nil end
			return ok
		end
	end
	return released
end

local function releaseAll(stamp)
	for lane = 1, 4 do
		releaseLane(lane, stamp)
		State.laneDown[lane] = nil
		State.laneToken[lane] = nil
	end
	State.releases = {}
end

local function setAutoPlay(on, userAction)
	State.autoPlay = on == true
	config.autoplay = State.autoPlay
	if userAction then saveConfig(true) end
	if State.setAutoPlayVisual then State.setAutoPlayVisual(State.autoPlay) end
	releaseAll()
	improvPanic()
	if State.autoPlay then
		refreshLaneKeys()
		if State.retarget then State.retarget("toggle-on") end
	end
end
State.setAutoPlay = setAutoPlay
State.releaseAll = function()
	releaseAll()
	improvPanic()
end

local function assignTargets(entries, mode)
	local _, _, drift = LOGIC.assignTargets(entries, {
		preset = config.preset,
		params = currentParams(),
		mid = 0.9,
		drift = State.drift,
		rand = math.random,
		gauss = gauss,
	})
	State.drift = drift
end

local function buildEntries(sheet, windows, fromT, judged)
	local notes = sheet.Notes or {}
	local entries = {}
	local lastByLane = {}
	for i, note in ipairs(notes) do
		local e = { note = note, done = false, tier = nil, targetMs = nil, weight = 0 }
		local prev = lastByLane[note.Lane]
		if prev then
			e.prevGap = note.T - prev.note.T
			prev.nextGap = e.prevGap
		end
		lastByLane[note.Lane] = e
		if fromT and note.T < fromT - 0.000001 then
			e.done = true
			e.standin = true
			e.weight = 0
		elseif judged and note.T < judged - 0.17 then
			e.done = true
			e.phantom = true
			e.weight = 0
		end
		if LOGIC.inWindow(windows, note.T) then
			e.improv = true
		end
		table.insert(entries, e)
	end
	return entries
end

local function clearChart(reason)
	if reason == "song-end" or reason == "run-ended" or reason == "fallback-ended" then
		if State.runKey and (State.kind == "Live" or State.kind == "Fallback") then
			State.endedLatch = State.runKey
		end
	end
	State.chart = nil
	State.sheetRef = nil
	State.windows = {}
	State.startTime = nil
	State.endTime = nil
	State.songId = nil
	State.chair = nil
	State.difficulty = nil
	State.kind = nil
	State.runKey = nil
	State.runRef = nil
	State.songTitle = nil
	releaseAll()
	improvPanic()
	Improv.winsRef = nil
	Improv.inst = nil
	Improv.total = 0
	Improv.pressed = 0
	Improv.prevBeat = nil
end

local function installChart(sheet, windows, meta, adopt)
	local judged = nil
	if meta.startTime then
		judged = workspace:GetServerTimeNow() - meta.startTime + leadNow() - audioOffsetNow()
	end
	local entries = buildEntries(sheet, windows, meta.fromT, if adopt then nil else judged)
	if adopt and State.chart then
		local buckets = {}
		for _, old in ipairs(State.chart) do
			local id = LOGIC.noteIdentity(old.note)
			buckets[id] = buckets[id] or {}
			table.insert(buckets[id], old)
		end
		for _, e in ipairs(entries) do
			local bucket = buckets[LOGIC.noteIdentity(e.note)]
			if bucket and #bucket > 0 then
				local old = table.remove(bucket, 1)
				e.done = old.done
				e.tier = old.tier
				e.targetMs = old.targetMs
				e.weight = old.weight
				e.standin = old.standin
				e.phantom = old.phantom
			elseif judged and e.note.T < judged - 0.17 then
				e.done = true
				e.phantom = true
			end
		end
		assignTargets(entries, "retarget")
	else
		assignTargets(entries, "fresh")
	end
	if State.runKey ~= nil and State.runKey ~= meta.runKey then
		improvPanic()
		Improv.key = nil
		Improv.prevBeat = nil
	end
	State.chart = entries
	State.sheetRef = sheet
	State.windows = windows or {}
	State.startTime = meta.startTime
	State.endTime = meta.endTime
	State.songId = meta.songId
	State.chair = meta.chair
	State.difficulty = meta.difficulty
	State.kind = meta.kind
	State.runKey = meta.runKey
	State.runRef = meta.run
	local song = State.modules.Songs and State.modules.Songs.ById and meta.songId
		and State.modules.Songs.ById[meta.songId]
	State.songTitle = (song and song.Title) or meta.songId or "-"
	State.songLength = LOGIC.chartLength(LOGIC.songDuration(song),
		meta.startTime, meta.endTime, sheet and sheet.EndT)
end

State.retarget = function(reason)
	if not State.chart then return end
	assignTargets(State.chart, "retarget")
end
-- ---------------------------------------------------------------- modules and runs

local function tryRequire(path)
	local ok, result = pcall(function()
		return require(path)
	end)
	if ok and type(result) == "table" then
		return result
	end
	return nil
end

local function findChildPath(rootNode, names, timeout)
	local node = rootNode
	for _, name in ipairs(names) do
		if not node then return nil end
		node = node:WaitForChild(name, timeout or 5)
	end
	return node
end

local function loadModules()
	local shared = findChildPath(ReplicatedStorage, { "JBS", "Shared" }, 10)
	if not State.alive then return end
	if shared then
		for _, name in ipairs({ "Config", "Songs", "Charts", "Arranger", "SoloCast", "Progression", "Chairs" }) do
			if not State.alive then return end
			local node = shared:FindFirstChild(name)
			if node then State.modules[name] = tryRequire(node) end
		end
	end
	if not State.alive then return end
	local playerScripts = LocalPlayer:WaitForChild("PlayerScripts", 10)
	if not State.alive then return end
	local client = playerScripts and findChildPath(playerScripts, { "JBSClient" }, 10)
	if not State.alive then return end
	if client then
		local paths = {
			Input = { "Gameplay", "Input" },
			Gameplay = { "Gameplay", "Gameplay" },
			State = { "Core", "State" },
			Clock = { "Core", "Clock" },
			Settings = { "Core", "Settings" },
			Actions = { "Core", "Actions" },
		}
		for label, names in pairs(paths) do
			if not State.alive then return end
			local node = findChildPath(client, names, 5)
			if not State.alive then return end
			if node then
				State.modules[label] = tryRequire(node)
			end
		end
	end
	if not State.alive then return end
	local stateMod = State.modules.State
	if stateMod and stateMod.Profile then
		State.profile = stateMod.Profile
	end
	refreshLaneKeys()
	local settingsMod = State.modules.Settings
	if settingsMod and settingsMod.Changed and settingsMod.Changed.Connect then
		local ok, conn = pcall(function()
			return settingsMod.Changed:Connect(function()
				if State.alive then refreshLaneKeys() end
			end)
		end)
		if ok and conn then table.insert(State.connections, conn) end
	end
	if not State.alive then return end
	State.modulesReady = true
end

local function currentRun()
	local gameplay = State.modules.Gameplay
	if gameplay then
		if gameplay.Live and gameplay.Live.Run and not gameplay.Live.Run.Ended then
			local run = gameplay.Live.Run
			return run, "Live"
		end
		if gameplay.Local and gameplay.Local.Kind == "Practice" and gameplay.Local.Run and not gameplay.Local.Run.Ended then
			local run = gameplay.Local.Run
			return run, run.Kind or "Practice"
		end
	end
	return nil, nil
end

local function fallbackChart()
	local stateMod = State.modules.State
	local songs, arranger, charts = State.modules.Songs, State.modules.Arranger, State.modules.Charts
	if not (stateMod and songs and arranger and charts) then return nil end
	local session = stateMod.Session and stateMod.Session()
	if not session or not session.SongId then return nil end
	local chair, entry = nil, nil
	if stateMod.MyChair then chair, entry = stateMod.MyChair() end
	if not chair then return nil end
	local song = songs.ById and songs.ById[session.SongId]
	if not song then return nil end
	local function sigOf(value, depth)
		if type(value) ~= "table" then return tostring(value) end
		if (depth or 0) > 3 then return "..." end
		local keys = {}
		for k in pairs(value) do table.insert(keys, tostring(k)) end
		table.sort(keys)
		local parts = {}
		for _, k in ipairs(keys) do
			local v = value[k]
			if v == nil then
				for kk, vv in pairs(value) do
					if tostring(kk) == k then
						v = vv
						break
					end
				end
			end
			table.insert(parts, k .. "=" .. sigOf(v, (depth or 0) + 1))
		end
		return "{" .. table.concat(parts, ",") .. "}"
	end
	local cacheKey = table.concat({
		tostring(session.Id), tostring(session.SongId), tostring(chair),
		tostring(entry and entry.Difficulty),
		sigOf(session.Assignments), sigOf(session.Variants),
		tostring(session.Jam),
	}, "|")
	if State.fallbackCache and State.fallbackCache.key == cacheKey then
		local fromT2 = nil
		if entry and type(entry.Late) == "table" and entry.Late.Session == session.Id then fromT2 = entry.Late.T end
		return State.fallbackCache.sheet, State.fallbackCache.windows, {
			kind = "Fallback", sessionId = session.Id, songId = session.SongId, chair = chair,
			difficulty = entry and entry.Difficulty, startTime = session.StartTime,
			endTime = session.EndTime, fromT = fromT2,
		}
	end
	local ok, sheet, windows = pcall(function()
		local flags = session.Jam and { Jam = true } or nil
		local plan = charts.AtTempo(arranger.Build(song,
			session.Assignments or arranger.DefaultAssignments(song, arranger.Plan(song, flags)),
			session.Variants or arranger.ResolveVariants(song), flags), nil)
		local diff = (entry and entry.Difficulty) or "Easy"
		local built = charts.Build(plan, chair, diff)
		return built, charts.ImprovWindows(plan, chair)
	end)
	if not ok then
		return nil
	end
	local fromT = nil
	if entry and type(entry.Late) == "table" and entry.Late.Session == session.Id then
		fromT = entry.Late.T
	end
	State.fallbackCache = { key = cacheKey, sheet = sheet, windows = windows }
	return sheet, windows, {
		kind = "Fallback", sessionId = session.Id, songId = session.SongId, chair = chair,
		difficulty = entry and entry.Difficulty, startTime = session.StartTime,
		endTime = session.EndTime, fromT = fromT,
	}
end

local function currentPhase()
	local stateMod = State.modules.State
	if stateMod and stateMod.Phase then
		local ok, phase = pcall(stateMod.Phase)
		if ok then return phase end
	end
	return nil
end

local function pollChart()
	if not State.modulesReady then return end
	local phase = currentPhase()
	local run, kind = currentRun()
	if run and run.Sheet and run.Sheet.Notes then
		local session = run.Session or {}
		local meta = {
			kind = kind, songId = session.SongId, chair = run.Chair,
			difficulty = run.Difficulty, startTime = session.StartTime,
			endTime = session.EndTime, fromT = nil, run = run,
		}
		meta.runKey = LOGIC.runKey(session.Id, meta.songId, meta.chair, meta.startTime)
		local stateMod = State.modules.State
		if stateMod and stateMod.MyChair then
			local _, entry = stateMod.MyChair()
			if entry and type(entry.Late) == "table" and entry.Late.Session == session.Id then
				meta.fromT = entry.Late.T
			end
		end
		if meta.fromT == nil and type(run.Loop) == "table" and type(run.Loop.FromT) == "number" then
			meta.fromT = run.Loop.FromT
		end
		local judged = meta.startTime
			and (workspace:GetServerTimeNow() - meta.startTime + leadNow() - audioOffsetNow()) or nil
		local song = State.modules.Songs and State.modules.Songs.ById and meta.songId
			and State.modules.Songs.ById[meta.songId]
		local length = LOGIC.chartLength(LOGIC.songDuration(song),
			meta.startTime, meta.endTime, run.Sheet.EndT)
		local block, clearLatch = LOGIC.latchDecision(State.endedLatch, meta.runKey,
			kind, phase, judged, length, run.Ended == true)
		if clearLatch then State.endedLatch = nil end
		if block then
			State.endedLatch = meta.runKey
			if State.chart and State.runKey == meta.runKey then
				clearChart("song-end")
			end
			return
		end
		if State.sheetRef ~= run.Sheet then
			local sameSong = State.chart ~= nil and State.songId == meta.songId
				and State.startTime == meta.startTime and State.chair == meta.chair
			installChart(run.Sheet, run.Windows or run.Sheet.Improv or {}, meta, sameSong)
		else
			State.windows = run.Windows or State.windows
			State.runRef = run
			if meta.startTime then State.startTime = meta.startTime end
			State.runKey = meta.runKey
			State.kind = kind
		end
		return
	end
	if phase == "Prepare" or phase == "Voting" then
		State.endedLatch = nil
	end
	if State.modules.Gameplay then
		if State.chart then clearChart("run-ended") end
		return
	end
	local sheet, windows, meta = fallbackChart()
	if sheet then
		meta.runKey = LOGIC.runKey(meta.sessionId, meta.songId, meta.chair, meta.startTime)
		local judged = meta.startTime
			and (workspace:GetServerTimeNow() - meta.startTime + leadNow() - audioOffsetNow()) or nil
		local song = State.modules.Songs and State.modules.Songs.ById and meta.songId
			and State.modules.Songs.ById[meta.songId]
		local length = LOGIC.chartLength(LOGIC.songDuration(song),
			meta.startTime, meta.endTime, sheet.EndT)
		local block, clearLatch = LOGIC.latchDecision(State.endedLatch, meta.runKey,
			meta.kind, phase, judged, length, false)
		if clearLatch then State.endedLatch = nil end
		if block then
			State.endedLatch = meta.runKey
			if State.chart and State.runKey == meta.runKey then
				clearChart("song-end")
			end
			return
		end
		if State.sheetRef ~= sheet then
			installChart(sheet, windows, meta, false)
		end
	elseif State.chart then
		clearChart("fallback-ended")
	end
end

-- ---------------------------------------------------------------- normal autoplay scheduler

local function scheduleRelease(lane, token, atJudged, stamp)
	table.insert(State.releases, { lane = lane, token = token, at = atJudged, stamp = stamp })
end

local function doPress(entry, judged)
	local note = entry.note
	local deltaMs = entry.targetMs or 0
	local stamp = LOGIC.pressServerTime(State.startTime, note.T, leadNow(), audioOffsetNow(), deltaMs / 1000)
	if State.laneDown[note.Lane] then
		releaseLane(note.Lane, stamp - 0.01)
		State.laneDown[note.Lane] = nil
	end
	local ok = pressLane(note.Lane, stamp)
	if not ok then return end
	entry.done = true
	State.tokenSeq += 1
	local token = State.tokenSeq
	State.laneDown[note.Lane] = token
	State.laneToken[note.Lane] = token
	local holdLen = note.Hold or 0
	local relDelta
	if holdLen > 0 then
		relDelta = LOGIC.holdReleaseDelta(holdLen, math.random())
	else
		relDelta = LOGIC.tapReleaseDelta(entry.nextGap, nil)
	end
	local relJudged = note.T + deltaMs / 1000 + relDelta
	local relStamp = LOGIC.pressServerTime(State.startTime, relJudged, leadNow(), audioOffsetNow(), 0)
	scheduleRelease(note.Lane, token, relJudged, relStamp)
	if note.Flick and note.FlickT then
		local flickJudged = note.FlickT
		local flickStamp = LOGIC.pressServerTime(State.startTime, flickJudged, leadNow(), audioOffsetNow(), 0)
		table.insert(State.releases, { flickLane = note.Flick, at = flickJudged, stamp = flickStamp, flick = true })
	end
end

local function processReleases(judged)
	for i = #State.releases, 1, -1 do
		local rel = State.releases[i]
		if judged >= rel.at - 0.02 then
			local stamp = State.startTime
				and LOGIC.pressServerTime(State.startTime, rel.at, leadNow(), audioOffsetNow(), 0)
				or rel.stamp
			if rel.flick then
				if State.laneDown[rel.flickLane] then
					if judged > rel.at + 0.1 then
						table.remove(State.releases, i)
					end
				elseif pressLane(rel.flickLane, stamp) then
					table.remove(State.releases, i)
					State.tokenSeq += 1
					State.laneDown[rel.flickLane] = State.tokenSeq
					State.laneToken[rel.flickLane] = State.tokenSeq
					table.insert(State.releases, { lane = rel.flickLane, token = State.tokenSeq, at = rel.at + 0.06, flickRelease = true })
				elseif judged > rel.at + 0.1 then
					table.remove(State.releases, i)
				end
			else
				table.remove(State.releases, i)
				if State.laneToken[rel.lane] == rel.token then
					releaseLane(rel.lane, stamp)
					State.laneDown[rel.lane] = nil
					State.laneToken[rel.lane] = nil
				end
			end
		end
	end
end

local function scheduler(dt)
	if dt and dt > 0 then
		State.frameEma = State.frameEma * 0.9 + math.min(dt, 0.1) * 0.1
	end
	pollChart()
	local inputMod = State.modules.Input
	if not State.chart or not State.startTime then
		improvReleasesStep()
		Engine.state = "IDLE"
		return
	end
	local judged = judgedNow()
	processReleases(judged)
	improvReleasesStep()
	if LOGIC.schedulerPastEnd(State.kind, judged, State.songLength) then
		clearChart("song-end")
		return
	end
	Engine.state = State.kind == "Live" and "LIVE" or "PRACTICE"
	if not State.autoPlay then return end
	if State.modulesReady then
		improvStep(dt, judged, inputMod)
	end
	local improvMode = inputMod and inputMod.Mode == "Improv"
	if improvMode then return end
	local lead
	local autoPressAvailable = State.modules.Input
		and type(State.modules.Input.AutoPress) == "function"
	if State.route == "callfn" or State.route == "vim" or not autoPressAvailable then
		lead = State.frameEma * 0.5
	else
		lead = math.clamp(State.frameEma * 0.9, 0.004, 0.012)
	end
	for _, entry in ipairs(State.chart) do
		if not entry.done and entry.note.T > judged + 0.25 then
			break
		end
		if not entry.done then
			local note = entry.note
			if entry.improv or LOGIC.inWindow(State.windows, note.T) then
				if judged > note.T then
					entry.done = true
				end
			elseif entry.tier == "Miss" or entry.targetMs == nil then
				if judged >= note.T then
					entry.done = true
				end
			else
				local pressAt = note.T + entry.targetMs / 1000
				if judged + lead >= pressAt then
					if judged > note.T + 0.14 then
						entry.done = true
					else
						doPress(entry, judged)
					end
				end
			end
		end
	end
end

-- ---------------------------------------------------------------- boot

local errorStreak = 0
connect(RunService.Heartbeat:Connect(function(dt)
	if cleaned then return end
	local ok, err = pcall(function()
		if not State.modulesReady then
			pollChart()
			return
		end
		scheduler(dt)
	end)
	if not ok then
		errorStreak += 1
		local msg = tostring(err)
		if Engine.lastError ~= msg then
			Engine.lastError = msg
			warn("[TEMPO] engine error: " .. msg)
		end
		if errorStreak >= 120 then
			errorStreak = 0
			pcall(function() State.releaseAll() end)
		end
	else
		errorStreak = 0
	end
end))

local statusClock = 0
connect(RunService.Heartbeat:Connect(function(dt)
	statusClock += dt or 0
	if statusClock < 0.2 then return end
	statusClock = 0
	pcall(refreshStatus)
end))

task.spawn(function()
	if not State.alive then return end
	loadModules()
end)
task.spawn(function()
	if not State.alive then return end
	loadImprovData()
end)

State.autoPlay = config.autoplay == true
if State.autoPlay then
	refreshLaneKeys()
end
refreshPresetVisual()
refreshSliders()
setTab("MAIN")
refreshStatus()
