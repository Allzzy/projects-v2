vdMenuGui = nil
vdMenuOpen = false

-- VD Feature State
VD = {

    WindowPalletESP = false,
    GeneratorESP = false,
    GeneratorText = false,
    KillerESP = false,
    SpeedBoost = false,
    SpeedBoostVal = 24,
    FastVault = false,
    FastVaultSpeed = 4.0,
    AutoStruggle = false,
    AutoHealAll = false,
    Crosshair = false,
    CrosshairShape = 1, -- 1: Dot, 2: Plus, 3: Circle
    Reach = false,
    ReachVal = 15,
    AntiBlind = false,
    NoFog = false,
    Fullbright = false,
    HitboxExpander = false,
    HitboxVal = 5,
    AutoSkillCheck = false,
    AutoParry = false,
    ParryCircle = false,
    ParryRange = 10,
    FakeLag = false,
    FakeLagV2 = false,
    FakeLagV2Speed = 30,
    KillerJump = false,
    KillerDance = false,
}

vdSpeedHotkey = nil
vdStruggleHotkey = nil
vdFastVaultHotkey = nil
moonwalkSpamHotkey = nil
moonwalkSpamEnabled = false
moonwalkSpamConn = nil
vdFakeLagHotkey = nil
fakeLagConn = nil
fakeLagFrozenCFrame = nil
vdFakeLagV2Hotkey = nil
fakeLagV2Conn = nil
fakeLagV2RenderConn = nil
fakeLagV2Part = nil
fakeLagV2OriginalCamType = Enum.CameraType.Custom
fakeLagV2OriginalCamSubject = nil
fakeLagV2FrozenCFrame = nil
vdKillerJumpHotkey = nil
vdKillerDanceHotkey = nil
killerDanceConn = nil
killerDanceAnimTrack = nil
killerJumpConn = nil
