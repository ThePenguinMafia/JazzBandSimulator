-- Decompiled with Potassium's decompiler.

return {
    Start = function(u1, u2) -- Line: 17, Name: Start
        local State = u2.State;

        local function songsPlayed() -- Line: 19
            -- upvalues: State (copy)
            local Profile = State.Profile;

            return Profile and (Profile.Stats and tonumber(Profile.Stats.Songs)) or 0;
        end;

        local function markWelcomed() -- Line: 24
            -- upvalues: u1 (copy), u2 (copy)
            if u1.Arrived and not u2.Settings.Get().Welcomed then
                u2.Settings.Set({
                    Welcomed = true
                });
            end;
        end;

        local u3 = State.MyState() == "Active";
        State.Changed:Connect(function() -- Line: 31
            -- upvalues: State (copy), u1 (copy), u2 (copy), u3 (ref)
            local v4 = State.MyState();
            local v5 = (v4 == "Active" or v4 == "Returning") and true or v4 == "Saved";

            if v5 and (u1.Arrived and not u2.Settings.Get().Welcomed) then
                u2.Settings.Set({
                    Welcomed = true
                });
            end;

            if v5 and not u3 then
                local AutoSeat = u1.Screens.AutoSeat;
                local v6;

                if AutoSeat then
                    v6 = not AutoSeat.Done or AutoSeat.SeatedAt and os.clock() - AutoSeat.SeatedAt < 5;
                else
                    v6 = AutoSeat;
                end;

                local Profile = State.Profile;

                if (Profile and (Profile.Stats and tonumber(Profile.Stats.Songs)) or 0) == 0 and not (State.EncoreOn() or v6) then
                    u1.Toast(State.Phase() == "Performing" and "You\'re on! Your part starts at the next bar." or "You\'re on! Play your part when the song starts.", "Reward");
                end;
            end;

            u3 = v5;
        end);
        task.spawn(function() -- Line: 47
            -- upvalues: u2 (copy), u1 (copy), State (copy)
            while not u2.Settings.IsLoaded() do
                task.wait(0.25);
            end;

            task.wait(3);
            local AutoSeat = u1.Screens.AutoSeat;

            while AutoSeat and not AutoSeat.Done do
                task.wait(0.25);
            end;

            u1.Arrived = true;

            if AutoSeat and AutoSeat.SeatedAt or State.MyChair() then
                if u1.Arrived and not u2.Settings.Get().Welcomed then
                    u2.Settings.Set({
                        Welcomed = true
                    });
                end;
            else
                local Profile = State.Profile;

                if (Profile and (Profile.Stats and tonumber(Profile.Stats.Songs)) or 0) > 0 then
                    if u1.Arrived and not u2.Settings.Get().Welcomed then
                        u2.Settings.Set({
                            Welcomed = true
                        });
                    end;
                end;
            end;
        end);
        local success, result = pcall(function() -- Line: 64
            -- upvalues: u1 (copy), u2 (copy)
            require(script.Parent.Hints).Start(u1, u2);
        end);

        if not success then
            warn("[JBS UI] hints failed to start: " .. tostring(result));
        end;
    end
};