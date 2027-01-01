-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local CollectionService = game:GetService("CollectionService");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local Chairs = require(Shared.Chairs);
local Progression = require(Shared.Progression);
require(Shared.UITheme);
local Arranger = require(Shared.Arranger);
local Timing = require(Shared.Timing);
local u3 = Timing.MusicalBeat or function(p1, p2) -- Line: 47
    return p2;
end;
local u6 = Timing.SecPerBeatAt or function(p4, p5) -- Line: 50
    return p4.SecPerBeat;
end;
local Core = script.Parent.Parent.Core;
local State = require(Core.State);
local Clock = require(Core.Clock);
local Settings = require(Core.Settings);
local Skins = require(Core.Skins);
local Anim = script.Parent:WaitForChild("Anim");
local Ease = require(Anim:WaitForChild("Ease"));
local Rig = require(Anim:WaitForChild("Rig"));
local StagePlate = require(script.Parent:WaitForChild("StagePlate"));
local Dances = require(Anim:WaitForChild("Dances"));
local MicStage = require(Anim:WaitForChild("MicStage"));
local HideModel = require(script.Parent:WaitForChild("HideModel"));
local EncoreSet = require(script.Parent:WaitForChild("EncoreSet"));
local Curves = Ease.Curves;
local u7 = {
    Gameplay = nil
};
local CFrame_Angles = CFrame.Angles;
local math_rad = math.rad;
local CFrame_identity = CFrame.identity;
local u8 = { 0, 0, 0 };

local function E(p9, p10, p11) -- Line: 78
    return { p9 or 0, p10 or 0, p11 or 0 };
end;

local function eul(p12, p13) -- Line: 83
    -- upvalues: CFrame_Angles (copy), math_rad (copy)
    return CFrame_Angles(math_rad(p12[1] * p13), math_rad(p12[2] * p13), (math_rad(p12[3] * p13)));
end;

local u14 = {
    Sax = {
        Play = {
            RightShoulder = { 66.3, 52.6, -7.8 },
            RightElbow = { 2.5, 0, 0 },
            RightWrist = { 0, 0, 0 },
            LeftShoulder = { 55, -46.4, -11.2 },
            LeftElbow = { 75.6, 0, 0 },
            LeftWrist = { -2.1, 0, -1.4 },
            Neck = { -6, 0, 0 }
        },
        Rest = {
            RightShoulder = { 66.3, 52.6, -7.8 },
            RightElbow = { 2.5, 0, 0 },
            RightWrist = { 0, 0, 0 },
            LeftShoulder = { 9, -18, -9 },
            LeftElbow = { 63, 0, 0 },
            Neck = { 4, 0, 0 }
        },
        Arc = {
            W = { -0.15, 0, 0.15, 0.3, 0.45, 0.6, 0.75, 0.9, 1, 1.1 },
            Up = {
                LeftShoulder = { { 0, 0, 0, 0, -6.2, -2, -18.5, -3.1, 0, 0.1 }, { 0, 0, 0, 0, 5.2, 15.2, 26.2, 27, 0, 0.7 }, { 0, 0, 0, -2.5, 1.4, -0.2, -0.9, -0.8, 0, -0.1 } },
                LeftElbow = { { 0, 0, 0, 0, 0, 0, 0.5, 0.7, 0, 0 } }
            },
            Down = {
                LeftShoulder = { { 0.1, 0, 2.1, 23.9, 14.6, 11.2, 3.7, 0.1, 0, 0 }, { -0.9, 0, 0.2, 17, 0.1, 0.2, 4, -0.3, 0, 0 }, { -0.2, 0, 0.1, -1, -0.7, -0.2, 0.7, -7.5, 0, 0 } }
            }
        }
    },
    Tenor = {
        Play = {
            RightShoulder = { 69.4, 52, -8.8 },
            RightElbow = { 3.2, 0, 0 },
            RightWrist = { 0, 0, 0 },
            LeftShoulder = { 60, -47.3, -4.3 },
            LeftElbow = { 49.5, 0, 0 },
            LeftWrist = { -4.3, 0.1, -3.6 },
            Neck = { -6, 0, 0 }
        },
        Rest = {
            RightShoulder = { 69.4, 52, -8.8 },
            RightElbow = { 3.2, 0, 0 },
            RightWrist = { 0, 0, 0 },
            LeftShoulder = { 9, -18, -9 },
            LeftElbow = { 63, 0, 0 },
            Neck = { 4, 0, 0 }
        },
        Arc = {
            W = { -0.15, 0, 0.15, 0.3, 0.45, 0.6, 0.75, 0.9, 1, 1.1 },
            Up = {
                LeftShoulder = { { 0, 0, 0.2, 0, -3.3, -15.1, -19, -12.5, 0, 0 }, { 0, 0, 4.8, 6.3, 6.9, 9.1, 24.8, 27.3, 0, 0 }, { 0, 0, -6.7, -5.3, -5.1, -1.9, -1.5, 1.5, 0, 0 } },
                LeftElbow = { { 0, 0, -0.8, -0.9, -3, -2.1, -1.8, -1.2, 0, 0 } }
            },
            Down = {
                LeftShoulder = { { 0, 0, 0.4, -0.5, 5.5, 14.3, 14.2, 6.1, 0, 0 }, { 0, 0, 2.3, 7.7, 15.9, 15.6, 5.8, 2, 0, 0 }, { 0, 0, -0.9, -1.2, -1.1, -1.8, -1.2, 0.5, 0, 0 } },
                LeftElbow = { { 0, 0, 3.9, 3.7, 3.7, 4.4, 0.4, 0.3, 0, 0 } }
            }
        }
    },
    Bari = {
        Play = {
            RightShoulder = { 68.3, 52.9, -8.6 },
            RightElbow = { 2.6, 0, 0 },
            RightWrist = { 0, 0, 0 },
            LeftShoulder = { 51.7, -44.3, -11.5 },
            LeftElbow = { 51.5, 0, 0 },
            LeftWrist = { -1.1, 0, -0.9 },
            Neck = { -6, 0, 0 }
        },
        Rest = {
            RightShoulder = { 68.3, 52.9, -8.6 },
            RightElbow = { 2.6, 0, 0 },
            RightWrist = { 0, 0, 0 },
            LeftShoulder = { 9, -18, -9 },
            LeftElbow = { 63, 0, 0 },
            Neck = { 4, 0, 0 }
        },
        Arc = {
            W = { -0.15, 0, 0.15, 0.3, 0.45, 0.6, 0.75, 0.9, 1, 1.1 },
            Up = {
                LeftShoulder = { { 0, 0, 0.8, -3.8, -1.7, -18.1, -17.8, -0.1, 0, 0 }, { 0, 0, -0.6, 1.7, 5.3, 7.5, 21.4, 24.8, 0, 0 }, { 0, 0, -0.9, -6, -6.3, -7, -4.2, -2.7, 0, 0 } },
                LeftElbow = { { 0, 0, -5.1, -3.4, -0.1, 1.6, -2.9, -1.5, 0, 0 } }
            },
            Down = {
                LeftShoulder = { { 0, 0, 0.7, 0.3, 13.9, 11.8, 8, 6.7, 0, 0 }, { 0, 0, 4.5, 12.5, 17.8, 18.8, 3.9, 2.9, 0, 0 }, { 0, 0, -9.2, -10.2, -14.2, -12.1, -9.2, -9.5, 0, 0 } },
                LeftElbow = { { 0, 0, -3.5, -3.3, -5.2, -5.2, -7.5, -7.6, 0, 0 } }
            }
        }
    },
    Trumpet = {
        Play = {
            RightShoulder = { 106, 13.4, -15.7 },
            RightElbow = { 14.1, 0, 0 },
            RightWrist = { 0, 0, 0 },
            LeftShoulder = { 60.7, -44, -1.7 },
            LeftElbow = { 73.6, 0, 0 },
            LeftWrist = { -6.2, 0.2, -4.2 },
            Neck = { 3, 0, 0 }
        },
        Rest = {
            RightShoulder = { 15.6, 24.2, 7.6 },
            RightElbow = { 71.8, 0, 0 },
            RightWrist = { 0, 0, 0 },
            LeftShoulder = { 15, -2.9, -1.5 },
            LeftElbow = { 14.6, 0, 0 },
            LeftWrist = { 0, 0, 0 },
            Neck = { -3, 0, 0 }
        },
        Arc = {
            W = { -0.15, 0, 0.15, 0.3, 0.45, 0.6, 0.75, 0.9, 1, 1.1 },
            Up = {
                RightShoulder = { { 8.8, 0, 1.8, -1.1, 1, -0.5, -0.8, 15.7, 0, 0.5 }, { 1.1, 0, -9.6, -2.7, -3, -11.2, -4.6, -0.6, 0, 1.8 }, { 0, 0, 0.8, 5.1, 7.8, 5.4, 16.6, 16.1, 0, 1 } },
                RightElbow = { { -7, 0, 4.3, -0.9, -0.2, -0.4, -10.8, -4.3, 0, 0 } },
                LeftShoulder = { { 2, 0, -1.8, 0, 5.7, 13, 13.9, 9.6, 0, -11 }, { -6.3, 0, 8.3, 12.8, 16.8, 18.7, 16.1, 10, 0, 13.8 }, { -3.4, 0, 3.2, 1.5, -3.7, -9.1, -10.3, -5, 0, 1.5 } },
                LeftElbow = { { -1.2, 0, 1.4, 2.3, 4.7, 8, 12.4, 6.1, 0, -5.4 } }
            },
            Down = {
                RightShoulder = { { 6.3, 0, -0.1, 0.3, -0.1, 24.1, 20.5, 7.4, 0, -2.9 }, { 0, 0, -8.9, -12.1, -8.4, 0.3, -9.7, -0.3, 0, 0 }, { -0.1, 0, 10.8, 0.6, 10.8, 10.8, 9.2, 0, 0, 0 } },
                RightElbow = { { -2.1, 0, 0, 0, 0, 0, 0, 0, 0, 0 } },
                LeftShoulder = { { 1.2, 0, -1, -3.1, -3.4, -0.7, 0.7, 0.5, 0, -1 }, { -6.4, 0, 6.5, 13.2, 15.3, 12.4, 8.5, 4.2, 0, 4.5 }, { -2.6, 0, -4.1, -9.2, -10.6, -12, -9.8, -4.6, 0, 0.8 } },
                LeftElbow = { { -0.9, 0, 1.5, 1.1, 1.4, 4, 5.9, 3, 0, -2.9 } }
            }
        }
    },
    Trombone = {
        Play = {
            RightShoulder = { 106.2, 15.7, -23 },
            RightElbow = { 15.3, 0, 0 },
            RightWrist = { 0, 0, 0 },
            LeftShoulder = { 52.9, -12.7, -11.7 },
            LeftElbow = { 88.5, 0, 0 },
            LeftWrist = { -2.4, 0, -1.6 },
            Neck = { 2, 0, 0 }
        },
        Rest = {
            RightShoulder = { -6, -13, 11 },
            RightElbow = { 79, 0, 0 },
            RightWrist = { 0, 0, 0 },
            LeftShoulder = { 16.9, -24.4, -7.8 },
            LeftElbow = { 72.7, 0, 0 },
            LeftWrist = { 0, 0, 0 },
            Neck = { -2, 0, 0 }
        },
        Arc = {
            W = { -0.15, 0, 0.15, 0.3, 0.45, 0.6, 0.75, 0.9, 1, 1.1 },
            Up = {
                RightShoulder = { { -0.2, 0, 9.1, 14.5, 11.6, 7.3, 4.9, 2.6, 0, -0.8 }, { 0.5, 0, 5.7, 4.4, 2.4, 1.7, 0.2, -1.8, 0, 2.2 }, { -1.4, 0, -2, -0.5, 4.8, 10.9, 16.3, 19.1, 0, 13.1 } },
                RightElbow = { { -0.5, 0, -1, -3.8, -13, -22.4, -16.3, -8, 0, 6.3 } },
                LeftShoulder = { { 1.9, 0, -2.5, -4.7, 2.7, 3.8, 3, 1.6, 0, -1.2 }, { -1.6, 0, 2.7, 5.8, 6.9, 7.6, 6, 3, 0, -0.3 }, { -2.7, 0, -1.8, -3.4, -4.6, -4.9, -4.4, -3.8, 0, 4 } }
            },
            Down = {
                RightShoulder = { { -7.4, 0, 17.1, 30.9, 31.5, 27.2, 23.9, 10.9, 0, -8.2 }, { -5.1, 0, 12.9, 16, 10.6, 4, -0.5, -1.3, 0, 0.8 }, { -4.2, 0, 8.1, 14.4, 16.8, 16.4, 14.7, 7.1, 0, 2.2 } },
                RightElbow = { { -0.1, 0, 22.9, 38.2, 31.8, 19.6, 11.4, 3, 0, 0.9 } },
                LeftShoulder = { { -6.1, 0, 6.2, 19.4, 14.7, 9.2, 3.9, 0, 0, 0 }, { -10.1, 0, 10.6, 6.8, 3.3, 0, 0, 0, 0, 0 }, { -0.3, 0, 0, 0, 0, 0, 0, 0, 0, 0 } }
            }
        }
    },
    Woodwind = {
        Play = {
            RightShoulder = { 50.8, 42.8, -7.3 },
            RightElbow = { 1, 0, 0 },
            RightWrist = { 0, 0, 0 },
            LeftShoulder = { 55.1, -53.2, -16.2 },
            LeftElbow = { 76.1, 0, 0 },
            LeftWrist = { 0, 0, 0 },
            Neck = { -8, 0, 0 }
        },
        Rest = {
            RightShoulder = { 50.8, 42.8, -7.3 },
            RightElbow = { 1, 0, 0 },
            RightWrist = { 0, 0, 0 },
            LeftShoulder = { 9, -18, -9 },
            LeftElbow = { 63, 0, 0 },
            LeftWrist = { 0, 0, 0 },
            Neck = { 2, 0, 0 }
        },
        Arc = {
            W = { -0.15, 0, 0.15, 0.3, 0.45, 0.6, 0.75, 0.9, 1, 1.1 },
            Up = {
                LeftShoulder = { { 0, 0, -0.4, -1.1, -8, -4.3, -20.6, -4.1, 0, -4.6 }, { 0, 0, 0.5, 2.6, 11.1, 23.8, 34.5, 31.1, 0, 3.5 }, { 0, 0, 0.1, -2.4, 1.4, -0.2, -1, -0.8, 0, 0.7 } },
                LeftElbow = { { 0, 0, 1.4, 2.4, 2.7, 2.4, 2.1, 1.3, 0, -1.3 } }
            },
            Down = {
                LeftShoulder = { { 0.1, 0, 5.2, 26.6, 13.1, 4.7, -4.3, -4.3, 0, -4.6 }, { -0.9, 0, 0.1, 20.8, 11.8, 18.8, 22.5, 9.1, 0, 3.5 }, { -0.2, 0, 2.9, 1.4, -2.2, -6.3, -6.8, -11.6, 0, 0.7 } },
                LeftElbow = { { 0, 0, 0.1, 0.1, 0.1, 0.1, 0.1, 0, 0, -1.3 } }
            }
        }
    },
    Flute = {
        Play = {
            RightShoulder = { 21.9, 3.4, 5.8 },
            RightElbow = { 94.2, 0, 0 },
            LeftShoulder = { 54.3, -51.4, -17.6 },
            LeftElbow = { 76, 0, 0 },
            LeftWrist = { 0, 0, 0 },
            Neck = { -8, 0, 0 }
        },
        Rest = {
            RightShoulder = { -5, 3.4, 5.8 },
            RightElbow = { 50, 0, 0 },
            LeftShoulder = { 14.4, -23.9, -8.1 },
            LeftElbow = { 71.4, 0, 0 },
            LeftWrist = { 0, 0, 0 },
            Neck = { 2, 0, 0 }
        },
        Arc = {
            W = { -0.15, 0, 0.15, 0.3, 0.45, 0.6, 0.75, 0.9, 1, 1.1 },
            Up = {
                RightShoulder = { { 0, 0, 0, 0, 0, 0, 0, 0, 0, -2.7 }, false, false },
                RightElbow = { { 0, 0, 0, 0, 0, 0, 0, 0, 0, -4.4 } },
                LeftShoulder = { { 1.9, 0, -6, -9.6, -1.1, 3.8, 5.5, 3.1, 0, -4 }, { 0, 0, 7.7, 15.6, 20.2, 20, 15, 7.1, 0, 2.7 }, { -4.3, 0, -6.3, -12.3, -14.3, -12.5, -10, -5.3, 0, 0.9 } },
                LeftElbow = { { 0, 0, 0.5, 0.9, 1.1, 1, 0.8, 0.3, 0, -0.5 } }
            },
            Down = {
                RightShoulder = { { 0, 0, 0, 0, 0, 0, 0, 0, 0, -2.7 }, false, false },
                RightElbow = { { 0, 0, 0, 0, 0, 0, 0, 0, 0, -4.4 } },
                LeftShoulder = { { -1.1, 0, 9.1, 17.6, 9.4, 2.3, 0.7, 0.1, 0, -4 }, { 5.4, 0, 15.7, 14, 10.7, 9.6, 7.4, 3.3, 0, 2.7 }, { 2.6, 0, -2.2, -2.7, -3.5, -3.6, -3, -1.6, 0, 0.9 } },
                LeftElbow = { { 0, 0, 0, 0, 0, 0, 0, 0, 0, -0.5 } }
            }
        }
    },
    Piano = {
        Play = {
            RightShoulder = { 2, 15, 5 },
            RightElbow = { 100, 0, 0 },
            LeftShoulder = { 2, -15, -5 },
            LeftElbow = { 100, 0, 0 },
            Neck = { -12, 0, 0 },
            Waist = { -6, 0, 0 }
        },
        Rest = {
            RightShoulder = { -10, 20, 15 },
            RightElbow = { 105, 0, 0 },
            LeftShoulder = { -10, -20, -15 },
            LeftElbow = { 105, 0, 0 },
            Neck = { -4, 0, 0 }
        }
    },
    Vibes = {
        Play = {
            RightShoulder = { -10, 20, 18 },
            RightElbow = { 110, 0, 0 },
            LeftShoulder = { -10, -20, -18 },
            LeftElbow = { 110, 0, 0 },
            Neck = { -14, 0, 0 },
            Waist = { -4, 0, 0 }
        },
        Rest = {
            RightShoulder = { 10, 16, 6 },
            RightElbow = { 80, 0, 0 },
            LeftShoulder = { 10, -16, -6 },
            LeftElbow = { 80, 0, 0 },
            Neck = { -6, 0, 0 }
        }
    },
    Drums = {
        Play = {
            RightShoulder = { 58, 0, 30 },
            RightElbow = { 60, 0, 0 },
            LeftShoulder = { -28, 0, -6 },
            LeftElbow = { 120, 0, 0 },
            Neck = { -8, 0, 0 }
        },
        Rest = {
            RightShoulder = { 22, 20, 0 },
            RightElbow = { 44, 0, 0 },
            LeftShoulder = { 22, -20, -6 },
            LeftElbow = { 44, 0, 0 },
            Neck = { -2, 0, 0 }
        }
    },
    Bass = {
        Play = {
            Waist = { -10, 35, 0 },
            RightShoulder = { 29.6, 12.1, 3.8 },
            RightElbow = { 46.7, 0, 0 },
            RightWrist = { -47.5, 0, -5.8 },
            LeftShoulder = { 109.3, -16, 24.1 },
            LeftElbow = { 16.8, 0, 0 },
            LeftWrist = { 40.1, 0, -11.7 },
            Neck = { 6, -23, 0 }
        },
        Rest = {
            Waist = { -10, 35, 0 },
            RightShoulder = { 19.6, 12.1, 11.8 },
            RightElbow = { 46.7, 0, 0 },
            RightWrist = { -47.5, 0, -5.8 },
            LeftShoulder = { 109.3, -16, 24.1 },
            LeftElbow = { 16.8, 0, 0 },
            LeftWrist = { 40.1, 0, -11.7 },
            Neck = { 10, -27, 0 }
        }
    },
    Guitar = {
        Play = {
            RightShoulder = { 12.8, 24.2, 9 },
            RightElbow = { 70.2, 0, 0 },
            RightWrist = { 0.4, 0, -0.2 },
            LeftShoulder = { 48, -14, -4 },
            LeftElbow = { 70, 0, 0 },
            Neck = { -10, 10, 0 }
        },
        Rest = {
            RightShoulder = { 5.6, 23.4, 11.8 },
            RightElbow = { 63.9, 0, 0 },
            RightWrist = { 0.3, 0, 2.1 },
            LeftShoulder = { 41.1, -19.9, -1.8 },
            LeftElbow = { 78, 0, 0 },
            LeftWrist = { 0.4, 0, -1.1 },
            Neck = { -2, 0, 0 }
        },
        Arc = {
            W = { -0.15, 0, 0.15, 0.3, 0.45, 0.6, 0.75, 0.9, 1, 1.1 },
            Up = {
                RightShoulder = { false, false, { 1, 0, 0.9, 1.8, 2.4, 2.7, 2.3, 1.9, 0, 0 } },
                LeftShoulder = { { 0.6, 0, 0, 0, 0, 0, 0, 0, 0, 0 }, { 1.8, 0, 0, 0, 0, 0, 0, 0, 0, 0 }, { 0, 0, 0, 0, 0.1, 0.1, 0, 0, 0, 0 } }
            },
            Down = {
                RightShoulder = { false, false, { -0.6, 0, 0.7, 1.5, 3, 3.2, 2.7, 1.3, 0, 0 } },
                LeftShoulder = { false, false, { 0, 0, -0.4, -0.9, -0.7, 0, 0, 0, 0, 0 } },
                LeftElbow = { { 0, 0, 0, 0, 0, 0, 0, 0.1, 0, 0 } }
            }
        }
    },
    HandPerc = {
        Play = {
            RightShoulder = { 44, 16, 0 },
            RightElbow = { 60, 0, 0 },
            LeftShoulder = { 32, -20, -4 },
            LeftElbow = { 62, 0, 0 },
            Neck = { -6, 0, 0 }
        },
        Rest = {
            RightShoulder = { 8, 28, 4 },
            RightElbow = { 22, 0, 0 },
            LeftShoulder = { 8, -28, -8 },
            LeftElbow = { 22, 0, 0 },
            Neck = { 0, 0, 0 }
        }
    },
    Struck = {
        Play = {
            RightShoulder = { 50, 36, 12 },
            RightElbow = { 76, 0, 0 },
            RightWrist = { 0, 0, 0 },
            LeftShoulder = { 44, -24, -6 },
            LeftElbow = { 76, 0, 0 },
            LeftWrist = { 0, 0, 0 },
            Neck = { -6, 0, 0 }
        },
        Rest = {
            RightShoulder = { 20, 12, 18 },
            RightElbow = { 46, 0, 0 },
            RightWrist = { 0, 0, 0 },
            LeftShoulder = { 26, -18, -12 },
            LeftElbow = { 58, 0, 0 },
            LeftWrist = { 0, 0, 0 },
            Neck = { 0, 0, 0 }
        },
        Stroke = {
            RightShoulder = { -6, 0, 0 }
        },
        Arc = {
            W = { -0.15, 0, 0.15, 0.3, 0.45, 0.6, 0.75, 0.9, 1, 1.1 },
            Up = {
                RightShoulder = { { 0, 0, 0.5, 0.8, 1, 1, 0.7, 0.3, 0, 0 }, { 0, 0, -8.6, -15.2, -18.6, -17.9, -13.3, -5.8, 0, 0 } },
                RightElbow = { { 0, 0, 1.8, 3.7, 5.2, 5.7, 4.8, 2.2, 0, 0 } },
                LeftShoulder = { { 0, 0, -4.2, -4.9, -1.6, 3, 5.1, 3, 0, 0 }, { 0, 0, 6.3, 12.1, 16.3, 17.2, 13.8, 6.3, 0, 0 } },
                LeftElbow = { { 0, 0, -0.8, 0.4, 3.5, 6.6, 6.9, 3.6, 0, 0 } }
            },
            Down = {
                RightShoulder = { { 0, 0, 1.9, 3.3, 4.1, 3.9, 2.9, 1.3, 0, 0 }, { 0, 0, -7.4, -13.2, -16.2, -15.6, -11.6, -5.1, 0, 0 } },
                LeftShoulder = { { 0, 0, 2.8, 5.1, 6.2, 5.9, 4.4, 1.9, 0, 0 }, { 0, 0, 13.2, 18.4, 13.7, 4, -2.8, -2.8, 0, 0 } }
            }
        }
    },
    Cabasa = {
        Play = {
            RightShoulder = { -10, 0, 0 },
            RightElbow = { 112, 0, 0 },
            RightWrist = { 0, 0, 0 },
            LeftShoulder = { 14, -24, -12 },
            LeftElbow = { 16, 0, 0 },
            LeftWrist = { 0, 0, 0 },
            Neck = { -6, 0, 0 }
        },
        Rest = {
            RightShoulder = { -10, 6, 6 },
            RightElbow = { 88, 0, 0 },
            RightWrist = { 0, 0, 0 },
            LeftShoulder = { 14, -24, -12 },
            LeftElbow = { 16, 0, 0 },
            LeftWrist = { 0, 0, 0 },
            Neck = { 0, 0, 0 }
        },
        Stroke = {
            RightWrist = { 0, 30, 0 }
        }
    }
};
u7.Poses = u14;
local u15 = {
    AltoSax = "Sax",
    TenorSax = "Tenor",
    BariSax = "Bari",
    Trumpet = "Trumpet",
    Trombone = "Trombone",
    BassTrombone = "Trombone",
    Clarinet = "Woodwind",
    Flute = "Flute",
    Piano = "Piano",
    EPiano = "Piano",
    Organ = "Piano",
    Accordion = "Piano",
    Vibraphone = "Vibes",
    Drums = "Drums",
    Brushes = "Drums",
    UprightBass = "Bass",
    ElectricBass = "Guitar",
    JazzGuitar = "Guitar",
    Congas = "Drums",
    Bongos = "Drums",
    Cowbell = "Struck",
    Woodblock = "Struck",
    Cabasa = "Cabasa"
};
local u16 = {
    AltoSax = true,
    TenorSax = true,
    BariSax = true,
    Trumpet = true,
    Trombone = true,
    BassTrombone = true,
    Clarinet = true,
    Flute = true,
    JazzGuitar = true,
    ElectricBass = true,
    UprightBass = true,
    Tambourine = true,
    Shaker = true,
    Maracas = true,
    Cowbell = true,
    Claves = true,
    Cabasa = true,
    Triangle = true,
    Woodblock = true
};
local u17 = {
    Sax = "Right",
    Tenor = "Right",
    Bari = "Right",
    Trumpet = "Right",
    Woodwind = "Right",
    Flute = "Right",
    Trombone = "Left",
    HandPerc = "Right",
    Bass = "Left",
    Guitar = "Left",
    Struck = "Left",
    Cabasa = "Right"
};
local u18 = {
    Sax = true,
    Tenor = true,
    Bari = true,
    Trumpet = true,
    Trombone = true,
    Woodwind = true,
    Flute = true
};
local u19 = { "Waist", "Neck", "RightShoulder", "RightElbow", "RightWrist", "LeftShoulder", "LeftElbow", "LeftWrist" };
local u20 = {
    Waist = 0,
    RightShoulder = 0,
    LeftShoulder = 0.02,
    RightElbow = 0.06,
    LeftElbow = 0.08,
    RightWrist = 0.12,
    LeftWrist = 0.14,
    Neck = 0.09
};
local u21 = {
    Ride = "RH",
    HatClosed = "RH",
    HatOpen = "RH",
    Crash = "RH",
    TomFloor = "RH",
    TomMid = "RH",
    RideBell = "RH",
    Snare = "LH",
    TomHigh = "LH",
    SnareGhost = "LH",
    CrossStick = "LH",
    BrushTap = "LH",
    BrushSweep = "LH",
    Kick = "RF",
    HatPedal = "LF"
};
local u22 = CFrame_Angles(1.5707963267948966, 0, 0);
local u23 = CFrame_Angles(-1.53588974175501, 0, 0);
local u24 = { "RightHip", "LeftHip" };
local u25 = { "RightKnee", "LeftKnee" };
local u26 = {
    Lift = CFrame.new(0, 0.45, 0),
    RightHip = CFrame_Angles(0, -0.12217304763960307, 0) * CFrame_Angles(1.0821041362364843, 0, 0),
    LeftHip = CFrame_Angles(0, 0.12217304763960307, 0) * CFrame_Angles(1.0821041362364843, 0, 0),
    Shift = {
        In = 0.07,
        Fwd = 0.1,
        Out = 0.1
    }
};

function u26.arm(p27, p28, p29) -- Line: 381
    -- upvalues: u26 (copy), CFrame_Angles (copy), math_rad (copy)
    local v30 = p27 == "Left" and -1 or 1;
    local v31 = -p29 * v30;
    local v32 = math.max(0, v31) / 10;
    local v33 = math.max(0, -v31) / 10;
    local Shift = u26.Shift;

    return CFrame.new(v30 * (Shift.In * v32 + Shift.Out * v33), 0, -Shift.Fwd * v32) * CFrame_Angles(math_rad(p28), 0, (math_rad(p29)));
end;

local u34 = { { 0, 0 }, { 0.28, 1 } };
local u35 = { { 0, 0 }, { 0.95, 0 }, { 1.2, 1 } };
local u36 = { { 0, 0 }, { 0.55, 1 }, { 1.1, 1 }, { 1.6, 0 } };
local u37 = Ease.length(Curves.Release);
local u38 = Ease.length(Curves.Lower);
local u39 = {};
local u40 = {};
local u41 = {};
local u42 = {};
local u43 = {};
local u44 = {};
local u45 = {};
local u46 = {};
local u47 = nil;
local u48 = {};
local u49 = nil;
local u50 = nil;
local u51 = {
    turnEdge = (1 / 0),
    featured = {},
    mate = {},
    stats = {
        Musicians = 0,
        Updated = 0,
        Joints = 0,
        Patrons = 0,
        PatronsUpdated = 0,
        Dancers = 0,
        Overlay = 0,
        Tiers = { 0, 0, 0, 0, 0 }
    }
};

local function finishOf(p52) -- Line: 427
    -- upvalues: Progression (copy)
    if p52 then
        p52 = p52:GetAttribute("JBS_Finish");
    end;

    local v53;

    if p52 then
        v53 = Progression.CosmeticById[p52];
    else
        v53 = p52;
    end;

    if v53 and (v53.Kind == "Finish" and (p52 ~= Progression.DefaultLook.Finish and (v53.Colors and v53.Colors[1]))) then
        return v53;
    end;

    return nil;
end;

local function paintFinish(p54, p55, p56, p57) -- Line: 440
    -- upvalues: Progression (copy), Skins (copy)
    local v58;

    if p56 then
        v58 = p56;
    else
        if p55 then
            p55 = p55:GetAttribute("JBS_Finish");
        end;

        if p55 then
            v58 = Progression.CosmeticById[p55];
        else
            v58 = p55;
        end;

        if not (v58 and (v58.Kind == "Finish" and (p55 ~= Progression.DefaultLook.Finish and (v58.Colors and v58.Colors[1])))) then
            v58 = nil;
        end;
    end;

    if not v58 or v58.Id == Progression.DefaultLook.Finish then
        return nil, nil;
    end;

    local PaintFinish = Skins.PaintFinish;
    local v59 = {
        Preview = p56 ~= nil
    };
    local v60;

    if p54:IsA("Model") then
        v60 = p54.PrimaryPart;
    else
        v60 = nil;
    end;

    v59.Host = v60;
    v59.AllDetail = p57 == true;
    local v61;

    if p57 then
        v61 = false;
    else
        v61 = nil;
    end;

    v59.Light = v61;

    return PaintFinish(p54, v58, v59), v58;
end;

local u62 = {};

local function markerOf(p63) -- Line: 455
    -- upvalues: u62 (copy)
    local v64 = u62[p63];

    if v64 and v64.Parent then
        return v64;
    end;

    local JazzClub = workspace:FindFirstChild("JazzClub");
    local v65 = JazzClub and JazzClub:FindFirstChild("Stage") and JazzClub.Stage:FindFirstChild("Markers");

    if v65 then
        v65 = v65:FindFirstChild(p63);
    end;

    u62[p63] = v65;

    return v65;
end;

local function markerPoint(p66, p67) -- Line: 467
    -- upvalues: markerOf (copy)
    local v68 = markerOf(p66);

    if v68 then
        v68 = v68:FindFirstChild(p67);
    end;

    if v68 and v68:IsA("Attachment") then
        return v68.WorldPosition;
    end;

    return nil;
end;

local u69 = {
    Piano = "Piano",
    Drums = "Drums",
    StandingBass = "Bass",
    SeatedGuitar = "Guitar",
    SeatedHorn = "Sax"
};

local function familyFor(p70, p71) -- Line: 476
    -- upvalues: u15 (copy), u16 (copy), markerOf (copy), u69 (copy)
    local v72 = u15[p71];

    if v72 then
        return v72;
    end;

    if p71 and u16[p71] then
        return "HandPerc";
    end;

    local v73 = markerOf(p70);

    if v73 then
        v73 = v73:GetAttribute("AnimSet");
    end;

    return u69[v73] or "HandPerc";
end;

local function instrumentFor(p74) -- Line: 488
    -- upvalues: u43 (copy), u7 (copy), State (copy), Chairs (copy)
    local v75 = u43[p74];

    if v75 and v75.inst then
        return v75.inst;
    end;

    local Gameplay = u7.Gameplay;

    if Gameplay then
        Gameplay = Gameplay.LivePlan();
    end;

    if Gameplay then
        Gameplay = Gameplay.Parts[p74];
    end;

    if Gameplay then
        return Gameplay.Instrument;
    end;

    local v76 = State.Session();

    if v76 and (v76.Variants and v76.Variants[p74]) then
        return v76.Variants[p74];
    end;

    return Chairs.ById[p74].Default;
end;

local function templateOf(p77) -- Line: 509
    -- upvalues: ReplicatedStorage (copy)
    local JBSAssets = ReplicatedStorage:FindFirstChild("JBSAssets");

    if JBSAssets then
        JBSAssets = JBSAssets:FindFirstChild("Instruments");
    end;

    if JBSAssets then
        JBSAssets = JBSAssets:FindFirstChild(p77);
    end;

    if JBSAssets then
        JBSAssets = require(script.Parent:WaitForChild("WindFit")).Template(JBSAssets);
    end;

    return JBSAssets;
end;

local function isHeld(p78) -- Line: 518
    -- upvalues: templateOf (copy), u16 (copy)
    local v79 = templateOf(p78);

    if v79 then
        v79 = v79:GetAttribute("Hold");
    end;

    if v79 == nil then
        return u16[p78] == true;
    end;

    return v79 == "TwoHand" and true or v79 == "Lap";
end;

local function about(p80, p81) -- Line: 539
    return CFrame.new(p80) * p81 * CFrame.new(-p80);
end;

local function D(p82, p83, p84) -- Line: 542
    -- upvalues: math_rad (copy)
    return CFrame.Angles(math_rad(p82), math_rad(p83), (math_rad(p84)));
end;

local CFrame_Angles_ret = CFrame.Angles(0.20943951023931956, -0.2792526803190927, 0.24434609527920614);
local CFrame_Angles_ret2 = CFrame.Angles(0.17453292519943295, -0.4886921905584123, 0.3490658503988659);
local CFrame_Angles_ret3 = CFrame.Angles(0, -0.7853981633974483, 0.13962634015954636);
local CFrame_fromMatrix_ret = CFrame.fromMatrix(Vector3.new(0, 0, 0), Vector3.new(0, 0, 1), Vector3.new(1, 0, 0), Vector3.new(0, 1, 0));
local u85 = {
    Kind = "R15",
    Joints = {
        Root = {
            Conv = false,
            C0 = CFrame.new(0, -1, 0),
            C1i = CFrame.new(0, 0.2002, 0)
        },
        Waist = {
            Conv = false,
            C0 = CFrame.new(0, 0.2003, 0),
            C1i = CFrame.new(0, 0.849, 0)
        },
        Neck = {
            Conv = false,
            C0 = CFrame.new(0, 0.849, 0),
            C1i = CFrame.new(0, 0.5758, 0)
        }
    }
};

local function mouthAt(p86, p87) -- Line: 583
    return p86 * Vector3.new(0, -0.31 * p87.Y, -p87.Z / 2);
end;

local function faceSize(p88, p89) -- Line: 592
    if p88.Kind == "R6" then
        local FaceFrontAttachment = p89:FindFirstChild("FaceFrontAttachment");

        if FaceFrontAttachment and (FaceFrontAttachment:IsA("Attachment") and FaceFrontAttachment.Position.Z < -0.2) then
            return Vector3.new(p89.Size.X, p89.Size.Y, -2 * FaceFrontAttachment.Position.Z);
        end;

        local v90 = p89:FindFirstChildOfClass("SpecialMesh");

        if v90 and v90.MeshType == Enum.MeshType.Head then
            return Vector3.new(p89.Size.X, p89.Size.Y, 0.96 * v90.Scale.Z * p89.Size.Y);
        end;
    end;

    return p89.Size;
end;

local u91 = {};
local CFrame_new_ret = CFrame.new(0.008, -0.224, 0.108);
local v92 = CFrame.Angles(0.2792526803190927, 0, 0) * CFrame_Angles_ret:Inverse();
u91.SaxPlay = CFrame_new_ret * (CFrame.new(Vector3.new(0, 1.5, -0.62)) * v92 * CFrame.new(Vector3.new(-0, -1.5, 0.62)));
local CFrame_new_ret2 = CFrame.new(0, -0.254, 0.051);
local v93 = CFrame.Angles(0.06981317007977318, 0, 0) * CFrame_Angles_ret2:Inverse();
u91.TenorPlay = CFrame_new_ret2 * (CFrame.new(Vector3.new(0, 1.5, -0.62)) * v93 * CFrame.new(Vector3.new(-0, -1.5, 0.62)));
local CFrame_new_ret3 = CFrame.new(0, -0.254, 0.051);
local v94 = CFrame.Angles(0.15707963267948966, -0.06981317007977318, 0) * CFrame_Angles_ret3:Inverse();
u91.BariPlay = CFrame_new_ret3 * (CFrame.new(Vector3.new(0, 1.5, -0.62)) * v94 * CFrame.new(Vector3.new(-0, -1.5, 0.62)));
u91.TromboneRest = CFrame.new(1.95, -0.8547, -1.15) * CFrame.Angles(-0.13962634015954636, 0, -0.10471975511965978) * CFrame_fromMatrix_ret * CFrame.new(Vector3.new(-0, -1.191, 2.453));
u91.TromboneStandRest = CFrame.new(1.95, -1.7447, -1.15) * CFrame.Angles(-0.13962634015954636, 0, -0.10471975511965978) * CFrame_fromMatrix_ret * CFrame.new(Vector3.new(-0, -1.191, 2.453));
local v95 = {};
local v96 = {};
local CFrame_new_ret4 = CFrame.new(0.026, -0.429, -0.526);
local CFrame_Angles_ret4 = CFrame.Angles(-0.6325945873853447, -0.4872784738642969, 0.1450019542556889);
v96[1], v96[2] = 0.271, CFrame_new_ret4 * (CFrame.new(Vector3.new(0, 1.5, -0.62)) * CFrame_Angles_ret4 * CFrame.new(Vector3.new(-0, -1.5, 0.62)));
local v97 = {};
local CFrame_new_ret5 = CFrame.new(0.628, -0.8, -0.609);
local CFrame_Angles_ret5 = CFrame.Angles(-1.093309150034288, -0.45483280306972224, -0.6675011724252313);
v97[1], v97[2] = 0.729, CFrame_new_ret5 * (CFrame.new(Vector3.new(0, 1.5, -0.62)) * CFrame_Angles_ret5 * CFrame.new(Vector3.new(-0, -1.5, 0.62)));
v95[1], v95[2] = v96, v97;
u91.TromboneVia = v95;
u91.Mouthed = {
    Sax = true,
    Tenor = true,
    Bari = true,
    Woodwind = true,
    Trumpet = true,
    Trombone = true,
    Flute = true
};
u91.Chest = {
    BassTrombone = 0.8
};

function u91.chestTurn(p98, p99, p100, p101) -- Line: 639
    -- upvalues: Rig (copy), u85 (copy), math_rad (copy)
    local Joints = p98.Joints;
    local v102 = Joints.Waist and Joints.Waist.Part1;
    local v103;

    if v102 then
        v103 = Rig.fk(p98, { "Root", "Waist" }, p99);
    else
        v103 = v102;
    end;

    if not v103 then
        return nil;
    end;

    local v104 = v103 * Vector3.new(0, v102.Size.Y / 2, -v102.Size.Z / 2);
    local v105 = Rig.fk(u85, { "Root", "Waist" }, p99) * Vector3.new(0, 0.849, -0.502);
    local v106 = not p100 and Vector3.new(0, 0, 0) or p100.Position;
    local v107 = v105.Z - v104.Z + v106.Z;

    if v107 < 0.01 then
        return nil, v107;
    end;

    local v108 = Vector3.new(0, 1.5, -0.62) + v106;
    local math_min_ret = math.min(v107 / p101, 0.5);
    local math_asin_ret = math.asin(math_min_ret);
    local v109 = -math.deg(math_asin_ret);
    local CFrame_Angles_ret6 = CFrame.Angles(0, math_rad(v109), 0);

    return CFrame.new(v108) * CFrame_Angles_ret6 * CFrame.new(-v108), v107;
end;

function u91.mouthShift(p110, p111) -- Line: 657
    -- upvalues: Rig (copy), faceSize (copy), u85 (copy)
    local Joints = p110.Joints;
    local v112 = Joints.Neck and Joints.Neck.Part1;
    local v113;

    if v112 then
        v113 = Rig.fk(p110, p110.Kind == "R6" and { "Root", "Neck" } or { "Root", "Waist", "Neck" }, p111);
    else
        v113 = v112;
    end;

    if not v113 then
        return nil;
    end;

    local v114 = faceSize(p110, v112);
    local v115 = v113 * Vector3.new(0, -0.31 * v114.Y, -v114.Z / 2) - Rig.fk(u85, { "Root", "Waist", "Neck" }, p111) * Vector3.new(0, -0.36642, -0.5803);

    if v115.Magnitude > 1.5 then
        v115 = v115.Unit * 1.5;
    end;

    return CFrame.new(v115);
end;

local u116 = {
    AltoSax = {
        Play = u91.SaxPlay,
        Rest = { "Bow", CFrame.Angles(-0.3490658503988659, 0, 0), Vector3.new(0, -0.2, -0.1) }
    },
    TenorSax = {
        Play = u91.TenorPlay,
        Rest = { "Bow", CFrame.Angles(-0.20943951023931956, 0, 0), Vector3.new(0, -0.4, 0) }
    },
    BariSax = {
        Play = u91.BariPlay,
        Rest = { "Bow", CFrame.Angles(-0.19198621771937624, 0, 0), Vector3.new(0, -0.1, 0) }
    }
};
local v117 = {};
local CFrame_new_ret6 = CFrame.new(0, -0.277, 0.049);
local CFrame_Angles_ret6 = CFrame.Angles(-0.03490658503988659, 0, 0.17453292519943295);
v117.Play = CFrame_new_ret6 * (CFrame.new(Vector3.new(0, 1.5, -0.62)) * CFrame_Angles_ret6 * CFrame.new(Vector3.new(-0, -1.5, 0.62)));
local CFrame_new_ret7 = CFrame.new(0.44, -0.502, -0.8573);
local CFrame_Angles_ret7 = CFrame.Angles(-0.3665191429188092, 0, 0);
v117.Rest = CFrame_new_ret7 * (CFrame.new(Vector3.new(0, 1.502, -0.6227)) * CFrame_Angles_ret7 * CFrame.new(Vector3.new(-0, -1.502, 0.6227)));
u116.Clarinet = v117;
local v118 = {};
local CFrame_new_ret8 = CFrame.new(0, -0.3599, -0.0745);
local CFrame_Angles_ret8 = CFrame.Angles(0.17453292519943295, 0.13962634015954636, 0.08726646259971647);
v118.Play = CFrame_new_ret8 * (CFrame.new(Vector3.new(0, 1.52, -0.64)) * CFrame_Angles_ret8 * CFrame.new(Vector3.new(-0, -1.52, 0.64)));
v118.Rest = CFrame.new(0.2185, -0.2454, 0.5372, 0.9953, -0.0816, 0.0517, -0.0051, 0.49, 0.8717, -0.0964, -0.8679, 0.4873);
u116.Flute = v118;
local v119 = {};
local CFrame_new_ret9 = CFrame.new(0, -0.128, 0.03);
local CFrame_Angles_ret9 = CFrame.Angles(0.3839724354387525, 0, 0);
v119.Play = CFrame_new_ret9 * (CFrame.new(Vector3.new(0, 1.5, -0.62)) * CFrame_Angles_ret9 * CFrame.new(Vector3.new(-0, -1.5, 0.62)));
local CFrame_new_ret10 = CFrame.new(0, -0.128, 0.03);
local CFrame_Angles_ret10 = CFrame.Angles(0.13962634015954636, 0, 0);
v119.RestPlay = CFrame_new_ret10 * (CFrame.new(Vector3.new(0, 1.5, -0.62)) * CFrame_Angles_ret10 * CFrame.new(Vector3.new(-0, -1.5, 0.62)));
v119.Rest = { "ValveCasing", CFrame.Angles(-0.13962634015954636, 0, 0) * CFrame.Angles(-0.7853981633974483, -0.17453292519943295, 0), Vector3.new(0.55, -1.072, 0.39) };
u116.Trumpet = v119;
local v120 = {};
local CFrame_new_ret11 = CFrame.new(0, -0.13, -0.03);
local CFrame_Angles_ret11 = CFrame.Angles(0.10471975511965978, 0, 0);
v120.Play = CFrame_new_ret11 * (CFrame.new(Vector3.new(0, 1.5, -0.62)) * CFrame_Angles_ret11 * CFrame.new(Vector3.new(-0, -1.5, 0.62)));
v120.Rest = u91.TromboneRest;
v120.Via = u91.TromboneVia;
v120.StandRest = u91.TromboneStandRest;
u116.Trombone = v120;
local v121 = {};
local CFrame_new_ret12 = CFrame.new(0, -0.13, -0.03);
local CFrame_Angles_ret12 = CFrame.Angles(0.10471975511965978, -0.06981317007977318, -0.06981317007977318);
v121.Play = CFrame_new_ret12 * (CFrame.new(Vector3.new(0, 1.5, -0.62)) * CFrame_Angles_ret12 * CFrame.new(Vector3.new(-0, -1.5, 0.62)));
v121.Rest = u91.TromboneRest;
v121.Via = u91.TromboneVia;
v121.StandRest = u91.TromboneStandRest;
u116.BassTrombone = v121;
u116.JazzGuitar = {
    Play = CFrame.new(0, 0.35, -0.05)
};
u116.ElectricBass = {
    Play = CFrame.new(0, 0.25, 0)
};
u116.Bongos = {
    Play = CFrame.new(0, 0.6, -0.1)
};
u116.Cowbell = {
    Play = CFrame.new(-1.0625, 0.2807, -0.3053, 0.3571, 0.3463, -0.8675, -0.2134, 0.9344, 0.2852, 0.9094, 0.0832, 0.4076),
    Rest = CFrame.new(-1.077, 0.2924, -0.1474, 0.5747, 0.3662, -0.7319, 0.2404, 0.7793, 0.5787, 0.7823, -0.5085, 0.3598),
    Striker = {
        Beater = true
    },
    StrikerPlay = CFrame.new(1.2329, 0.9501, -0.4587, 0.2727, -0.5843, 0.7643, 0.3579, 0.799, 0.4832, -0.8931, 0.1418, 0.427),
    StrikerRest = CFrame.new(
        1.3901,
        0.6542,
        -0.5256,
        0.7685,
        -0.2886,
        0.5711,
        -0.4063,
        0.4694,
        0.7839,
        -0.4943,
        -0.8345,
        0.2435
    )
};
u116.Woodblock = {
    Play = CFrame.new(0.0494, -0.1016, -0.4006, 0.9381, 0.3463, 0.0094, -0.344, 0.9344, -0.0922, -0.0407, 0.0832, 0.9957),
    Rest = CFrame.new(-0.0303, -0.2416, -0.2511, 0.893, 0.3662, 0.2617, -0.448, 0.7793, 0.4381, -0.0435, -0.5085, 0.86),
    Striker = {
        Mallet = true,
        MalletHead = true
    },
    StrikerPlay = CFrame.new(1.254, 0.9382, -0.4814, 0.2425, -0.5164, 0.8213, 0.3025, 0.8446, 0.4417, -0.9218, 0.1413, 0.361),
    StrikerRest = CFrame.new(
        1.4145,
        0.6342,
        -0.5153,
        0.7401,
        -0.2183,
        0.6361,
        -0.4684,
        0.5114,
        0.7205,
        -0.4826,
        -0.8312,
        0.2762
    )
};
u116.Cabasa = {
    Play = CFrame.new(0.3988, -0.2014, -0.71, 0.943, 0, -0.3328, -0.0511, 0.9882, -0.1447, 0.3289, 0.1534, 0.9318),
    Rest = CFrame.new(0.4573, -0.5636, -0.4621, 0.9642, -0.113, -0.2399, 0.1668, 0.9617, 0.2174, 0.2061, -0.2496, 0.9461)
};
u7.Hold = u116;

local function partCentre(p122, p123) -- Line: 749
    local PrimaryPart = p122.PrimaryPart;
    local v124 = Vector3.new(0, 0, 0);
    local v125 = 0;

    for _, descendant in p122:GetDescendants() do
        if descendant:IsA("BasePart") and descendant.Name == p123 then
            v124 = v124 + PrimaryPart.CFrame:PointToObjectSpace(descendant.Position);
            v125 = v125 + 1;
        end;
    end;

    if v125 > 0 then
        return v124 / v125;
    end;

    return nil;
end;

local u126 = {};

local function placementOf(p127, p128) -- Line: 763
    -- upvalues: u126 (copy), u116 (copy), partCentre (copy)
    local v129 = u126[p127];

    if v129 then
        return v129[1], v129[2];
    end;

    local v130 = u116[p127];
    local v131 = v130 and v130.Play or CFrame.identity;
    local v132;

    if v130 then
        v132 = v130.Rest;
    else
        v132 = v130;
    end;

    if typeof(v132) ~= "CFrame" then
        if type(v132) == "table" then
            local v133 = v130.RestPlay or v131;
            local v134 = v132[1];

            if type(v134) == "string" then
                local v135 = p128 and p128.PrimaryPart and partCentre(p128, v134);
                v134 = not v135 and Vector3.new(0, 1.5, -0.62) or v133 * v135;
            end;

            local CFrame_new_ret13 = CFrame.new(v132[3]);
            local v136 = v132[2];
            v132 = CFrame_new_ret13 * (CFrame.new(v134) * v136 * CFrame.new(-v134)) * v133;
        else
            v132 = v131;
        end;
    end;

    u126[p127] = { v131, v132 };

    return v131, v132;
end;

local function stageInstrument(p137) -- Line: 793
    local JazzClub = workspace:FindFirstChild("JazzClub");
    local v138 = JazzClub and JazzClub:FindFirstChild("Stage") and JazzClub.Stage:FindFirstChild("Instruments");

    if v138 then
        v138 = v138:FindFirstChild(p137);
    end;

    return v138;
end;

local function syncStageInstrument(p139, p140, p141) -- Line: 799
    -- upvalues: u42 (copy), EncoreSet (copy), templateOf (copy), markerOf (copy), HideModel (copy)
    local JazzClub = workspace:FindFirstChild("JazzClub");
    local v142 = JazzClub and JazzClub:FindFirstChild("Stage") and JazzClub.Stage:FindFirstChild("Instruments");

    if v142 then
        v142 = v142:FindFirstChild(p139);
    end;

    if not v142 then
        return;
    end;

    local v143 = u42[p139];

    if not v143 then
        v143 = {};
        u42[p139] = v143;
    end;

    local Sync = require(script.Parent:WaitForChild("WindFit")).Sync;
    local v144;

    if p141 then
        v144 = p140;
    else
        v144 = nil;
    end;

    Sync(p139, v142, v144);
    local v145 = p141 or EncoreSet.Hides(p139);
    local Attribute = v142:GetAttribute("InstrumentId");
    local v146 = EncoreSet.AtPiano(p139);
    local v147 = not v145;

    if v147 then
        if p140 == nil or Attribute == nil then
            v147 = false;
        else
            v147 = p140 ~= Attribute and true or v146;
        end;
    end;

    if v143.Swap and not (v147 and (v143.SwapId == p140 and v143.SwapAway == v146)) then
        v143.Swap:Destroy();
        v143.Swap = nil;
        v143.SwapId = nil;
        v143.SticksModel = nil;
    end;

    if v147 and not v143.Swap then
        local v148 = templateOf(p140);
        local v149 = markerOf(p139);

        if v148 and (v149 or not v148.PrimaryPart) then
            local v150 = v148:Clone();
            v150.Name = "JBS_StageSwap";

            for _, descendant in v150:GetDescendants() do
                if descendant:IsA("BasePart") then
                    descendant.Anchored = true;
                    descendant.CanCollide = false;
                    descendant.CanQuery = false;
                    descendant.CanTouch = false;
                end;
            end;

            if v146 and v149 then
                EncoreSet.DressPiano(v150, v149:GetAttribute("DuetSide"));
            end;

            if v149 and v150.PrimaryPart then
                v150:PivotTo(v149.CFrame * v150.PrimaryPart.CFrame:ToObjectSpace(v150:GetPivot()));
            else
                v150:PivotTo(v142:GetPivot());
            end;

            v150.Parent = workspace;
            v143.Swap = v150;
            v143.SwapId = p140;
            v143.SwapAway = v146;
        end;
    end;

    local v151 = v145 or v143.Swap ~= nil;

    if v143.Model ~= v142 then
        if v143.Model and (v143.Hidden and v143.Model.Parent) then
            HideModel.Set(v143, v143.Model, false);
        end;

        v143.Model = v142;
        v143.Hidden = nil;
    end;

    if v143.Hidden ~= v151 then
        v143.Hidden = v151;
        HideModel.Set(v143, v142, v151);
        v143.SticksModel = nil;
    end;
end;

function u7.RefreshFinishes() -- Line: 868
    -- upvalues: u39 (copy), Progression (copy), Skins (copy), paintFinish (copy)
    for _, v in u39 do
        if v.Prop and (v.Prop.Parent and (v.FinishPlayer and not v.FinishItem)) then
            local FinishPlayer = v.FinishPlayer;

            if FinishPlayer then
                FinishPlayer = FinishPlayer:GetAttribute("JBS_Finish");
            end;

            local v152;

            if FinishPlayer then
                v152 = Progression.CosmeticById[FinishPlayer];
            else
                v152 = FinishPlayer;
            end;

            if not (v152 and (v152.Kind == "Finish" and (FinishPlayer ~= Progression.DefaultLook.Finish and (v152.Colors and v152.Colors[1])))) then
                v152 = nil;
            end;

            if v152 ~= v.FinishShown then
                Skins.Clear(v.FinishHandle);
                local v153, v154 = paintFinish(v.Prop, v.FinishPlayer, nil);
                v.FinishHandle = v153;
                v.FinishShown = v154;
            end;
        end;

        if v.Sticks and (v.Sticks.Parent and (v.FinishPlayer and not v.FinishItem)) then
            local FinishPlayer = v.FinishPlayer;

            if FinishPlayer then
                FinishPlayer = FinishPlayer:GetAttribute("JBS_Finish");
            end;

            local v155;

            if FinishPlayer then
                v155 = Progression.CosmeticById[FinishPlayer];
            else
                v155 = FinishPlayer;
            end;

            if not (v155 and (v155.Kind == "Finish" and (FinishPlayer ~= Progression.DefaultLook.Finish and (v155.Colors and v155.Colors[1])))) then
                v155 = nil;
            end;

            if v155 ~= v.SticksShown then
                Skins.Clear(v.SticksHandle);
                local v156, v157 = paintFinish(v.Sticks, v.FinishPlayer, nil, true);
                v.SticksHandle = v156;
                v.SticksShown = v157;
            end;
        end;
    end;
end;

function u7.FloorModel(p158) -- Line: 882
    -- upvalues: u42 (copy)
    local v159 = u42[p158];

    if v159 and v159.Swap then
        return v159.Swap;
    end;

    if v159 and v159.Hidden then
        return nil;
    end;

    local JazzClub = workspace:FindFirstChild("JazzClub");
    local v160 = JazzClub and JazzClub:FindFirstChild("Stage") and JazzClub.Stage:FindFirstChild("Instruments");

    if v160 then
        v160 = v160:FindFirstChild(p158);
    end;

    return v160;
end;

local u161 = {
    Stick = true,
    BrushHandle = true,
    BrushWires = true,
    Mallet = true,
    MalletHead = true
};

local function hideRestingSticks(p162, p163) -- Line: 895
    -- upvalues: u42 (copy), u161 (copy)
    local v164 = u42[p162];

    if not v164 then
        return;
    end;

    local Swap = v164.Swap;

    if not Swap then
        if v164.Hidden then
            Swap = nil;
        else
            local JazzClub = workspace:FindFirstChild("JazzClub");
            Swap = JazzClub and JazzClub:FindFirstChild("Stage") and JazzClub.Stage:FindFirstChild("Instruments");

            if Swap then
                Swap = Swap:FindFirstChild(p162);
            end;
        end;
    end;

    if v164.SticksHidden == p163 and v164.SticksModel == Swap then
        return;
    end;

    v164.SticksHidden = p163;
    v164.SticksModel = Swap;

    if Swap then
        for _, descendant in Swap:GetDescendants() do
            if descendant:IsA("BasePart") and u161[descendant.Name] then
                descendant.LocalTransparencyModifier = p163 and 1 or 0;
            end;
        end;
    end;
end;

local function prepProp(p165) -- Line: 915
    for _, descendant in p165:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = false;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.Massless = true;
            descendant.CastShadow = false;
        end;
    end;
end;

local function rigidify(p166, p167) -- Line: 936
    local PrimaryPart = p166.PrimaryPart;
    local v168;

    if p167 then
        v168 = p167.PrimaryPart;
    else
        v168 = p167;
    end;

    if not (PrimaryPart and v168) then
        return nil;
    end;

    local v169 = {};
    local v170 = {};

    for _, descendant in p166:GetDescendants() do
        if descendant:IsA("BasePart") then
            table.insert(v169, descendant);
        end;
    end;

    for _, descendant in p167:GetDescendants() do
        if descendant:IsA("BasePart") then
            table.insert(v170, descendant);
        end;
    end;

    if #v169 ~= #v170 then
        return nil;
    end;

    for i, v in v169 do
        if v.Name ~= v170[i].Name then
            return nil;
        end;
    end;

    for _, descendant in p166:GetDescendants() do
        if descendant:IsA("WeldConstraint") or descendant:IsA("JointInstance") then
            descendant:Destroy();
        end;
    end;

    local v171 = {};

    for i, v in v169 do
        if v ~= PrimaryPart then
            local v172 = v168.CFrame:ToObjectSpace(v170[i].CFrame);
            local Weld = Instance.new("Weld");
            Weld.Name = "JBS_Part";
            Weld.Part0 = PrimaryPart;
            Weld.Part1 = v;
            Weld.C0 = v172;
            Weld.Parent = v;
            v.CFrame = PrimaryPart.CFrame * v172;
            v171[v] = {
                Weld = Weld,
                C0 = v172
            };
        end;
    end;

    return v171;
end;

local u173 = {
    [54] = 7,
    [55] = 5,
    [56] = 6,
    [57] = 3,
    [58] = 1,
    [59] = 2,
    [60] = 0,
    [61] = 7,
    [62] = 5,
    [63] = 6,
    [64] = 3,
    [65] = 1,
    [66] = 2,
    [67] = 0,
    [68] = 6,
    [69] = 3,
    [70] = 1,
    [71] = 2,
    [72] = 0,
    [73] = 3,
    [74] = 1,
    [75] = 2,
    [76] = 0,
    [77] = 1,
    [78] = 2,
    [79] = 0,
    [80] = 6,
    [81] = 3,
    [82] = 1,
    [83] = 2,
    [84] = 0
};

local function prepValves(p174, p175) -- Line: 996
    local PrimaryPart = p174.PrimaryPart;
    local v176;

    if p175 then
        v176 = p175.PrimaryPart;
    else
        v176 = p175;
    end;

    if not (PrimaryPart and v176) then
        return nil;
    end;

    local function pistons(p177) -- Line: 1002
        local v178 = {};

        for _, descendant in p177:GetDescendants() do
            if descendant:IsA("BasePart") and (descendant.Name == "ValveStem" or descendant.Name == "ValveButton") then
                table.insert(v178, descendant);
            end;
        end;

        return v178;
    end;

    local v179 = pistons(p174);
    local v180 = pistons(p175);

    if #v179 == 0 or #v179 ~= #v180 then
        return nil;
    end;

    local v181 = {};
    local v182 = {};

    for i, v in v179 do
        v181[v] = true;
        v182[v] = v176.CFrame:ToObjectSpace(v180[i].CFrame);
    end;

    local v183 = {};

    for _, descendant in p175:GetDescendants() do
        if descendant:IsA("BasePart") and descendant.Name == "ValveCasing" then
            local v184 = {
                CF = v176.CFrame:ToObjectSpace(descendant.CFrame),
                Size = descendant.Size
            };
            table.insert(v183, v184);
        end;
    end;

    if #v183 ~= 3 then
        return nil;
    end;

    table.sort(v183, function(p185, p186) -- Line: 1032
        return p185.CF.Position.Z > p186.CF.Position.Z;
    end);
    local v187 = {};
    local v188 = {};

    for i in v181 do
        local Position = v182[i].Position;
        local v189 = i;
        local v190 = (1 / 0);
        local v191 = 1;

        for i2, v in v183 do
            local Magnitude = (v.CF.Position - Position).Magnitude;

            if Magnitude < v190 then
                v191 = i2;
                v190 = Magnitude;
            end;
        end;

        local v192 = v183[v191];
        local Size = v192.Size;
        local v193;

        if Size.X >= Size.Y and Size.X >= Size.Z then
            v193 = v192.CF.RightVector;
        elseif Size.Y >= Size.Z then
            v193 = v192.CF.UpVector;
        else
            v193 = v192.CF.LookVector;
        end;

        if v193:Dot(Position - v192.CF.Position) < 0 then
            v193 = -v193;
        end;

        v187[v189] = v193;
        v188[v189] = v191;
    end;

    local v194 = {};

    for _, descendant in p174:GetDescendants() do
        if descendant:IsA("WeldConstraint") or descendant:IsA("JointInstance") then
            local Part0 = descendant.Part0;
            local Part1 = descendant.Part1;

            if v181[Part0] or v181[Part1] then
                if v181[Part0] then
                    Part0 = Part1;
                end;

                if Part0 ~= PrimaryPart and not v181[Part0] then
                    return nil;
                end;

                table.insert(v194, descendant);
            end;
        end;
    end;

    for _, v in v194 do
        v:Destroy();
    end;

    local v195 = {};

    for i in v181 do
        local Weld = Instance.new("Weld");
        Weld.Name = "JBS_Valve";
        Weld.Part0 = PrimaryPart;
        Weld.Part1 = i;
        Weld.C0 = v182[i];
        Weld.Parent = i;
        table.insert(v195, {
            P = 0,
            W = 0,
            Weld = Weld,
            C0 = Weld.C0,
            Bit = 2 ^ (v188[i] - 1),
            Axis = v187[i]
        });
    end;

    return v195;
end;

local u196 = {
    OuterSlide = true,
    SlideCrook = true,
    Bumper = true,
    SlideBrace = true
};

local function prepSlide(p197, p198) -- Line: 1089
    -- upvalues: u196 (copy)
    local PrimaryPart = p197.PrimaryPart;

    if not (PrimaryPart and p198) then
        return nil;
    end;

    local v199 = {};
    local v200 = nil;

    for _, descendant in p197:GetDescendants() do
        if descendant:IsA("BasePart") and p198[descendant] then
            if u196[descendant.Name] then
                v199[descendant] = p198[descendant].C0;
            elseif descendant.Name == "InnerSlide" and not v200 then
                local C0 = p198[descendant].C0;
                local Size = descendant.Size;

                if Size.X >= Size.Y and Size.X >= Size.Z then
                    v200 = C0.RightVector;
                elseif Size.Y >= Size.Z then
                    v200 = C0.UpVector;
                else
                    v200 = C0.LookVector;
                end;

                if v200.Z > 0 then
                    v200 = -v200;
                end;
            end;
        end;
    end;

    if not v200 or next(v199) == nil then
        return nil;
    end;

    local v201 = {};

    for _, descendant in p197:GetDescendants() do
        if descendant:IsA("WeldConstraint") or descendant:IsA("JointInstance") then
            local Part0 = descendant.Part0;
            local Part1 = descendant.Part1;

            if v199[Part0] or v199[Part1] then
                if v199[Part0] then
                    Part0 = Part1;
                end;

                if Part0 ~= PrimaryPart and not v199[Part0] then
                    return nil;
                end;

                table.insert(v201, descendant);
            end;
        end;
    end;

    for _, v in v201 do
        v:Destroy();
    end;

    local v202 = {
        P = -1,
        Axis = v200,
        Welds = {}
    };

    for i, v in v199 do
        local Weld = Instance.new("Weld");
        Weld.Name = "JBS_Slide";
        Weld.Part0 = PrimaryPart;
        Weld.Part1 = i;
        Weld.C0 = v;
        Weld.Parent = i;
        table.insert(v202.Welds, {
            Weld = Weld,
            C0 = v
        });
    end;

    return v202;
end;

local function slideMotion(p203, p204) -- Line: 1141
    local SlideRig = p203.SlideRig;

    if not SlideRig or math.abs(p204 - SlideRig.P) < 0.004 then
        return;
    end;

    SlideRig.P = p204;
    local CFrame_new_ret13 = CFrame.new(SlideRig.Axis * (0.6 * p204));

    for _, v in SlideRig.Welds do
        v.Weld.C0 = CFrame_new_ret13 * v.C0;
    end;
end;

local function valveMotion(p205, p206, p207, p208) -- Line: 1155
    -- upvalues: Ease (copy)
    local Valves = p205.Valves;

    if not Valves then
        return;
    end;

    local v209 = p208 or 1;

    for _, v in Valves do
        local v210 = p206 // v.Bit % 2 == 1;
        v.P = Ease.fade(v.P, not v210 and 0 or v209, v210 and 60 or 35, p207);

        if math.abs(v.P - v.W) > 0.02 or v.P < 0.02 and v.W ~= 0 then
            v.W = v.P < 0.02 and 0 or v.P;
            v.Weld.C0 = CFrame.new(-v.Axis * (0.06 * v.W)) * v.C0;
        end;
    end;
end;

local function fingering(p211) -- Line: 1171
    -- upvalues: u173 (copy)
    local v212 = (p211 or 60) + 2;

    while v212 < 54 do
        v212 = v212 + 12;
    end;

    while v212 > 84 do
        v212 = v212 - 12;
    end;

    return u173[v212] or 0;
end;

local u213 = {};

local function playPose(p214, p215, p216) -- Line: 1184
    -- upvalues: u213 (copy), u14 (copy), u8 (copy), u26 (copy), CFrame_Angles (copy), math_rad (copy)
    local v217 = p216 or "Play";
    local v218 = p214 .. v217 .. (p215 and "6" or "");
    local v219 = u213[v218];

    if v219 then
        return v219;
    end;

    local v220 = u14[p214] and u14[p214][v217] or {};
    local v221 = {};

    for i, v in v220 do
        if p215 and string.find(i, "Shoulder") then
            local v222 = v220[string.gsub(i, "Shoulder", "Elbow")] or u8;
            v221[i] = u26.arm(string.match(i, "^(%a-)Shoulder"), v[1] + v222[1] / 2, v[3] - 0.4 * v[2]);
        else
            v221[i] = CFrame_Angles(math_rad(v[1] * 1), math_rad(v[2] * 1), (math_rad(v[3] * 1)));
        end;
    end;

    u213[v218] = v221;

    return v221;
end;

local function gripFor(p223, p224, p225, p226) -- Line: 1211
    -- upvalues: placementOf (copy), templateOf (copy), u116 (copy), u91 (copy), playPose (copy), u213 (copy), u14 (copy), CFrame_Angles (copy), math_rad (copy), u17 (copy), Rig (copy), u19 (copy), u8 (copy), u26 (copy)
    local Rig2 = p223.Rig;
    local Joints = Rig2.Joints;
    local v227, v228 = placementOf(p226, (templateOf(p226)));

    if p223.Mic and u116[p226] then
        v228 = u116[p226].StandRest or v228;
    end;

    local v229;

    if u91.Mouthed[p224] and (p225 ~= "Lap" and (Rig2.Kind == "R15" or Rig2.Kind == "R6")) then
        v229 = u91.mouthShift(Rig2, (playPose(p224, Rig2.Kind == "R6"))) or nil;
    else
        v229 = nil;
    end;

    if v229 then
        v227 = v229 * v227;
        v228 = v229 * v228;
    end;

    if Rig2.Kind == "R15" then
        if p225 == "Lap" then
            local Root = Joints.Root;

            if not Root then
                return nil;
            end;

            local v230 = (Root.C0 * Root.C1i):Inverse();

            return Root.Part1, v230 * v227, v230 * v228;
        end;

        local v231 = u91.Chest[p226];
        local v232;

        if v231 then
            local chestTurn = u91.chestTurn;
            local v233 = nil or "Play";
            local v234 = p224 .. v233 .. "";
            local v235 = u213[v234];

            if v235 then
                v232 = Rig2;
            else
                v232 = Rig2;
                v235 = {};

                for i, v in u14[p224] and (u14[p224][v233] or {}) or {} do
                    v235[i] = CFrame_Angles(math_rad(v[1] * 1), math_rad(v[2] * 1), (math_rad(v[3] * 1)));
                end;

                u213[v234] = v235;
            end;

            v231 = chestTurn(Rig2, v235, v229, v231);
        else
            v232 = Rig2;
        end;

        if v231 then
            v227 = v231 * v227;
        end;

        local v236 = u17[p224] or "Right";
        local v237 = Joints[v236 .. "Wrist"];
        local v238 = {
            "Root",
            "Waist",
            v236 .. "Shoulder",
            v236 .. "Elbow",
            v236 .. "Wrist"
        };
        local v239, v240, v241;

        if v237 then
            local fk = Rig.fk;
            local v242 = nil or "Play";
            local v243 = p224 .. v242 .. "";
            local v244 = u213[v243];

            if v244 then
                v239 = v238;
                v240 = v232;
            else
                v239 = v238;
                v240 = v232;
                v244 = {};

                for i, v in u14[p224] and (u14[p224][v242] or {}) or {} do
                    v244[i] = CFrame_Angles(math_rad(v[1] * 1), math_rad(v[2] * 1), (math_rad(v[3] * 1)));
                end;

                u213[v243] = v244;
            end;

            v241 = fk(v232, v238, v244);
        else
            v241 = v237;
            v239 = v238;
            v240 = v232;
        end;

        local v245, v246, v247;

        if v237 then
            local fk = Rig.fk;
            local v248 = "Rest" or "Play";
            local v249 = p224 .. v248 .. "";
            local v250 = u213[v249];

            if v250 then
                v245 = v239;
                v246 = v240;
            else
                v245 = v239;
                v246 = v240;
                v250 = {};

                for i, v in u14[p224] and (u14[p224][v248] or {}) or {} do
                    v250[i] = CFrame_Angles(math_rad(v[1] * 1), math_rad(v[2] * 1), (math_rad(v[3] * 1)));
                end;

                u213[v249] = v250;
            end;

            v247 = fk(v240, v239, v250);
        else
            v245 = v239;
            v246 = v240;
            v247 = v237;
        end;

        if v241 and v247 then
            local v251 = u116[p226];
            local v252 = u14[p224];
            local v253;

            if v251 and (v251.Via and v252) then
                v253 = {
                    { 0, v247:Inverse() * v228 }
                };

                for _, v in v251.Via do
                    local v254 = v[1];
                    local v255 = v;
                    local v256 = {};

                    for _, v2 in u19 do
                        local v257 = v252.Rest[v2] or u8;
                        local v258 = v252.Play[v2] or u8;
                        v256[v2] = CFrame_Angles(math_rad(v257[1] + (v258[1] - v257[1]) * v254), math_rad(v257[2] + (v258[2] - v257[2]) * v254), (math_rad(v257[3] + (v258[3] - v257[3]) * v254)));
                    end;

                    local v259 = Rig.fk(v246, v245, v256);

                    if not v259 then
                        v253 = nil;
                        break;
                    end;

                    local v260 = {};
                    local v261 = v255[1];
                    local v262 = v259:Inverse();
                    local v263;

                    if v229 then
                        v263 = v229 * v255[2];
                    else
                        v263 = v255[2];
                    end;

                    v260[1], v260[2] = v261, v262 * v263;
                    table.insert(v253, v260);
                end;

                if v253 then
                    local v264 = { 1, v241:Inverse() * v227 };
                    table.insert(v253, v264);
                end;
            else
                v253 = nil;
            end;

            return v237.Part1, v241:Inverse() * v227, v247:Inverse() * v228, v253;
        end;
    elseif Rig2.Kind == "R6" and p225 ~= "Lap" then
        local v265 = u17[p224] or "Right";
        local v266 = Joints[v265 .. "Shoulder"];
        local v267 = { "Root", v265 .. "Shoulder" };
        local v268;

        if v266 then
            v268 = Rig.fk(Rig2, v267, (playPose(p224, true)));
        else
            v268 = v266;
        end;

        local v269;

        if v266 then
            v269 = Rig.fk(Rig2, v267, (playPose(p224, true, "Rest")));
        else
            v269 = v266;
        end;

        if v268 and v269 then
            local v270 = u116[p226];
            local v271 = u14[p224];
            local v272;

            if v270 and (v270.Via and v271) then
                v272 = {
                    { 0, v269:Inverse() * v228 }
                };
                local v273 = v265 .. "Shoulder";
                local v274 = v271.Rest[v273] or u8;
                local v275 = v271.Play[v273] or u8;
                local v276 = v271.Rest[v265 .. "Elbow"] or u8;
                local v277 = v271.Play[v265 .. "Elbow"] or u8;

                for _, v in v270.Via do
                    local v278 = v[1];
                    local v279 = v274[1] + v276[1] / 2;
                    local v280 = v274[3] - 0.4 * v274[2];
                    local v281 = Rig.fk(Rig2, v267, {
                        [v273] = u26.arm(v265, v279 + (v275[1] + v277[1] / 2 - v279) * v278, v280 + (v275[3] - 0.4 * v275[2] - v280) * v278)
                    });

                    if not v281 then
                        v272 = nil;
                        break;
                    end;

                    local v282 = {};
                    local v283 = v281:Inverse();
                    local v284;

                    if v229 then
                        v284 = v229 * v[2];
                    else
                        v284 = v[2];
                    end;

                    v282[1], v282[2] = v278, v283 * v284;
                    table.insert(v272, v282);
                end;

                if v272 then
                    local v285 = { 1, v268:Inverse() * v227 };
                    table.insert(v272, v285);
                end;
            else
                v272 = nil;
            end;

            return v266.Part1, v268:Inverse() * v227, v269:Inverse() * v228, v272;
        end;
    end;

    return nil;
end;

local function holdBlend(p286, p287) -- Line: 1308
    -- upvalues: Ease (copy)
    local Grip = p286.Grip;

    if not Grip then
        return;
    end;

    local v288 = Ease.clamp01(p287);
    local v289;

    if v288 == 0 or v288 == 1 then
        v289 = Grip.W ~= v288;
    else
        v289 = false;
    end;

    if not v289 and math.abs(v288 - Grip.W) < 0.003 then
        return;
    end;

    Grip.W = v288;

    if v288 >= 1 then
        Grip.Weld.C0 = Grip.Play;
    elseif v288 <= 0 then
        Grip.Weld.C0 = Grip.Rest;
    elseif Grip.Knots then
        local Knots = Grip.Knots;
        local v290 = 2;

        while v290 < #Knots and Knots[v290][1] < v288 do
            v290 = v290 + 1;
        end;

        local v291 = Knots[v290 - 1];
        local v292 = Knots[v290];
        Grip.Weld.C0 = v291[2]:Lerp(v292[2], (v288 - v291[1]) / (v292[1] - v291[1]));
    else
        Grip.Weld.C0 = Grip.Rest:Lerp(Grip.Play, v288);
    end;

    if Grip.Strikers then
        for _, v in Grip.Strikers do
            local Weld = v.Weld;
            local v293;

            if v288 >= 1 then
                v293 = v.Play;
            elseif v288 <= 0 then
                v293 = v.Rest;
            else
                v293 = v.Rest:Lerp(v.Play, v288);
            end;

            Weld.C0 = v293;
        end;
    end;
end;

local function attachProp(p294, p295, p296) -- Line: 1342
    -- upvalues: templateOf (copy), u16 (copy), paintFinish (copy), prepProp (copy), rigidify (copy), placementOf (copy), u15 (copy), gripFor (copy), u116 (copy), u17 (copy), Rig (copy), playPose (copy), prepValves (copy), prepSlide (copy)
    if p294.Prop then
        p294.Prop:Destroy();
        p294.Prop = nil;
    end;

    p294.GripPart = nil;
    p294.GripSig = nil;
    p294.Valves = nil;
    p294.Grip = nil;
    p294.SlideRig = nil;
    p294.GripMic = p294.Mic;
    p294.FinishPlayer = p296;
    p294.FinishHandle = nil;
    p294.FinishShown = nil;
    local v297 = templateOf(p295);

    if v297 then
        v297 = v297:GetAttribute("Hold");
    end;

    local v298;

    if v297 == nil then
        v298 = u16[p295] == true;
    else
        v298 = v297 == "TwoHand" and true or v297 == "Lap";
    end;

    if not v298 then
        return;
    end;

    local v299 = templateOf(p295);
    local HumanoidRootPart = p294.Model:FindFirstChild("HumanoidRootPart");

    if v299 and (HumanoidRootPart and (v299:IsA("Model") and (v299.PrimaryPart and v299.PrimaryPart.Name == "Handle"))) then
        local v300 = v299:Clone();
        v300.Name = "JBS_Held";
        local v301, v302 = paintFinish(v300, p296, p294.FinishItem);
        p294.FinishHandle = v301;
        p294.FinishShown = v302;
        prepProp(v300);
        local v303 = rigidify(v300, v299);
        local v304 = placementOf(p295, v299);
        local v305 = u15[p295] or "HandPerc";
        local v306, v307, v308, v309 = gripFor(p294, v305, v299:GetAttribute("Hold"), p295);
        local v310;

        if v306 and v308 then
            v310 = v306.CFrame * v308;
        else
            v310 = HumanoidRootPart.CFrame * v304;
        end;

        v300:PivotTo(v310 * v300.PrimaryPart.CFrame:ToObjectSpace(v300:GetPivot()));

        if v306 and v307 then
            local Weld = Instance.new("Weld");
            Weld.Name = "JBS_Grip";
            Weld.Part0 = v306;
            Weld.Part1 = v300.PrimaryPart;
            Weld.C0 = v308;
            Weld.Parent = v300.PrimaryPart;
            local Position = v307.Position;
            p294.GripPart = v306;
            p294.GripSig = Position;
            p294.Grip = {
                W = 0,
                Weld = Weld,
                Play = v307,
                Rest = v308,
                Knots = v309,
                Lap = v299:GetAttribute("Hold") == "Lap"
            };
            local v311 = u116[p295];
            local Rig2 = p294.Rig;

            if v311 and (v311.Striker and (v311.StrikerPlay and (v303 and Rig2))) then
                local v312 = (u17[v305] or "Right") == "Left" and "Right" or "Left";
                local v313 = Rig2.Kind == "R6";
                local v314;

                if v313 then
                    v314 = { "Root", v312 .. "Shoulder" };
                else
                    v314 = {
                        "Root",
                        "Waist",
                        v312 .. "Shoulder",
                        v312 .. "Elbow",
                        v312 .. "Wrist"
                    };
                end;

                local v315;

                if v313 then
                    v315 = v312 .. "Shoulder";
                else
                    v315 = v312 .. "Wrist";
                end;

                local v316 = Rig2.Joints[v315];
                local v317;

                if v316 then
                    v317 = Rig.fk(Rig2, v314, (playPose(v305, v313)));
                else
                    v317 = v316;
                end;

                local v318;

                if v316 then
                    v318 = Rig.fk(Rig2, v314, (playPose(v305, v313, "Rest")));
                else
                    v318 = v316;
                end;

                if v317 and v318 then
                    local _, v319 = placementOf(p295, v299);
                    local v320 = {};

                    for i, v in v303 do
                        if v311.Striker[i.Name] then
                            local v321 = v317:Inverse() * v311.StrikerPlay * v.C0;
                            local v322 = v318:Inverse() * (v311.StrikerRest or v319) * v.C0;
                            local Weld2 = v.Weld;
                            v.Weld.Part0 = v316.Part1;
                            Weld2.C0 = v322;
                            table.insert(v320, {
                                Weld = v.Weld,
                                Play = v321,
                                Rest = v322
                            });
                        end;
                    end;

                    p294.Grip.Strikers = v320;
                end;
            end;
        else
            local WeldConstraint = Instance.new("WeldConstraint");
            WeldConstraint.Part0 = HumanoidRootPart;
            WeldConstraint.Part1 = v300.PrimaryPart;
            WeldConstraint.Parent = v300.PrimaryPart;
        end;

        v300.Parent = p294.Model;
        p294.Prop = v300;

        if v305 == "Trumpet" then
            p294.Valves = prepValves(v300, v299);

            return;
        end;

        if v305 == "Trombone" then
            p294.SlideRig = prepSlide(v300, v303);
        end;

        return;
    end;

    local v323 = p294.Model:FindFirstChild("RightHand") or p294.Model:FindFirstChild("Right Arm");

    if not (v299 and v323) then
        return;
    end;

    local v324 = v299:Clone();
    v324.Name = "JBS_Held";
    local v325, v326 = paintFinish(v324, p296, p294.FinishItem);
    p294.FinishHandle = v325;
    p294.FinishShown = v326;
    prepProp(v324);
    local Grip = v324:FindFirstChild("Grip", true);
    local RightGripAttachment = v323:FindFirstChild("RightGripAttachment");
    local v327;

    if RightGripAttachment then
        v327 = RightGripAttachment.WorldCFrame;
    else
        v327 = v323.CFrame;
    end;

    if Grip and Grip:IsA("Attachment") then
        v324:PivotTo(v327 * Grip.WorldCFrame:Inverse() * v324:GetPivot());
    else
        v324:PivotTo(v327);
    end;

    local v328;

    if v324:IsA("Model") then
        v328 = v324.PrimaryPart or (v324:FindFirstChildWhichIsA("BasePart", true) or v324);
    else
        v328 = v324;
    end;

    for _, descendant in v324:GetDescendants() do
        if descendant:IsA("BasePart") and descendant ~= v328 then
            local WeldConstraint = Instance.new("WeldConstraint");
            WeldConstraint.Part0 = v328;
            WeldConstraint.Part1 = descendant;
            WeldConstraint.Parent = descendant;
        end;
    end;

    local WeldConstraint = Instance.new("WeldConstraint");
    WeldConstraint.Part0 = v323;
    WeldConstraint.Part1 = v328;
    WeldConstraint.Parent = v328;
    v324.Parent = p294.Model;
    p294.Prop = v324;
    p294.GripPart = v323;
end;

local function gripMoved(p329) -- Line: 1453
    -- upvalues: templateOf (copy), gripFor (copy), u15 (copy)
    if not (p329.Prop and p329.GripSig) then
        return false;
    end;

    local v330 = templateOf(p329.Inst);
    local v331 = u15[p329.Inst] or "HandPerc";

    if v330 then
        v330 = v330:GetAttribute("Hold");
    end;

    local _, v332 = gripFor(p329, v331, v330, p329.Inst);
    local v333;

    if v332 == nil then
        v333 = false;
    else
        v333 = (v332.Position - p329.GripSig).Magnitude > 0.02 and true or p329.GripMic ~= p329.Mic;
    end;

    return v333;
end;

local u334 = {
    Right = { -20, 50 },
    Left = { 0, 60 }
};
u7.StickDir = u334;
local u335 = {
    Right = { -70, 60 },
    Left = { -70, 60 }
};
u7.MalletDir = u335;
local u336 = { "RightWrist", "LeftWrist" };
local u337 = { 3, 6 };

local function attachSticks(p338, p339, p340) -- Line: 1477
    -- upvalues: u335 (copy), u334 (copy), math_rad (copy), paintFinish (copy)
    if p338.Sticks then
        p338.Sticks:Destroy();
        p338.Sticks = nil;
    end;

    local Joints = p338.Rig.Joints;

    if p338.Rig.Kind ~= "R15" then
        return;
    end;

    local Model = Instance.new("Model");
    Model.Name = "JBS_Sticks";
    local v341 = p340 and 0.9 or 1.15;
    local v342 = p340 and 0.08 or 0.15;

    for _, v in { "Right", "Left" } do
        local v343 = Joints[v .. "Wrist"];

        if v343 then
            v343 = v343.Part1;
        end;

        local v344;

        if p340 then
            v344 = u335[v];
        else
            v344 = u334[v];
        end;

        local v345 = math_rad(v344[1]);
        local v346 = math_rad(v344[2]);
        local v347;

        if v == "Right" then
            v347 = -math.sin(v346);
        else
            v347 = math.sin(v346);
        end;

        local v348 = -math.cos(v346) * math.cos(v345);
        local v349 = math.cos(v346) * math.sin(v345);
        local Unit = Vector3.new(v347, v348, v349).Unit;
        local Unit2 = (Vector3.new(1, 0, 0)):Cross(Unit).Unit;

        if v343 then
            local Vector3_new_ret = Vector3.new(0, -v343.Size.Y * 0.25, 0);
            local CFrame_fromMatrix_ret2 = CFrame.fromMatrix(Vector3_new_ret + Unit * (v341 / 2 - v342), Unit, Unit2);
            local Part = Instance.new("Part");
            Part.Name = v .. (p340 and "Mallet" or (p339 and "Brush" or "Stick"));
            Part.Shape = Enum.PartType.Cylinder;
            local v350 = p340 and 0.05 or (p339 and 0.06 or 0.07);
            Part.Size = Vector3.new(v341, v350, v350);
            local v351;

            if p339 then
                v351 = Color3.fromRGB(28, 26, 26);
            else
                v351 = Color3.fromRGB(220, 190, 140);
            end;

            Part.Color = v351;
            local v352;

            if p339 then
                v352 = Enum.Material.Rubber;
            else
                v352 = Enum.Material.Wood;
            end;

            Part.Material = v352;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.Massless = true;
            Part.CastShadow = false;
            Part.CFrame = v343.CFrame * CFrame_fromMatrix_ret2;
            local Weld = Instance.new("Weld");
            Weld.Part0 = v343;
            Weld.Part1 = Part;
            Weld.C0 = CFrame_fromMatrix_ret2;
            Weld.Parent = Part;
            local Attachment = Instance.new("Attachment");
            Attachment.Name = "Tip";
            Attachment.Position = Vector3.new(v341 / 2, 0, 0);
            Attachment.Parent = Part;

            if p340 then
                local Part2 = Instance.new("Part");
                Part2.Name = v .. "MalletHead";
                Part2.Shape = Enum.PartType.Ball;
                Part2.Size = Vector3.new(0.18, 0.18, 0.18);
                Part2.Color = Color3.fromRGB(150, 40, 48);
                Part2.Material = Enum.Material.Fabric;
                Part2.CanCollide = false;
                Part2.CanQuery = false;
                Part2.CanTouch = false;
                Part2.Massless = true;
                Part2.CastShadow = false;
                local CFrame_new_ret13 = CFrame.new(v341 / 2, 0, 0);
                Part2.CFrame = Part.CFrame * CFrame_new_ret13;
                local Weld2 = Instance.new("Weld");
                Weld2.Part0 = Part;
                Weld2.Part1 = Part2;
                Weld2.C0 = CFrame_new_ret13;
                Weld2.Parent = Part2;
                Part2.Parent = Model;
            end;

            if p339 then
                local Part2 = Instance.new("Part");
                Part2.Name = v .. "BrushWires";
                Part2.Size = Vector3.new(0.42, 0.03, 0.3);
                Part2.Color = Color3.fromRGB(196, 198, 204);
                Part2.Material = Enum.Material.Metal;
                Part2.Transparency = 0.25;
                Part2.CanCollide = false;
                Part2.CanQuery = false;
                Part2.CanTouch = false;
                Part2.Massless = true;
                Part2.CastShadow = false;
                local CFrame_new_ret13 = CFrame.new(0.5249999999999999, 0, 0);
                Part2.CFrame = Part.CFrame * CFrame_new_ret13;
                local Weld2 = Instance.new("Weld");
                Weld2.Part0 = Part;
                Weld2.Part1 = Part2;
                Weld2.C0 = CFrame_new_ret13;
                Weld2.Parent = Part2;
                Part2.Parent = Model;
            end;

            Part.Parent = Model;
        end;
    end;

    local v353, v354 = paintFinish(Model, p338.FinishPlayer, p338.FinishItem, true);
    p338.SticksHandle = v353;
    p338.SticksShown = v354;
    Model.Parent = p338.Model;
    p338.Sticks = Model;
end;

local function seatHeightOf(p355, p356) -- Line: 1568
    local JazzClub = workspace:FindFirstChild("JazzClub");
    local v357 = JazzClub and JazzClub:FindFirstChild("Stage") and JazzClub.Stage:FindFirstChild("Markers");

    if v357 then
        v357 = v357:FindFirstChild(p355);
    end;

    if v357 then
        local Attribute = v357:GetAttribute("SeatHeight");

        if Attribute then
            p356 = Attribute;
        elseif p356 then
            p356 = v357:GetAttribute("HomeSeat");
        end;
    else
        p356 = v357;
    end;

    if type(p356) == "number" and p356 > 0 then
        return p356;
    end;

    return nil;
end;

local function seatFootRot(p358) -- Line: 1576
    -- upvalues: Rig (copy), CFrame_identity (copy), u22 (copy), u23 (copy)
    return (Rig.lowerTorso(p358, CFrame_identity) * p358.Hip.C0 * u22 * p358.KneeInHip * u23 * p358.AnkleInKnee * p358.Ankle.C1i).Rotation;
end;

local function soleGap(p359, p360, p361, p362) -- Line: 1581
    local HumanoidRootPart = p359.Model:FindFirstChild("HumanoidRootPart");
    local Part1 = p360.Ankle.Part1;

    if not (HumanoidRootPart and Part1) then
        return nil;
    end;

    local v363 = p361 + p362:VectorToWorldSpace(Vector3.new(0, -Part1.Size.Y / 2, 0) - p360.Ankle.C1.Position);
    local v364 = HumanoidRootPart.CFrame * v363;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { p359.Model };
    local v365 = workspace:Raycast(v364 + Vector3.new(0, 1.5, 0), Vector3.new(0, -4.5, 0), RaycastParams_new_ret);

    if v365 then
        return v364.Y - v365.Position.Y;
    end;

    return nil;
end;

local function setupRig(p366, p367) -- Line: 1603
    -- upvalues: Rig (copy), EncoreSet (copy), seatHeightOf (copy), MicStage (copy), CFrame_identity (copy), u22 (copy), u23 (copy), soleGap (copy)
    local v368 = Rig.find(p366.Model);
    p366.Rig = v368;
    local v369 = not p366.Preview and EncoreSet.AtMic(p367);
    p366.Mic = v369;
    local v370 = not p366.Mic and seatHeightOf(p367, p366.Preview) ~= nil;
    p366.Seated = v370;

    if p366.Mic and not p366.MicPose then
        p366.MicPose = MicStage.newPose();
        p366.MicC = {};
        p366.HeldW = 0;
    end;

    local v371 = Rig.leg(v368, "Right");
    local v372 = Rig.leg(v368, "Left");
    p366.LegR = v371;
    p366.LegL = v372;
    p366.StandOff = nil;
    p366.Ground = 0;
    p366.StandDrop = 0;
    p366.FloorGap = nil;

    if p366.LegR and p366.LegL then
        if p366.Seated then
            p366.AnkleR = Rig.anklePoint(p366.LegR, CFrame_identity, u22, u23);
            p366.AnkleL = Rig.anklePoint(p366.LegL, CFrame_identity, u22, u23);
            local LegR = p366.LegR;
            local Rotation = (Rig.lowerTorso(LegR, CFrame_identity) * LegR.Hip.C0 * u22 * LegR.KneeInHip * u23 * LegR.AnkleInKnee * LegR.Ankle.C1i).Rotation;
            local LegL = p366.LegL;
            local Rotation2 = (Rig.lowerTorso(LegL, CFrame_identity) * LegL.Hip.C0 * u22 * LegL.KneeInHip * u23 * LegL.AnkleInKnee * LegL.Ankle.C1i).Rotation;
            p366.FootRotR = Rotation;
            p366.FootRotL = Rotation2;
        else
            local AnkleRest = p366.LegL.AnkleRest;
            p366.AnkleR = p366.LegR.AnkleRest;
            p366.AnkleL = AnkleRest;
            local FootRestRot = p366.LegL.FootRestRot;
            p366.FootRotR = p366.LegR.FootRestRot;
            p366.FootRotL = FootRestRot;
        end;

        local v373;

        if p366.Preview then
            v373 = nil;
        else
            v373 = soleGap(p366, p366.LegR, p366.AnkleR, p366.FootRotR);
        end;

        p366.FloorGap = v373;

        if v373 and (math.abs(v373) > 0.005 and math.abs(v373) <= 0.25) then
            p366.Ground = v373;
            p366.AnkleR = p366.AnkleR - Vector3.new(0, v373, 0);
            p366.AnkleL = p366.AnkleL - Vector3.new(0, v373, 0);
        elseif v373 and (p366.Seated and (v373 > 0.25 and v373 < 1.2)) then
            p366.StandDrop = v373;
        end;

        if p366.Seated then
            local Position = (Rig.lowerTorso(p366.LegR, CFrame_identity) * p366.LegR.Hip.C0).Position;
            local v374 = p366.AnkleR + Vector3.new(0, -p366.StandDrop, 0.35);
            local math_clamp_ret = math.clamp(Position.Z - v374.Z, 0, 1.3);
            local math_clamp_ret2 = math.clamp(v374.Y + 0.95 * p366.LegR.DMax - Position.Y, 0, 1.8);
            p366.StandOff = Vector3.new(0, math_clamp_ret2, -math_clamp_ret);
        end;
    end;

    p366.LegsStatic = false;
    p366.RigSig = Rig.signature(v368);
    local Root = v368.Joints.Root;
    p366.RigAt = Root and Root.Part0.Position or nil;
    p366.RigAgain = os.clock() + 8 + (p366.Seed or 0) % 4;
end;

local function rigChanged(p375, p376) -- Line: 1655
    -- upvalues: Rig (copy), EncoreSet (copy), seatHeightOf (copy)
    local Rig2 = p375.Rig;

    if not (Rig2 and (Rig2.Model == p375.Model and Rig.same(Rig2, p375.RigSig))) then
        return true;
    end;

    local v377 = not p375.Preview and EncoreSet.AtMic(p376);

    if v377 == p375.Mic then
        local v378 = not v377 and seatHeightOf(p376, p375.Preview) ~= nil;

        if v378 == p375.Seated then
            if p375.FloorGap == nil and (p375.LegR and not p375.Preview) or os.clock() >= (p375.RigAgain or 0) then
                return true;
            end;

            local Root = Rig2.Joints.Root;

            if Root then
                Root = Root.Part0;
            end;

            return (Root == nil or p375.RigAt == nil) and true or (Root.Position - p375.RigAt).Magnitude > 0.05;
        end;
    end;

    return true;
end;

local function newState(p379) -- Line: 1678
    local v380 = p379 and 1 or 0;

    return {
        T0 = (-1 / 0),
        PT0 = (-1 / 0),
        On = p379,
        From = v380,
        POn = p379,
        PFrom = v380
    };
end;

local function stateAt(p381, p382, p383, p384) -- Line: 1683
    -- upvalues: Ease (copy)
    if p382 < p381.T0 then
        if p381.POn then
            p384 = p383;
        end;

        return Ease.toward(p384, p382 - p381.PT0, p381.PFrom, p381.POn and 1 or 0);
    end;

    if p381.On then
        p384 = p383;
    end;

    return Ease.toward(p384, p382 - p381.T0, p381.From, p381.On and 1 or 0);
end;

local function flip(p385, p386, p387, p388, p389) -- Line: 1690
    -- upvalues: stateAt (copy)
    if p385.On == p386 then
        return;
    end;

    local v390 = stateAt(p385, p387, p388, p389);
    local T0 = p385.T0;
    local From = p385.From;
    p385.POn = p385.On;
    p385.PT0 = T0;
    p385.PFrom = From;
    p385.On = p386;
    p385.T0 = p387;
    p385.From = v390;
end;

local function newMusician(p391, p392) -- Line: 1699
    -- upvalues: Chairs (copy), u19 (copy), setupRig (copy)
    local Index = Chairs.ById[p391].Index;
    local v393 = {
        FIn = 0,
        FSound = 0,
        FGroove = 0,
        FSpot = 0,
        FGlance = 0,
        S1 = nil,
        V1 = 0,
        S2 = 0,
        V2 = 0,
        S3 = 0,
        V3 = 0,
        Slide = 0.5,
        SlideV = 0,
        Fret = 0,
        FretV = 0,
        KickA = 0,
        HatA = 0,
        Acc = (1 / 0),
        Model = p392.Model,
        Player = p392.Player,
        Chair = p391,
        Seed = Index * 1.7,
        Preview = p392.Preview,
        BowOffset = Index * 0.37 % 1 * 0.14,
        Up = {
            On = false,
            T0 = (-1 / 0),
            From = 0,
            POn = false,
            PT0 = (-1 / 0),
            PFrom = 0
        },
        Solo = {
            On = false,
            T0 = (-1 / 0),
            From = 0,
            POn = false,
            PT0 = (-1 / 0),
            PFrom = 0
        },
        Feet = {
            On = false,
            T0 = (-1 / 0),
            From = 0,
            POn = false,
            PT0 = (-1 / 0),
            PFrom = 0
        },
        E = {},
        Limbs = {
            RH = {},
            LH = {},
            RF = {},
            LF = {}
        },
        Plant = {
            R = true,
            L = true
        },
        Clamp = {
            R = false,
            L = false
        }
    };

    for _, v in u19 do
        v393.E[v] = { 0, 0, 0 };
    end;

    setupRig(v393, p391);

    return v393;
end;

local function release(p394) -- Line: 1718
    -- upvalues: u39 (copy), hideRestingSticks (copy), CFrame_identity (copy)
    local v395 = u39[p394];

    if not v395 then
        return;
    end;

    u39[p394] = nil;

    if v395.Prop then
        v395.Prop:Destroy();
    end;

    if v395.Sticks then
        v395.Sticks:Destroy();
        hideRestingSticks(p394, false);
    end;

    if v395.Plate then
        v395.Plate:Destroy();
    end;

    for _, v in v395.Rig and v395.Rig.Joints or {} do
        if v.Inst.Parent then
            v.Inst.Transform = CFrame_identity;
        end;
    end;
end;

local u396 = {};
local u397 = nil;

local function watchFolder(u398) -- Line: 1746
    -- upvalues: u396 (copy), u397 (ref)
    if u398 and not u396[u398] then
        u396[u398] = u398.ChildAdded:Connect(function() -- Line: 1748
            -- upvalues: u397 (ref)
            task.defer(function() -- Line: 1749
                -- upvalues: u397 (ref)
                pcall(u397);
            end);
        end);
        u398.Destroying:Once(function() -- Line: 1753
            -- upvalues: u396 (ref), u398 (copy)
            if u396[u398] then
                u396[u398]:Disconnect();
                u396[u398] = nil;
            end;
        end);
    end;
end;

u397 = function() -- Line: 1762, Name: scan
    -- upvalues: State (copy), Players (copy), watchFolder (copy), Chairs (copy), markerOf (copy), u396 (copy), u397 (ref), EncoreSet (copy), u39 (copy), instrumentFor (copy), release (copy), newMusician (copy), StagePlate (copy), rigChanged (copy), setupRig (copy), u15 (copy), u16 (copy), u69 (copy), templateOf (copy), ReplicatedStorage (copy), gripMoved (copy), attachProp (copy), attachSticks (copy), syncStageInstrument (copy), hideRestingSticks (copy), u51 (copy)
    local v399 = {};
    local Current = State.Current;

    if Current and Current.Band then
        for i, v in Current.Band.Roster do
            local PlayerByUserId = Players:GetPlayerByUserId(v.UserId);

            if PlayerByUserId and (PlayerByUserId.Character and PlayerByUserId.Character:FindFirstChild("HumanoidRootPart")) then
                v399[i] = {
                    Model = PlayerByUserId.Character,
                    Player = PlayerByUserId
                };
            end;
        end;
    end;

    local JazzClub = workspace:FindFirstChild("JazzClub");
    local v400 = JazzClub and JazzClub:FindFirstChild("Stage") and JazzClub.Stage:FindFirstChild("BandNpcs");
    watchFolder(v400);
    local v401 = JazzClub and JazzClub:FindFirstChild("Stage") and JazzClub.Stage:FindFirstChild("Instruments");
    watchFolder(v401);

    for _, v in Chairs.List do
        local v402 = markerOf(v.Id);

        if v402 and not u396[v402] then
            u396[v402] = v402:GetAttributeChangedSignal("Spot"):Connect(function() -- Line: 1781
                -- upvalues: u397 (ref)
                task.defer(function() -- Line: 1782
                    -- upvalues: u397 (ref)
                    pcall(u397);
                end);
            end);
        end;
    end;

    EncoreSet.Refresh();

    if v400 then
        for _, child in v400:GetChildren() do
            local Attribute = child:GetAttribute("Chair");

            if Attribute and (Chairs.ById[Attribute] and not v399[Attribute]) then
                v399[Attribute] = {
                    Model = child
                };
            end;
        end;
    end;

    for i, v in v399 do
        local v403 = u39[i];
        local v404 = instrumentFor(i);

        if v403 and (v403.Model == v.Model and v403.Model.Parent) then
            if rigChanged(v403, i) then
                setupRig(v403, i);
            else
                v403.LegsStatic = false;
            end;

            local Head = v403.Model:FindFirstChild("Head");

            if v403.Plate and (Head and v403.Plate.Adornee ~= Head) then
                v403.Plate.Adornee = Head;
            elseif v.Player and (Head and not (v403.Plate and v403.Plate.Parent)) then
                StagePlate.Make(v403, v.Player, i);
            end;

            if v.Player and (v403.Plate and v403.Plate.Adornee) then
                StagePlate.Dress(v403, v.Player, i);
            end;
        else
            release(i);
            v403 = newMusician(i, v);
            u39[i] = v403;
            StagePlate.Make(v403, v.Player, i);
        end;

        local v405 = u15[v404];

        if not v405 then
            if v404 and u16[v404] then
                v405 = "HandPerc";
            else
                local v406 = markerOf(i);

                if v406 then
                    v406 = v406:GetAttribute("AnimSet");
                end;

                v405 = u69[v406] or "HandPerc";
            end;
        end;

        if v403.Family ~= v405 then
            if v403.Family then
                local Family = v403.Family;
                local os_clock_ret = os.clock();
                v403.FamFrom = Family;
                v403.FamT0 = os_clock_ret;
            end;

            v403.Family = v405;
        end;

        local v407 = templateOf(v404);

        if v407 then
            v407 = v407:GetAttribute("Hold");
        end;

        local v408;

        if v407 == nil then
            v408 = u16[v404] == true;
        else
            v408 = v407 == "TwoHand" and true or v407 == "Lap";
        end;

        if v408 then
            v408 = ReplicatedStorage:FindFirstChild("JBSAssets") ~= nil;
        end;

        if v403.Inst ~= v404 or v403.Prop == nil and v408 or (v403.Prop ~= nil and not v403.Prop.Parent or gripMoved(v403)) then
            v403.Inst = v404;
            attachProp(v403, v404, v.Player);
        end;

        local v409 = (v404 == "Drums" or v404 == "Brushes") and true or v404 == "Vibraphone";

        if v409 and not (v403.Sticks and (v403.Sticks.Parent and v403.SticksFor == v404)) then
            attachSticks(v403, v404 == "Brushes", v404 == "Vibraphone");
            v403.SticksFor = v404;
        elseif not v409 and v403.Sticks then
            v403.Sticks:Destroy();
            v403.Sticks = nil;
            v403.SticksFor = nil;
        end;

        syncStageInstrument(i, v404, v403.Prop ~= nil);
        hideRestingSticks(i, v403.Sticks ~= nil);
    end;

    for _, v in Chairs.List do
        if not v399[v.Id] then
            syncStageInstrument(v.Id, instrumentFor(v.Id), false);
            hideRestingSticks(v.Id, false);
        end;
    end;

    for i in table.clone(u39) do
        if not v399[i] then
            release(i);
        end;
    end;

    local v410 = EncoreSet.Info();
    local v411, v412 = EncoreSet.Stage(u39, markerOf);
    u51.micChair = v411;
    u51.duetChair = v412;
    local micChair = u51.micChair;

    if micChair then
        v410 = micChair;
    elseif v410 then
        v410 = v410.Chair;
    end;

    u51.encoreChair = v410;
end;

local function ensureSpot(p413) -- Line: 1869
    -- upvalues: u48 (copy)
    local v414 = u48[p413];

    if v414 then
        return v414;
    end;

    local Part = Instance.new("Part");
    Part.Name = p413 == 1 and "JBS_SoloSpot" or "JBS_PartnerSpot";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(1, 1, 1);
    local SpotLight = Instance.new("SpotLight");
    SpotLight.Angle = 34;
    SpotLight.Range = 40;
    SpotLight.Brightness = 0;
    local v415;

    if p413 == 1 then
        v415 = Color3.fromRGB(255, 238, 210);
    else
        v415 = Color3.fromRGB(255, 226, 182);
    end;

    SpotLight.Color = v415;
    SpotLight.Face = Enum.NormalId.Front;
    SpotLight.Shadows = p413 == 1;
    SpotLight.Parent = Part;
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "ShaftTop";
    Attachment.Parent = Part;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Name = "ShaftEnd";
    Attachment2.Parent = Part;
    local Beam = Instance.new("Beam");
    Beam.Name = "Shaft";
    Beam.Attachment0 = Attachment;
    Beam.Attachment1 = Attachment2;
    Beam.FaceCamera = true;
    Beam.Segments = 1;
    Beam.Width0 = 1.2;
    Beam.Width1 = 4.5;
    Beam.LightEmission = 1;
    Beam.LightInfluence = 0;
    Beam.Color = ColorSequence.new(SpotLight.Color);
    Beam.Transparency = NumberSequence.new(1);
    Beam.Enabled = false;
    Beam.Parent = Part;
    Part.Parent = workspace;
    local v416 = {
        BeamK = 0,
        Part = Part,
        Light = SpotLight,
        Beam = Beam,
        End = Attachment2
    };
    u48[p413] = v416;

    return v416;
end;

local function aimSpot(p417, p418, p419, p420, p421) -- Line: 1922
    -- upvalues: ensureSpot (copy), u39 (copy), markerOf (copy), Ease (copy)
    local v422 = ensureSpot(p417);
    local v423;

    if p418 then
        v423 = u39[p418];
    else
        v423 = p418;
    end;

    local v424;

    if v423 then
        v424 = v423.Model:FindFirstChild("Head");
    else
        v424 = v423;
    end;

    if v424 and p419 > 0 then
        local v425 = markerOf(p418);
        local v426 = not (v425 and v425:IsA("BasePart")) and Vector3.new(0, 0, 1) or v425.CFrame.LookVector;
        local v427;

        if v423.Mic then
            v427 = v424.Position - Vector3.new(0, 1.5, 0);
        else
            local v428 = markerOf(p418);

            if v428 then
                v428 = v428:FindFirstChild("Spotlight");
            end;

            if v428 and v428:IsA("Attachment") then
                v427 = v428.WorldPosition;
            else
                v427 = nil;
            end;

            if not v427 then
                v427 = v424.Position - Vector3.new(0, 1.5, 0);
            end;
        end;

        local v429 = v427 + v426 * 3;
        local X = v429.X;
        local math_min_ret = math.min(v427.Y + 12.5, 23.5);
        local Vector3_new_ret = Vector3.new(X, math_min_ret, v429.Z);
        v422.Part.CFrame = CFrame.lookAt(Vector3_new_ret, v427);
        v422.End.Position = Vector3.new(0, 0, -((Vector3_new_ret - v427).Magnitude + 1));
        v422.Light.Brightness = Ease.fade(v422.Light.Brightness, p419, 3, p420);
    else
        v422.Light.Brightness = Ease.fade(v422.Light.Brightness, 0, 3, p420);
    end;

    local v430 = not p421 and 0 or math.clamp(v422.Light.Brightness / 3.2, 0, 1);
    local v431 = math.floor(v430 * 20 + 0.5) / 20;

    if v431 ~= v422.BeamK then
        v422.BeamK = v431;
        v422.Beam.Enabled = v431 > 0;

        if v431 > 0 then
            v422.Beam.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1 - v431 * 0.26),
                NumberSequenceKeypoint.new(0.5, 1 - v431 * 0.42),
                NumberSequenceKeypoint.new(0.85, 1 - v431 * 0.34),
                NumberSequenceKeypoint.new(1, 1)
            });
        end;
    end;
end;

local function featuredPair() -- Line: 1958
    -- upvalues: u7 (copy), Clock (copy), Arranger (copy)
    local Gameplay = u7.Gameplay;

    if Gameplay then
        Gameplay = Gameplay.Live;
    end;

    if not Gameplay then
        return nil;
    end;

    local v432 = (Clock.ServerNow() - Gameplay.Session.StartTime) / Gameplay.Plan.SecPerBeat;
    local v433 = Arranger.SectionAt(Gameplay.Plan, v432);
    local v434 = v433 and (v433.Slot and Gameplay.Session.Assignments) and Gameplay.Session.Assignments[v433.Slot];

    if not (v434 and (v434.Chair and not v434.Sealed)) then
        return nil;
    end;

    local v435 = Gameplay.Plan.Slots and Gameplay.Plan.Slots[v433.Slot];
    local v436 = v434.Partner or (v435 and v435.Kind == "Trade" and "DRUMS" or nil);
    local v437 = (1 / 0);

    if v436 then
        local v438 = Arranger.TurnAt(Arranger.TurnPlan(Gameplay.Plan, v433.Slot, v434), v432);

        if v438 then
            v437 = math.min(v432 - v438.StartBeat, v438.EndBeat - v432) * Gameplay.Plan.SecPerBeat;
        end;
    end;

    return v434.Chair, v436, v437;
end;

local function currentSoloist() -- Line: 1982
    -- upvalues: u7 (copy), Clock (copy), Arranger (copy)
    local Gameplay = u7.Gameplay;

    if Gameplay then
        Gameplay = Gameplay.Live;
    end;

    if not Gameplay then
        return nil;
    end;

    local v439 = (Clock.ServerNow() - Gameplay.Session.StartTime) / Gameplay.Plan.SecPerBeat;
    local v440 = Arranger.SectionAt(Gameplay.Plan, v439);

    if v440 and v440.Slot then
        return Arranger.Featured(Gameplay.Plan, Gameplay.Session.Assignments, v439);
    end;

    return nil;
end;

local function markFeatured(p441, p442, p443) -- Line: 1999
    -- upvalues: Arranger (copy)
    local v444 = Arranger.SectionAt(p441.Plan, p442);
    local v445 = v444 and (v444.Slot and p441.Session.Assignments) and p441.Session.Assignments[v444.Slot];

    if not (v445 and (v445.Chair and not v445.Sealed)) then
        return;
    end;

    p443[v445.Chair] = true;
    local v446 = p441.Plan.Slots and p441.Plan.Slots[v444.Slot];

    if v445.Partner then
        p443[v445.Partner] = true;

        return;
    end;

    if v446 and v446.Kind == "Trade" then
        p443.DRUMS = true;
    end;
end;

local u447 = nil;

local function sectionLights(p448, p449) -- Line: 2020
    -- upvalues: u447 (ref), State (copy), u51 (copy), Chairs (copy), u7 (copy), EncoreSet (copy), Ease (copy)
    if not u447 then
        local JazzClub = workspace:FindFirstChild("JazzClub");

        if JazzClub then
            JazzClub = JazzClub:FindFirstChild("Stage");
        end;

        if JazzClub then
            JazzClub = JazzClub:FindFirstChild("Lights");
        end;

        if not JazzClub then
            return;
        end;

        u447 = {};

        for _, child in JazzClub:GetChildren() do
            local v450 = string.match(child.Name, "^Section_(.+)$") or child:GetAttribute("Section");
            local v451;

            if type(v450) == "string" then
                v451 = child:FindFirstChildWhichIsA("SpotLight", true);
            else
                v451 = false;
            end;

            if v451 then
                table.insert(u447, {
                    Section = v450,
                    Light = v451,
                    Base = v451.Brightness
                });
            end;
        end;
    end;

    local v452 = State.Session();
    local v453;

    if v452 then
        v453 = v452.Spotlight and v452.Spotlight.Section or v452.Show and v452.Show.Section;
    else
        v453 = v452;
    end;

    local v454;

    if p449 then
        if p449 == u51.micChair then
            v454 = false;
        else
            v454 = Chairs.ById[p449] and Chairs.ById[p449].Section;
        end;
    else
        v454 = p449;
    end;

    local v455 = State.Phase() == "Performing";
    local v456, v457, v458;

    if v455 and u7.SoloDim then
        local v459;
        v456, v459 = u7.SoloDim();
        v457 = u7.SoloCanFollow;
        v458 = v459 or v456;
    else
        v457 = nil;
        v456 = 1;
        v458 = 1;
    end;

    for _, v in u447 do
        local Section = v.Section;
        local Base = v.Base;
        local v460 = EncoreSet.Section(Section);

        if v460 then
            Base = v.Base * v460;
        elseif v455 then
            if Section == v453 then
                Base = v.Base * 1.7;
            elseif Section == v454 then
                Base = v.Base * 1.15;
            else
                Base = v.Base * 0.55;
            end;
        end;

        local Brightness = v.Light.Brightness;
        local Light = v.Light;
        local v461;

        if v457 then
            v461 = v457(Brightness, Base * v456, Base * v458, 2.5, p448);
        else
            v461 = Ease.fade(Brightness, Base * v456, 2.5, p448);
        end;

        Light.Brightness = v461;
    end;
end;

local u462 = {
    Bob = 1,
    Sway = 1,
    Head = 1,
    Lean = 0,
    Lift = 1,
    Flair = 0,
    Jitter = 0
};

local function personalityOf(p463) -- Line: 2070
    -- upvalues: Progression (copy), u462 (copy)
    if p463 then
        p463 = p463:GetAttribute("JBS_Personality");
    end;

    if p463 then
        p463 = Progression.CosmeticById[p463];
    end;

    if p463 and (p463.Kind == "Personality" and p463.Anim) then
        return p463.Anim;
    end;

    return u462;
end;

local u464 = { 0, 0.03333333333333333, 0.06666666666666667, 0.25, (1 / 0) };

local function lodTier(p465, p466, p467, p468) -- Line: 2105
    -- upvalues: u464 (copy)
    local LodN = p465.LodN;

    if LodN and (LodN > 0 and p465.Tier) then
        p465.LodN = LodN - 1;
        local Tiers = p467.stats.Tiers;
        local Tier = p465.Tier;
        Tiers[Tier] = Tiers[Tier] + 1;

        return u464[p465.Tier];
    end;

    p465.LodN = LodN ~= nil and 14 or math.random(0, 14);
    local v469;

    if p466 and p467.camPos then
        local v470 = p465.Tier or 1;
        local Magnitude = (p466 - p467.camPos).Magnitude;
        local v471 = p467.cam:WorldToViewportPoint(p466);
        local viewSize = p467.viewSize;
        local v472 = viewSize.X * 0.2;
        local v473 = viewSize.Y * 0.25;
        v469 = (v470 == 5 and -4 or 4) + 260 < Magnitude and 5 or (Magnitude > 10 and (v471.Z < -2 or (v471.X < -v472 or (v471.X > viewSize.X + v472 or (v471.Y < -v473 or v471.Y > viewSize.Y + v473)))) and 4 or (Magnitude <= (v470 <= 1 and 4 or -4) + 40 and 1 or (Magnitude <= (v470 <= 2 and 4 or -4) + 100 and 2 or 3)));

        if p468 and (v469 > 1 and v469 < 4) then
            v469 = v469 - 1;
        end;
    else
        v469 = 1;
    end;

    p465.Tier = v469;
    local Tiers = p467.stats.Tiers;
    Tiers[v469] = Tiers[v469] + 1;

    return u464[v469];
end;

local function lodDue(p474, p475, p476) -- Line: 2143
    if p475 <= 0 then
        return true;
    end;

    if p475 == (1 / 0) then
        return false;
    end;

    p474.Phase = p474.Phase or math.random();
    local math_floor_ret = math.floor(p476 / p475 + p474.Phase);

    if math_floor_ret == p474.Slot then
        return false;
    end;

    p474.Slot = math_floor_ret;

    return true;
end;

local function lowerBound(p477, p478) -- Line: 2159
    local v479 = #p477 + 1;
    local v480 = 1;

    while v480 < v479 do
        local v481 = (v480 + v479) // 2;

        if p477[v481].b < p478 then
            v480 = v481 + 1;
        else
            v479 = v481;
        end;
    end;

    return v480;
end;

local function synthEvents(p482, p483) -- Line: 2173
    local v484 = {};

    if p482 ~= "Drums" then
        for i = 0, 63 do
            table.insert(v484, {
                d = 0.45,
                b = p483 + i * 0.5,
                p = i * 7 % 19 + 52,
                v = i % 3 * 0.15 + 0.55
            });
            local _ = i;
        end;

        return v484;
    end;

    for i = 0, 7 do
        local v485 = p483 + i * 4;
        local _ = i;

        for _, v in { 0, 1, 1.67, 2, 3, 3.67 } do
            table.insert(v484, {
                d = 0.2,
                h = "Ride",
                b = v485 + v,
                v = v % 1 == 0 and 0.75 or 0.5
            });
        end;

        for _, v in { 1, 3, 2.67 } do
            table.insert(v484, {
                d = 0.2,
                h = "Snare",
                b = v485 + v,
                v = v % 1 == 0 and 0.55 or 0.35
            });
        end;

        for _, v in { 0, 2 } do
            table.insert(v484, {
                d = 0.2,
                h = "Kick",
                v = 0.4,
                b = v485 + v
            });
        end;
    end;

    table.sort(v484, function(p486, p487) -- Line: 2188
        return p486.b < p487.b;
    end);

    return v484;
end;

local function eventsFor(p488, p489, p490) -- Line: 2199
    -- upvalues: u43 (copy), synthEvents (copy)
    local v491 = p488.Force or u43[p489];

    if v491 and v491.sound then
        local Synth = p488.Synth;

        if not (Synth and (p490.beat <= Synth.Base + 24 and p490.beat >= Synth.Base)) then
            local math_floor_ret = math.floor(p490.beat);
            Synth = {
                Base = math_floor_ret,
                Events = synthEvents(p488.Family, math_floor_ret)
            };
            p488.Synth = Synth;
        end;

        return Synth.Events;
    end;

    local L = p490.L;

    if not L or p490.phase ~= "Performing" then
        return nil;
    end;

    local v492 = L.Plan.Parts and L.Plan.Parts[p489];

    if v492 then
        v492 = v492.Events;
    end;

    return v492;
end;

local function phrase(p493, p494, p495) -- Line: 2220
    -- upvalues: u43 (copy), eventsFor (copy), lowerBound (copy)
    local v496 = p493.Force or u43[p494];

    if v496 and (v496.up ~= nil and not v496.sound) then
        p493.EvList = nil;

        return v496.up == true, false;
    end;

    local v497 = eventsFor(p493, p494, p495);

    if not v497 then
        p493.EvList = nil;

        if not (p495.performing and (p495.gp and p495.gp.ChairActive)) then
            return false, false;
        end;

        local v498 = p495.gp.ChairActive(p494);

        return v498, v498;
    end;

    local beat = p495.beat;

    if p493.EvList ~= v497 or beat < (p493.EvBeat or (-1 / 0)) - 0.5 then
        p493.EvList = v497;
        p493.EvI = lowerBound(v497, beat - 4);
        p493.SoundUntil = (-1 / 0);
        p493.OnT = nil;
        p493.OnL = nil;
        p493.OnR = nil;
        p493.DrumList = nil;
    end;

    p493.EvBeat = beat;
    local spb = p495.spb;
    local origin = p495.origin;
    local v499 = beat + 0.04 / spb;
    local EvI = p493.EvI;
    local v500 = #v497;

    while EvI <= v500 do
        local v501 = v497[EvI];

        if v499 < v501.b then
            break;
        end;

        local v502 = v501.b + (v501.d or 0.25);

        if p493.SoundUntil < v502 then
            p493.SoundUntil = v502;
        end;

        local v503 = origin + v501.b * spb;
        p493.OnT = v503;

        if v501.p then
            p493.OnP = v501.p;

            if v501.p < 60 then
                p493.OnL = v503;
            else
                p493.OnR = v503;
            end;
        end;

        EvI = EvI + 1;
    end;

    p493.EvI = EvI;
    local v504 = beat < p493.SoundUntil + 0.05;
    local v505 = EvI > v500 and (1 / 0) or v497[EvI].b;
    local v506 = v504 or ((v505 - beat) * spb <= 0.55 and true or (v505 - p493.SoundUntil) * spb < 1.6);

    if v496 and v496.up == false then
        v504 = false;
        v506 = false;
    end;

    return v506, v504;
end;

local function accent(p507) -- Line: 2279
    -- upvalues: Ease (copy)
    if p507 < 0 then
        return 0;
    end;

    if p507 < 0.04 then
        return p507 / 0.04;
    end;

    return p507 >= 0.26 and 0 or 1 - Ease.outCubic((p507 - 0.04) / 0.22);
end;

local function drumLimbs(p508, p509) -- Line: 2292
    -- upvalues: lowerBound (copy), u21 (copy)
    local Limbs = p508.Limbs;

    for _, v in Limbs do
        v.Last = nil;
        v.Next = nil;
        v.NV = nil;
    end;

    local EvList = p508.EvList;

    if not EvList then
        return;
    end;

    local beat = p509.beat;
    local spb = p509.spb;
    local origin = p509.origin;
    local now = p509.now;
    local v510 = p508.DrumI or 1;

    if p508.DrumList ~= EvList then
        v510 = lowerBound(EvList, beat - 2);
        p508.DrumList = EvList;
    end;

    while v510 <= #EvList and EvList[v510].b < beat - 2 do
        v510 = v510 + 1;
    end;

    p508.DrumI = v510;

    for i = v510, #EvList do
        local v511 = EvList[i];

        if v511.b > beat + 2 then
            break;
        end;

        local v512 = v511.h and u21[v511.h];
        local v513;

        if v512 then
            local v514 = Limbs[v512];
            local v515 = origin + v511.b * spb;

            if v515 <= now then
                v514.Last = v515;
                v513 = i;
            elseif v514.Next then
                v513 = i;
            else
                local v516 = v511.v or 0.6;
                v514.Next = v515;
                v514.NV = v516;
                v513 = i;
            end;
        else
            v513 = i;
        end;
    end;
end;

local function strikeH(p517, p518, p519, p520) -- Line: 2332
    -- upvalues: Ease (copy)
    if not (p518 or p519) then
        return p520 * 0.6;
    end;

    local v521 = not (p518 and p519) and 1 or p519 - p518;
    local v522;

    if p518 then
        local v523 = p517 - p518;

        if v523 < 0.03 then
            v522 = 0;
        else
            local outCubic = Ease.outCubic;
            local v524 = (v523 - 0.03) / math.min(0.22, 0.55 * v521);
            v522 = p520 * outCubic((math.min(1, v524)));
        end;
    else
        v522 = p520;
    end;

    if p519 then
        local v525 = p519 - p517;
        local math_min_ret = math.min(0.12, 0.4 * v521);

        if v525 < math_min_ret then
            p520 = p520 * Ease.outCubic(math.max(0, v525) / math_min_ret);
        end;
    end;

    return math.min(v522, p520);
end;

local function strokeArm(p526, p527, p528, p529, p530, p531) -- Line: 2358
    -- upvalues: strikeH (copy)
    local v532 = 0.6 + 0.6 * (p529.NV or 0.6);
    p528[1] = p528[1] + 10 * strikeH(p530, p529.Last, p529.Next, v532) * p531;
    p527[1] = p527[1] + 22 * strikeH(p530 + 0.035, p529.Last, p529.Next, v532) * p531;
    p526[1] = p526[1] + 4 * strikeH(p530 + 0.07, p529.Last, p529.Next, v532) * p531;
end;

local function drummer(p533, p534, p535) -- Line: 2366
    -- upvalues: drumLimbs (copy), strokeArm (copy), strikeH (copy), Ease (copy), Curves (copy)
    drumLimbs(p533, p534);
    local E2 = p533.E;
    local now = p534.now;
    local Limbs = p533.Limbs;
    strokeArm(E2.RightShoulder, E2.RightElbow, E2.RightWrist, Limbs.RH, now, p535);
    strokeArm(E2.LeftShoulder, E2.LeftElbow, E2.LeftWrist, Limbs.LH, now, p535);
    p533.KickA = 0.24434609527920614 * strikeH(now, Limbs.RF.Last, Limbs.RF.Next, 1) * p535;

    if Limbs.LF.Last or Limbs.LF.Next then
        p533.HatA = 0.20943951023931956 * strikeH(now, Limbs.LF.Last, Limbs.LF.Next, 1) * p535;

        return;
    end;

    p533.HatA = 0.20943951023931956 * Ease.curve(Curves.Stroke, (p534.mbeat - 1) % 2 / 2) * p535;
end;

local u536 = { 46, 53, 58, 62, 65, 68, 70, 72, 74, 77, 79, 82 };

local function slideOf(p537) -- Line: 2385
    -- upvalues: u536 (copy)
    for _, v in u536 do
        local v538 = v - p537;

        if v538 >= 0 and v538 <= 6 then
            return v538 / 6;
        end;
    end;

    return p537 >= 46 and 0 or math.clamp((46 - p537) / 6, 0, 1);
end;

u7.SlideOf = slideOf;

local function familyMotion(p539, p540, p541, p542, p543, p544, p545) -- Line: 2397
    -- upvalues: drummer (copy), slideOf (copy), Ease (copy), slideMotion (copy), u337 (copy), u14 (copy), u17 (copy), valveMotion (copy), u173 (copy), u18 (copy)
    local E2 = p539.E;
    local now = p541.now;

    if p540 == "Drums" then
        drummer(p539, p541, p542);
    elseif p540 == "Trombone" then
        local v546 = slideOf(p539.OnP or 58);
        local v547, v548 = Ease.spring(p539.Slide, p539.SlideV, v546, 24, p544);
        p539.Slide = v547;
        p539.SlideV = v548;
        local v549 = p542 * math.clamp(p545 or 1, 0, 1);
        slideMotion(p539, math.clamp(p539.Slide, 0, 1) * v549);
    elseif p540 == "Piano" then
        local v550 = now - (p539.OnR or -9) + 0.04;
        local v551;

        if v550 < 0 then
            v551 = 0;
        elseif v550 < 0.04 then
            v551 = v550 / 0.04;
        else
            v551 = v550 >= 0.26 and 0 or 1 - Ease.outCubic((v550 - 0.04) / 0.22);
        end;

        local v552 = now - (p539.OnL or -9) + 0.04;
        local v553;

        if v552 < 0 then
            v553 = 0;
        elseif v552 < 0.04 then
            v553 = v552 / 0.04;
        else
            v553 = v552 >= 0.26 and 0 or 1 - Ease.outCubic((v552 - 0.04) / 0.22);
        end;

        local RightElbow = E2.RightElbow;
        RightElbow[1] = RightElbow[1] - 5 * v551 * p542;
        local RightWrist = E2.RightWrist;
        RightWrist[1] = RightWrist[1] - 3 * v551 * p542;
        local LeftElbow = E2.LeftElbow;
        LeftElbow[1] = LeftElbow[1] - 5 * v553 * p542;
        local LeftWrist = E2.LeftWrist;
        LeftWrist[1] = LeftWrist[1] - 3 * v553 * p542;
    elseif p540 == "Vibes" then
        local v554 = now - (p539.OnR or -9) + 0.04;
        local v555;

        if v554 < 0 then
            v555 = 0;
        elseif v554 < 0.04 then
            v555 = v554 / 0.04;
        else
            v555 = v554 >= 0.26 and 0 or 1 - Ease.outCubic((v554 - 0.04) / 0.22);
        end;

        local v556 = 1 - v555;
        local v557 = now - (p539.OnL or -9) + 0.04;
        local v558;

        if v557 < 0 then
            v558 = 0;
        elseif v557 < 0.04 then
            v558 = v557 / 0.04;
        else
            v558 = v557 >= 0.26 and 0 or 1 - Ease.outCubic((v557 - 0.04) / 0.22);
        end;

        local v559 = 1 - v558;
        local RightElbow = E2.RightElbow;
        RightElbow[1] = RightElbow[1] + u337[2] * v556 * p542;
        local RightWrist = E2.RightWrist;
        RightWrist[1] = RightWrist[1] + u337[1] * v556 * p542;
        local LeftElbow = E2.LeftElbow;
        LeftElbow[1] = LeftElbow[1] + u337[2] * v559 * p542;
        local LeftWrist = E2.LeftWrist;
        LeftWrist[1] = LeftWrist[1] + u337[1] * v559 * p542;
    elseif p540 == "Bass" or p540 == "Guitar" then
        local v560 = now - (p539.OnT or -9) + 0.04;
        local v561;

        if v560 < 0 then
            v561 = 0;
        elseif v560 < 0.04 then
            v561 = v560 / 0.04;
        else
            v561 = v560 >= 0.26 and 0 or 1 - Ease.outCubic((v560 - 0.04) / 0.22);
        end;

        local RightElbow = E2.RightElbow;
        RightElbow[1] = RightElbow[1] - 8 * v561 * p542;
        local RightWrist = E2.RightWrist;
        RightWrist[1] = RightWrist[1] - 3 * v561 * p542;
        local math_clamp_ret = math.clamp(((p539.OnP or 45) - 45) * 0.35, -6, 6);
        local v562, v563 = Ease.spring(p539.Fret, p539.FretV, math_clamp_ret, 18, p544);
        p539.Fret = v562;
        p539.FretV = v563;
        local LeftShoulder = E2.LeftShoulder;
        LeftShoulder[1] = LeftShoulder[1] + p539.Fret * p542;
    elseif p540 == "HandPerc" or u14[p540] and u14[p540].Stroke then
        local v564 = now - (p539.OnT or -9) + 0.04;
        local v565;

        if v564 < 0 then
            v565 = 0;
        elseif v564 < 0.04 then
            v565 = v564 / 0.04;
        else
            v565 = v564 >= 0.26 and 0 or 1 - Ease.outCubic((v564 - 0.04) / 0.22);
        end;

        local v566 = u14[p540] and u14[p540].Stroke;

        if v566 then
            for i, v in v566 do
                local v567 = E2[i];
                v567[1] = v567[1] + v[1] * v565 * p542;
                v567[2] = v567[2] + v[2] * v565 * p542;
                v567[3] = v567[3] + v[3] * v565 * p542;
            end;
        else
            local RightElbow = E2.RightElbow;
            RightElbow[1] = RightElbow[1] - 16 * v565 * p542;
            local RightWrist = E2.RightWrist;
            RightWrist[1] = RightWrist[1] - 4 * v565 * p542;
        end;
    else
        local v568 = now - (p539.OnT or -9) + 0.04;
        local v569;

        if v568 < 0 then
            v569 = 0;
        elseif v568 < 0.04 then
            v569 = v568 / 0.04;
        else
            v569 = v568 >= 0.26 and 0 or 1 - Ease.outCubic((v568 - 0.04) / 0.22);
        end;

        local math_clamp_ret = math.clamp(p545 or 1, 0, 1);
        local v570 = 1.2 * v569 * p542 * (1 - math_clamp_ret * 4 * (1 - math_clamp_ret)) ^ 2;
        local RightShoulder = E2.RightShoulder;
        RightShoulder[1] = RightShoulder[1] - v570;
        local LeftShoulder = E2.LeftShoulder;
        LeftShoulder[1] = LeftShoulder[1] - v570;

        if p539.OnP ~= p539.FingerP then
            local OnT = p539.OnT;
            p539.FingerP = p539.OnP;
            p539.FingerT = OnT;
        end;

        local v571;

        if (u17[p540] or "Right") == "Right" then
            v571 = E2.LeftElbow;
        else
            v571 = E2.RightElbow;
        end;

        local v572 = v571[1];
        local v573 = now - (p539.FingerT or -9) + 0.04;
        local v574;

        if v573 < 0 then
            v574 = 0;
        elseif v573 < 0.04 then
            v574 = v573 / 0.04;
        else
            v574 = v573 >= 0.26 and 0 or 1 - Ease.outCubic((v573 - 0.04) / 0.22);
        end;

        v571[1] = v572 - 3 * v574 * p542;

        if p540 == "Trumpet" then
            local v575, v576;

            if p542 > 0.25 then
                local v577 = (p539.OnP or 60) + 2;
                v575 = p539;

                while v577 < 54 do
                    v577 = v577 + 12;
                end;

                while v577 > 84 do
                    v577 = v577 - 12;
                end;

                v576 = u173[v577] or 0;
            else
                v575 = p539;
                v576 = 0;
            end;

            valveMotion(p539, v576, p544, p541.still and 0.5 or 1);
            p539 = v575;
        end;
    end;

    if p543.Lift ~= 1 and (u18[p540] and not p539.Mic) then
        local math_clamp_ret = math.clamp(p545 or 1, 0, 1);
        local v578 = 4 * (p543.Lift - 1) * (math.sin(p541.clock * 0.7 + p539.Seed) * 0.5 + 0.5) * p542 * (1 - math_clamp_ret * 4 * (1 - math_clamp_ret)) ^ 2;
        local RightShoulder = E2.RightShoulder;
        RightShoulder[1] = RightShoulder[1] + v578;
        local LeftShoulder = E2.LeftShoulder;
        LeftShoulder[1] = LeftShoulder[1] + v578;
    end;
end;

local function soloValues(p579, p580, p581) -- Line: 2483
    -- upvalues: u45 (copy), u34 (copy), u35 (copy), Ease (copy), Curves (copy), stateAt (copy)
    local Solo = u45.Solo;

    if not Solo or Solo.chair ~= p580 then
        return stateAt(p579.Solo, p581, Curves.SoloUp, Curves.SoloDown), stateAt(p579.Feet, p581, u34, u35), stateAt(p579.Feet, p581 - 0.08, u34, u35);
    end;

    local v582 = Solo.on ~= false;
    local v583 = v582 and 0 or 1;
    local v584 = v582 and 1 or 0;
    local v585;

    if v582 then
        v585 = u34;
    else
        v585 = u35;
    end;

    local v586;

    if v582 then
        v586 = Curves.SoloUp;
    else
        v586 = Curves.SoloDown;
    end;

    return Ease.toward(v586, Solo.t, v583, v584), Ease.toward(v585, Solo.t, v583, v584), Ease.toward(v585, Solo.t - 0.08, v583, v584);
end;

local function ackValue(p587, p588, p589) -- Line: 2497
    -- upvalues: u47 (ref), Ease (copy), Curves (copy)
    local v590 = u47;

    if not v590 or (p587.Preview or v590.Chair ~= nil and v590.Chair ~= p588) then
        return 0;
    end;

    local v591 = p589 - v590.Start - p587.BowOffset;

    if p589 < v590.Until then
        return Ease.curve(Curves.OvationIn, v591);
    end;

    return Ease.curve(Curves.OvationIn, v590.Until - v590.Start - p587.BowOffset) * (1 - Ease.curve(Curves.Release, p589 - v590.Until));
end;

local function liftArc(p592) -- Line: 2510
    return (p592 <= 0 or p592 >= 1) and 0 or math.sin(3.141592653589793 * p592);
end;

local function poseLegs(p593, p594, p595, p596, p597, p598, p599) -- Line: 2516
    -- upvalues: MicStage (copy), Rig (copy), CFrame_Angles (copy), math_rad (copy), Ease (copy), Curves (copy), CFrame_identity (copy), u24 (copy), u22 (copy), u25 (copy), u23 (copy)
    local Joints = p593.Rig.Joints;
    local LegR = p593.LegR;
    local LegL = p593.LegL;
    local Root = Joints.Root;

    if p593.Mic and (LegR and (LegL and Root)) then
        local MicPose = p593.MicPose;
        MicStage.Fit(MicPose, LegR.DMax);
        local P = MicPose.P;
        local Vector3_new_ret = Vector3.new(0, p593.Ground, 0);
        local v600 = Rig.toLocal(Root, CFrame.new(P[1], P[2] - p593.Ground, P[3]) * CFrame_Angles(math_rad(P[4]), math_rad(P[5]), (math_rad(P[6]))));
        Rig.setRaw(Root, v600);
        local v601 = Rig.lowerTorso(LegR, v600);
        local v602, v603 = Rig.footTarget(LegR, MicPose.RF, 1);
        local v604, v605 = Rig.footTarget(LegL, MicPose.LF, 1);
        local v606, v607, v608, v609 = Rig.solveLeg(LegR, v601, v602 - Vector3_new_ret, v603);
        local v610, v611, v612, v613 = Rig.solveLeg(LegL, v601, v604 - Vector3_new_ret, v605);
        Rig.setRaw(LegR.Hip, v606);
        Rig.setRaw(LegR.Knee, v607);
        Rig.setRaw(LegR.Ankle, Rig.heelTurn(LegR, v608, (math_rad(MicPose.TapR))));
        Rig.setRaw(LegL.Hip, v610);
        Rig.setRaw(LegL.Knee, v611);
        Rig.setRaw(LegL.Ankle, Rig.heelTurn(LegL, v612, (math_rad(MicPose.TapL))));
        local stats = p594.stats;
        stats.Joints = stats.Joints + 7;
        p593.LegsStatic = false;
        local Plant = p593.Plant;
        local v614;

        if MicPose.RF[5] == 1 then
            v614 = MicPose.TapR == 0;
        else
            v614 = false;
        end;

        local v615;

        if MicPose.LF[5] == 1 then
            v615 = MicPose.TapL == 0;
        else
            v615 = false;
        end;

        p593.Plant.R = v614;
        Plant.L = v615;
        local Clamp = p593.Clamp;
        p593.Clamp.R = v609;
        Clamp.L = v613;

        return;
    end;

    local v616 = 0;

    if p593.Family == "Drums" then
        v616 = p593.KickA or 0;
    elseif p599 > 0.001 then
        v616 = 0.22689280275926285 * Ease.curve(Curves.Stroke, p594.beatPhase) * p599;
    end;

    local v617 = p593.Family == "Drums" and (p593.HatA or 0) or 0;
    local v618;

    if p598 then
        v618 = (math.abs(p595) > 0.0005 or p596 > 0.0005) and true or p597 > 0.0005;
    else
        v618 = p598;
    end;

    if p593.Seated and (not v618 and p593.Ground == 0) then
        local v619;

        if v616 == 0 then
            v619 = v617 == 0;
        else
            v619 = false;
        end;

        if p593.Player or not (p593.LegsStatic and v619) then
            if Root then
                Rig.set(Root, CFrame_identity);
            end;

            for _, v in u24 do
                if Joints[v] then
                    Rig.set(Joints[v], u22);
                end;
            end;

            for _, v in u25 do
                if Joints[v] then
                    Rig.set(Joints[v], u23);
                end;
            end;

            if LegR then
                Rig.setRaw(LegR.Ankle, Rig.heelTurn(LegR, CFrame_identity, v616));
            end;

            if LegL then
                Rig.setRaw(LegL.Ankle, Rig.heelTurn(LegL, CFrame_identity, v617));
            end;

            local stats = p594.stats;
            stats.Joints = stats.Joints + 7;
            p593.LegsStatic = v619;
        end;

        local Plant = p593.Plant;
        p593.Plant.R = v616 == 0;
        Plant.L = v617 == 0;
        local Clamp = p593.Clamp;
        p593.Clamp.R = false;
        Clamp.L = false;

        return;
    end;

    if not (LegR and (LegL and Root)) then
        return;
    end;

    p593.LegsStatic = false;
    local v620 = not p598 and 0 or math.max(0, p595);
    local v621;

    if p593.Seated then
        v621 = (p593.StandOff or Vector3.new(0, 0, 0)) * v620;
    else
        local v622 = p594.still and 0 or Ease.shift(p594.mbeat, 8, 0.2);
        v621 = Vector3.new(0.05 * v622, -0.06, 0);
    end;

    local v623 = Rig.toLocal(Root, CFrame.new(v621));
    Rig.setRaw(Root, v623);
    local v624 = Rig.lowerTorso(LegR, v623);
    local v625 = p593.StandDrop <= 0 and 0 or p593.StandDrop * Ease.clamp01(v620 / 0.4);
    local AnkleR = p593.AnkleR;
    local v626 = (p597 <= 0 or p597 >= 1) and 0 or math.sin(3.141592653589793 * p597);
    local v627 = AnkleR + Vector3.new(0, 0.1 * v626 - v625, 0.35 * p597);
    local AnkleL = p593.AnkleL;
    local v628 = (p596 <= 0 or p596 >= 1) and 0 or math.sin(3.141592653589793 * p596);
    local v629 = AnkleL + Vector3.new(0, 0.1 * v628 - v625, 0.35 * p596);
    local v630, v631, v632, v633 = Rig.solveLeg(LegR, v624, v627, p593.FootRotR);
    local v634, v635, v636, v637 = Rig.solveLeg(LegL, v624, v629, p593.FootRotL);
    Rig.setRaw(LegR.Hip, v630);
    Rig.setRaw(LegR.Knee, v631);
    Rig.setRaw(LegR.Ankle, Rig.heelTurn(LegR, v632, v616));
    Rig.setRaw(LegL.Hip, v634);
    Rig.setRaw(LegL.Knee, v635);
    Rig.setRaw(LegL.Ankle, Rig.heelTurn(LegL, v636, v617));
    local stats = p594.stats;
    stats.Joints = stats.Joints + 7;
    local v638 = (p593.StandDrop == 0 or v620 <= 0) and true or v620 >= 0.4;
    local v639;

    if p597 <= 0 or p597 >= 1 then
        if v616 == 0 then
            v639 = v638;
        else
            v639 = false;
        end;
    else
        v639 = false;
    end;

    p593.Plant.R = v639;

    if p596 <= 0 or p596 >= 1 then
        if v617 ~= 0 then
            v638 = false;
        end;
    else
        v638 = false;
    end;

    p593.Plant.L = v638;
    local Clamp = p593.Clamp;
    p593.Clamp.R = v633;
    Clamp.L = v637;
end;

local function glanceYaw(p640, p641) -- Line: 2624
    -- upvalues: markerOf (copy), u39 (copy)
    local Root = p640.Rig.Joints.Root;

    if Root then
        Root = Root.Part0;
    end;

    local v642 = markerOf(p641);

    if v642 then
        v642 = v642:FindFirstChild("Head");
    end;

    local v643;

    if v642 and v642:IsA("Attachment") then
        v643 = v642.WorldPosition;
    else
        v643 = nil;
    end;

    if not v643 then
        v643 = u39[p641];

        if v643 then
            v643 = v643.Model:FindFirstChild("Head");
        end;

        if v643 then
            v643 = v643.Position;
        end;
    end;

    if not (Root and v643) then
        return 0;
    end;

    local v644 = Root.CFrame:PointToObjectSpace(v643);
    local math_atan2_ret = math.atan2(-v644.X, -v644.Z);
    local math_deg_ret = math.deg(math_atan2_ret);

    return math.abs(math_deg_ret) > 100 and (v644.X > 0.3 and -50 or 50) or math.clamp(math_deg_ret, -60, 60);
end;

local function oops(p645, p646) -- Line: 2647
    if not p645.OopsT or p646 - p645.OopsT > 0.9 then
        p645.OopsT = p646;
    end;
end;

local u647 = {
    Chart = nil,
    Done = 0,
    Soft = {}
};

local function entranceLayer(p648, p649, p650, p651) -- Line: 2708
    -- upvalues: Ease (copy), Curves (copy), u17 (copy)
    local E2 = p648.E;
    local v652 = Ease.curve(Curves.Entrance, p650);
    local v653 = (p650 <= 0.5 or p650 >= 1.3) and 0 or math.sin(3.141592653589793 * (p650 - 0.5) / 0.8);

    if p651 then
        local Neck = E2.Neck;
        Neck[1] = Neck[1] - v653 * 6;

        return;
    end;

    local v654 = (u17[p648.Family] or "Right") == "Right" and "Left" or "Right";
    local v655 = v654 == "Right" and 1 or -1;
    local v656 = E2[v654 .. "Shoulder"];
    local v657 = E2[v654 .. "Elbow"];

    if p649 == "HatTip" then
        v656[1] = v656[1] + 125 * v652;
        v656[3] = v656[3] + v655 * 10 * v652;
        v657[1] = v657[1] + 95 * v652;
        local Neck = E2.Neck;
        Neck[1] = Neck[1] - v653 * 8;

        return;
    end;

    if p649 == "Wave" then
        v656[1] = v656[1] + 40 * v652;
        v656[3] = v656[3] + v655 * 95 * v652;
        v657[1] = v657[1] + 70 * v652;
        v656[2] = v656[2] + v655 * 18 * math.sin(15.707963267948966 * p650) * Ease.clamp01((p650 - 0.45) / 0.15) * v652;
        local Neck = E2.Neck;
        Neck[1] = Neck[1] + 3 * v652;

        return;
    end;

    if p649 == "Point" then
        v656[1] = v656[1] + 105 * v652;
        v656[3] = v656[3] + v655 * (p648.Family == "Trombone" and 50 or 20) * v652;
        v657[1] = v657[1] - 0.8 * v657[1] * v652;
        local Neck = E2.Neck;
        Neck[1] = Neck[1] + 4 * v652;
        local Waist = E2.Waist;
        Waist[2] = Waist[2] - v655 * 8 * v652;

        return;
    end;

    if p649 == "Bow" then
        local Waist = E2.Waist;
        Waist[1] = Waist[1] + 0.7 * Ease.curve(Curves.Bow, p650);
        local Neck = E2.Neck;
        Neck[1] = Neck[1] + 0.7 * Ease.curve(Curves.BowNeck, p650 - 0.09);

        return;
    end;

    if p649 ~= "Flourish" then
        if p649 == "Spin" then
            local Waist = E2.Waist;
            Waist[2] = Waist[2] + v655 * Ease.curve(Curves.Twist, p650);
            v656[1] = v656[1] + 20 * v652;
            v656[3] = v656[3] + v655 * 70 * v652;
            v657[1] = v657[1] + 30 * v652;
            local Neck = E2.Neck;
            Neck[2] = Neck[2] - v655 * 0.3 * Ease.curve(Curves.Twist, p650 - 0.09);
        end;

        return;
    end;

    local RightShoulder = E2.RightShoulder;
    RightShoulder[1] = RightShoulder[1] + 30 * v652;
    local LeftShoulder = E2.LeftShoulder;
    LeftShoulder[1] = LeftShoulder[1] + 30 * v652;
    local RightElbow = E2.RightElbow;
    RightElbow[1] = RightElbow[1] - 10 * v652;
    local LeftElbow = E2.LeftElbow;
    LeftElbow[1] = LeftElbow[1] - 10 * v652;
    local Neck = E2.Neck;
    Neck[1] = Neck[1] + 8 * v652;
    local Waist = E2.Waist;
    Waist[1] = Waist[1] + 4 * v652;
end;

local u658 = Ease.length(Curves.Entrance);

local function upAt(p659, p660, p661, p662) -- Line: 2763
    -- upvalues: u45 (copy), Ease (copy), Curves (copy), stateAt (copy)
    local Raise = u45.Raise;

    if not (Raise and (Raise.chair == p660 or Raise.chair == "*")) then
        return stateAt(p659.Up, p661 - p662, Curves.Raise, Curves.Lower);
    end;

    if Raise.lower then
        return Ease.toward(Curves.Lower, Raise.t - p662, 1, 0);
    end;

    return Ease.curve(Curves.Raise, Raise.t - p662);
end;

local function poseMusicianR15(p663, p664, p665, p666) -- Line: 2775
    -- upvalues: u14 (copy), u43 (copy), Progression (copy), u462 (copy), phrase (copy), Curves (copy), stateAt (copy), u18 (copy), u34 (copy), u35 (copy), Ease (copy), u19 (copy), upAt (copy), u20 (copy), u8 (copy), holdBlend (copy), u17 (copy), u45 (copy), MicStage (copy), familyMotion (copy), valveMotion (copy), slideMotion (copy), soloValues (copy), u49 (ref), u38 (copy), ackValue (copy), glanceYaw (copy), entranceLayer (copy), u658 (copy), u336 (copy), Rig (copy), eul (copy), poseLegs (copy)
    local Joints = p663.Rig.Joints;
    local clock = p665.clock;
    local v667 = p663.Family or "HandPerc";
    local v668 = u14[v667];
    local still = p665.still;
    local v669 = p663.Force or u43[p664];
    local Anim2 = p663.Anim;

    if not Anim2 then
        if p663.Player then
            local Player = p663.Player;

            if Player then
                Player = Player:GetAttribute("JBS_Personality");
            end;

            if Player then
                Player = Progression.CosmeticById[Player];
            end;

            if Player and (Player.Kind == "Personality" and Player.Anim) then
                Anim2 = Player.Anim;
            else
                Anim2 = u462;
            end;
        else
            Anim2 = u462;
        end;
    end;

    local v670 = p663.Player and p663.Player:GetAttribute("JBS_Personality");

    if v669 and (v669.style and Progression.CosmeticById[v669.style]) then
        v670 = v669.style;
        Anim2 = Progression.CosmeticById[v669.style].Anim or Anim2;
    end;

    local v671, v672 = phrase(p663, p664, p665);

    if v671 ~= p663.Up.On and clock - p663.Up.T0 > 0.3 then
        local Up = p663.Up;
        local Raise = Curves.Raise;
        local Lower = Curves.Lower;

        if Up.On ~= v671 then
            local v673 = stateAt(Up, clock, Raise, Lower);
            local T0 = Up.T0;
            local From = Up.From;
            Up.POn = Up.On;
            Up.PT0 = T0;
            Up.PFrom = From;
            Up.On = v671;
            Up.T0 = clock;
            Up.From = v673;
        end;
    end;

    local v674 = u18[v667] == true;
    local v675 = v674 and p663.Seated and p663.StandOff ~= nil;
    local v676;

    if p665.featured[p664] == true then
        v676 = true;
    elseif v669 == nil then
        v676 = false;
    else
        v676 = v669.solo == true;
    end;

    if v676 ~= p663.Solo.On then
        local Solo = p663.Solo;
        local SoloUp = Curves.SoloUp;
        local SoloDown = Curves.SoloDown;

        if Solo.On ~= v676 then
            local v677 = stateAt(Solo, clock, SoloUp, SoloDown);
            local T0 = Solo.T0;
            local From = Solo.From;
            Solo.POn = Solo.On;
            Solo.PT0 = T0;
            Solo.PFrom = From;
            Solo.On = v676;
            Solo.T0 = clock;
            Solo.From = v677;
        end;

        if v675 then
            local Feet = p663.Feet;
            local v678 = u34;
            local v679 = u35;

            if Feet.On ~= v676 then
                local v680 = stateAt(Feet, clock, v678, v679);
                local T0 = Feet.T0;
                local From = Feet.From;
                Feet.POn = Feet.On;
                Feet.PT0 = T0;
                Feet.PFrom = From;
                Feet.On = v676;
                Feet.T0 = clock;
                Feet.From = v680;
            end;
        end;
    end;

    local v681;

    if v669 == nil then
        v681 = false;
    else
        v681 = v669.sound == true;
    end;

    p663.FIn = Ease.fade(p663.FIn, 1, 10, p666);
    p663.FSound = Ease.fade(p663.FSound, v672 and (still and 0.5 or 1) or 0, v672 and 12 or 5, p666);
    p663.FGroove = Ease.fade(p663.FGroove, (p665.grooving or v681) and not still and 1 or 0, 3, p666);
    p663.FSpot = Ease.fade(p663.FSpot, p664 == p665.soloist and not still and 1 or 0, 2.5, p666);
    local E2 = p663.E;
    local Rest = v668.Rest;
    local Play = v668.Play;
    local v682 = p663.FamFrom and u14[p663.FamFrom];
    local v683;

    if v682 then
        v683 = Ease.inOutCubic(Ease.seg(clock, p663.FamT0, p663.FamT0 + 0.5));

        if v683 >= 1 then
            p663.FamFrom = nil;
            v682 = nil;
        end;
    else
        v683 = 1;
    end;

    local Arc = v668.Arc;
    local v684;

    if Arc then
        v684 = math.clamp((clock - p663.Up.T0) / 0.1, 0, 1);

        if not p663.Up.On then
            v684 = 1 - v684;
        end;
    else
        v684 = 0;
    end;

    for _, v in u19 do
        local v685 = upAt(p663, p664, clock, u20[v]);
        local v686 = Rest[v] or u8;
        local v687 = Play[v] or u8;
        local v688 = E2[v];
        local v689 = v686[1] + (v687[1] - v686[1]) * v685;
        local v690 = v686[2] + (v687[2] - v686[2]) * v685;
        local v691 = v686[3] + (v687[3] - v686[3]) * v685;
        local v692;

        if Arc then
            v692 = Arc.Up[v];
        else
            v692 = Arc;
        end;

        local v693;

        if Arc then
            v693 = Arc.Down[v];
        else
            v693 = Arc;
        end;

        local v694;

        if v692 or v693 then
            local W = Arc.W;
            v694 = v;
            local v695 = 2;

            while v695 < #W and W[v695] < v685 do
                v695 = v695 + 1;
            end;

            local math_clamp_ret = math.clamp((v685 - W[v695 - 1]) / (W[v695] - W[v695 - 1]), 0, 1);

            for i = 1, 2 do
                local v696;

                if i == 1 then
                    v696 = v692;
                else
                    v696 = v693;
                end;

                local v697;

                if i == 1 then
                    v697 = v684;
                else
                    v697 = 1 - v684;
                end;

                local v698;

                if v696 and v697 > 0 then
                    local v699 = v696[1];
                    local v700 = v696[2];
                    local v701 = v696[3];

                    if v699 then
                        v689 = v689 + v697 * (v699[v695 - 1] + (v699[v695] - v699[v695 - 1]) * math_clamp_ret);
                    end;

                    if v700 then
                        v690 = v690 + v697 * (v700[v695 - 1] + (v700[v695] - v700[v695 - 1]) * math_clamp_ret);
                    end;

                    if v701 then
                        v691 = v691 + v697 * (v701[v695 - 1] + (v701[v695] - v701[v695 - 1]) * math_clamp_ret);
                        v698 = i;
                    else
                        v698 = i;
                    end;
                else
                    v698 = i;
                end;
            end;
        else
            v694 = v;
        end;

        if v682 then
            local v702 = v682.Rest[v694] or u8;
            local v703 = v682.Play[v694] or u8;
            local v704 = v702[1] + (v703[1] - v702[1]) * v685;
            local v705 = v702[2] + (v703[2] - v702[2]) * v685;
            local v706 = v702[3] + (v703[3] - v702[3]) * v685;
            v689 = v704 + (v689 - v704) * v683;
            v690 = v705 + (v690 - v705) * v683;
            v691 = v706 + (v691 - v706) * v683;
        end;

        v688[1] = v689;
        v688[2] = v690;
        v688[3] = v691;
    end;

    holdBlend(p663, upAt(p663, p664, clock, u20[(u17[v667] or "Right") .. "Wrist"]));
    local Waist = E2.Waist;
    local Neck = E2.Neck;
    local RightShoulder = E2.RightShoulder;
    local LeftShoulder = E2.LeftShoulder;
    local RightElbow = E2.RightElbow;
    local LeftElbow = E2.LeftElbow;
    local v707 = upAt(p663, p664, clock, 0);
    local v708 = Ease.clamp01(v707);
    local math_abs_ret = math.abs(v707);
    local math_abs_ret2 = math.abs(1 - v707);
    local math_min_ret = math.min(math_abs_ret, math_abs_ret2, 0.5);
    local v709 = (1 - math_min_ret * 4 * (1 - math_min_ret)) ^ 2;
    local mspb = p665.mspb;
    local beatPhase = p665.beatPhase;
    local FGroove = p663.FGroove;

    if FGroove > 0.001 then
        local v710 = p665.noBob and 0 or Anim2.Head * FGroove;
        local v711 = p665.noBob and 0 or FGroove * Anim2.Bob;
        local mbeat = p665.mbeat;
        local meter = p665.meter;
        Waist[1] = Waist[1] - 1.6 * Ease.pulse(beatPhase) * Ease.beatAccent(mbeat, meter) * v711;
        local v712 = mbeat - 0.07 / mspb;
        local v713 = Neck[1];
        local v714 = 3 * Ease.pulse(v712) * Ease.beatAccent(v712, meter);
        local v715;

        if v674 then
            v715 = 1 - v708;
        else
            v715 = 0.5 + 0.5 * v708;
        end;

        Neck[1] = v713 - v714 * v715 * v710;

        if v674 then
            Waist[1] = Waist[1] - 0.8 * Ease.pulse(v712) * Ease.beatAccent(v712, meter) * v708 * v710;
        end;

        local v716 = mbeat - 0.06 / mspb;
        local v717 = Ease.pulse(v716) * Ease.beatAccent(v716, meter) * v711 * v709;
        RightShoulder[1] = RightShoulder[1] - 0.8 * v717;
        LeftShoulder[1] = LeftShoulder[1] - 0.8 * v717;
        local v718 = mbeat - 0.12 / mspb;
        local v719 = Ease.pulse(v718) * Ease.beatAccent(v718, meter) * v711 * v709;
        RightElbow[1] = RightElbow[1] + 1.2 * v719;
        LeftElbow[1] = LeftElbow[1] + 1.2 * v719;

        if Anim2.Jitter > 0 and not p665.noBob then
            Neck[1] = Neck[1] - 2.5 * Anim2.Jitter * Ease.pulse(2 * beatPhase - 0.14 / mspb) * FGroove * (not v674 and 1 or 1 - v708);
        end;

        if Anim2.Flair > 0 and not p663.Mic then
            Waist[3] = Waist[3] + 3 * Anim2.Flair * math.sin(beatPhase * 2 * 3.141592653589793) * FGroove;
        end;

        if Anim2.Sway > 1 and (p664 ~= p665.soloist and not p663.Mic) then
            Waist[2] = Waist[2] + math.sin(clock * 1.1 + p663.Seed) * 2.5 * (Anim2.Sway - 1) * FGroove;
        end;

        if (Anim2.Twist or 0) ~= 0 and not p663.Mic then
            Waist[2] = Waist[2] + math.sin(clock * 0.75 + p663.Seed) * Anim2.Twist * FGroove;
        end;

        if (Anim2.Tilt or 0) ~= 0 then
            Neck[3] = Neck[3] + Anim2.Tilt * FGroove * (not v674 and 1 or 1 - v708);
        end;
    end;

    if not still then
        local v720 = 1 - v708;
        Waist[1] = Waist[1] + math.sin(clock * 1.7 + p663.Seed) * 1.2 * v720;
        local v721 = math.sin(clock * 1.7 + p663.Seed - 0.3) * v720;
        RightShoulder[3] = RightShoulder[3] + 0.5 * v721;
        LeftShoulder[3] = LeftShoulder[3] - 0.5 * v721;
    end;

    Waist[1] = Waist[1] - math.deg(Anim2.Lean);

    if p663.Mic then
        if v672 then
            if p663.OnT == nil or p665.now - p663.OnT <= 0.6 then
                v672 = false;
            else
                v672 = p663.EvList ~= nil;
            end;
        end;

        p663.HeldW = Ease.fade(p663.HeldW, v672 and 1 or 0, 6, p666);
        local MicC = p663.MicC;
        local meter = p665.meter;
        local Seed = p663.Seed;
        MicC.b = u45.MicBeat or p665.mbeat;
        MicC.meter = meter;
        MicC.clock = clock;
        MicC.seed = Seed;
        MicC.g = FGroove;
        local FSound = p663.FSound;
        local FSpot = p663.FSpot;
        local HeldW = p663.HeldW;
        MicC.up = v708;
        MicC.snd = FSound;
        MicC.spot = FSpot;
        MicC.held = HeldW;
        MicC.still = still;
        local Waist2 = MicStage.Step(v670, MicC, p663.MicPose).Waist;
        Waist[1] = Waist[1] + Waist2[1];
        Waist[2] = Waist[2] + Waist2[2];
        Waist[3] = Waist[3] + Waist2[3];
    end;

    if p663.Up.On then
        local v722 = clock - p663.Up.T0;

        if v722 >= 0 and v722 < 0.32 then
            local math_sin_ret = math.sin(3.141592653589793 * v722 / 0.32);
            Waist[1] = Waist[1] + math_sin_ret * 2.5;
            Neck[1] = Neck[1] + math_sin_ret * 2;
        end;
    end;

    if p663.FSound > 0.001 then
        familyMotion(p663, v667, p665, p663.FSound, Anim2, p666, v708);
    else
        p663.KickA = 0;
        p663.HatA = 0;
        valveMotion(p663, 0, p666);
        slideMotion(p663, 0);
    end;

    local v723, v724, v725 = soloValues(p663, p664, clock);

    if v675 then
        local v726 = Ease.clamp01(v723);
        Waist[1] = Waist[1] + (math.max(v724, v725) * -12 * (1 - v723) - math.sin(3.141592653589793 * v726) * 8);
        RightShoulder[1] = RightShoulder[1] + 6 * v723 * v709;
        LeftShoulder[1] = LeftShoulder[1] + 6 * v723 * v709;
        Neck[1] = Neck[1] + 2 * v723;
    elseif not p663.Mic then
        Waist[1] = Waist[1] - 5 * v723;
        Neck[1] = Neck[1] - 4 * v723;
        RightShoulder[1] = RightShoulder[1] + 2 * v723 * v709;
        LeftShoulder[1] = LeftShoulder[1] + 2 * v723 * v709;
    end;

    if p663.FSpot > 0.001 and not p663.Mic then
        Waist[2] = Waist[2] + math.sin(clock * 1.3 + p663.Seed) * 6 * Anim2.Sway * p663.FSpot;

        if v674 then
            Neck[2] = Neck[2] + math.sin(clock * 0.9 + p663.Seed) * 5 * p663.FSpot;
        end;
    end;

    local Bow = u45.Bow;
    local v727 = not (p663.Seated or p663.Mic) and (v667 == "Bass" and true or p663.Prop ~= nil);

    if not (Bow or (not u49 or p663.Preview)) then
        local v728 = u49 + p663.BowOffset;

        if v674 and p663.Up.On then
            v728 = (1 / 0);
        elseif v674 then
            v728 = math.max(v728, p663.Up.T0 + u38);
        end;

        if v728 < (1 / 0) then
            Bow = clock - v728;
        else
            Bow = nil;
        end;
    end;

    if Bow and (Bow > -0.05 and Bow < 1.8) then
        local v729 = (p663.Seated or p663.Mic) and p663.Prop ~= nil;
        local v730;

        if p663.Grip == nil then
            v730 = false;
        else
            v730 = p663.Grip.Lap;
        end;

        local v731;

        if v729 then
            v731 = p663.Mic and v667 ~= "Trombone" and 0.6 or 0.4;
        else
            v731 = p663.Seated and 0.75 or 1;
        end;

        local v732 = (v730 and 0 or (v727 and 0.1 or v731)) * Ease.curve(Curves.Bow, Bow);
        Waist[1] = Waist[1] + v732;
        Neck[1] = Neck[1] + v731 * Ease.curve(Curves.BowNeck, Bow - 0.09);

        if v729 or v727 then
            RightShoulder[1] = RightShoulder[1] - 0.8 * v732;
            LeftShoulder[1] = LeftShoulder[1] - 0.8 * v732;
        end;

        if p663.Mic then
            local P = p663.MicPose.P;
            P[3] = P[3] - 0.0067 * v732;
        end;
    end;

    local v733 = ackValue(p663, p664, clock);

    if v733 ~= 0 then
        local v734;

        if p663.Grip == nil then
            v734 = false;
        else
            v734 = p663.Grip.Lap;
        end;

        Waist[1] = Waist[1] + v733 * (1 - v708) * (v734 and 0 or (v727 and 0.1 or (p663.Mic and 0.5 or 1)));
        Neck[1] = Neck[1] + (v727 and 0.6 or 0.3) * v733 * (1 - v708);
    end;

    local v735 = p665.mate[p664];
    p663.FGlance = Ease.fade(p663.FGlance, v735 and not still and (p664 == p665.soloist and (p665.turnEdge < 0.8 and 0.6 or 0) or 0.8) or 0, 4, p666);

    if p663.FGlance > 0.002 then
        if v735 then
            p663.GlanceYaw = glanceYaw(p663, v735);
        end;

        local v736 = (p663.GlanceYaw or 0) * p663.FGlance * (1 - 0.45 * v708);
        local v737 = not v674 and 1 or 0.65 - 0.5 * v708;
        Neck[2] = Neck[2] + v736 * v737;
        Waist[2] = Waist[2] + v736 * (1 - v737);
    end;

    local Oops = u45.Oops;
    local v738;

    if Oops and Oops.chair == p664 then
        v738 = Oops.t;
    elseif p663.OopsT then
        v738 = clock - p663.OopsT;
    else
        v738 = nil;
    end;

    if v738 and (v738 > 0.8 and not Oops) then
        p663.OopsT = nil;
    elseif v738 and v738 >= 0 then
        local v739 = Ease.curve(Curves.Oops, v738);
        Neck[1] = Neck[1] - 6 * v739 * (1 - 0.7 * v708);
        Waist[1] = Waist[1] + 2.5 * v739;

        if not still then
            local v740 = math.sin(v738 * 2 * 3.141592653589793 * 6) * v739;
            local v741 = not v674 and 0 or v708;
            Neck[2] = Neck[2] + 7 * v740 * (1 - v741);
            Waist[2] = Waist[2] + 2.5 * v740 * v741;
        end;
    end;

    local Entrance = u45.Entrance;

    if Entrance and Entrance.chair == p664 then
        entranceLayer(p663, Entrance.anim, Entrance.t, still);
    elseif p663.EntranceT then
        local v742 = clock - p663.EntranceT;

        if u658 < v742 then
            p663.EntranceT = nil;
        elseif v742 >= 0 then
            entranceLayer(p663, p663.EntranceAnim, v742, still);
        end;
    end;

    local v743 = Waist[1];

    if p663.S1 == nil then
        p663.S1 = v743;
        p663.S2 = v743;
        p663.S3 = v743;
    end;

    local v744, v745 = Ease.spring(p663.S1, p663.V1, v743, 16, p666);
    p663.S1 = v744;
    p663.V1 = v745;
    local v746, v747 = Ease.spring(p663.S2, p663.V2, p663.S1, 16, p666);
    p663.S2 = v746;
    p663.V2 = v747;
    local v748, v749 = Ease.spring(p663.S3, p663.V3, v743, 13, p666);
    p663.S3 = v748;
    p663.V3 = v749;
    local v750 = 0.4 * (v743 - p663.S1) * v709;
    local v751 = -0.3 * (p663.S1 - p663.S2) * v709;
    RightShoulder[1] = RightShoulder[1] + v750;
    LeftShoulder[1] = LeftShoulder[1] + v750;
    RightElbow[1] = RightElbow[1] + v751;
    LeftElbow[1] = LeftElbow[1] + v751;
    Neck[1] = Neck[1] - 0.45 * (v743 - p663.S3);
    local FIn = p663.FIn;

    for _, v in u336 do
        local v752 = E2[v];

        if v752 then
            v752[1] = math.clamp(v752[1], -10, 10);
            v752[3] = math.clamp(v752[3], -10, 10);
        end;
    end;

    for _, v in u19 do
        local v753 = Joints[v];

        if v753 then
            Rig.set(v753, eul(E2[v], FIn));
        end;
    end;

    local stats = p665.stats;
    stats.Joints = stats.Joints + #u19;
    poseLegs(p663, p665, v723, v724, v725, v675, FGroove);
end;

local u754 = { "Right", "Left" };

local function poseMusicianR6(p755, p756, p757, p758) -- Line: 3130
    -- upvalues: u14 (copy), phrase (copy), Curves (copy), stateAt (copy), u43 (copy), Ease (copy), u17 (copy), u754 (copy), upAt (copy), u20 (copy), holdBlend (copy), u8 (copy), Rig (copy), u26 (copy), u18 (copy), u45 (copy), u49 (ref), ackValue (copy), glanceYaw (copy), u658 (copy), CFrame_Angles (copy), math_rad (copy), u24 (copy)
    local Joints = p755.Rig.Joints;
    local clock = p757.clock;
    local v759 = u14[p755.Family or "HandPerc"];
    local v760 = phrase(p755, p756, p757);

    if v760 ~= p755.Up.On and clock - p755.Up.T0 > 0.3 then
        local Up = p755.Up;
        local Raise = Curves.Raise;
        local Lower = Curves.Lower;

        if Up.On ~= v760 then
            local v761 = stateAt(Up, clock, Raise, Lower);
            local T0 = Up.T0;
            local From = Up.From;
            Up.POn = Up.On;
            Up.PT0 = T0;
            Up.PFrom = From;
            Up.On = v760;
            Up.T0 = clock;
            Up.From = v761;
        end;
    end;

    local v762 = p755.Force or u43[p756];
    p755.FIn = Ease.fade(p755.FIn, 1, 10, p758);
    p755.FGroove = Ease.fade(p755.FGroove, (p757.grooving or v762 and v762.sound) and not p757.still and 1 or 0, 3, p758);
    local FIn = p755.FIn;
    local v763 = u17[p755.Family or "HandPerc"] or "Right";

    for _, v in u754 do
        local v764 = v .. "Shoulder";
        local v765 = Joints[v764];

        if v765 then
            local v766 = upAt(p755, p756, clock, u20[v764]);

            if v == v763 then
                holdBlend(p755, v766);
            end;

            local v767 = v759.Rest[v764] or u8;
            local v768 = v759.Play[v764] or u8;
            local v769 = v767[1] + (v759.Rest[v .. "Elbow"] or u8)[1] / 2;
            local v770 = v767[3] - 0.4 * v767[2];
            Rig.set(v765, u26.arm(v, (v769 + (v768[1] + (v759.Play[v .. "Elbow"] or u8)[1] / 2 - v769) * v766) * FIn, (v770 + (v768[3] - 0.4 * v768[2] - v770) * v766) * FIn));
        end;
    end;

    if Joints.Neck then
        local v771 = upAt(p755, p756, clock, 0.09);
        local v772 = v759.Rest.Neck or u8;
        local v773 = v759.Play.Neck or u8;
        local v774 = v772[1] + (v773[1] - v772[1]) * v771 - 3 * Ease.pulse(p757.beatPhase - 0.07 / p757.mspb) * Ease.beatAccent(p757.mbeat - 0.07 / p757.mspb, p757.meter) * p755.FGroove * (not u18[p755.Family] and 1 or 1 - Ease.clamp01(v771));
        local Bow = u45.Bow;

        if not Bow then
            if u49 then
                Bow = clock - u49 - p755.BowOffset;
            else
                Bow = nil;
            end;
        end;

        if Bow and (Bow > -0.05 and Bow < 1.8) then
            v774 = v774 + 0.6 * Ease.curve(Curves.Bow, Bow - 0.09);
        end;

        local v775 = v774 + 0.6 * ackValue(p755, p756, clock);
        local v776 = v772[2] + (v773[2] - v772[2]) * v771;
        local v777 = p757.mate[p756];
        p755.FGlance = Ease.fade(p755.FGlance, v777 and (not p757.still and p756 ~= p757.soloist) and 0.8 or 0, 4, p758);

        if v777 and p755.FGlance > 0.002 then
            v776 = v776 + 0.6 * glanceYaw(p755, v777) * p755.FGlance;
        end;

        if p755.OopsT then
            local v778 = clock - p755.OopsT;

            if v778 > 0.8 then
                p755.OopsT = nil;
            elseif v778 >= 0 then
                v775 = v775 - 6 * Ease.curve(Curves.Oops, v778);
            end;
        end;

        if p755.EntranceT then
            local v779 = clock - p755.EntranceT;

            if u658 < v779 then
                p755.EntranceT = nil;
            elseif v779 > 0.5 and v779 < 1.3 then
                v775 = v775 - math.sin(3.141592653589793 * (v779 - 0.5) / 0.8) * 8;
            end;
        end;

        Rig.set(Joints.Neck, CFrame_Angles(math_rad(v775 * FIn), math_rad(v776 * FIn), 0));
    end;

    if p755.Seated then
        if Joints.Root then
            Rig.set(Joints.Root, u26.Lift);
        end;

        for _, v in u24 do
            if Joints[v] then
                Rig.set(Joints[v], u26[v]);
            end;
        end;
    end;

    local Plant = p755.Plant;
    p755.Plant.R = true;
    Plant.L = true;
    local stats = p757.stats;
    stats.Joints = stats.Joints + 5;
end;

local function blendRaw(p780, p781, p782) -- Line: 3214
    -- upvalues: u46 (copy), u51 (copy)
    if not p780 or p782 <= 0 then
        return;
    end;

    local Inst = p780.Inst;

    if p782 < 0.999 then
        p781 = Inst.Transform:Lerp(p781, p782);
    end;

    Inst.Transform = p781;
    u46[#u46 + 1] = Inst;
    local stats = u51.stats;
    stats.Overlay = stats.Overlay + 1;
end;

local function blend(p783, p784, p785) -- Line: 3224
    -- upvalues: Rig (copy), u46 (copy), u51 (copy)
    if p783 then
        local v786 = Rig.toLocal(p783, p784);

        if p783 then
            if p785 <= 0 then
                return;
            end;

            local Inst = p783.Inst;

            if p785 < 0.999 then
                v786 = Inst.Transform:Lerp(v786, p785);
            end;

            Inst.Transform = v786;
            u46[#u46 + 1] = Inst;
            local stats = u51.stats;
            stats.Overlay = stats.Overlay + 1;
        end;
    end;
end;

local function addCrowd(p787, p788, p789) -- Line: 3246
    -- upvalues: addCrowd (copy)
    for _, child in p787:GetChildren() do
        if child:IsA("Model") and child:FindFirstChildOfClass("Humanoid") then
            if not p789[child] then
                p789[child] = true;
                table.insert(p788, child);
            end;
        else
            addCrowd(child, p788, p789);
        end;
    end;
end;

local function crowdModels() -- Line: 3259
    -- upvalues: CollectionService (copy), addCrowd (copy), State (copy), Players (copy)
    local v790 = {};
    local v791 = {};

    for _, v in CollectionService:GetTagged("JBS_CrowdNpc") do
        if v:IsA("Model") then
            v790[v] = true;
            table.insert(v791, v);
        end;
    end;

    local JazzClub = workspace:FindFirstChild("JazzClub");

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild("Crowd");
    end;

    if JazzClub then
        addCrowd(JazzClub, v791, v790);
    end;

    local Current = State.Current;
    local v792 = {};

    if Current and Current.Band then
        for _, v in Current.Band.Roster do
            if v.UserId then
                v792[v.UserId] = true;
            end;
        end;
    end;

    for _, v in Players:GetPlayers() do
        if not (v792[v.UserId] or (v:GetAttribute("JBS_PracticeRoom") ~= nil or not (v.Character and v.Character:FindFirstChild("HumanoidRootPart")))) then
            table.insert(v791, v.Character);
        end;
    end;

    return v791;
end;

local function cheerWeight(p793, p794, p795) -- Line: 3291
    -- upvalues: Ease (copy), Curves (copy)
    if not p793 then
        return 0;
    end;

    if p795 < p793.Until then
        return Ease.curve(Curves.CheerIn, p795 - p793.Start - p794);
    end;

    return Ease.curve(Curves.CheerIn, p793.Until - p793.Start - p794) * (1 - Ease.curve(Curves.Release, p795 - p793.Until));
end;

function u7.Ovation(p796, p797, p798) -- Line: 3301
    -- upvalues: u7 (copy), crowdModels (copy), u40 (copy), u41 (copy), Rig (copy), u47 (ref)
    if p796 == u7 then
        return u7.Ovation(p797, p798);
    end;

    local os_clock_ret = os.clock();
    local v799 = {};

    for _, v in crowdModels() do
        if not u40[v] then
            local v800 = u41[v];
            local v801 = {};
            local v802;

            if v800 and (v800.Rig and v800.Rig.Count > 0) then
                v802 = v800.Rig;
            else
                v802 = Rig.find(v);
            end;

            v801.Rig = v802;
            v801.Seed = math.random() * 6;
            v801.Offset = math.random() * 0.35;
            v799[v] = v801;
        end;
    end;

    u47 = {
        Chair = p796,
        Start = os_clock_ret,
        Until = os_clock_ret + (tonumber(p797) or 6),
        Crowd = v799
    };
end;

local function animateOvation(p803) -- Line: 3319
    -- upvalues: u47 (ref), u37 (copy), u40 (copy), Ease (copy), cheerWeight (copy), CFrame_Angles (copy), math_rad (copy), Rig (copy), u46 (copy), u51 (copy)
    local v804 = u47;

    if not v804 then
        return false, nil;
    end;

    local clock = p803.clock;

    if v804.Until + u37 < clock then
        u47 = nil;

        return false, nil;
    end;

    for i, v in v804.Crowd do
        if not u40[i] and i.Parent then
            local v805 = Ease.clamp01(cheerWeight(v804, v.Offset, clock));

            if v805 > 0 then
                local Joints = v.Rig.Joints;
                local v806 = p803.still and 0.5 or (math.sin(clock * 7 + v.Seed) + 1) / 2;
                local v807 = p803.still and 0.5 or (math.sin(clock * 7 + v.Seed - 0.42) + 1) / 2;
                local RightShoulder = Joints.RightShoulder;
                local v808 = CFrame_Angles(math_rad(v806 * 18 + 150), 0, -0.20943951023931956);

                if RightShoulder then
                    local v809 = Rig.toLocal(RightShoulder, v808);

                    if RightShoulder and v805 > 0 then
                        local Inst = RightShoulder.Inst;

                        if v805 < 0.999 then
                            v809 = Inst.Transform:Lerp(v809, v805);
                        end;

                        Inst.Transform = v809;
                        u46[#u46 + 1] = Inst;
                        local stats = u51.stats;
                        stats.Overlay = stats.Overlay + 1;
                    end;
                end;

                local LeftShoulder = Joints.LeftShoulder;
                local v810 = CFrame_Angles(math_rad((1 - v806) * 18 + 150), 0, 0.20943951023931956);

                if LeftShoulder then
                    local v811 = Rig.toLocal(LeftShoulder, v810);

                    if LeftShoulder and v805 > 0 then
                        local Inst = LeftShoulder.Inst;

                        if v805 < 0.999 then
                            v811 = Inst.Transform:Lerp(v811, v805);
                        end;

                        Inst.Transform = v811;
                        u46[#u46 + 1] = Inst;
                        local stats = u51.stats;
                        stats.Overlay = stats.Overlay + 1;
                    end;
                end;

                local RightElbow = Joints.RightElbow;
                local v812 = CFrame_Angles(math_rad(v807 * 10 + 18), 0, 0);

                if RightElbow then
                    local v813 = Rig.toLocal(RightElbow, v812);

                    if RightElbow and v805 > 0 then
                        local Inst = RightElbow.Inst;

                        if v805 < 0.999 then
                            v813 = Inst.Transform:Lerp(v813, v805);
                        end;

                        Inst.Transform = v813;
                        u46[#u46 + 1] = Inst;
                        local stats = u51.stats;
                        stats.Overlay = stats.Overlay + 1;
                    end;
                end;

                local LeftElbow = Joints.LeftElbow;
                local v814 = CFrame_Angles(math_rad((1 - v807) * 10 + 18), 0, 0);

                if LeftElbow then
                    local v815 = Rig.toLocal(LeftElbow, v814);

                    if LeftElbow then
                        if v805 > 0 then
                            local Inst = LeftElbow.Inst;

                            if v805 < 0.999 then
                                v815 = Inst.Transform:Lerp(v815, v805);
                            end;

                            Inst.Transform = v815;
                            u46[#u46 + 1] = Inst;
                            local stats = u51.stats;
                            stats.Overlay = stats.Overlay + 1;
                        end;
                    end;
                end;
            end;
        end;
    end;

    return clock < v804.Until, v804.Chair;
end;

u7.ClapLevel = nil;

function u7.CastClaps(p816, p817, p818) -- Line: 3366
    -- upvalues: u7 (copy), u40 (copy)
    local v819 = u7.Cast or {};
    u7.Cast = v819;
    local v820 = 0;

    for i in u40 do
        v820 = v820 + (i.Parent and 1 or 0);
    end;

    if v819.Number == p817 and v819.N == v820 then
        return;
    end;

    v819.Number = p817;
    v819.N = v820;
    v819.Kind = p816;
    v819.Clapping = 0;
    local v821 = {};

    for i, v in u40 do
        if i.Parent then
            local Position = i:GetPivot().Position;
            local v822 = {
                Key = i,
                Seed = v.Seed,
                Front = (Position - Vector3.new(0, Position.Y, -14)).Magnitude
            };
            table.insert(v821, v822);
        end;
    end;

    local v823 = require(game:GetService("ReplicatedStorage").JBS.Shared.ClapCast).Pick(v821, p816, p818);

    for i, v in u40 do
        v.Claps = v823[i] == true;
        v819.Clapping = v819.Clapping + (v.Claps and 1 or 0);
    end;
end;

function u7.DevClaps() -- Line: 3391
    -- upvalues: u7 (copy), u40 (copy)
    local v824 = u7.Cast or {};
    local v825 = 0;

    for _, v in u40 do
        v825 = v825 + (v.Clap > 0.5 and 1 or 0);
    end;

    return {
        Kind = v824.Kind,
        Number = v824.Number,
        Patrons = v824.N,
        Cast = v824.Clapping,
        Hands = v825
    };
end;

local function posePatrons(p826, p827) -- Line: 3399
    -- upvalues: u7 (copy), u47 (ref), u40 (copy), Rig (copy), lodTier (copy), u24 (copy), u22 (copy), u25 (copy), u23 (copy), Ease (copy), CFrame_Angles (copy), math_rad (copy), cheerWeight (copy), Curves (copy)
    local clock = p826.clock;
    p826.clap = nil;

    if u7.ClapLevel then
        local v828, v829, v830, v831 = u7.ClapLevel(p827);
        p826.clap = v828;

        if v829 and v828 > 0 then
            u7.CastClaps(v829, v830, v831);
        end;
    end;

    local v832 = u47;

    for i, v in u40 do
        if i.Parent then
            local stats = p826.stats;
            stats.Patrons = stats.Patrons + 1;

            if not Rig.whole(v.Rig) and (v.RetryAt or 0) <= clock then
                v.RetryAt = clock + 1;
                v.Rig = Rig.find(i);
            end;

            local Joints = v.Rig.Joints;

            if v.Rig.Count ~= 0 then
                local v833 = Joints.Root and Joints.Root.Part0;
                v.Acc = v.Acc + p827;

                if v833 then
                    v833 = v833.Position;
                end;

                local v834 = lodTier(v, v833, p826, false);

                if p826.low and v834 < 0.25 then
                    v834 = math.max(v834 * 2, 0.03333333333333333);
                end;

                local clock2 = p826.clock;
                local v835;

                if v834 <= 0 then
                    v835 = true;
                elseif v834 == (1 / 0) then
                    v835 = false;
                else
                    v.Phase = v.Phase or math.random();
                    local math_floor_ret = math.floor(clock2 / v834 + v.Phase);

                    if math_floor_ret == v.Slot then
                        v835 = false;
                    else
                        v.Slot = math_floor_ret;
                        v835 = true;
                    end;
                end;

                if v835 then
                    local math_min_ret = math.min(v.Acc, 0.5);
                    v.Acc = 0;
                    local stats2 = p826.stats;
                    stats2.PatronsUpdated = stats2.PatronsUpdated + 1;
                    local v836 = 0;
                    local v837;

                    if v.LegsRig == v.Rig then
                        v837 = v;
                    else
                        v.LegsRig = v.Rig;
                        v837 = v;

                        for _, v2 in u24 do
                            if Joints[v2] then
                                Rig.set(Joints[v2], u22);
                            end;
                        end;

                        for _, v2 in u25 do
                            if Joints[v2] then
                                Rig.set(Joints[v2], u23);
                            end;
                        end;

                        v836 = v836 + 4;
                    end;

                    v837.Nod = Ease.fade(v837.Nod, p826.grooving and 1 or 0, 2, math_min_ret);

                    if not p826.grooving and v837.Nod <= 0.001 then
                        v837.Nod = 0;
                    end;

                    if Joints.Neck then
                        local v838 = v837.Nod <= 0.001 and 0 or Ease.pulse(p826.beatPhase - v837.Human / p826.mspb) * v837.Nod;

                        if v838 ~= 0 or v837.NeckRig ~= v837.Rig then
                            Rig.set(Joints.Neck, CFrame_Angles(math_rad(-4 * v838), 0, 0));
                            local v839;

                            if v838 == 0 then
                                v839 = v837.Rig;
                            else
                                v839 = nil;
                            end;

                            v837.NeckRig = v839;
                            v836 = v836 + 1;
                        end;
                    end;

                    local v840 = not p826.still;

                    if v840 then
                        if p826.clap then
                            if v837.Claps == true then
                                v840 = p826.clap > 0.05 + 0.1 * (v837.Seed * 1.37 % 1);
                            else
                                v840 = false;
                            end;
                        else
                            v840 = p826.phase == "Applause" and true or p826.phase == "Results";
                        end;
                    end;

                    v837.Clap = Ease.fade(v837.Clap, v840 and 1 or 0, 5, math_min_ret);

                    if not v840 and v837.Clap <= 0.001 then
                        v837.Clap = 0;
                    end;

                    local Clap = v837.Clap;
                    local v841 = cheerWeight(v832, v837.Offset, clock);
                    local v842;

                    if Clap == 0 then
                        v842 = v841 == 0;
                    else
                        v842 = false;
                    end;

                    if not v842 or v837.ArmsRig ~= v837.Rig then
                        local v843;

                        if v842 then
                            v843 = v837.Rig;
                        else
                            v843 = nil;
                        end;

                        v837.ArmsRig = v843;
                        local v844 = Clap <= 0.001 and 1 or Ease.curve(Curves.Stroke, (clock * 2.2 + v837.Seed) % 1);
                        local v845 = 20 + 32 * Clap;
                        local v846 = -(38 - 22 * v844) * Clap;
                        local v847 = 35 + 22 * Clap;
                        local v848 = p826.still and 0.5 or (math.sin(clock * 7 + v837.Seed) + 1) / 2;
                        local v849 = p826.still and 0.5 or (math.sin(clock * 7 + v837.Seed - 0.42) + 1) / 2;
                        local v850 = v845 + (v848 * 18 + 150 - v845) * v841;
                        local v851 = v845 + ((1 - v848) * 18 + 150 - v845) * v841;
                        local v852 = v846 + (-12 - v846) * v841;

                        if Joints.RightShoulder then
                            Rig.set(Joints.RightShoulder, CFrame_Angles(math_rad(v850), 0, (math_rad(v852))));
                        end;

                        if Joints.LeftShoulder then
                            Rig.set(Joints.LeftShoulder, CFrame_Angles(math_rad(v851), 0, (math_rad(-v852))));
                        end;

                        if Joints.RightElbow then
                            Rig.set(Joints.RightElbow, CFrame_Angles(math_rad(v847 + (v849 * 10 + 18 - v847) * v841), 0, 0));
                        end;

                        if Joints.LeftElbow then
                            Rig.set(Joints.LeftElbow, CFrame_Angles(math_rad(v847 + ((1 - v849) * 10 + 18 - v847) * v841), 0, 0));
                        end;

                        v836 = v836 + 4;
                    end;

                    local stats3 = p826.stats;
                    stats3.Joints = stats3.Joints + v836;
                end;
            end;
        else
            u40[i] = nil;
        end;
    end;
end;

local u853 = {};

local function lodInterval(p854, p855) -- Line: 2077
    if not (p854 and p855.camPos) then
        return 0;
    end;

    local Magnitude = (p854 - p855.camPos).Magnitude;

    if Magnitude > 260 then
        return (1 / 0);
    end;

    local v856 = p855.cam:WorldToViewportPoint(p854);
    local viewSize = p855.viewSize;
    local v857 = viewSize.X * 0.2;
    local v858 = viewSize.Y * 0.25;

    return Magnitude > 10 and (v856.Z < -2 or (v856.X < -v857 or (v856.X > viewSize.X + v857 or (v856.Y < -v858 or v856.Y > viewSize.Y + v858)))) and 0.25 or (Magnitude > 90 and 0.05 or 0);
end;

local function restoreOverlays() -- Line: 3230
    -- upvalues: u46 (copy), CFrame_identity (copy)
    for i = #u46, 1, -1 do
        local v859 = u46[i];
        u46[i] = nil;
        local v860;

        if v859.Parent then
            v859.Transform = CFrame_identity;
            v860 = i;
        else
            v860 = i;
        end;
    end;
end;

local u861 = {
    HatTip = true,
    Wave = true,
    Point = true,
    Bow = true,
    Flourish = true,
    Spin = true
};

local function trackPatron(p862) -- Line: 3351
    -- upvalues: u40 (copy), Rig (copy)
    if not p862:IsA("Model") or u40[p862] then
        return;
    end;

    local v863 = p862:GetAttribute("Seed") or math.random() * 10;
    u40[p862] = {
        Nod = 0,
        Clap = 0,
        Acc = (1 / 0),
        Rig = Rig.find(p862),
        Seed = v863,
        Offset = v863 * 0.731 % 0.35,
        Human = (v863 * 3.17 % 1 - 0.5) * 0.08
    };
end;

local function watchMistakes(p864) -- Line: 2657
    -- upvalues: u647 (copy), u39 (copy)
    local L = p864.L;
    local v865;

    if L then
        v865 = L.Conductor;
    else
        v865 = L;
    end;

    if not (v865 and p864.performing) then
        u647.Chart = nil;
        table.clear(u647.Soft);

        return;
    end;

    local Chart = L.Chart;
    local v866 = L.Chair and u39[L.Chair];

    if Chart and (Chart.Notes and (v866 and (v865.Missed and v865.Hit))) then
        local Notes = Chart.Notes;
        local v867 = p864.now - p864.origin;

        if u647.Chart ~= Chart then
            u647.Chart = Chart;
            local v868 = 0;

            while Notes[v868 + 1] and Notes[v868 + 1].T < v867 - 1 do
                v868 = v868 + 1;
            end;

            u647.Done = v868;
        end;

        while true do
            local v869 = u647.Done + 1;
            local v870 = Notes[v869];

            if not v870 or v870.T > v867 + 0.05 then
                break;
            end;

            if v865.Missed[v869] then
                u647.Done = v869;
                local clock = p864.clock;

                if not v866.OopsT or clock - v866.OopsT > 0.9 then
                    v866.OopsT = clock;
                end;
            else
                if not v865.Hit[v869] and v870.T >= v867 - 1 then
                    break;
                end;

                u647.Done = v869;
            end;
        end;
    end;

    for i, v in u39 do
        local v871;

        if i == L.Chair then
            v871 = false;
        else
            v871 = v865.Soft and v865.Soft[i] == true;
        end;

        if v871 and not u647.Soft[i] then
            local clock = p864.clock;

            if not v.OopsT or clock - v.OopsT > 0.9 then
                v.OopsT = clock;
            end;
        end;

        u647.Soft[i] = v871 or nil;
    end;
end;

for _, v in Dances.Styles do
    u853[v] = Dances[v];
end;

u7.DanceStyles = u853;

local function trackDancer(p872) -- Line: 3530
    -- upvalues: u41 (copy), Rig (copy), Dances (copy)
    local v873 = u41[p872];

    if v873 then
        return v873;
    end;

    local v874 = Rig.find(p872);
    local v875 = {
        W = 0,
        DW = 0,
        Style = "",
        PlantR = false,
        PlantL = false,
        ToeR = false,
        ToeL = false,
        Rig = v874,
        LegR = Rig.leg(v874, "Right"),
        LegL = Rig.leg(v874, "Left"),
        Pose = Dances.newPose(),
        RigSig = Rig.signature(v874),
        Seed = math.random() * 9
    };
    u41[p872] = v875;

    return v875;
end;

local function scanDancers() -- Line: 3545
    -- upvalues: State (copy), Players (copy), u44 (copy), u41 (copy), trackDancer (copy), Rig (copy)
    local v876 = {};
    local Current = State.Current;

    if Current and Current.Band then
        for _, v in Current.Band.Roster do
            if v.UserId then
                v876[v.UserId] = true;
            end;
        end;
    end;

    local v877 = {};

    for _, v in Players:GetPlayers() do
        local Character = v.Character;

        if Character and not (v876[v.UserId] or (v:GetAttribute("JBS_PracticeRoom") ~= nil or (v:GetAttribute("JBS_Dance") or "") == "" and ((v:GetAttribute("JBS_Food") or "") == "" and not u44[Character]))) then
            v877[Character] = v;
        end;
    end;

    for i, v in u41 do
        if not (i.Parent and (v877[i] or (v.W > 0 or v.DW > 0))) then
            u41[i] = nil;
        end;
    end;

    for i, v in v877 do
        local v878 = trackDancer(i);
        v878.Player = v;

        if not Rig.same(v878.Rig, v878.RigSig) then
            local v879 = Rig.find(i);
            local v880 = Rig.leg(v879, "Right");
            local v881 = Rig.leg(v879, "Left");
            local v882 = Rig.signature(v879);
            v878.Rig = v879;
            v878.LegR = v880;
            v878.LegL = v881;
            v878.RigSig = v882;
        end;
    end;
end;

local function legIK(p883, p884, p885, p886, p887) -- Line: 3580
    -- upvalues: Rig (copy), u46 (copy), u51 (copy)
    local v888, v889 = Rig.footTarget(p883, p885, p886);
    local v890, v891, v892, v893 = Rig.solveLeg(p883, p884, v888, v889);
    local Hip = p883.Hip;

    if Hip and p887 > 0 then
        local Inst = Hip.Inst;

        if p887 < 0.999 then
            v890 = Inst.Transform:Lerp(v890, p887);
        end;

        Inst.Transform = v890;
        u46[#u46 + 1] = Inst;
        local stats = u51.stats;
        stats.Overlay = stats.Overlay + 1;
    end;

    local Knee = p883.Knee;

    if Knee and p887 > 0 then
        local Inst = Knee.Inst;

        if p887 < 0.999 then
            v891 = Inst.Transform:Lerp(v891, p887);
        end;

        Inst.Transform = v891;
        u46[#u46 + 1] = Inst;
        local stats = u51.stats;
        stats.Overlay = stats.Overlay + 1;
    end;

    local Ankle = p883.Ankle;

    if Ankle and p887 > 0 then
        local Inst = Ankle.Inst;

        if p887 < 0.999 then
            v892 = Inst.Transform:Lerp(v892, p887);
        end;

        Inst.Transform = v892;
        u46[#u46 + 1] = Inst;
        local stats = u51.stats;
        stats.Overlay = stats.Overlay + 1;
    end;

    return not v893;
end;

local function poseDancer(p894, p895, p896, p897) -- Line: 3589
    -- upvalues: lodInterval (copy), u44 (copy), u853 (copy), Ease (copy), u45 (copy), CFrame_Angles (copy), math_rad (copy), Rig (copy), u46 (copy), u51 (copy), legIK (copy), u36 (copy)
    local Player = p895.Player;
    local HumanoidRootPart = p894:FindFirstChild("HumanoidRootPart");
    local v898 = p894:FindFirstChildOfClass("Humanoid");

    if not (HumanoidRootPart and v898) then
        return;
    end;

    local stats = p896.stats;
    stats.Dancers = stats.Dancers + 1;

    if p896.camPos and ((HumanoidRootPart.Position - p896.camPos).Magnitude > 140 or lodInterval(HumanoidRootPart.Position, p896) > 0.05) then
        p895.W = 0;
        p895.DW = 0;

        return;
    end;

    local v899 = u44[p894] or (Player and (Player:GetAttribute("JBS_Dance") or "") or "");
    local v900 = u853[v899];
    local AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity;
    local v901 = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude > 1.5;
    local v902;

    if v900 == nil then
        v902 = false;
    else
        v902 = not v901;
    end;

    if v900 then
        p895.Style = v899;
    end;

    p895.W = Ease.fade(p895.W, v902 and 1 or 0, v901 and 16 or 10, p897);

    if p895.W < 0.003 and not v902 then
        p895.W = 0;
    end;

    local Joints = p895.Rig.Joints;
    local v903 = p895.Rig.Kind == "R6";
    p895.PlantR = false;
    p895.PlantL = false;
    p895.ToeR = false;
    p895.ToeL = false;
    p895.ClampR = false;
    p895.ClampL = false;
    local v904 = u853[p895.Style];

    if p895.W > 0 and v904 then
        local v905, v906;

        if p896.songBeat then
            v905 = p896.songBeat;
            v906 = p896.mspb;
        else
            local v907 = Player and (Player:GetAttribute("JBS_DanceStart") or 0) or 0;
            v905 = (p896.now - v907) / 0.5172413793103449;
            v906 = 0.5172413793103449;
        end;

        if u45.Beat then
            v905 = u45.Beat;
        end;

        local Pose = p895.Pose;
        v904(v905, Pose, 0.06 / v906);
        local v908 = p896.still and 0.45 or 1;
        local W = p895.W;

        if v903 then
            local RightShoulder = Joints.RightShoulder;
            local v909 = CFrame_Angles(math_rad((Pose.RS[1] + Pose.RE[1] / 2) * v908), 0, (math_rad(Pose.RS[3] * v908)));

            if RightShoulder then
                local v910 = Rig.toLocal(RightShoulder, v909);

                if RightShoulder and W > 0 then
                    local Inst = RightShoulder.Inst;

                    if W < 0.999 then
                        v910 = Inst.Transform:Lerp(v910, W);
                    end;

                    Inst.Transform = v910;
                    u46[#u46 + 1] = Inst;
                    local stats2 = u51.stats;
                    stats2.Overlay = stats2.Overlay + 1;
                end;
            end;

            local LeftShoulder = Joints.LeftShoulder;
            local v911 = CFrame_Angles(math_rad((Pose.LS[1] + Pose.LE[1] / 2) * v908), 0, (math_rad(Pose.LS[3] * v908)));

            if LeftShoulder then
                local v912 = Rig.toLocal(LeftShoulder, v911);

                if LeftShoulder and W > 0 then
                    local Inst = LeftShoulder.Inst;

                    if W < 0.999 then
                        v912 = Inst.Transform:Lerp(v912, W);
                    end;

                    Inst.Transform = v912;
                    u46[#u46 + 1] = Inst;
                    local stats2 = u51.stats;
                    stats2.Overlay = stats2.Overlay + 1;
                end;
            end;

            local Neck = Joints.Neck;
            local Neck2 = Pose.Neck;
            local v913 = CFrame_Angles(math_rad(Neck2[1] * v908), math_rad(Neck2[2] * v908), (math_rad(Neck2[3] * v908)));

            if Neck then
                local v914 = Rig.toLocal(Neck, v913);

                if Neck and W > 0 then
                    local Inst = Neck.Inst;

                    if W < 0.999 then
                        v914 = Inst.Transform:Lerp(v914, W);
                    end;

                    Inst.Transform = v914;
                    u46[#u46 + 1] = Inst;
                    local stats2 = u51.stats;
                    stats2.Overlay = stats2.Overlay + 1;
                end;
            end;
        else
            local Waist = Joints.Waist;
            local Waist2 = Pose.Waist;
            local v915 = CFrame_Angles(math_rad(Waist2[1] * v908), math_rad(Waist2[2] * v908), (math_rad(Waist2[3] * v908)));

            if Waist then
                local v916 = Rig.toLocal(Waist, v915);

                if Waist and W > 0 then
                    local Inst = Waist.Inst;

                    if W < 0.999 then
                        v916 = Inst.Transform:Lerp(v916, W);
                    end;

                    Inst.Transform = v916;
                    u46[#u46 + 1] = Inst;
                    local stats2 = u51.stats;
                    stats2.Overlay = stats2.Overlay + 1;
                end;
            end;

            local Neck = Joints.Neck;
            local Neck2 = Pose.Neck;
            local v917 = CFrame_Angles(math_rad(Neck2[1] * v908), math_rad(Neck2[2] * v908), (math_rad(Neck2[3] * v908)));

            if Neck then
                local v918 = Rig.toLocal(Neck, v917);

                if Neck and W > 0 then
                    local Inst = Neck.Inst;

                    if W < 0.999 then
                        v918 = Inst.Transform:Lerp(v918, W);
                    end;

                    Inst.Transform = v918;
                    u46[#u46 + 1] = Inst;
                    local stats2 = u51.stats;
                    stats2.Overlay = stats2.Overlay + 1;
                end;
            end;

            local RightShoulder = Joints.RightShoulder;
            local RS = Pose.RS;
            local v919 = CFrame_Angles(math_rad(RS[1] * v908), math_rad(RS[2] * v908), (math_rad(RS[3] * v908)));

            if RightShoulder then
                local v920 = Rig.toLocal(RightShoulder, v919);

                if RightShoulder and W > 0 then
                    local Inst = RightShoulder.Inst;

                    if W < 0.999 then
                        v920 = Inst.Transform:Lerp(v920, W);
                    end;

                    Inst.Transform = v920;
                    u46[#u46 + 1] = Inst;
                    local stats2 = u51.stats;
                    stats2.Overlay = stats2.Overlay + 1;
                end;
            end;

            local RightElbow = Joints.RightElbow;
            local RE = Pose.RE;
            local v921 = CFrame_Angles(math_rad(RE[1] * v908), math_rad(RE[2] * v908), (math_rad(RE[3] * v908)));

            if RightElbow then
                local v922 = Rig.toLocal(RightElbow, v921);

                if RightElbow and W > 0 then
                    local Inst = RightElbow.Inst;

                    if W < 0.999 then
                        v922 = Inst.Transform:Lerp(v922, W);
                    end;

                    Inst.Transform = v922;
                    u46[#u46 + 1] = Inst;
                    local stats2 = u51.stats;
                    stats2.Overlay = stats2.Overlay + 1;
                end;
            end;

            local LeftShoulder = Joints.LeftShoulder;
            local LS = Pose.LS;
            local v923 = CFrame_Angles(math_rad(LS[1] * v908), math_rad(LS[2] * v908), (math_rad(LS[3] * v908)));

            if LeftShoulder then
                local v924 = Rig.toLocal(LeftShoulder, v923);

                if LeftShoulder and W > 0 then
                    local Inst = LeftShoulder.Inst;

                    if W < 0.999 then
                        v924 = Inst.Transform:Lerp(v924, W);
                    end;

                    Inst.Transform = v924;
                    u46[#u46 + 1] = Inst;
                    local stats2 = u51.stats;
                    stats2.Overlay = stats2.Overlay + 1;
                end;
            end;

            local LeftElbow = Joints.LeftElbow;
            local LE = Pose.LE;
            local v925 = CFrame_Angles(math_rad(LE[1] * v908), math_rad(LE[2] * v908), (math_rad(LE[3] * v908)));

            if LeftElbow then
                local v926 = Rig.toLocal(LeftElbow, v925);

                if LeftElbow and W > 0 then
                    local Inst = LeftElbow.Inst;

                    if W < 0.999 then
                        v926 = Inst.Transform:Lerp(v926, W);
                    end;

                    Inst.Transform = v926;
                    u46[#u46 + 1] = Inst;
                    local stats2 = u51.stats;
                    stats2.Overlay = stats2.Overlay + 1;
                end;
            end;

            if not v898.Sit and (p895.LegR and (p895.LegL and Joints.Root)) then
                local P = Pose.P;
                local v927 = CFrame.new(P[1] * v908, P[2] * v908, P[3] * v908) * CFrame_Angles(math_rad(P[4] * v908), math_rad(P[5] * v908), (math_rad(P[6] * v908)));
                local v928 = Rig.toLocal(Joints.Root, v927);
                local Root = Joints.Root;

                if Root and W > 0 then
                    local Inst = Root.Inst;
                    local v929;

                    if W >= 0.999 then
                        v929 = v928;
                    else
                        v929 = Inst.Transform:Lerp(v928, W);
                    end;

                    Inst.Transform = v929;
                    u46[#u46 + 1] = Inst;
                    local stats2 = u51.stats;
                    stats2.Overlay = stats2.Overlay + 1;
                end;

                local v930 = Rig.lowerTorso(p895.LegR, v928);
                local v931 = legIK(p895.LegR, v930, Pose.RF, v908, W);
                local v932 = legIK(p895.LegL, v930, Pose.LF, v908, W);
                local v933 = W > 0.999;
                local v934;

                if v933 then
                    v934 = Pose.RF[5] == 1;
                else
                    v934 = v933;
                end;

                p895.PlantR = v934;
                local v935;

                if v933 then
                    v935 = Pose.LF[5] == 1;
                else
                    v935 = v933;
                end;

                p895.PlantL = v935;
                p895.ClampR = not v931;
                p895.ClampL = not v932;
                local v936;

                if v933 then
                    if Pose.RF[6] == 1 then
                        v936 = Pose.RF[4] ~= 0;
                    else
                        v936 = false;
                    end;
                else
                    v936 = v933;
                end;

                p895.ToeR = v936;

                if v933 then
                    if Pose.LF[6] == 1 then
                        v933 = Pose.LF[4] ~= 0;
                    else
                        v933 = false;
                    end;
                end;

                p895.ToeL = v933;
            end;
        end;
    end;

    if Player then
        Player = (Player:GetAttribute("JBS_Food") or "") ~= "";
    end;

    p895.DW = Ease.fade(p895.DW, Player and not v902 and 1 or 0, 8, p897);

    if p895.DW < 0.003 and (not Player or v902) then
        p895.DW = 0;
    end;

    if p895.DW > 0 then
        local v937 = p896.still and 0 or Ease.curve(u36, (p896.clock + p895.Seed) % 9);

        if v903 then
            local RightShoulder = Joints.RightShoulder;
            local v938 = CFrame_Angles(math_rad(68 + 48 * v937), 0, (math_rad(-6 - 10 * v937)));
            local DW = p895.DW;

            if RightShoulder then
                local v939 = Rig.toLocal(RightShoulder, v938);

                if RightShoulder and DW > 0 then
                    local Inst = RightShoulder.Inst;

                    if DW < 0.999 then
                        v939 = Inst.Transform:Lerp(v939, DW);
                    end;

                    Inst.Transform = v939;
                    u46[#u46 + 1] = Inst;
                    local stats2 = u51.stats;
                    stats2.Overlay = stats2.Overlay + 1;
                end;
            end;
        else
            local RightShoulder = Joints.RightShoulder;
            local v940 = CFrame_Angles(math_rad(26 + 48 * v937), 0, (math_rad(-6 - 10 * v937)));
            local DW = p895.DW;

            if RightShoulder then
                local v941 = Rig.toLocal(RightShoulder, v940);

                if RightShoulder and DW > 0 then
                    local Inst = RightShoulder.Inst;

                    if DW < 0.999 then
                        v941 = Inst.Transform:Lerp(v941, DW);
                    end;

                    Inst.Transform = v941;
                    u46[#u46 + 1] = Inst;
                    local stats2 = u51.stats;
                    stats2.Overlay = stats2.Overlay + 1;
                end;
            end;

            local RightElbow = Joints.RightElbow;
            local v942 = CFrame_Angles(math_rad(84 + 34 * v937), 0, 0);
            local DW2 = p895.DW;

            if RightElbow then
                local v943 = Rig.toLocal(RightElbow, v942);

                if RightElbow and DW2 > 0 then
                    local Inst = RightElbow.Inst;

                    if DW2 < 0.999 then
                        v943 = Inst.Transform:Lerp(v943, DW2);
                    end;

                    Inst.Transform = v943;
                    u46[#u46 + 1] = Inst;
                    local stats2 = u51.stats;
                    stats2.Overlay = stats2.Overlay + 1;
                end;
            end;
        end;

        local Neck = Joints.Neck;
        local v944 = CFrame_Angles(math_rad(-9 * v937), 0, 0);
        local DW = p895.DW;

        if Neck then
            local v945 = Rig.toLocal(Neck, v944);

            if Neck then
                if DW <= 0 then
                    return;
                end;

                local Inst = Neck.Inst;

                if DW < 0.999 then
                    v945 = Inst.Transform:Lerp(v945, DW);
                end;

                Inst.Transform = v945;
                u46[#u46 + 1] = Inst;
                local stats2 = u51.stats;
                stats2.Overlay = stats2.Overlay + 1;
            end;
        end;
    end;
end;

local function animateDancers(p946, p947) -- Line: 3679
    -- upvalues: u41 (copy), poseDancer (copy)
    for i, v in u41 do
        if i.Parent then
            poseDancer(i, v, p946, p947);
        end;
    end;
end;

local function animate(p948) -- Line: 3689
    -- upvalues: u7 (copy), Clock (copy), State (copy), u51 (copy), Settings (copy), Core (copy), u3 (copy), u6 (copy), u50 (ref), u49 (ref), markFeatured (copy), posePatrons (copy), animateDancers (copy), animateOvation (copy), currentSoloist (copy), featuredPair (copy), u45 (copy), sectionLights (copy), watchMistakes (copy), u39 (copy), Players (copy), lodTier (copy), poseMusicianR15 (copy), poseMusicianR6 (copy), aimSpot (copy)
    local math_min_ret = math.min(p948, 0.1);
    local Gameplay = u7.Gameplay;
    local v949;

    if Gameplay then
        v949 = Gameplay.Live;
    else
        v949 = Gameplay;
    end;

    local v950 = Clock.ServerNow();
    local v951 = State.Phase();
    local os_clock_ret = os.clock();
    u51.gp = Gameplay;
    u51.L = v949;
    u51.now = v950;
    u51.phase = v951;
    u51.clock = os_clock_ret;
    u51.still = Settings.Get().ReducedMotion == true;
    u51.noBob = Settings.Get().HeadBob == false;
    local v952 = Settings.Get();
    u51.detail = u51.detail or require(Core.Detail);
    u51.low = u51.detail.Low();
    local v953;

    if v952.ReducedFlashing == true or v952.ReducedParticles == true then
        v953 = false;
    else
        v953 = not u51.low and (v952.AudienceEffects or "Full") == "Full";
    end;

    u51.beams = v953;

    if v949 then
        local StartTime = v949.Session.StartTime;
        u51.spb = v949.Plan.SecPerBeat;
        u51.origin = StartTime;
    else
        u51.spb = 0.5;
        u51.origin = 0;
    end;

    u51.beat = (v950 - u51.origin) / u51.spb;

    if v949 then
        local v954 = u3(v949.Plan, u51.beat);
        local v955 = u6(v949.Plan, u51.beat);
        u51.mbeat = v954;
        u51.mspb = v955;
    else
        local spb = u51.spb;
        u51.mbeat = u51.beat;
        u51.mspb = spb;
    end;

    if u51.mspb < 0.27 then
        local v956 = u51.mspb * 2;
        u51.mbeat = u51.mbeat / 2;
        u51.mspb = v956;
    end;

    u51.beatPhase = u51.mbeat % 1;
    u51.meter = v949 and (v949.Plan.Meter or 4) or 4;
    local v957;

    if v949 == nil then
        v957 = false;
    else
        v957 = v951 == "Performing";
    end;

    u51.performing = v957;
    u51.grooving = u51.performing and not u51.still;
    local v958;

    if u51.performing then
        v958 = u51.mbeat;
    else
        v958 = nil;
    end;

    u51.songBeat = v958;

    if v951 ~= u50 then
        if v951 == "Applause" then
            u49 = u51.clock;
        end;

        u50 = v951;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    u51.cam = workspace_CurrentCamera;
    local v959;

    if workspace_CurrentCamera then
        v959 = workspace_CurrentCamera.CFrame.Position;
    else
        v959 = workspace_CurrentCamera;
    end;

    u51.camPos = v959;
    u51.viewSize = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize or Vector2.new(1280, 720);
    local stats = u51.stats;
    stats.Musicians = 0;
    stats.Updated = 0;
    stats.Joints = 0;
    stats.Patrons = 0;
    stats.PatronsUpdated = 0;
    stats.Dancers = 0;
    stats.Overlay = 0;
    local Tiers = stats.Tiers;
    Tiers[1] = 0;
    Tiers[2] = 0;
    Tiers[3] = 0;
    Tiers[4] = 0;
    Tiers[5] = 0;
    table.clear(u51.featured);

    if u51.performing then
        markFeatured(v949, u51.beat, u51.featured);
        markFeatured(v949, u51.beat + 1.4 / u51.spb, u51.featured);
    end;

    posePatrons(u51, math_min_ret);
    animateDancers(u51, math_min_ret);
    animateOvation(u51);
    local v960 = currentSoloist();
    table.clear(u51.mate);
    local v961, v962, v963;

    if u51.performing then
        v961, v962, v963 = featuredPair();
    else
        v961 = nil;
        v962 = nil;
        v963 = (1 / 0);
    end;

    local Pair = u45.Pair;

    if Pair then
        v961 = Pair[1];
        v962 = Pair[2];
        v963 = Pair.edge or (1 / 0);
        v960 = Pair[3] or Pair[1];
    end;

    if v961 and v962 then
        local mate = u51.mate;
        u51.mate[v961] = v962;
        mate[v962] = v961;
    end;

    u51.turnEdge = v963 or (1 / 0);
    local v964 = v960 or u51.encoreChair;
    u51.soloist = v964;
    sectionLights(math_min_ret, v964);
    watchMistakes(u51);

    for i, v in u39 do
        if v.Model.Parent and (v.Rig and v.Rig.Count ~= 0) then
            stats.Musicians = stats.Musicians + 1;
            local Root = v.Rig.Joints.Root;

            if Root then
                Root = Root.Part0;
            end;

            v.Acc = v.Acc + math_min_ret;

            if Root then
                Root = Root.Position;
            end;

            local v965 = lodTier(v, Root, u51, v.Player ~= nil and v.Player == Players.LocalPlayer and true or i == u51.soloist);
            local clock = u51.clock;
            local v966;

            if v965 <= 0 then
                v966 = true;
            elseif v965 == (1 / 0) then
                v966 = false;
            else
                v.Phase = v.Phase or math.random();
                local math_floor_ret = math.floor(clock / v965 + v.Phase);

                if math_floor_ret == v.Slot then
                    v966 = false;
                else
                    v.Slot = math_floor_ret;
                    v966 = true;
                end;
            end;

            if v966 then
                local math_min_ret2 = math.min(v.Acc, 0.5);
                v.Acc = 0;
                stats.Updated = stats.Updated + 1;

                if v.Rig.Kind == "R15" then
                    poseMusicianR15(v, i, u51, math_min_ret2);
                else
                    poseMusicianR6(v, i, u51, math_min_ret2);
                end;

                if v.Player then
                    local v967 = v.Cache or {};
                    v.Cache = v967;
                    table.clear(v967);

                    for _, v2 in v.Rig.Joints do
                        v967[v2.Inst] = v2.Inst.Transform;
                    end;
                end;
            else
                local Cache = v.Cache;

                if Cache then
                    for i2, v2 in Cache do
                        i2.Transform = v2;
                    end;
                end;
            end;
        end;
    end;

    local v968 = u51.still and 2.2 or 3.2;
    local v969 = nil;
    local v970 = nil;

    if Pair then
        v969 = Pair[1];
        v962 = Pair[2];
        v964 = Pair[3] or Pair[1];
    elseif u51.encoreChair then
        v969 = u51.encoreChair;
        v962 = u51.duetChair;
        v964 = u51.encoreChair;
    elseif v951 == "Performing" then
        v969 = v961 or v964;
    else
        v962 = v970;
    end;

    local v971;

    if v969 == nil then
        v971 = 0;
    elseif v962 == nil or v969 == v964 then
        v971 = v968;
    else
        v971 = v968 * 0.45;
    end;

    aimSpot(1, v969, v971, math_min_ret, u51.beams);

    if v962 == nil then
        v968 = 0;
    elseif v962 ~= v964 and v962 ~= u51.duetChair then
        v968 = v968 * 0.45;
    end;

    aimSpot(2, v962, v968, math_min_ret, u51.beams);
end;

local function devHook() -- Line: 3851
    -- upvalues: RunService (copy), Players (copy), u51 (copy), u39 (copy), stateAt (copy), Curves (copy), u43 (copy), u397 (ref), u49 (ref), u7 (copy), u45 (copy), u26 (copy), u213 (copy), u116 (copy), u126 (copy), u91 (copy), u14 (copy), CFrame_Angles (copy), math_rad (copy), u335 (copy), u334 (copy), u861 (copy), EncoreSet (copy), markerOf (copy), u48 (copy), u44 (copy), u853 (copy), scanDancers (copy), u41 (copy), Ease (copy)
    if not RunService:IsStudio() then
        return;
    end;

    local LocalPlayer = Players.LocalPlayer;

    if not LocalPlayer then
        return;
    end;

    local JBS_DevAnim = LocalPlayer:FindFirstChild("JBS_DevAnim");

    if JBS_DevAnim then
        JBS_DevAnim:Destroy();
    end;

    local BindableFunction = Instance.new("BindableFunction");
    BindableFunction.Name = "JBS_DevAnim";

    function BindableFunction.OnInvoke(p972, p973) -- Line: 3865
        -- upvalues: u51 (ref), u39 (ref), stateAt (ref), Curves (ref), u43 (ref), u397 (ref), u49 (ref), u7 (ref), u45 (ref), u26 (ref), u213 (ref), u116 (ref), u126 (ref), u91 (ref), u14 (ref), CFrame_Angles (ref), math_rad (ref), u335 (ref), u334 (ref), u861 (ref), EncoreSet (ref), markerOf (ref), u48 (ref), LocalPlayer (copy), u44 (ref), u853 (ref), scanDancers (ref), u41 (ref), Ease (ref)
        if p972 == "stats" then
            return table.clone(u51.stats);
        end;

        if p972 == "musicians" then
            local os_clock_ret = os.clock();
            local v974 = {};

            for i, v in u39 do
                local StandOff = v.StandOff;
                local v975 = {
                    Family = v.Family,
                    Inst = v.Inst
                };
                v975.Kind = v.Rig and v.Rig.Kind;
                v975.AC = v.Rig and v.Rig.AC;
                v975.Joints = v.Rig and v.Rig.Count;
                v975.Seated = v.Seated;
                v975.Player = v.Player ~= nil;
                v975.Model = v.Model:GetFullName();
                v975.Up = stateAt(v.Up, os_clock_ret, Curves.Raise, Curves.Lower);
                v975.Solo = stateAt(v.Solo, os_clock_ret, Curves.SoloUp, Curves.SoloDown);
                v975.PlantR = v.Plant.R;
                v975.PlantL = v.Plant.L;
                v975.ClampR = v.Clamp.R;
                v975.ClampL = v.Clamp.L;
                v975.FloorGap = v.FloorGap;
                v975.Ground = v.Ground;
                v975.StandDrop = v.StandDrop;
                v975.Grip = v.GripPart and v.GripPart.Name;
                v975.Prop = v.Prop ~= nil;
                v975.Sticks = v.Sticks ~= nil;
                v975.StandOff = StandOff and { StandOff.X, StandOff.Y, StandOff.Z };
                local v976;

                if v.LegR == nil then
                    v976 = false;
                else
                    v976 = v.LegL ~= nil;
                end;

                v975.IK = v976;
                v974[i] = v975;
            end;

            return v974;
        end;

        if p972 == "force" then
            if type(p973) ~= "table" or not p973.chair then
                return false;
            end;

            u43[p973.chair] = p973;
            task.defer(u397);

            return true;
        end;

        if p972 == "clear" then
            table.clear(u43);
            task.defer(u397);

            return true;
        end;

        if p972 == "bow" then
            u49 = os.clock();

            return true;
        end;

        if p972 == "ovation" then
            local v977;

            if p973 then
                v977 = p973.chair;
            else
                v977 = p973;
            end;

            u7.Ovation(v977, p973 and p973.seconds or 6);

            return true;
        end;

        if p972 == "pin" then
            local v978 = p973 or {};
            local solo = v978.solo;
            local beat = v978.beat;
            u45.Bow = v978.bow;
            u45.Solo = solo;
            u45.Beat = beat;
            local entrance = v978.entrance;
            local raise = v978.raise;
            u45.Oops = v978.oops;
            u45.Entrance = entrance;
            u45.Raise = raise;

            return true;
        end;

        if p972 == "r6seat" then
            if type(p973) == "table" then
                for i, v in p973 do
                    if u26[i] ~= nil and typeof(v) == "CFrame" then
                        u26[i] = v;
                    end;
                end;

                if type(p973.Shift) == "table" then
                    for i, v in p973.Shift do
                        if u26.Shift[i] ~= nil and type(v) == "number" then
                            u26.Shift[i] = v;
                        end;
                    end;

                    table.clear(u213);

                    for _, v in u39 do
                        if v.Prop and (v.Rig and v.Rig.Kind ~= "R15") then
                            v.Prop:Destroy();
                            v.Prop = nil;
                        end;
                    end;

                    task.defer(u397);
                end;
            end;

            return {
                Lift = u26.Lift,
                RightHip = u26.RightHip,
                LeftHip = u26.LeftHip,
                Shift = table.clone(u26.Shift)
            };
        end;

        if p972 == "hold" then
            local v979;

            if type(p973) == "table" then
                v979 = u116[p973.inst];
            else
                v979 = false;
            end;

            if v979 then
                if typeof(p973.Play) == "CFrame" then
                    v979.Play = p973.Play;
                end;

                if p973.Via == false then
                    v979.Via = nil;
                elseif type(p973.Via) == "table" then
                    v979.Via = p973.Via;
                end;

                u126[p973.inst] = nil;

                for _, v in u39 do
                    if v.Prop and v.Inst == p973.inst then
                        v.Prop:Destroy();
                        v.Prop = nil;
                    end;
                end;

                task.defer(u397);
            end;

            return v979 and {
                Play = v979.Play,
                Via = v979.Via
            } or nil;
        end;

        if p972 == "chest" then
            if type(p973) == "table" and p973.L ~= nil then
                for i in u91.Chest do
                    u91.Chest[i] = p973.L;
                end;

                for _, v in u39 do
                    if v.Prop and u91.Chest[v.Inst] ~= nil then
                        v.Prop:Destroy();
                        v.Prop = nil;
                    end;
                end;

                task.defer(u397);
            end;

            local v980 = {};

            for i, v in u39 do
                if v.Rig and (v.Rig.Kind == "R15" and v.Family) then
                    local Family = v.Family;
                    local v981 = nil or "Play";
                    local v982 = Family .. v981 .. "";
                    local v983 = u213[v982];
                    local v984, v985;

                    if v983 then
                        v984 = i;
                        v985 = v;
                    else
                        v984 = i;
                        v985 = v;
                        v983 = {};

                        for i2, v2 in u14[Family] and u14[Family][v981] or {} do
                            v983[i2] = CFrame_Angles(math_rad(v2[1] * 1), math_rad(v2[2] * 1), (math_rad(v2[3] * 1)));
                        end;

                        u213[v982] = v983;
                    end;

                    local _, v986 = u91.chestTurn(v985.Rig, v983, u91.mouthShift(v985.Rig, v983), 1);

                    if v986 then
                        v986 = math.floor(v986 * 1000 + 0.5) / 1000;
                    end;

                    v980[v984] = v986;
                end;
            end;

            return v980;
        end;

        if p972 == "pose" then
            local v987;

            if type(p973) == "table" then
                v987 = u14[p973.fam] and u14[p973.fam][p973.state];
            else
                v987 = false;
            end;

            if not (v987 and (p973.joint and type(p973.v) == "table")) then
                return false;
            end;

            v987[p973.joint] = { p973.v[1] or 0, p973.v[2] or 0, p973.v[3] or 0 };

            return true;
        end;

        if p972 == "stickdir" then
            local v988;

            if type(p973) == "table" then
                if p973.kind == "Mallets" then
                    v988 = u335;
                else
                    v988 = u334;
                end;
            else
                v988 = false;
            end;

            if not (v988 and (v988[p973.side] and type(p973.v) == "table")) then
                return false;
            end;

            local v989 = v988[p973.side];
            local v990 = p973.v[2];
            v988[p973.side][1] = p973.v[1];
            v989[2] = v990;

            for _, v in u39 do
                v.SticksFor = nil;
            end;

            task.defer(u397);

            return true;
        end;

        if p972 == "pair" then
            if type(p973) ~= "table" or not (p973[1] and p973[2]) then
                p973 = nil;
            end;

            u45.Pair = p973;

            return true;
        end;

        if p972 == "oops" then
            local v991 = u39[p973];

            if v991 then
                v991.OopsT = os.clock();
            end;

            return v991 ~= nil;
        end;

        if p972 == "entrance" then
            local v992;

            if type(p973) == "table" then
                v992 = u39[p973.chair];
            else
                v992 = false;
            end;

            if not (v992 and u861[p973.anim]) then
                return false;
            end;

            local os_clock_ret = os.clock();
            local anim = p973.anim;
            v992.EntranceT = os_clock_ret;
            v992.EntranceAnim = anim;

            return true;
        end;

        if p972 ~= "mic" then
            if p972 == "look" then
                local v993 = {
                    Spots = {}
                };

                for i, v in u48 do
                    v993.Spots[i] = {
                        Brightness = v.Light.Brightness,
                        Pos = { v.Part.Position.X, v.Part.Position.Y, v.Part.Position.Z },
                        Shadows = v.Light.Shadows
                    };
                end;

                for i, v in u39 do
                    local v994 = i;
                    local v995 = v;
                    local v996 = 0;

                    for _, v2 in v.Valves or {} do
                        if v2.W > 0.5 then
                            v996 = v996 + v2.Bit;
                        end;
                    end;

                    v993[v994] = {
                        Glance = v995.FGlance,
                        Yaw = v995.GlanceYaw,
                        Mate = u51.mate[v994],
                        Valves = v995.Valves and (#v995.Valves or 0) or 0,
                        ValveMask = v996,
                        OnP = v995.OnP,
                        Oops = v995.OopsT ~= nil,
                        Entrance = v995.EntranceAnim
                    };
                end;

                return v993;
            end;

            if p972 == "dance" then
                local Character = LocalPlayer.Character;

                if Character then
                    if type(p973) ~= "string" or not u853[p973] then
                        p973 = nil;
                    end;

                    u44[Character] = p973;
                end;

                task.defer(scanDancers);

                return true;
            end;

            if p972 == "dancers" then
                local v997 = {};

                for i, v in u41 do
                    v997[i.Name] = {
                        Style = v.Style,
                        W = v.W,
                        DW = v.DW,
                        PlantR = v.PlantR,
                        PlantL = v.PlantL,
                        ToeR = v.ToeR,
                        ToeL = v.ToeL,
                        ClampR = v.ClampR,
                        ClampL = v.ClampL,
                        Kind = v.Rig.Kind,
                        AC = v.Rig.AC,
                        IK = v.LegR ~= nil
                    };
                end;

                return v997;
            end;

            if p972 ~= "curves" then
                return "unknown command";
            end;

            local v998 = {};

            for i, v in Curves do
                local v999 = Ease.length(v);
                local v1000 = v;
                local v1001 = {};

                for i2 = 0, math.ceil((v999 + 0.1) * 60) do
                    local v1002 = Ease.curve(v1000, i2 / 60) * 1000 + 0.5;
                    v1001[#v1001 + 1] = math.floor(v1002) / 1000;
                    local _ = i2;
                end;

                v998[i] = {
                    dt = 0.016666666666666666,
                    length = v999,
                    v = v1001
                };
            end;

            return v998;
        end;

        local Mic = u45.Mic;

        if Mic and (p973 == false or (p973 == nil or type(p973) == "table" and (p973.chair and p973.chair ~= Mic.Chair))) then
            Mic.Marker:SetAttribute("Spot", nil);
            Mic.Marker:SetAttribute("StandRoot", nil);
            Mic.Marker:SetAttribute("SeatHeight", Mic.Seat);
            Mic.Marker:SetAttribute("HomeSeat", nil);
            Mic.Marker.CFrame = Mic.At;

            if Mic.Model.Parent then
                Mic.Model:PivotTo(Mic.Body);
            end;

            u43[Mic.Chair] = nil;
            u45.Mic = nil;
            u45.MicBeat = nil;
            EncoreSet.Dev(nil);
        end;

        if type(p973) == "table" then
            local v1003 = p973.chair or "ALTO_LEAD";
            local v1004 = u39[v1003];
            local v1005 = markerOf(v1003);

            if not (v1004 and v1005) then
                return "no musician in " .. tostring(v1003);
            end;

            if not u45.Mic then
                u45.Mic = {
                    Chair = v1003,
                    Marker = v1005,
                    At = v1005.CFrame,
                    Seat = v1005:GetAttribute("SeatHeight"),
                    Model = v1004.Model,
                    Body = v1004.Model:GetPivot()
                };
                local v1006 = typeof(p973.spot) == "Vector3" and (p973.spot or Vector3.new(-1.4, 2.94, -5.2)) or Vector3.new(-1.4, 2.94, -5.2);
                v1005.CFrame = CFrame.lookAt(v1006, v1006 + Vector3.new(0, 0, 1));
                v1005:SetAttribute("HomeSeat", v1005:GetAttribute("SeatHeight"));
                v1005:SetAttribute("SeatHeight", nil);
                v1005:SetAttribute("StandRoot", 3.19);
                v1005:SetAttribute("Spot", "Mic");
                v1004.Model:PivotTo(v1005.CFrame * CFrame.new(0, 3.19, 0));
            end;

            local v1007;

            if type(p973.keep) == "table" then
                v1007 = {};

                for _, v in p973.keep do
                    v1007[v] = true;
                end;
            else
                v1007 = nil;
            end;

            EncoreSet.Dev({
                Chair = v1003,
                Keep = v1007
            });
            local v1008 = p973.play ~= false;
            u43[v1003] = {
                chair = v1003,
                inst = p973.inst,
                up = v1008,
                sound = v1008,
                style = p973.style
            };
            u45.MicBeat = p973.beat;
        end;

        u397();
        local v1009 = u51.micChair and u39[u51.micChair];
        local v1010;

        if v1009 then
            v1010 = v1009.MicPose;
        else
            v1010 = v1009;
        end;

        local v1011;

        if v1009 then
            v1011 = v1009.Model:FindFirstChild("HumanoidRootPart");
        else
            v1011 = v1009;
        end;

        local v1012 = {
            Chair = u51.micChair,
            Hidden = EncoreSet.Hidden()
        };
        local v1013;

        if v1009 then
            v1013 = v1009.Seated;
        else
            v1013 = v1009;
        end;

        v1012.Seated = v1013;
        local v1014;

        if v1009 then
            v1014 = v1009.Ground;
        else
            v1014 = v1009;
        end;

        v1012.Ground = v1014;
        local v1015;

        if v1009 then
            v1015 = v1009.FloorGap;
        else
            v1015 = v1009;
        end;

        v1012.FloorGap = v1015;
        v1012.Root = v1011 and { v1011.Position.X, v1011.Position.Y, v1011.Position.Z };
        local v1016;

        if v1010 then
            v1016 = table.clone(v1010.P);
        else
            v1016 = v1010;
        end;

        v1012.P = v1016;
        local v1017;

        if v1010 then
            v1017 = table.clone(v1010.RF);
        else
            v1017 = v1010;
        end;

        v1012.RF = v1017;

        if v1010 then
            v1010 = table.clone(v1010.LF);
        end;

        v1012.LF = v1010;
        v1012.Clamp = v1009 and { v1009.Clamp.R, v1009.Clamp.L };
        v1012.Plant = v1009 and { v1009.Plant.R, v1009.Plant.L };

        return v1012;
    end;

    BindableFunction.Parent = LocalPlayer;
end;

function u7.NewPreview(p1018, p1019, u1020, p1021) -- Line: 4132
    -- upvalues: Chairs (copy), newMusician (copy), u15 (copy), u16 (copy), markerOf (copy), u69 (copy), attachProp (copy), attachSticks (copy), Settings (copy), poseMusicianR15 (copy), poseMusicianR6 (copy)
    local u1022 = p1021 or {};
    local u1023 = not Chairs.ById[p1019] and "ALTO_LEAD" or p1019;
    local u1024 = newMusician(u1023, {
        Preview = true,
        Model = p1018,
        Player = u1022.Player
    });
    local v1025 = u1022.Play ~= false;
    u1024.Force = {
        up = v1025,
        sound = v1025
    };
    u1024.Anim = u1022.Anim;
    u1024.FinishItem = u1022.Finish;
    local v1026 = u1023;
    local v1027 = u15[u1020];

    if not v1027 then
        if u1020 and u16[u1020] then
            v1027 = "HandPerc";
        else
            local v1028 = markerOf(v1026);

            if v1028 then
                v1028 = v1028:GetAttribute("AnimSet");
            end;

            v1027 = u69[v1028] or "HandPerc";
        end;
    end;

    u1024.Family = v1027;
    u1024.Inst = u1020;
    attachProp(u1024, u1020, u1022.Player);

    local function sticks() -- Line: 4146
        -- upvalues: u1024 (copy), u1020 (copy), attachSticks (ref)
        if u1024.Sticks then
            u1024.Sticks:Destroy();
            u1024.Sticks = nil;
        end;

        if u1020 == "Drums" or (u1020 == "Brushes" or u1020 == "Vibraphone") then
            attachSticks(u1024, u1020 == "Brushes", u1020 == "Vibraphone");
        end;
    end;

    if u1024.Sticks then
        u1024.Sticks:Destroy();
        u1024.Sticks = nil;
    end;

    if u1020 == "Drums" or (u1020 == "Brushes" or u1020 == "Vibraphone") then
        attachSticks(u1024, u1020 == "Brushes", u1020 == "Vibraphone");
    end;

    local u1029 = {
        turnEdge = (1 / 0),
        meter = 4,
        phase = "Performing",
        performing = true,
        featured = {},
        mate = {},
        stats = {
            Joints = 0
        }
    };
    local os_clock_ret = os.clock();

    return {
        Musician = u1024,

        Step = function(p1030) -- Line: 4159, Name: Step
            -- upvalues: u1024 (copy), u1029 (copy), Settings (ref), os_clock_ret (copy), poseMusicianR15 (ref), u1023 (ref), poseMusicianR6 (ref)
            if not (u1024.Model.Parent and (u1024.Rig and u1024.Rig.Count > 0)) then
                return;
            end;

            local os_clock_ret2 = os.clock();
            u1029.clock = os_clock_ret2;
            u1029.now = os_clock_ret2;
            u1029.still = Settings.Get().ReducedMotion == true;
            u1029.noBob = Settings.Get().HeadBob == false;
            u1029.spb = 0.5;
            u1029.origin = os_clock_ret;
            u1029.beat = (os_clock_ret2 - os_clock_ret) / 0.5;
            u1029.mbeat = u1029.beat;
            u1029.mspb = 0.5;
            u1029.beatPhase = u1029.beat % 1;
            local v1031;

            if u1024.Force.sound == true then
                v1031 = not u1029.still;
            else
                v1031 = false;
            end;

            u1029.grooving = v1031;
            u1029.stats.Joints = 0;
            local math_min_ret = math.min(p1030 or 0.016666666666666666, 0.1);

            if u1024.Rig.Kind == "R15" then
                poseMusicianR15(u1024, u1023, u1029, math_min_ret);

                return;
            end;

            poseMusicianR6(u1024, u1023, u1029, math_min_ret);
        end,

        SetAnim = function(p1032) -- Line: 4180, Name: SetAnim
            -- upvalues: u1024 (copy)
            u1024.Anim = p1032;
        end,

        SetPlay = function(p1033) -- Line: 4183, Name: SetPlay
            -- upvalues: u1024 (copy)
            local Force = u1024.Force;
            u1024.Force.up = p1033 == true;
            Force.sound = p1033 == true;
        end,

        SetFinish = function(p1034) -- Line: 4186, Name: SetFinish
            -- upvalues: u1024 (copy), attachProp (ref), u1022 (ref), u1020 (copy), attachSticks (ref)
            u1024.FinishItem = p1034;
            attachProp(u1024, u1024.Inst, u1022.Player);

            if u1024.Rig and u1024.Sticks then
                if u1024.Sticks then
                    u1024.Sticks:Destroy();
                    u1024.Sticks = nil;
                end;

                if u1020 == "Drums" or (u1020 == "Brushes" or u1020 == "Vibraphone") then
                    attachSticks(u1024, u1020 == "Brushes", u1020 == "Vibraphone");
                end;
            end;
        end,

        Seated = function() -- Line: 4193, Name: Seated
            -- upvalues: u1024 (copy)
            return u1024.Seated == true;
        end,

        Prop = function() -- Line: 4196, Name: Prop
            -- upvalues: u1024 (copy)
            return u1024.Prop;
        end,

        Destroy = function() -- Line: 4199, Name: Destroy
            -- upvalues: u1024 (copy)
            if u1024.Prop then
                u1024.Prop:Destroy();
                u1024.Prop = nil;
            end;

            if u1024.Sticks then
                u1024.Sticks:Destroy();
                u1024.Sticks = nil;
            end;
        end
    };
end;

function u7.Start(p1035) -- Line: 4212
    -- upvalues: u7 (copy), CollectionService (copy), trackPatron (copy), u397 (ref), scanDancers (copy), State (copy), EncoreSet (copy), RunService (copy), restoreOverlays (copy), animate (copy), devHook (copy)
    u7.Gameplay = p1035;

    for _, v in CollectionService:GetTagged("JBS_CrowdNpc") do
        trackPatron(v);
    end;

    CollectionService:GetInstanceAddedSignal("JBS_CrowdNpc"):Connect(trackPatron);
    task.spawn(function() -- Line: 4218
        -- upvalues: u397 (ref), scanDancers (ref)
        while true do
            debug.profilebegin("JBS StageScan");
            local success, result = pcall(u397);
            debug.profileend();

            if not success then
                warn("[JBS] stage scan:", result);
            end;

            debug.profilebegin("JBS DancerScan");
            local success2, result2 = pcall(scanDancers);
            debug.profileend();

            if not success2 then
                warn("[JBS] dancer scan:", result2);
            end;

            task.wait(1);
        end;
    end);
    State.SessionChanged:Connect(function() -- Line: 4236
        -- upvalues: u397 (ref)
        task.defer(function() -- Line: 4237
            -- upvalues: u397 (ref)
            pcall(u397);
        end);
    end);
    EncoreSet.Start(function() -- Line: 4241
        -- upvalues: u397 (ref)
        pcall(u397);
    end);
    RunService.PreAnimation:Connect(restoreOverlays);
    local u1036 = {};
    RunService.PreSimulation:Connect(function(p1037) -- Line: 4246
        -- upvalues: animate (ref), u1036 (copy)
        debug.profilebegin("JBS StageAnim");
        local success, result = pcall(animate, p1037);
        debug.profileend();

        if not (success or u1036[result]) then
            u1036[result] = true;
            warn("[JBS] stage animate:", result);
        end;
    end);
    local success, result = pcall(devHook);

    if not success then
        warn("[JBS] anim dev hook:", result);
    end;
end;

return u7;