-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {
    Exit = 2,
    InVol = 0.25,
    InCutoff = 700,
    OutCutoff = 18000,
    Smooth = 0.5,
    RoomToneOut = 0.3,
    Hum = {
        Hit = "StreetHum",
        Vol = 0.25,
        Speeds = { 0.97, 1.03 },
        At = { Vector3.new(-70, 6, 88), Vector3.new(70, 6, 88) },
        Curve = {
            [0] = 1,
            [80] = 0.75,
            [200] = 0.35,
            [400] = 0
        }
    },
    Buzz = {
        Hit = "SignBuzz",
        Vol = 0.15,
        At = Vector3.new(0, 13, 66),
        Curve = {
            [0] = 1,
            [6] = 0.8,
            [16] = 0.3,
            [30] = 0
        }
    },
    Car = {
        Hit = "CarPass",
        Vol = 0.4,
        Span = 240,
        Curve = {
            [0] = 1,
            [15] = 0.8,
            [60] = 0.35,
            [150] = 0.08,
            [250] = 0
        },
        Lanes = { {
                Z = 80,
                Dir = 1
            }, {
                Z = 90,
                Dir = -1
            } },
        Every = { 25, 60 }
    },
    Rain = {
        Hit = "Rain",
        Vol = 0.6,
        Fade = 3,
        Curve = {
            [0] = 1,
            [20] = 0.8,
            [60] = 0.3,
            [120] = 0
        }
    },
    Rooms = { { Vector3.new(-62, -8, -32), Vector3.new(62, 30, 61) }, { Vector3.new(-93, -8, -4), Vector3.new(-45, 22, 48) } }
};

local function lowpassType() -- Line: 38
    local success, result = pcall(function() -- Line: 39
        return Enum.AudioFilterType:GetEnumItems();
    end);

    if not success then
        return nil;
    end;

    local v3 = nil;

    for _, v in result do
        if v.Name == "Lowpass12dB" then
            return v;
        end;

        if not v3 and string.find(v.Name, "Lowpass", 1, true) then
            v3 = v;
        end;
    end;

    return v3;
end;

function v1.new(u4) -- Line: 58
    -- upvalues: u2 (copy), lowpassType (copy)
    local NewVoice = u4.NewVoice;
    local Claim = u4.Claim;
    local PlaceAt = u4.PlaceAt;
    local Keep = u4.Keep;
    local Fader = u4.Fader;
    local Wire = u4.Wire;
    local HitIndex = u4.HitIndex;
    local Buses = u4.Buses;
    local u5 = nil;
    local u6 = {
        Inside = 1,
        InBox = true,
        NextCar = 0,
        Rain = 0,
        RainOn = false,
        RainCheck = 0,
        Beds = {},
        Freq = u2.OutCutoff
    };

    local function cityEmitter(p7, p8, p9) -- Line: 64
        -- upvalues: Keep (copy)
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "JBS_City_" .. p7;
        Attachment.WorldPosition = p8;
        Attachment.Parent = workspace.Terrain;
        local AudioEmitter = Instance.new("AudioEmitter");
        AudioEmitter.Name = "Emitter";
        AudioEmitter.AudioInteractionGroup = "City";
        AudioEmitter:SetDistanceAttenuation(p9);
        AudioEmitter.Parent = Attachment;
        Keep(AudioEmitter);

        return AudioEmitter, Attachment;
    end;

    local function buildCity() -- Line: 79
        -- upvalues: u4 (copy), lowpassType (ref), u6 (copy), u2 (ref), Fader (copy), Wire (copy), Buses (copy), cityEmitter (copy)
        local AudioListener = Instance.new("AudioListener");
        AudioListener.Name = "CityListener";
        AudioListener.AudioInteractionGroup = "City";
        AudioListener.Parent = u4.Listener();
        local AudioFilter = Instance.new("AudioFilter");
        AudioFilter.Name = "CityWalls";
        local u10 = lowpassType();
        local v11;

        if u10 == nil then
            v11 = false;
        else
            v11 = pcall(function() -- Line: 87
                -- upvalues: AudioFilter (copy), u10 (copy), u2 (ref)
                AudioFilter.FilterType = u10;
                AudioFilter.Frequency = u2.InCutoff;
            end);
        end;

        u6.FreqOk = v11;
        u6.Freq = u2.InCutoff;
        AudioFilter.Parent = u4.Root();
        local v12 = Fader("CityIn", u2.InVol);
        Wire(AudioListener, AudioFilter);
        Wire(AudioFilter, v12);
        Wire(v12, Buses.Ambience);
        u6.Filter = AudioFilter;
        u6.Fader = v12;
        u6.HumEm = {};

        for i, v in u2.Hum.At do
            u6.HumEm[i] = cityEmitter("Hum" .. i, v, u2.Hum.Curve);
        end;

        u6.BuzzEm = cityEmitter("Buzz", u2.Buzz.At, u2.Buzz.Curve);
        local v13, v14 = cityEmitter("Car", Vector3.new(0, 2.5, 80), u2.Car.Curve);
        u6.CarEm = v13;
        u6.CarAtt = v14;
        local v15, v16 = cityEmitter("Rain", Vector3.new(0, 10, 66), u2.Rain.Curve);
        u6.RainEm = v15;
        u6.RainAtt = v16;
    end;

    local function cityBed(p17, p18, p19, p20, p21) -- Line: 108
        -- upvalues: HitIndex (copy), NewVoice (copy)
        local v22 = HitIndex[p17];

        if not (v22 and p18) then
            return nil;
        end;

        local v23 = NewVoice("Perc", p18, v22.File);
        v23.Player.PlaybackRegion = NumberRange.new(v22.Start, v22.Start + v22.Length);
        v23.Player.LoopRegion = NumberRange.new(v22.Start, v22.Start + v22.Length);
        v23.Player.Looping = true;
        v23.Player.PlaybackSpeed = p20 or 1;
        v23.Player.Volume = p19;
        v23.Hit = v22;

        if p21 then
            v23.Player.TimePosition = v22.Start + math.random() * v22.Length * 0.95;
            v23.Player:Play();
        end;

        return v23;
    end;

    local function startCity() -- Line: 127
        -- upvalues: u6 (copy), cityBed (copy), u2 (ref), HitIndex (copy), NewVoice (copy)
        if u6.Started or not u6.Fader then
            return;
        end;

        u6.Started = true;

        for i, v in u6.HumEm do
            local Beds = u6.Beds;
            local v24 = cityBed(u2.Hum.Hit, v, u2.Hum.Vol, u2.Hum.Speeds[i], true);
            table.insert(Beds, v24);
        end;

        local Beds = u6.Beds;
        local v25 = cityBed(u2.Buzz.Hit, u6.BuzzEm, u2.Buzz.Vol, 1, true);
        table.insert(Beds, v25);
        u6.RainVoice = cityBed(u2.Rain.Hit, u6.RainEm, 0, 1, false);
        local v26 = HitIndex[u2.Car.Hit];

        if v26 then
            u6.CarVoice = NewVoice("Perc", u6.CarEm, v26.File);
            u6.CarHit = v26;
        end;

        u6.NextCar = os.clock() + 8 + math.random() * 20;
    end;

    local function cityCar(p27, p28) -- Line: 146
        -- upvalues: u6 (copy), u2 (ref), Claim (copy), PlaceAt (copy)
        local CarVoice = u6.CarVoice;
        local CarHit = u6.CarHit;
        local v29 = u2.Car.Lanes[math.random(1, #u2.Car.Lanes)];
        local v30 = 0.94 + math.random() * 0.12;
        u6.Car = {
            From = math.clamp(p28, -150, 150) - v29.Dir * u2.Car.Span / 2,
            Dir = v29.Dir,
            Z = v29.Z,
            T0 = p27,
            Dur = CarHit.Length / v30
        };
        u6.CarAtt.WorldPosition = Vector3.new(u6.Car.From, 2.5, v29.Z);
        Claim(CarVoice, u6.CarEm);
        CarVoice.Player.Looping = false;
        CarVoice.Player.PlaybackSpeed = v30;
        CarVoice.Player.Volume = u2.Car.Vol;
        PlaceAt(CarVoice.Player, CarHit.Start, CarHit.Start + CarHit.Length);
        CarVoice.Player:Play();
    end;

    local function updateCity(p31, p32) -- Line: 162
        -- upvalues: u6 (copy), u2 (ref), u5 (ref), cityCar (copy)
        local v33 = not u6.InBox and 0 or u2.Exit;
        local v34 = false;

        for _, v in u2.Rooms do
            local v35 = v[1];
            local v36 = v[2];

            if p32.X >= v35.X - v33 and (p32.X <= v36.X + v33 and (p32.Y >= v35.Y - v33 and (p32.Y <= v36.Y + v33 and (p32.Z >= v35.Z - v33 and p32.Z <= v36.Z + v33)))) then
                v34 = true;
                break;
            end;
        end;

        u6.InBox = v34;
        local v37 = u6;
        v37.Inside = v37.Inside + ((v34 and 1 or 0) - u6.Inside) * (1 - math.exp(-p31 / u2.Smooth));
        local Inside = u6.Inside;

        if u6.LastS == nil or (math.abs(Inside - u6.LastS) > 0.001 or u6.LastAmb ~= u5) then
            u6.LastS = Inside;
            u6.LastAmb = u5;
            u6.Fader.Volume = 1 + (u2.InVol - 1) * Inside;

            if u5 then
                u5.Player.Volume = 0.35 * (u2.RoomToneOut + (1 - u2.RoomToneOut) * Inside);
            end;
        end;

        local v38 = u2.OutCutoff * (u2.InCutoff / u2.OutCutoff) ^ Inside;

        if u6.FreqOk and math.abs(v38 - u6.Freq) > u6.Freq * 0.01 then
            u6.Freq = v38;
            u6.Filter.Frequency = v38;
        end;

        local v39 = u6;
        v39.RainCheck = v39.RainCheck - p31;

        if u6.RainCheck <= 0 then
            u6.RainCheck = 1;
            local JazzClub = workspace:FindFirstChild("JazzClub");

            if JazzClub then
                JazzClub = JazzClub:FindFirstChild("Exterior");
            end;

            local v40;

            if JazzClub == nil then
                v40 = false;
            else
                v40 = JazzClub:GetAttribute("Rain") == true;
            end;

            u6.RainOn = v40;
        end;

        local RainVoice = u6.RainVoice;

        if RainVoice and (u6.RainOn or u6.Rain > 0) then
            local v41 = p31 / u2.Rain.Fade;
            local v42;

            if u6.RainOn then
                v42 = math.min(1, u6.Rain + v41);
            else
                v42 = math.max(0, u6.Rain - v41);
            end;

            u6.Rain = v42;
            RainVoice.Player.Volume = u2.Rain.Vol * math.sin(u6.Rain * 3.141592653589793 / 2);

            if u6.Rain > 0 and not RainVoice.Player.IsPlaying then
                RainVoice.Player.TimePosition = RainVoice.Hit.Start + math.random() * RainVoice.Hit.Length * 0.95;
                RainVoice.Player:Play();
            elseif u6.Rain <= 0 and RainVoice.Player.IsPlaying then
                RainVoice.Player:Stop();
            end;

            local RainAtt = u6.RainAtt;
            local math_clamp_ret = math.clamp(p32.X, -150, 150);
            local v43 = p32.Y + 8;
            local math_max_ret = math.max(p32.Z, 64);
            RainAtt.WorldPosition = Vector3.new(math_clamp_ret, v43, math_max_ret);
        end;

        if u6.CarVoice then
            local os_clock_ret = os.clock();
            local Car = u6.Car;

            if Car then
                local v44 = (os_clock_ret - Car.T0) / Car.Dur;

                if v44 >= 1 then
                    u6.Car = nil;

                    return;
                end;

                u6.CarAtt.WorldPosition = Vector3.new(Car.From + Car.Dir * u2.Car.Span * v44, 2.5, Car.Z);

                return;
            end;

            if u6.NextCar <= os_clock_ret then
                u6.NextCar = os_clock_ret + u2.Car.Every[1] + math.random() * (u2.Car.Every[2] - u2.Car.Every[1]);

                if Inside < 0.5 or p32.Z > 20 then
                    cityCar(os_clock_ret, p32.X);
                end;
            end;
        end;
    end;

    return {
        Build = function() -- Line: 234, Name: Build
            -- upvalues: buildCity (copy), u6 (copy)
            local success, result = pcall(buildCity);

            if not success then
                u6.Fader = nil;
                warn("[JBS] city ambience not built:", result);
            end;
        end,

        Start = function() -- Line: 243, Name: Start
        end,

        Update = function(p45, p46) -- Line: 263, Name: Update
            -- upvalues: u6 (copy), updateCity (copy)
            if u6.Started and u6.Fader then
                local success, result = pcall(updateCity, p45, p46);

                if not success then
                    u6.Fader = nil;
                    warn("[JBS] city ambience stopped:", result);
                end;
            end;
        end,

        Restart = function() -- Line: 274, Name: Restart
            -- upvalues: u5 (ref), u6 (copy)
            if u5 and not u5.Player.IsPlaying then
                u5.Player:Play();
            end;

            for _, v in u6.Beds do
                if v and not v.Player.IsPlaying then
                    v.Player.TimePosition = v.Hit.Start + math.random() * v.Hit.Length * 0.95;
                    v.Player:Play();
                end;
            end;
        end,

        Dev = function() -- Line: 287, Name: Dev
            -- upvalues: u6 (copy), u5 (ref)
            local v47 = 0;

            for _, v in u6.Beds do
                if v and v.Player.IsPlaying then
                    v47 = v47 + 1;
                end;
            end;

            local v48 = {
                Built = u6.Fader ~= nil,
                Started = u6.Started == true,
                Inside = math.floor(u6.Inside * 100 + 0.5) / 100,
                Fader = u6.Fader and math.floor(u6.Fader.Volume * 100 + 0.5) / 100 or nil,
                Cutoff = math.floor(u6.Freq),
                FilterOk = u6.FreqOk == true,
                BedsPlaying = v47,
                Rain = math.floor(u6.Rain * 100 + 0.5) / 100
            };
            local v49;

            if u6.CarVoice == nil then
                v49 = false;
            else
                v49 = u6.CarVoice.Player.IsPlaying;
            end;

            v48.CarPlaying = v49;
            local v50 = u6.NextCar - os.clock();
            v48.CarIn = math.floor(v50);
            v48.RoomTone = u5 and math.floor(u5.Player.Volume * 1000 + 0.5) / 1000 or nil;

            return v48;
        end,

        Car = function() -- Line: 304, Name: Car
            -- upvalues: u6 (copy)
            u6.NextCar = 0;
        end
    };
end;

return v1;