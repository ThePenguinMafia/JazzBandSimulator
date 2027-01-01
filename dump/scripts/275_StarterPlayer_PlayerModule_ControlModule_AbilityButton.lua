-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local UserFlag = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil").getUserFlag("UserAbilitiesUserInterfaceD");
local u1 = require(script.Parent:WaitForChild("AvatarAbilitiesInterface")).get(Players.LocalPlayer);

return {
    create = function(u2, u3, p4, u5, u6, u7, u8) -- Line: 30, Name: create
        -- upvalues: UserFlag (copy), u1 (copy)
        local u9 = false;
        local u10 = false;
        local u11 = not p4.ButtonAssetId and "rbxassetid://136780077406114" or p4.ButtonAssetId;
        local u12 = not p4.ButtonPressedAssetId and "rbxassetid://76895455502876" or p4.ButtonPressedAssetId;
        local u13;

        if p4.ButtonInvalidAssetId then
            u13 = p4.ButtonInvalidAssetId;
        else
            u13 = nil;
        end;

        local ImageButton = Instance.new("ImageButton");
        ImageButton.Name = u3 .. "Button";
        ImageButton.Visible = false;
        ImageButton.BackgroundTransparency = 1;
        ImageButton.Image = u11;
        ImageButton.Parent = u2.parentUIFrame;

        for _, child in u5:GetChildren() do
            if string.find(child.Name, "Touch") and child:IsA("InputBinding") then
                child.UIButton = ImageButton;
                break;
            end;
        end;

        local function ResizeButton() -- Line: 60
            -- upvalues: u2 (copy), u6 (copy), ImageButton (copy), u7 (copy)
            local v14 = math.min(u2.parentUIFrame.AbsoluteSize.x, u2.parentUIFrame.AbsoluteSize.y) <= 500 and u6.small or u6.large;
            local v15 = v14[1];
            local v16 = v14[3];
            local v17 = -v14[2] - v15;
            ImageButton.Size = UDim2.fromOffset(v15, v15);

            if u7 then
                ImageButton.Position = UDim2.new(1, v17, 0, v16);

                return;
            end;

            ImageButton.Position = UDim2.new(1, v17, 1, -v16 - v15);
        end;

        ResizeButton();
        local u18 = {};
        local PropertyChangedSignal = u2.parentUIFrame:GetPropertyChangedSignal("AbsoluteSize");
        table.insert(u18, PropertyChangedSignal:Connect(ResizeButton));

        local function UpdateButtonState() -- Line: 87
            -- upvalues: ImageButton (copy), UserFlag (ref), u1 (ref), u3 (copy), u9 (ref), u10 (ref), u2 (copy), u5 (copy), u8 (copy), u13 (ref), u11 (ref), u12 (ref)
            if ImageButton.Parent == nil then
                return;
            end;

            if UserFlag then
                local AbilityUIState = u1:GetAbilityUIState(u3);
                local v19 = u9 or u10;
                local v20 = AbilityUIState == 0;
                ImageButton.Visible = u2.enabled and u5.Enabled and (u8 or not v20);

                if ImageButton.Visible then
                    if AbilityUIState == 1 or v20 then
                        if u13 then
                            ImageButton.Image = u13;
                            ImageButton.ImageTransparency = 0;

                            return;
                        end;

                        ImageButton.Image = u11;
                        ImageButton.ImageTransparency = 0.6;

                        return;
                    end;

                    if AbilityUIState == 3 or v19 then
                        ImageButton.Image = u12;
                        ImageButton.ImageTransparency = 0;

                        return;
                    end;

                    ImageButton.Image = u11;
                    ImageButton.ImageTransparency = 0;
                end;
            else
                local AbilityValid = u1:GetAbilityValid(u3);
                local AbilityActive = u1:GetAbilityActive(u3);
                local v21 = u9 or u10;
                ImageButton.Visible = u2.enabled and u5.Enabled;

                if ImageButton.Visible then
                    if AbilityActive or v21 and AbilityValid then
                        ImageButton.Image = u12;
                        ImageButton.ImageTransparency = 0;

                        return;
                    end;

                    if AbilityValid then
                        ImageButton.Image = u11;
                        ImageButton.ImageTransparency = 0;

                        return;
                    end;

                    if u13 then
                        ImageButton.Image = u13;
                        ImageButton.ImageTransparency = 0;

                        return;
                    end;

                    ImageButton.Image = u11;
                    ImageButton.ImageTransparency = 0.6;
                end;
            end;
        end;

        UpdateButtonState();

        local function FireSelectionActivation(p22) -- Line: 141
            -- upvalues: u5 (copy)
            local SelectionActivateBinding = u5:FindFirstChild("SelectionActivateBinding");

            if not SelectionActivateBinding then
                SelectionActivateBinding = Instance.new("InputBinding");
                SelectionActivateBinding.Name = "SelectionActivateBinding";
                SelectionActivateBinding.Type = Enum.InputBindingType.Scriptable;
                SelectionActivateBinding.Parent = u5;
            end;

            SelectionActivateBinding:Fire(p22);
        end;

        ImageButton.MouseButton1Down:Connect(function() -- Line: 152
            -- upvalues: u9 (ref), UpdateButtonState (copy)
            u9 = true;
            UpdateButtonState();
        end);
        ImageButton.MouseButton1Up:Connect(function() -- Line: 157
            -- upvalues: u9 (ref), UpdateButtonState (copy)
            u9 = false;
            UpdateButtonState();
        end);
        ImageButton.MouseLeave:Connect(function() -- Line: 162
            -- upvalues: u9 (ref), UpdateButtonState (copy)
            u9 = false;
            UpdateButtonState();
        end);

        if UserFlag then
            local AbilityUIStateChangedSignal = u1:GetAbilityUIStateChangedSignal(u3);
            table.insert(u18, AbilityUIStateChangedSignal:Connect(UpdateButtonState));
        else
            local AbilityActiveChangedSignal = u1:GetAbilityActiveChangedSignal(u3);
            table.insert(u18, AbilityActiveChangedSignal:Connect(UpdateButtonState));
            local AbilityValidChangedSignal = u1:GetAbilityValidChangedSignal(u3);
            table.insert(u18, AbilityValidChangedSignal:Connect(UpdateButtonState));
        end;

        table.insert(u18, u2.enabledChangedEvent.Event:Connect(UpdateButtonState));
        local PropertyChangedSignal2 = u5:GetPropertyChangedSignal("Enabled");
        table.insert(u18, PropertyChangedSignal2:Connect(UpdateButtonState));
        ImageButton.Destroying:Connect(function() -- Line: 185
            -- upvalues: u18 (copy)
            for _, v in u18 do
                v:Disconnect();
            end;

            table.clear(u18);
        end);

        return {
            instance = ImageButton,

            Destroy = function(p23) -- Line: 196, Name: Destroy
                -- upvalues: ImageButton (copy)
                ImageButton:Destroy();
            end,

            SetSelectionPressed = function(p24, p25) -- Line: 200, Name: SetSelectionPressed
                -- upvalues: u10 (ref), u5 (copy), UpdateButtonState (copy)
                if u10 == p25 then
                    return;
                end;

                u10 = p25;
                local SelectionActivateBinding = u5:FindFirstChild("SelectionActivateBinding");

                if not SelectionActivateBinding then
                    SelectionActivateBinding = Instance.new("InputBinding");
                    SelectionActivateBinding.Name = "SelectionActivateBinding";
                    SelectionActivateBinding.Type = Enum.InputBindingType.Scriptable;
                    SelectionActivateBinding.Parent = u5;
                end;

                SelectionActivateBinding:Fire(p25);
                UpdateButtonState();
            end
        };
    end
};