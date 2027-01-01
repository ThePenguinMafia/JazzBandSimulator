-- Decompiled with Potassium's decompiler.

local u1 = {
    Version = "0.1.0",
    MaxServerPlayers = 40,
    MaxMusicians = 20,
    Phase = {
        VotingSeconds = 10,
        RevealSeconds = 3.5,
        PrepareSeconds = 2.5,
        CountInBeats = 4,
        ApplauseSeconds = 3,
        LateHitSeconds = 8,
        ResultsSeconds = 8,
        ArriveCapSeconds = 20
    },
    Voting = {
        Options = 3,
        RecentHistory = 35,
        XmasWeight = 0.47,
        LostRest = 8,
        WaitGrow = 3,
        WaitDue = 2.5,
        DryBoost = 0.5
    },
    Songs = {
        LiveRightsGate = true,
        NoSongsNotice = "The band has no songs cleared for public play yet."
    },
    Judgements = { {
            Name = "Perfect",
            Window = 33,
            Weight = 1
        }, {
            Name = "Great",
            Window = 65,
            Weight = 0.75
        }, {
            Name = "Good",
            Window = 100,
            Weight = 0.5
        }, {
            Name = "Bad",
            Window = 140,
            Weight = 0.25
        } },
    MissWeight = 0,
    Hold = {
        Head = 0.4,
        Sustain = 0.4,
        Complete = 0.2,
        ReleaseGrace = 0.05
    },
    Difficulties = {
        {
            Id = "Beginner",
            Name = "Easy",
            WindowScale = 1,
            CashMult = 0.8,
            Blurb = "80% Jazz Cash",
            Color = Color3.fromRGB(58, 160, 112)
        },
        {
            Id = "Easy",
            Name = "Intermediate",
            WindowScale = 1,
            CashMult = 1,
            Blurb = "100% Jazz Cash",
            Color = Color3.fromRGB(64, 150, 150)
        },
        {
            Id = "Hard",
            Name = "Hard",
            WindowScale = 1,
            CashMult = 1.25,
            Blurb = "125% Jazz Cash",
            Color = Color3.fromRGB(224, 124, 52)
        },
        {
            Id = "Virtuoso",
            Name = "Virtuoso",
            WindowScale = 1,
            CashMult = 1.5,
            Blurb = "150% Jazz Cash",
            Color = Color3.fromRGB(255, 0, 16)
        },
        {
            Id = "Legend",
            Name = "Jazz Legend",
            WindowScale = 1,
            CashMult = 1.75,
            Blurb = "175% Jazz Cash",
            Rank = "Club Regular",
            Color = Color3.fromRGB(236, 186, 60)
        }
    },
    DefaultDifficulty = "Easy",
    DefaultNoteSpeed = 1.5,
    RetiredDifficulties = {
        Normal = "Easy",
        Expert = "Hard"
    },
    Grades = { {
            Grade = "S+",
            Min = 98
        }, {
            Grade = "S",
            Min = 95
        }, {
            Grade = "A",
            Min = 90
        }, {
            Grade = "B",
            Min = 80
        }, {
            Grade = "C",
            Min = 70
        }, {
            Grade = "D",
            Min = 50
        }, {
            Grade = "F",
            Min = 0
        } },
    Audio = {
        SampleSet = "GS2",
        OwnKeys = true,
        DrumKit = "B4",
        DrumKitLeanOwn = "GS2",
        Lookahead = 0.3,
        LiveOwnMaxOffset = 0.12,
        LiveOwnMaxTouch = 0.3,
        OwnFillVolume = 0.6,
        MineLift = 4,
        PerformDuck = 0.8,
        DrumLift = 1.4125375446227544,
        OtherMistakeLift = 1.1220184543019633,
        ImprovLead = 0.28,
        RemoteImprovFallback = 0.06,
        ImprovMinTap = 0.08,
        DrumAccents = {
            Band = true,
            Own = false
        },
        LayerFiles = {
            Touch = false,
            Other = true
        },
        Feel = {
            Ms = 6,
            JitterMs = 3,
            Cents = 4,
            JitterCents = 1.5,
            Vel = 0.04,
            Scale = {
                DRUMS = 0.3,
                BASS = 0.5,
                PIANO = 0.7,
                ACCESSORY = 0.7,
                GUITAR = 0.7,
                PERC = 0.7
            }
        },
        Probe = {
            Every = 2.5,
            Idle = 6,
            Lead = 0.02,
            Wait = 2.5,
            Keep = 10,
            Margin = 0.15,
            Min = 0.3,
            Max = 1.5,
            Fall = 0.02,
            TouchStart = 0.6,
            NoSignal = 4
        },
        InstTrim = {
            Vibraphone = 0.8912509381337456
        },
        SoloMix = {
            Duck = 0.8,
            DuckOwn = 0.6,
            Slot = 1.45,
            CompShare = 0.8,
            KitSolo = {
                Drums = 2,
                Brushes = 2
            },
            Lift = {
                AltoSax = 1.3,
                TenorSax = 1.55,
                BariSax = 1.5,
                Trumpet = 1.05,
                Trombone = 1.1,
                BassTrombone = 1.25,
                Piano = 1.2,
                JazzGuitar = 4,
                UprightBass = 1.2,
                Drums = 1.3,
                Vibraphone = 1.7,
                Clarinet = 1.2,
                Flute = 1.2,
                EPiano = 1.3,
                Organ = 2.15,
                ElectricBass = 1.4,
                Other = 1.3
            }
        },
        AccessoryLead = {
            Chair = "ACCESSORY",
            Prio = 65,
            Band = {
                Flute = 1.45,
                Clarinet = 1.5,
                Vibraphone = 1.9
            },
            Level = {
                Flute = 1.07,
                Clarinet = 1.45
            },
            Own = {
                Flute = 1.5,
                Clarinet = 1.56,
                Vibraphone = 1.75
            },
            OwnLevel = {
                Flute = 0.79
            },
            Songs = {
                Spain = {
                    Level = {
                        Flute = 1.35
                    },
                    OwnLevel = {
                        Flute = 1
                    }
                },
                SongOfStorms = {
                    Level = {
                        Flute = 1.35
                    },
                    OwnLevel = {
                        Flute = 1
                    }
                }
            }
        },
        Mistake = {
            Sour = 1.05,
            Kit = 0.6,
            Own = 0.85,
            NoiseGap = 0.45,
            Kind = {
                miss = 0.85,
                crack = 1,
                wrong = 1
            },
            Noise = {
                Brass = 0.92
            }
        },
        Armed = {
            Speed = 0.0001,
            Lead = 0.3,
            Ready = 0.05,
            MaxAge = 12,
            PerKey = 3,
            PerKeyThin = 2,
            Own = 4,
            OwnTouch = 3,
            Max = 48,
            MaxTouch = 40,
            MaxPerc = 56,
            Skip = "A8",
            Borrow = 5,
            Soon = 0.1,
            HandOver = 0.03,
            Tail = 1.5,
            Shift = 1
        },
        VoicesPerBank = {
            Saxes = 32,
            Brass = 32,
            Winds = 12,
            Keys = 20,
            EKeys = 16,
            Strings = 12,
            Perc = 22
        },
        Phone = {
            TouchLevel = 1,
            TouchFloor = 1,
            Budget = 40,
            Stage = 14,
            Least = 6,
            Aside = 6,
            AsideFor = 1.2,
            AsideEvery = 5,
            AsideRest = 60,
            YieldBack = 8,
            YieldMax = 18,
            Window = 0.04,
            GapDb = 18,
            MaxGap = 0.6,
            StepWindow = 6,
            StepDownAt = 0.03,
            StepUpAfter = 30,
            SlowAt = 1,
            Trial = 2,
            Block = 120,
            Levels = { {
                    Starts = 10,
                    Voices = 32,
                    TouchVoices = 30
                }, {
                    Starts = 8,
                    Voices = 26
                }, {
                    Starts = 6,
                    Voices = 20
                } },
            Lean = {
                System = 2,
                Reserve = 3,
                MistakePrio = 95,
                HandOver = 0.03,
                Shares = { 1, 0.8, 0.65 },
                Merge = {
                    Pitch = 0.01,
                    Start = 0.025,
                    Length = 0.06
                },
                Test = {
                    First = 8,
                    Step = 4,
                    Every = 0.3,
                    Grace = 1.2,
                    Hear = 0.005,
                    Fresh = 0.25,
                    Flat = 2,
                    DropAfter = 0.4,
                    Max = 112,
                    Secs = 8,
                    Hold = 1,
                    Quiet = 1,
                    NoSignalAfter = 1.5,
                    Factor = 0.6,
                    Min = 20,
                    Most = 48,
                    NoSignalBudget = 32
                },
                TestMode = {
                    Attribute = "JBS_PhoneMixTest",
                    Margin = 0.2,
                    MarginLeast = 8,
                    Most = 64,
                    Least = 10,
                    Lead = 0.24
                }
            },
            SoloStatic = {
                BandThaw = true,
                SoftStop = "Lean",
                RelayChoke = true,
                Log = true
            }
        },
        StageEmitterCurve = {
            [0] = 1,
            [40] = 0.92,
            [90] = 0.62,
            [160] = 0.3,
            [260] = 0.08,
            [340] = 0
        },
        DefaultVolumes = {
            Master = 1,
            Band = 0.5,
            Mine = 0.5,
            Crowd = 0.8,
            Ambience = 0.6,
            UI = 0.7
        },
        BandTracks = {
            Places = {
                Test = {
                    Id = 104144081829376,
                    On = true
                },
                Live = {
                    Id = 115705328300641,
                    On = true
                }
            },
            Default = {
                phone = "BandOwn",
                console = "BandOwn",
                pc = "Off"
            },
            ModeAttribute = "JBS_BandTracks",
            CheckAttribute = "JBS_TrackCheck",
            LoadOrder = { 3, 4, 2, 1 },
            LoadAtOnce = 2,
            LoadGive = 8,
            LeaderAt = 4,
            LeaderMax = 2,
            KeepFor = 10,
            GiveUp = {
                Songs = 3,
                Window = 4,
                Rest = 5
            },
            LeadLook = 0.35,
            GapRest = true,
            HornSection = "File",
            LevelTol = 0.001,
            ToneCheck = {
                Lo = 200,
                Hi = 5000
            },
            Report = {
                First = 3,
                Every = 10
            },
            Lead = 0.6,
            CommitMargin = 0.05,
            Guard = 0.025,
            Ramp = 0.025,
            LevelRamp = 0.05,
            Pad = 0.35,
            LookBars = 2,
            FloorMargin = 0.15,
            Rest = {
                Note = 0.07,
                Kit = 0.32,
                Mark = 0.4,
                Margin = 0.02
            },
            Level = 1,
            OwnLevel = 1,
            FillLevel = nil,
            SoftLevel = 0.207,
            VoicesPerFile = 1,
            HornMiss = "Keep",
            RhythmChairs = {
                DRUMS = true,
                BASS = true,
                PIANO = true,
                GUITAR = true,
                ACCESSORY = true
            },
            StudioLocal = false,
            LengthTol = 0.05,
            StartTol = 0.06,
            SlipMax = 0.09,
            CatchUp = {
                From = 0.01,
                Till = 0.003,
                By = 0.006,
                Win = 0.5,
                Least = 12
            },
            DriftMax = 0.025,
            Dropout = {
                Quiet = 0.005,
                For = 0.7,
                Note = 0.5
            },
            SilentStop = 2,
            RewindLead = 0.3,
            PredictLead = {
                Every = 0.25,
                Ahead = 3,
                Step = 0.1
            },
            Teardown = 8,
            PrepPerFrame = 4,
            HeardMin = 0.06,
            DriftEvery = 0.25
        }
    },
    PhoneProfile = true,
    LowDetailAuto = true,
    LowDetailShadows = true,
    LowDetailShop = false,
    SoloLights = {
        On = true,
        Dim = 0.35,
        StageDim = 0.5,
        In = 1,
        Out = 1.5,
        Hold = 3,
        Encore = true
    },
    EarnScale = 0.7
};

function u1.Earn(p2: number) -- Line: 564
    -- upvalues: u1 (copy)
    if type(p2) ~= "number" or p2 <= 0 then
        return 0;
    end;

    local math_floor_ret = math.floor(p2 * u1.EarnScale + 0.5);

    return math.max(1, math_floor_ret);
end;

u1.SongPay = {
    CashTop = 150,
    RepTop = 40,
    Max = 200,
    Difficulty = {
        Beginner = 0.457,
        Easy = 0.571,
        Hard = 0.714,
        Virtuoso = 0.857,
        Legend = 1
    },
    Grade = {
        ["S+"] = 1,
        S = 0.9,
        A = 0.8,
        B = 0.7,
        C = 0.6,
        D = 0.5,
        F = 0.25
    }
};
u1.Rewards = {
    VipBonus = 0.5,
    XmasBonus = 0.15,
    MinParticipation = 0.35,
    ChairXPPerSong = 120,
    NewBestMinAccuracy = 70,
    NewBestDailyMax = 5,
    MasteryLevel = u1.Earn(10),
    MasteryMilestone = {
        [5] = u1.Earn(50),
        [10] = u1.Earn(100),
        [25] = u1.Earn(250),
        [50] = u1.Earn(500),
        [75] = u1.Earn(750),
        [100] = u1.Earn(1500)
    },
    NewBest = u1.Earn(20),
    FeaturedSong = u1.Earn(20),
    FtueSteps = {
        FirstChair = u1.Earn(10),
        FirstVote = u1.Earn(10),
        FirstSong = u1.Earn(25)
    }
};
u1.Solo = {
    CastLeadSeconds = 8,
    RecastMarginSeconds = 5,
    SpliceAheadSeconds = 5,
    CooldownSolos = 5,
    WaitGrow = 2,
    WaitDue = 2,
    ActiveParticipation = 0.35,
    ParticipationSmoothing = 0.5
};
u1.Ready = {
    CapSeconds = 5,
    PollSeconds = 0.1
};
u1.Leaderboard = {
    Store = "JBS_Reputation_v1",
    WriteSeconds = 180,
    ReadSeconds = 150,
    Top = 10
};
u1.LiveOps = {
    WeekendEnabled = true,
    WeekendStartDay = 4,
    WeekendStartHour = 18,
    WeekendEndDay = 0,
    WeekendEndHour = 0,
    WeekendShowEvery = 2,
    CommunityEnabled = true,
    CommunityReward = 100,
    CommunityFlushSeconds = 60,
    CommunityShards = 8,
    FeaturedEnabled = true,
    FeaturedSong = "",
    CommunityGoals = { 2000, 5000, 10000 }
};
u1.Improv = {
    MaxEventsPerSecond = 24,
    MaxOffsPerSecond = 48,
    OffBurst = 64,
    TimeTolerance = 0.9,
    StatsMinNotes = 8,
    LeapLimit = 9,
    HomeBand = 9,
    OctaveSlack = 2,
    OctaveKeys = { "Return", "LeftShift" },
    OctavePad = {
        Spec = { "ButtonR1", "ButtonL1" },
        Shoulders = {}
    }
};
u1.Audience = {
    ReactionCooldown = 0.6,
    ReactionBurst = 5,
    TipMin = 1,
    TipLargeConfirm = 50,
    TipMinAccountDays = 3,
    TipPresets = { 10, 50, 100 }
};
u1.Lobby = {
    QuizMinAnswer = 1,
    QuizTimeout = 45,
    QuizSendInstrument = true,
    QuizReward = u1.Earn(5),
    QuizDailyCap = u1.Earn(100)
};
u1.Stage = {
    GuardInterval = 0.5,
    JoinMarginSeconds = 0.6
};
u1.MidSong = {
    LeadSeconds = 3,
    AutoLeadSeconds = 6,
    AutoTuneSeconds = 8,
    MinLeftSeconds = 15,
    FullShare = 0.5
};
u1.Lounge = {
    CornerX = -46,
    CornerZ = 60,
    RX = 30,
    RZ = 42,
    GateZ = 21.3,
    FloorY = 11.5,
    Height = 16,
    Margin = 0.7,
    CheckSeconds = 0.4,
    NoticeSeconds = 6
};
u1.Throws = {
    Cooldown = 2.5,
    PerSolo = 4,
    PerSoloTotal = 40,
    GlobalPerSecond = 6,
    GlobalBurst = 12,
    TomatoPrice = 10,
    SnowballPrice = 20,
    Encore = {
        PerSolo = 12,
        PerSoloTotal = 150
    }
};
u1.Encore = {
    Spot = Vector3.new(-1.4, 2.94, -5.2),
    StandRoot = 3.19,
    BannerSeconds = 3.4,
    BlackSeconds = 0.5,
    SettleMin = 0.5,
    SettleMax = 3,
    OutroBack = 1.1,
    OutroSeconds = 1.6,
    OutroLead = 0.25,
    HoldEvery = 0.25,
    AtChair = {
        Piano = true,
        EPiano = true,
        Organ = true,
        Accordion = true,
        Drums = true,
        Brushes = true,
        UprightBass = true,
        ElectricBass = true,
        Vibraphone = true,
        Congas = true,
        Bongos = true,
        JazzGuitar = true
    }
};
u1.Duet = {
    InviteSeconds = 45,
    DeclineCooldown = 60,
    IntentTTL = 600,
    PromptOpen = 45,
    BoughtWait = 30,
    HushHold = 20,
    Spots = {
        Side = 2.4,
        Yaw = 12
    },
    Pianos = {
        Seat = 1.25,
        L = {
            At = Vector3.new(-7, 2.97, -10.6),
            Look = Vector3.new(1, 0, 0)
        },
        R = {
            At = Vector3.new(4.2, 2.97, -5.7),
            Look = Vector3.new(-1, 0, 0)
        }
    }
};
u1.DanceFloor = {
    Margin = 4,
    Height = 8
};
u1.Shows = {
    EverySongs = 3,
    Rotation = { "BigBandNight", "LateNight", "JamSession", "SectionShowcase", "SoloShowcase" },
    Defs = {
        Standard = {
            Name = "Big Band Performance",
            Blurb = "The full band, written charts and featured solos."
        },
        BigBandNight = {
            Name = "Big Band Night",
            Blurb = "High-energy charts and a full-band shout chorus.",
            MinBPM = 140,
            Feels = {
                Swing = true,
                Bebop = true,
                TwoBeat = true,
                Latin = true
            }
        },
        LateNight = {
            Name = "Late Night Jazz",
            Blurb = "Cool jazz, ballads and smooth grooves.",
            MaxBPM = 120,
            Feels = {
                Ballad = true,
                Smooth = true,
                Waltz = true,
                Shuffle = true,
                Fusion = true
            }
        },
        JamSession = {
            Name = "Jam Session",
            Blurb = "Extra solo turns over the changes. Everyone can play: written solos for all, improvisation with the pass."
        },
        SectionShowcase = {
            Name = "Section Showcase",
            Blurb = "One section takes every solo."
        },
        SoloShowcase = {
            Name = "Solo Showcase",
            Blurb = "One featured musician, the whole band behind them."
        }
    },
    Sections = { "Saxophones", "Trumpets", "Trombones", "Rhythm" }
};
u1.Battle = {
    InviteSeconds = 30,
    GridToleranceMs = 70
};
u1.Ovation = {
    EnsembleMin = 94,
    EnsembleMinHumans = 3,
    Cooldown = 240
};
u1.Crowd = {
    TablePairs = 5,
    TableSingles = 6,
    TableFours = 1,
    Random = 12,
    RandomKeepTables = 6,
    Patrons = 36,
    DinerGroups = { { 1 }, { 3 }, { 6, 7 } }
};
u1.NpcHair = { 63690008, 376526888, 376524487, 376527350, 376548738, 62234425, 16630147, 323476364, 11913660, 17877340, 185812332, 26658141, 15913837, 13745548, 212967757, 233615637, 498747460, 13476917, 20573078, 62246484, 398673196, 80921949, 29952810, 62745990, 417457139, 1708329071, 13477818, 16157972, 20010032, 3814474927, 2956239660 };
u1.Replay = {
    MaxSaved = 5,
    MaxEvents = 256
};
u1.DataStore = {
    Name = "JBS_PlayerData_v1",
    AutosaveSeconds = 120,
    LeaseSeconds = 300,
    LoadDeadlineSeconds = 20,
    LoadRetrySeconds = 4,
    CloseWaitSeconds = 25,
    StudioCloseWaitSeconds = 3,
    PushSeconds = 0.4,
    PushQuietSeconds = 2,
    SchemaVersion = 5,
    MaxReceiptHistory = 60
};

return u1;