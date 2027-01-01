-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = false;

function v1.New(u3, u4, p5, p6) -- Line: 24
    -- upvalues: u2 (ref)
    local Kit = u3.Kit;
    local State = u4.State;
    local v7 = p6 or {};
    local u8 = v7.NameY or 29;
    local Label = p5.Label;
    local Size = Label.Size;
    local Position = Label.Position;
    local u9, u10 = Kit.chainLock(p5, p5.ZIndex + 1, v7.LockY or 17, v7.LockSize or 22);
    Label.ZIndex = p5.ZIndex + 4;
    local UIStroke = Kit.new("UIStroke", {
        Name = "NameEdge",
        Thickness = 2,
        Transparency = 0.1,
        Enabled = false,
        Paint = {
            Color = "Panel"
        },
        Parent = Label
    });
    local u11 = {
        Lock = u10,
        Chains = u9
    };
    local u12 = nil;
    local u13 = 0;

    function u11.Owned() -- Line: 37
        -- upvalues: State (copy)
        return State.HasPass("ImprovPass");
    end;

    function u11.Refresh() -- Line: 40
        -- upvalues: u11 (copy), u9 (copy), UIStroke (copy), Label (copy), Position (copy), u8 (copy), Size (copy)
        local v14 = u11.Owned();
        u9.Visible = not v14;
        UIStroke.Enabled = not v14;
        local v15;

        if v14 then
            v15 = Position;
        else
            v15 = UDim2.new(Position.X.Scale, Position.X.Offset, 0, u8);
        end;

        Label.Position = v15;
        local v16;

        if v14 then
            v16 = Size;
        else
            v16 = UDim2.new(Size.X.Scale, Size.X.Offset, 1, -u8 - 3);
        end;

        Label.Size = v16;
    end;

    function u11.Forget() -- Line: 47
        -- upvalues: u12 (ref)
        u12 = nil;
    end;

    function u11.Press(p17) -- Line: 50
        -- upvalues: Kit (copy), u10 (copy), u12 (ref), u13 (ref), u2 (ref), u4 (copy), u3 (copy)
        if not Kit.Reduced() then
            u10.Rotation = 14;
            Kit.tween(u10, Kit.Theme.Motion.Medium, {
                Rotation = 0
            }, Enum.EasingStyle.Elastic);
        end;

        local os_clock_ret = os.clock();
        u12 = p17;
        u13 = os_clock_ret;

        if u2 then
            return;
        end;

        u2 = true;
        local success, result = pcall(u4.Actions.Call, "Buy", {
            key = "ImprovPass"
        });
        task.delay(1, function() -- Line: 61
            -- upvalues: u2 (ref)
            u2 = false;
        end);

        if success then
            if result and (not result.ok and result.err) then
                u3.Toast(result.err, "Error");
            end;

            return;
        end;

        u3.Toast("Something went wrong. Please try again.", "Error");
    end;

    State.PassesChanged:Connect(function() -- Line: 70
        -- upvalues: u11 (copy), u12 (ref), u13 (ref)
        u11.Refresh();

        if u12 and u11.Owned() then
            local v18 = u12;
            u12 = nil;

            if os.clock() - u13 < 300 then
                task.defer(v18);
            end;
        end;
    end);
    u11.Refresh();

    return u11;
end;

return v1;