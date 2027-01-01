local songs, solos, notes = 0, 0, 0
local totalChars = 0
for part = 1, 4 do
	local data = require("../ImprovData_" .. part)
	for sid, insts in pairs(data) do
		songs += 1
		for iid, slots in pairs(insts) do
			for si, s in pairs(slots) do
				solos += 1
				assert(type(s) == "string" and #s % 5 == 0, sid .. " " .. iid .. " " .. si)
				notes += #s // 5
				totalChars += #s
			end
		end
	end
end
local first = require("../ImprovData_1")
local solo = first["AllTheThingsYouAre"]["AltoSax"]["1"]
assert(type(solo) == "string" and #solo >= 5 * 40 and #solo % 5 == 0, "expected notes for AllTheThingsYouAre AltoSax slot 1")
local prev, lane, octNotes = 0, 0, 0
for i = 1, #solo, 5 do
	local d = tonumber(string.sub(solo, i, i + 1), 36)
	local code = tonumber(string.sub(solo, i + 2, i + 2), 36)
	local du = tonumber(string.sub(solo, i + 3, i + 4), 36)
	assert(d and code and du)
	local oct = 0
	lane = code + 1
	if code >= 16 then
		oct = -1
		lane = code - 16 + 1
	elseif code >= 8 then
		oct = 1
		lane = code - 8 + 1
	end
	if oct ~= 0 then octNotes += 1 end
	prev += d
	assert(code >= 0 and code <= 23 and lane >= 1 and lane <= 8 and du >= 6)
end
assert(prev < 6400, "notes must fit in the 64 beat slot")
print("data OK", songs, "songs", solos, "solos", notes, "notes", totalChars, "chars", "ATTYA last centibeat", prev, "lane", lane, "octaves", octNotes)
