getgenv().Config = {
    FPSCap = 60, -- FPScap
    CPUSaver = false,
    Enchants = {}, -- // Auto Equip Enchants
    AutoOpen = { "Charm Stone", "Large Gift Bag", "Gift Bag", "Potion Bundle", "Enchant Bundle", "Toy Bundle", "Fruit Bundle", "Flag Bundle", "Large Enchant Bundle", "Large Potion Bundle", "Mini Chest" }, -- // Opening Gifts
    Potions = {"Diamonds", "Damage", "Treasure Hunter", "Lucky", "Walkspeed", "Coins", "The Cocktail"}, -- // Using Best Tier of Potion
    AutoBoosts = {"Lucky Dice V3", "Lucky Dice II V3", "Fire Dice V3", "ChristmasRng MoreCoins Potion", "ChristmasRng GoldRainbow Potion", "ChristmasRng RollFaster Potion", "ChristmasRng Shiny Potion"},
    ChristmasRNG = {
        AutoClaimPass = true,
        AutoTree = {Enable = true, StopAt = 20},
        AutoRoll = true,
        FastRoll = false,
        AutoUpgrades = {Enable = true, MaxCostsForSaveTo2x = "3m", MaxCostsForSaveToGarg = "3m", MaxCostsForSaveTo3x = "10m" },
        AutoDiceBuy = {Enable = true, ZoneRequired = 0},
        ZoneIdle = {Enable = true, Weather = {"MoreCoins"}},
        AutoZoneChests = true,
        AutoMegaChest = true,
        AutoCraftDice = {
            ["Lucky Dice II"] = 0, -- 0 = unlimit
            ["Lucky Dice III"] = 5,
            ["Icey Dice"] = 3,
        },
        AutoCraftPotions = {Enable = true, Potions = {"RollFaster", "GoldRainbow", "Shiny", "MoreCoins"}},
        AutoSell = {Enable = true, Blacklist = {"Sleigh Cat","Krampus Hound"}},
        AutoStation = {Enable = true, CollectEvery = 1800},
        UseMegaLuckyDiceI = {Enable = false, WaitMegaChest = true, UseAtBell = {"Green", "Gold"}, Weather = {}},-- UseAtBell: Red / Green / Gold | Weather: RollFaster / MoreCoins / GoldRainbow / Shiny
        UseMegaLuckyDiceII = {Enable = true, WaitMegaChest = true, UseAtBell = {"Gold"}, Weather = {}},
        UseGigaDice = {Enable = true, WaitMegaChest = true, UseAtBell = {"Gold"}, Weather = {}},
        AutoWorkspace = {Enable = true, Room = {"Wheel", "Elf", "Present"}}, -- "Wheel", "Elf", "Present"
        AutoNightSled = { Enable = true, Night = "1", AutoMerchant = true, AutoUpgrades = true, AutoMegaDice = false, AutoGigaDice = false, LeaderboardMode = true },
        AutoEvilSanta = false,
    },
    Lootbox = {},
    AutoMail = {
        Enable = false,
        User = { "" },
        Items = {
            -- ["Name"] = { Class = "Classitem", Amount = Number },
        }
    },
    Webhook = {
        Enable = true, -- true/false
        HugeWebhookURL = "",
        TitanicWebhookURL = "",
        GargantuanWebhookURL = "",
        StateWebhookURL = "",
        StateInterval = 60,
        DiscordID  = "" -- Discord ID
    }
}
loadstring(game:HttpGet("https://api.luarmor.net/files/v4/loaders/86a7ef81d1fe37d991ee363188c83dba.lua"))()