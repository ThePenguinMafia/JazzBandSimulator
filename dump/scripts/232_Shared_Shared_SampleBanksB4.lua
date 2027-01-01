-- Decompiled with Potassium's decompiler.

return {
    Source = "GeneralUser GS v2.0.3 (build/sound_refresh_2026-12-16/drums/make_kits.py, version new)",
    Base = "mf",
    TrimDb = -0.17,
    StudioLocal = false,
    Layers = {
        p = 34,
        mf = 56,
        f = 90
    },
    Filter = {
        FilterType = "Lowpass24dB",
        Frequency = 12000
    },
    Files = {
        GS3_new_p = {
            Local = "rbxasset://sounds/jbs/JBS_GS3_new_p.wav",
            Cloud = "rbxassetid://124828441527484",
            Seconds = 24.9,
            Bank = "Perc",
            Layer = "p"
        },
        GS3_new_p_2 = {
            Local = "rbxasset://sounds/jbs/JBS_GS3_new_p_2.wav",
            Cloud = "rbxassetid://93244465970593",
            Seconds = 26.22,
            Bank = "Perc",
            Layer = "p"
        },
        GS3_new_p_3 = {
            Local = "rbxasset://sounds/jbs/JBS_GS3_new_p_3.wav",
            Cloud = "rbxassetid://111309817323399",
            Seconds = 18.38,
            Bank = "Perc",
            Layer = "p"
        },
        GS3_new_mf = {
            Local = "rbxasset://sounds/jbs/JBS_GS3_new_mf.wav",
            Cloud = "rbxassetid://116397067911936",
            Seconds = 26.76,
            Bank = "Perc",
            Layer = "mf"
        },
        GS3_new_mf_2 = {
            Local = "rbxasset://sounds/jbs/JBS_GS3_new_mf_2.wav",
            Cloud = "rbxassetid://100773155846486",
            Seconds = 26.22,
            Bank = "Perc",
            Layer = "mf"
        },
        GS3_new_mf_3 = {
            Local = "rbxasset://sounds/jbs/JBS_GS3_new_mf_3.wav",
            Cloud = "rbxassetid://93330258175700",
            Seconds = 19.34,
            Bank = "Perc",
            Layer = "mf"
        },
        GS3_new_f = {
            Local = "rbxasset://sounds/jbs/JBS_GS3_new_f.wav",
            Cloud = "rbxassetid://113704794358419",
            Seconds = 24.9,
            Bank = "Perc",
            Layer = "f"
        },
        GS3_new_f_2 = {
            Local = "rbxasset://sounds/jbs/JBS_GS3_new_f_2.wav",
            Cloud = "rbxassetid://133469379529457",
            Seconds = 26.22,
            Bank = "Perc",
            Layer = "f"
        },
        GS3_new_f_3 = {
            Local = "rbxasset://sounds/jbs/JBS_GS3_new_f_3.wav",
            Cloud = "rbxassetid://128546237555827",
            Seconds = 18.38,
            Bank = "Perc",
            Layer = "f"
        }
    },
    Lean = { "GS3_new_mf", "GS3_new_mf_2", "GS3_new_mf_3" },
    Hits = {
        Crash = {
            Lean = "GS3_new_mf_2",
            Takes = {
                p = { {
                        File = "GS3_new_p_2",
                        Start = 17.25,
                        Length = 4.3,
                        Gain = 0.5719
                    }, {
                        File = "GS3_new_p_2",
                        Start = 21.67,
                        Length = 4.3,
                        Gain = 0.56206
                    }, {
                        File = "GS3_new_p_3",
                        Start = 0.25,
                        Length = 3.6,
                        Gain = 0.57813
                    } },
                mf = { {
                        File = "GS3_new_mf_2",
                        Start = 17.25,
                        Length = 4.3,
                        Gain = 0.54296
                    }, {
                        File = "GS3_new_mf_2",
                        Start = 21.67,
                        Length = 4.3,
                        Gain = 0.55205
                    }, {
                        File = "GS3_new_mf_3",
                        Start = 0.25,
                        Length = 3.6,
                        Gain = 0.58547
                    } },
                f = { {
                        File = "GS3_new_f_2",
                        Start = 17.25,
                        Length = 4.3,
                        Gain = 0.57207
                    }, {
                        File = "GS3_new_f_2",
                        Start = 21.67,
                        Length = 4.3,
                        Gain = 0.56812
                    }, {
                        File = "GS3_new_f_3",
                        Start = 0.25,
                        Length = 3.6,
                        Gain = 0.54016
                    } }
            }
        },
        CrossStick = {
            Lean = "GS3_new_mf",
            Takes = {
                p = { {
                        File = "GS3_new_p",
                        Start = 5.99,
                        Length = 0.3,
                        Gain = 0.96559
                    }, {
                        File = "GS3_new_p",
                        Start = 6.41,
                        Length = 0.3,
                        Gain = 0.96997
                    }, {
                        File = "GS3_new_p",
                        Start = 6.83,
                        Length = 0.3,
                        Gain = 0.90846
                    } },
                mf = { {
                        File = "GS3_new_mf",
                        Start = 7.85,
                        Length = 0.3,
                        Gain = 0.90884
                    }, {
                        File = "GS3_new_mf",
                        Start = 8.27,
                        Length = 0.3,
                        Gain = 0.91331
                    }, {
                        File = "GS3_new_mf",
                        Start = 8.69,
                        Length = 0.3,
                        Gain = 0.90846
                    } },
                f = { {
                        File = "GS3_new_f",
                        Start = 5.99,
                        Length = 0.3,
                        Gain = 0.87819
                    }, {
                        File = "GS3_new_f",
                        Start = 6.41,
                        Length = 0.3,
                        Gain = 0.88276
                    }, {
                        File = "GS3_new_f",
                        Start = 6.83,
                        Length = 0.3,
                        Gain = 0.81715
                    } }
            }
        },
        HatClosed = {
            Lean = "GS3_new_mf",
            Takes = {
                p = { {
                        File = "GS3_new_p",
                        Start = 7.25,
                        Length = 0.28,
                        Gain = 0.30972
                    }, {
                        File = "GS3_new_p",
                        Start = 7.65,
                        Length = 0.28,
                        Gain = 0.28422
                    }, {
                        File = "GS3_new_p",
                        Start = 8.05,
                        Length = 0.28,
                        Gain = 0.31609
                    }, {
                        File = "GS3_new_p",
                        Start = 8.45,
                        Length = 0.28,
                        Gain = 0.30911
                    } },
                mf = { {
                        File = "GS3_new_mf",
                        Start = 9.11,
                        Length = 0.28,
                        Gain = 0.31594
                    }, {
                        File = "GS3_new_mf",
                        Start = 9.51,
                        Length = 0.28,
                        Gain = 0.28491
                    }, {
                        File = "GS3_new_mf",
                        Start = 9.91,
                        Length = 0.28,
                        Gain = 0.30829
                    }, {
                        File = "GS3_new_mf",
                        Start = 10.31,
                        Length = 0.28,
                        Gain = 0.30094
                    } },
                f = { {
                        File = "GS3_new_f",
                        Start = 7.25,
                        Length = 0.28,
                        Gain = 0.36234
                    }, {
                        File = "GS3_new_f",
                        Start = 7.65,
                        Length = 0.28,
                        Gain = 0.34834
                    }, {
                        File = "GS3_new_f",
                        Start = 8.05,
                        Length = 0.28,
                        Gain = 0.36248
                    }, {
                        File = "GS3_new_f",
                        Start = 8.45,
                        Length = 0.28,
                        Gain = 0.30438
                    } }
            }
        },
        HatOpen = {
            Lean = "GS3_new_mf",
            Takes = {
                p = { {
                        File = "GS3_new_p",
                        Start = 9.87,
                        Length = 2.1,
                        Gain = 0.26002
                    }, {
                        File = "GS3_new_p",
                        Start = 12.09,
                        Length = 2.1,
                        Gain = 0.21635
                    }, {
                        File = "GS3_new_p",
                        Start = 14.31,
                        Length = 2.1,
                        Gain = 0.2181
                    } },
                mf = { {
                        File = "GS3_new_mf",
                        Start = 11.73,
                        Length = 2.1,
                        Gain = 0.26902
                    }, {
                        File = "GS3_new_mf",
                        Start = 13.95,
                        Length = 2.1,
                        Gain = 0.22838
                    }, {
                        File = "GS3_new_mf",
                        Start = 16.17,
                        Length = 2.1,
                        Gain = 0.22707
                    } },
                f = { {
                        File = "GS3_new_f",
                        Start = 9.87,
                        Length = 2.1,
                        Gain = 0.24594
                    }, {
                        File = "GS3_new_f",
                        Start = 12.09,
                        Length = 2.1,
                        Gain = 0.2305
                    }, {
                        File = "GS3_new_f",
                        Start = 14.31,
                        Length = 2.1,
                        Gain = 0.23126
                    } }
            }
        },
        HatPedal = {
            Lean = "GS3_new_mf",
            Takes = {
                p = { {
                        File = "GS3_new_p",
                        Start = 8.85,
                        Length = 0.22,
                        Gain = 0.28356
                    }, {
                        File = "GS3_new_p",
                        Start = 9.19,
                        Length = 0.22,
                        Gain = 0.28279
                    }, {
                        File = "GS3_new_p",
                        Start = 9.53,
                        Length = 0.22,
                        Gain = 0.29062
                    } },
                mf = { {
                        File = "GS3_new_mf",
                        Start = 10.71,
                        Length = 0.22,
                        Gain = 0.27016
                    }, {
                        File = "GS3_new_mf",
                        Start = 11.05,
                        Length = 0.22,
                        Gain = 0.28279
                    }, {
                        File = "GS3_new_mf",
                        Start = 11.39,
                        Length = 0.22,
                        Gain = 0.31661
                    } },
                f = { {
                        File = "GS3_new_f",
                        Start = 8.85,
                        Length = 0.22,
                        Gain = 0.39284
                    }, {
                        File = "GS3_new_f",
                        Start = 9.19,
                        Length = 0.22,
                        Gain = 0.37037
                    }, {
                        File = "GS3_new_f",
                        Start = 9.53,
                        Length = 0.22,
                        Gain = 0.39434
                    } }
            }
        },
        Kick = {
            Lean = "GS3_new_mf",
            Takes = {
                p = { {
                        File = "GS3_new_p",
                        Start = 0.25,
                        Length = 0.7,
                        Gain = 0.97058
                    }, {
                        File = "GS3_new_p",
                        Start = 1.07,
                        Length = 0.7,
                        Gain = 0.96931
                    }, {
                        File = "GS3_new_p",
                        Start = 1.89,
                        Length = 0.7,
                        Gain = 0.97165
                    } },
                mf = { {
                        File = "GS3_new_mf",
                        Start = 0.25,
                        Length = 0.7,
                        Gain = 0.97372
                    }, {
                        File = "GS3_new_mf",
                        Start = 1.07,
                        Length = 0.7,
                        Gain = 0.97351
                    }, {
                        File = "GS3_new_mf",
                        Start = 1.89,
                        Length = 0.7,
                        Gain = 0.97811
                    } },
                f = { {
                        File = "GS3_new_f",
                        Start = 0.25,
                        Length = 0.7,
                        Gain = 0.99838
                    }, {
                        File = "GS3_new_f",
                        Start = 1.07,
                        Length = 0.7,
                        Gain = 0.98019
                    }, {
                        File = "GS3_new_f",
                        Start = 1.89,
                        Length = 0.7,
                        Gain = 0.97112
                    } }
            }
        },
        Ride = {
            Lean = "GS3_new_mf_2",
            Takes = {
                p = { {
                        File = "GS3_new_p",
                        Start = 16.53,
                        Length = 4,
                        Gain = 1.04513
                    }, {
                        File = "GS3_new_p",
                        Start = 20.65,
                        Length = 4,
                        Gain = 1.03966
                    }, {
                        File = "GS3_new_p_2",
                        Start = 0.25,
                        Length = 4,
                        Gain = 0.98597
                    }, {
                        File = "GS3_new_p_2",
                        Start = 4.37,
                        Length = 4,
                        Gain = 0.95647
                    } },
                mf = { {
                        File = "GS3_new_mf",
                        Start = 18.39,
                        Length = 4,
                        Gain = 1.05232
                    }, {
                        File = "GS3_new_mf",
                        Start = 22.51,
                        Length = 4,
                        Gain = 0.99687
                    }, {
                        File = "GS3_new_mf_2",
                        Start = 0.25,
                        Length = 4,
                        Gain = 0.95558
                    }, {
                        File = "GS3_new_mf_2",
                        Start = 4.37,
                        Length = 4,
                        Gain = 0.97407
                    } },
                f = { {
                        File = "GS3_new_f",
                        Start = 16.53,
                        Length = 4,
                        Gain = 1.03366
                    }, {
                        File = "GS3_new_f",
                        Start = 20.65,
                        Length = 4,
                        Gain = 0.93321
                    }, {
                        File = "GS3_new_f_2",
                        Start = 0.25,
                        Length = 4,
                        Gain = 0.91454
                    }, {
                        File = "GS3_new_f_2",
                        Start = 4.37,
                        Length = 4,
                        Gain = 0.96663
                    } }
            }
        },
        RideBell = {
            Lean = "GS3_new_mf_2",
            Takes = {
                p = { {
                        File = "GS3_new_p_2",
                        Start = 8.49,
                        Length = 2.8,
                        Gain = 0.28219
                    }, {
                        File = "GS3_new_p_2",
                        Start = 11.41,
                        Length = 2.8,
                        Gain = 0.28639
                    }, {
                        File = "GS3_new_p_2",
                        Start = 14.33,
                        Length = 2.8,
                        Gain = 0.29863
                    } },
                mf = { {
                        File = "GS3_new_mf_2",
                        Start = 8.49,
                        Length = 2.8,
                        Gain = 0.29381
                    }, {
                        File = "GS3_new_mf_2",
                        Start = 11.41,
                        Length = 2.8,
                        Gain = 0.31633
                    }, {
                        File = "GS3_new_mf_2",
                        Start = 14.33,
                        Length = 2.8,
                        Gain = 0.32082
                    } },
                f = { {
                        File = "GS3_new_f_2",
                        Start = 8.49,
                        Length = 2.8,
                        Gain = 0.30061
                    }, {
                        File = "GS3_new_f_2",
                        Start = 11.41,
                        Length = 2.8,
                        Gain = 0.32466
                    }, {
                        File = "GS3_new_f_2",
                        Start = 14.33,
                        Length = 2.8,
                        Gain = 0.32598
                    } }
            }
        },
        Snare = {
            Lean = "GS3_new_mf",
            Takes = {
                p = { {
                        File = "GS3_new_p",
                        Start = 2.71,
                        Length = 0.7,
                        Gain = 0.57071
                    }, {
                        File = "GS3_new_p",
                        Start = 3.53,
                        Length = 0.7,
                        Gain = 0.56777
                    }, {
                        File = "GS3_new_p",
                        Start = 4.35,
                        Length = 0.7,
                        Gain = 0.56962
                    }, {
                        File = "GS3_new_p",
                        Start = 5.17,
                        Length = 0.7,
                        Gain = 0.56871
                    } },
                mf = { {
                        File = "GS3_new_mf",
                        Start = 2.71,
                        Length = 0.7,
                        Gain = 0.5667
                    }, {
                        File = "GS3_new_mf",
                        Start = 3.53,
                        Length = 0.7,
                        Gain = 0.56674
                    }, {
                        File = "GS3_new_mf",
                        Start = 4.35,
                        Length = 0.7,
                        Gain = 0.52938
                    }, {
                        File = "GS3_new_mf",
                        Start = 5.17,
                        Length = 0.7,
                        Gain = 0.56528
                    } },
                f = { {
                        File = "GS3_new_f",
                        Start = 2.71,
                        Length = 0.7,
                        Gain = 0.47848
                    }, {
                        File = "GS3_new_f",
                        Start = 3.53,
                        Length = 0.7,
                        Gain = 0.51365
                    }, {
                        File = "GS3_new_f",
                        Start = 4.35,
                        Length = 0.7,
                        Gain = 0.4658
                    }, {
                        File = "GS3_new_f",
                        Start = 5.17,
                        Length = 0.7,
                        Gain = 0.47561
                    } }
            }
        },
        SnareGhost = {
            Lean = "GS3_new_mf",
            Takes = {
                mf = { {
                        File = "GS3_new_mf",
                        Start = 5.99,
                        Length = 0.5,
                        Gain = 0.52428
                    }, {
                        File = "GS3_new_mf",
                        Start = 6.61,
                        Length = 0.5,
                        Gain = 0.52361
                    }, {
                        File = "GS3_new_mf",
                        Start = 7.23,
                        Length = 0.5,
                        Gain = 0.56341
                    } }
            }
        },
        Sticks = {
            Lean = "GS3_new_mf_3",
            Takes = {
                mf = { {
                        File = "GS3_new_mf_3",
                        Start = 18.25,
                        Length = 0.2,
                        Gain = 0.6036
                    }, {
                        File = "GS3_new_mf_3",
                        Start = 18.57,
                        Length = 0.2,
                        Gain = 0.64699
                    }, {
                        File = "GS3_new_mf_3",
                        Start = 18.89,
                        Length = 0.2,
                        Gain = 0.6446
                    } }
            }
        },
        TomFloor = {
            Lean = "GS3_new_mf_3",
            Takes = {
                p = { {
                        File = "GS3_new_p_3",
                        Start = 12.49,
                        Length = 1.8,
                        Gain = 0.98145
                    }, {
                        File = "GS3_new_p_3",
                        Start = 14.41,
                        Length = 1.8,
                        Gain = 0.98097
                    }, {
                        File = "GS3_new_p_3",
                        Start = 16.33,
                        Length = 1.8,
                        Gain = 0.97389
                    } },
                mf = { {
                        File = "GS3_new_mf_3",
                        Start = 12.49,
                        Length = 1.8,
                        Gain = 0.97209
                    }, {
                        File = "GS3_new_mf_3",
                        Start = 14.41,
                        Length = 1.8,
                        Gain = 0.97366
                    }, {
                        File = "GS3_new_mf_3",
                        Start = 16.33,
                        Length = 1.8,
                        Gain = 0.97305
                    } },
                f = { {
                        File = "GS3_new_f_3",
                        Start = 12.49,
                        Length = 1.8,
                        Gain = 0.98256
                    }, {
                        File = "GS3_new_f_3",
                        Start = 14.41,
                        Length = 1.8,
                        Gain = 0.98133
                    }, {
                        File = "GS3_new_f_3",
                        Start = 16.33,
                        Length = 1.8,
                        Gain = 0.98036
                    } }
            }
        },
        TomHigh = {
            Lean = "GS3_new_mf_3",
            Takes = {
                p = { {
                        File = "GS3_new_p_3",
                        Start = 3.97,
                        Length = 1.1,
                        Gain = 0.9509
                    }, {
                        File = "GS3_new_p_3",
                        Start = 5.19,
                        Length = 1.1,
                        Gain = 0.95245
                    }, {
                        File = "GS3_new_p_3",
                        Start = 6.41,
                        Length = 1.1,
                        Gain = 0.9363
                    } },
                mf = { {
                        File = "GS3_new_mf_3",
                        Start = 3.97,
                        Length = 1.1,
                        Gain = 0.92143
                    }, {
                        File = "GS3_new_mf_3",
                        Start = 5.19,
                        Length = 1.1,
                        Gain = 0.92134
                    }, {
                        File = "GS3_new_mf_3",
                        Start = 6.41,
                        Length = 1.1,
                        Gain = 0.91867
                    } },
                f = { {
                        File = "GS3_new_f_3",
                        Start = 3.97,
                        Length = 1.1,
                        Gain = 0.87173
                    }, {
                        File = "GS3_new_f_3",
                        Start = 5.19,
                        Length = 1.1,
                        Gain = 0.89301
                    }, {
                        File = "GS3_new_f_3",
                        Start = 6.41,
                        Length = 1.1,
                        Gain = 0.86838
                    } }
            }
        },
        TomMid = {
            Lean = "GS3_new_mf_3",
            Takes = {
                p = { {
                        File = "GS3_new_p_3",
                        Start = 7.63,
                        Length = 1.5,
                        Gain = 0.86246
                    }, {
                        File = "GS3_new_p_3",
                        Start = 9.25,
                        Length = 1.5,
                        Gain = 0.86312
                    }, {
                        File = "GS3_new_p_3",
                        Start = 10.87,
                        Length = 1.5,
                        Gain = 0.8476
                    } },
                mf = { {
                        File = "GS3_new_mf_3",
                        Start = 7.63,
                        Length = 1.5,
                        Gain = 0.82133
                    }, {
                        File = "GS3_new_mf_3",
                        Start = 9.25,
                        Length = 1.5,
                        Gain = 0.82184
                    }, {
                        File = "GS3_new_mf_3",
                        Start = 10.87,
                        Length = 1.5,
                        Gain = 0.82077
                    } },
                f = { {
                        File = "GS3_new_f_3",
                        Start = 7.63,
                        Length = 1.5,
                        Gain = 0.78144
                    }, {
                        File = "GS3_new_f_3",
                        Start = 9.25,
                        Length = 1.5,
                        Gain = 0.79282
                    }, {
                        File = "GS3_new_f_3",
                        Start = 10.87,
                        Length = 1.5,
                        Gain = 0.78207
                    } }
            }
        }
    }
};