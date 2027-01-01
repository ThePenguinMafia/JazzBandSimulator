local LOGIC = require("../JazzBandSimulator")

local ok, err = pcall(function()
	assert(LOGIC.PLACE_ID == 115705328300641)
	assert(LOGIC.tierOf(10) == "Perfect")
	assert(LOGIC.tierOf(50) == "Great")
	assert(LOGIC.tierOf(80) == "Good")
	assert(LOGIC.tierOf(120) == "Bad")
	assert(LOGIC.tierOf(200) == "Miss")
	assert(LOGIC.durationText(125) == "2:05")
	assert(LOGIC.countdownText(-1) == "0:00")
	assert(math.abs(LOGIC.pressServerTime(100, 2, 0.5, 0.1, 0.02) - 101.62) < 1e-9)
	local windows = { { StartT = 10, EndT = 20 } }
	assert(LOGIC.inWindow(windows, 15) == true)
	assert(LOGIC.inWindow(windows, 20) == false)
	local entries = {
		{ note = { T = 1, Lane = 1 }, done = true, weight = 1, targetMs = 0 },
		{ note = { T = 2, Lane = 2 }, done = false },
		{ note = { T = 3, Lane = 3 }, done = false, improv = true },
	}
	local total, done, drift = LOGIC.assignTargets(entries, {
		preset = "FLAWLESS",
		params = { Great = 0, Good = 0, Miss = 0, Jitter = 6, Offset = 0 },
		mid = 0.9, drift = 0, rand = math.random, gauss = function() return 0 end,
	})
	assert(total == 2 and done == 1)
	assert(entries[2].tier == "Perfect" and entries[2].targetMs ~= nil)
	assert(entries[3].tier == nil)
	assert(type(drift) == "number")
	local enc = tonumber("10", 36) * 36 + tonumber("1", 36) + 1
	assert(enc == 1298)
	local slots = {
		{ Index = 1, StartBeat = 276, EndBeat = 312 },
		{ Index = 2, StartBeat = 324, EndBeat = 360 },
	}
	local si, sb = LOGIC.findWindowSlot(slots, 276, 312)
	assert(si == 1 and sb == 276)
	si, sb = LOGIC.findWindowSlot(slots, 280, 300)
	assert(si == 1 and sb == 276)
	si, sb = LOGIC.findWindowSlot(slots, 330, 350)
	assert(si == 2 and sb == 324)
	si, sb = LOGIC.findWindowSlot(slots, 100, 140)
	assert(si == nil and sb == nil)
	si, sb = LOGIC.findWindowSlot(nil, 0, 36)
	assert(si == nil and sb == nil)
	assert(LOGIC.improvDue(10.0, 9.85, 0.01) == true)
	assert(LOGIC.improvDue(10.0, 9.78, 0.01) == false)
	assert(LOGIC.improvDue(10.0, 10.15, 0.01) == true)
	print("LOGIC tests OK")
end)
if not ok then
	print("FAIL", err)
	error(err)
end
