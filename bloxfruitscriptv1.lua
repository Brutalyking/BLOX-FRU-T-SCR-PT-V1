-- // Blox Fruits - Kapsamlı Hile Scripti
-- // LUBV V1 Tarafından Oluşturuldu

local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
local SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua"))()
local InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"))()

-- // Servisler
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local TweenService = game:GetService("TweenService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local Camera = workspace.CurrentCamera

-- // Değişkenler
local TweenInfos = TweenInfo.new(12, Enum.EasingStyle.Linear)
local AutoFarmEnabled = false
local AutoBossEnabled = false
local AutoChestEnabled = false
local AutoQuestEnabled = false
local AutoStatsEnabled = false
local AutoHakiEnabled = false
local AutoFruitEnabled = false
local TeleportEnabled = false
local ESPEnabled = false
local FlyEnabled = false
local SpeedEnabled = false
local NoClipEnabled = false
local InfiniteJumpEnabled = false
local GodModeEnabled = false

local SelectedBoss = nil
local SelectedQuest = nil
local SelectedStat = "Melee"
local SelectedFruit = nil
local FarmMethod = "Level"
local CurrentTarget = nil

-- // Mob Listeleri
local LevelMobs = {
    [0] = {Name = "Bandit [Lv. 5]", QuestLevel = 1, MobName = "Bandit", QuestGiver = "Bandit Quest Giver 1"},
    [10] = {Name = "Monkey [Lv. 14]", QuestLevel = 1, MobName = "Monkey", QuestGiver = "Monkey Quest Giver 1"},
    [20] = {Name = "Gorilla [Lv. 20]", QuestLevel = 1, MobName = "Gorilla", QuestGiver = "Gorilla Quest Giver 1"},
    [30] = {Name = "Pirate [Lv. 35]", QuestLevel = 1, MobName = "Pirate", QuestGiver = "Pirate Quest Giver 1"},
    [40] = {Name = "Brute [Lv. 45]", QuestLevel = 1, MobName = "Brute", QuestGiver = "Brute Quest Giver 1"},
    [50] = {Name = "Desert Bandit [Lv. 55]", QuestLevel = 1, MobName = "Desert Bandit", QuestGiver = "Desert Bandit Quest Giver 1"},
    [60] = {Name = "Desert Officer [Lv. 65]", QuestLevel = 1, MobName = "Desert Officer", QuestGiver = "Desert Officer Quest Giver 1"},
    [70] = {Name = "Snow Bandit [Lv. 75]", QuestLevel = 1, MobName = "Snow Bandit", QuestGiver = "Snow Bandit Quest Giver 1"},
    [80] = {Name = "Snowman [Lv. 85]", QuestLevel = 1, MobName = "Snowman", QuestGiver = "Snowman Quest Giver 1"},
    [90] = {Name = "Chief Petty Officer [Lv. 95]", QuestLevel = 1, MobName = "Chief Petty Officer", QuestGiver = "Chief Petty Officer Quest Giver 1"},
    [100] = {Name = "Vice Admiral [Lv. 105]", QuestLevel = 1, MobName = "Vice Admiral", QuestGiver = "Vice Admiral Quest Giver 1"},
    [110] = {Name = "Warden [Lv. 115]", QuestLevel = 1, MobName = "Warden", QuestGiver = "Warden Quest Giver 1"},
    [120] = {Name = "Chief Warden [Lv. 125]", QuestLevel = 1, MobName = "Chief Warden", QuestGiver = "Chief Warden Quest Giver 1"},
    [130] = {Name = "Swan Pirate [Lv. 135]", QuestLevel = 1, MobName = "Swan Pirate", QuestGiver = "Swan Pirate Quest Giver 1"},
    [140] = {Name = "Factory Staff [Lv. 145]", QuestLevel = 1, MobName = "Factory Staff", QuestGiver = "Factory Staff Quest Giver 1"},
    [150] = {Name = "Marine Lieutenant [Lv. 155]", QuestLevel = 1, MobName = "Marine Lieutenant", QuestGiver = "Marine Lieutenant Quest Giver 1"},
    [160] = {Name = "Marine Captain [Lv. 165]", QuestLevel = 1, MobName = "Marine Captain", QuestGiver = "Marine Captain Quest Giver 1"},
    [170] = {Name = "Fishman Warrior [Lv. 175]", QuestLevel = 1, MobName = "Fishman Warrior", QuestGiver = "Fishman Warrior Quest Giver 1"},
    [180] = {Name = "Fishman Commando [Lv. 185]", QuestLevel = 1, MobName = "Fishman Commando", QuestGiver = "Fishman Commando Quest Giver 1"},
    [190] = {Name = "Fishman Lord [Lv. 195]", QuestLevel = 1, MobName = "Fishman Lord", QuestGiver = "Fishman Lord Quest Giver 1"},
    [200] = {Name = "Cyborg [Lv. 205]", QuestLevel = 1, MobName = "Cyborg", QuestGiver = "Cyborg Quest Giver 1"},
    [210] = {Name = "Galley Pirate [Lv. 215]", QuestLevel = 1, MobName = "Galley Pirate", QuestGiver = "Galley Pirate Quest Giver 1"},
    [220] = {Name = "Galley Captain [Lv. 225]", QuestLevel = 1, MobName = "Galley Captain", QuestGiver = "Galley Captain Quest Giver 1"},
    [230] = {Name = "Lab Subordinate [Lv. 235]", QuestLevel = 1, MobName = "Lab Subordinate", QuestGiver = "Lab Subordinate Quest Giver 1"},
    [240] = {Name = "Horned Warrior [Lv. 245]", QuestLevel = 1, MobName = "Horned Warrior", QuestGiver = "Horned Warrior Quest Giver 1"},
    [250] = {Name = "Magma Ninja [Lv. 255]", QuestLevel = 1, MobName = "Magma Ninja", QuestGiver = "Magma Ninja Quest Giver 1"},
    [260] = {Name = "Lava Pirate [Lv. 265]", QuestLevel = 1, MobName = "Lava Pirate", QuestGiver = "Lava Pirate Quest Giver 1"},
    [270] = {Name = "Lava Pirate Captain [Lv. 275]", QuestLevel = 1, MobName = "Lava Pirate Captain", QuestGiver = "Lava Pirate Captain Quest Giver 1"},
    [280] = {Name = "Arctic Warrior [Lv. 285]", QuestLevel = 1, MobName = "Arctic Warrior", QuestGiver = "Arctic Warrior Quest Giver 1"},
    [290] = {Name = "Snow Lurker [Lv. 295]", QuestLevel = 1, MobName = "Snow Lurker", QuestGiver = "Snow Lurker Quest Giver 1"},
}

local BossList = {
    {Name = "Gorilla King", Location = "Jungle", HP = 150, Quest = "Gorilla King Quest 1"},
    {Name = "Bobby", Location = "Pirate Island", HP = 200, Quest = "Bobby Quest 1"},
    {Name = "Yeti", Location = "Frozen Village", HP = 350, Quest = "Yeti Quest 1"},
    {Name = "Mob Leader", Location = "Pirate Village", HP = 450, Quest = "Mob Leader Quest 1"},
    {Name = "Vice Admiral", Location = "Marine Fortress", HP = 550, Quest = "Vice Admiral Quest 1"},
    {Name = "Warden", Location = "Prison", HP = 750, Quest = "Warden Quest 1"},
    {Name = "Chief Warden", Location = "Prison", HP = 950, Quest = "Chief Warden Quest 1"},
    {Name = "Swan", Location = "Skylands", HP = 1150, Quest = "Swan Quest 1"},
    {Name = "Magma Admiral", Location = "Magma Village", HP = 1350, Quest = "Magma Admiral Quest 1"},
    {Name = "Fishman Lord", Location = "Underwater City", HP = 1550, Quest = "Fishman Lord Quest 1"},
    {Name = "Don Swan", Location = "Skylands", HP = 2000, Quest = "Don Swan Quest 1"},
    {Name = "Fajita", Location = "Green Zone", HP = 2500, Quest = "Fajita Quest 1"},
    {Name = "Cyborg", Location = "Fountain City", HP = 3000, Quest = "Cyborg Quest 1"},
    {Name = "Greybeard", Location = "Marine Fortress", HP = 5000, Quest = "Greybeard Quest 1"},
    {Name = "Diamond", Location = "Flower Hill", HP = 7500, Quest = "Diamond Quest 1"},
    {Name = "Jeremy", Location = "Kingdom of Rose", HP = 10000, Quest = "Jeremy Quest 1"},
    {Name = "Longma", Location = "Flamingo Mansion", HP = 15000, Quest = "Longma Quest 1"},
    {Name = "Tide Keeper", Location = "Forgotten Island", HP = 25000, Quest = "Tide Keeper Quest 1"},
    {Name = "Beautiful Pirate", Location = "Beautiful Pirate Domain", HP = 30000, Quest = "Beautiful Pirate Quest 1"},
    {Name = "Stone", Location = "Port Town", HP = 40000, Quest = "Stone Quest 1"},
    {Name = "Island Empress", Location = "Hydra Island", HP = 50000, Quest = "Island Empress Quest 1"},
    {Name = "Captain Elephant", Location = "Great Tree", HP = 60000, Quest = "Captain Elephant Quest 1"},
    {Name = "Cake Queen", Location = "Cake Land", HP = 75000, Quest = "Cake Queen Quest 1"},
    {Name = "Dough King", Location = "Cake Land", HP = 100000, Quest = "Dough King Quest 1"},
    {Name = "Rip Indra", Location = "Castle on the Sea", HP = 150000, Quest = "Rip Indra Quest 1"},
    {Name = "Soul Reaper", Location = "Haunted Castle", HP = 200000, Quest = "Soul Reaper Quest 1"},
}

local ChestLocations = {
    {Name = "Pirate Island Chest", Position = CFrame.new(-1050, 50, 1450)},
    {Name = "Jungle Chest", Position = CFrame.new(-1250, 30, 1000)},
    {Name = "Desert Chest", Position = CFrame.new(850, 10, 2450)},
    {Name = "Frozen Village Chest", Position = CFrame.new(1100, 200, 2700)},
    {Name = "Marine Fortress Chest", Position = CFrame.new(-3500, 50, 2000)},
    {Name = "Skylands Chest", Position = CFrame.new(-5000, 500, -2000)},
    {Name = "Prison Chest", Position = CFrame.new(4800, 50, 2200)},
    {Name = "Colosseum Chest", Position = CFrame.new(-1500, 50, -2800)},
    {Name = "Magma Village Chest", Position = CFrame.new(-5500, 100, -4200)},
    {Name = "Underwater City Chest", Position = CFrame.new(3800, -150, 6000)},
    {Name = "Fountain City Chest", Position = CFrame.new(5500, 50, 4200)},
    {Name = "Kingdom of Rose Chest", Position = CFrame.new(-3000, 100, -7000)},
    {Name = "Green Zone Chest", Position = CFrame.new(-2500, 50, -5500)},
    {Name = "Graveyard Chest", Position = CFrame.new(-6000, 30, -7500)},
    {Name = "Snow Mountain Chest", Position = CFrame.new(2200, 500, -4500)},
    {Name = "Hot and Cold Chest", Position = CFrame.new(-7500, 100, -6000)},
    {Name = "Cursed Ship Chest", Position = CFrame.new(900, 50, -3200)},
    {Name = "Ice Castle Chest", Position = CFrame.new(1500, 300, -7000)},
    {Name = "Forgotten Island Chest", Position = CFrame.new(-2000, 50, -10000)},
    {Name = "Sea of Treats Chest", Position = CFrame.new(-4000, 50, -12000)},
}

local FruitList = {
    "Bomb-Bomb", "Spike-Spike", "Chop-Chop", "Spring-Spring", "Kilo-Kilo",
    "Smoke-Smoke", "Spin-Spin", "Flame-Flame", "Falcon-Falcon", "Ice-Ice",
    "Sand-Sand", "Dark-Dark", "Diamond-Diamond", "Light-Light", "Rubber-Rubber",
    "Barrier-Barrier", "Magma-Magma", "Quake-Quake", "Buddha-Buddha", "Love-Love",
    "Spider-Spider", "Phoenix-Phoenix", "Portal-Portal", "Rumble-Rumble", "Paw-Paw",
    "Gravity-Gravity", "Dough-Dough", "Shadow-Shadow", "Venom-Venom", "Control-Control",
    "Spirit-Spirit", "Dragon-Dragon", "Leopard-Leopard"
}

-- // Fonksiyonlar
local function SendNotification(title, text, duration)
    game.StarterGui:SetCore("SendNotification", {
        Title = title,
        Text = text,
        Duration = duration or 5,
        Icon = "rbxassetid://2541869220"
    })
end

local function TweenTo(target)
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local Distance = (LocalPlayer.Character.HumanoidRootPart.Position - target.Position).Magnitude
        if Distance > 0.1 then
            local Speed = 300
            local tween = TweenService:Create(
                LocalPlayer.Character.HumanoidRootPart,
                TweenInfo.new(Distance / Speed, Enum.EasingStyle.Linear),
                {CFrame = target}
            )
            tween:Play()
            tween.Completed:Wait()
        end
    end
end

local function GetNearestEnemy()
    local nearest = nil
    local maxDistance = math.huge
    
    for _, obj in pairs(workspace.Enemies:GetChildren()) do
        if obj:FindFirstChild("Humanoid") and obj.Humanoid.Health > 0 and obj:FindFirstChild("HumanoidRootPart") then
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                local dist = (obj.HumanoidRootPart.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
                if dist < maxDistance then
                    maxDistance = dist
                    nearest = obj
                end
            end
        end
    end
    
    return nearest
end

local function AttackTarget(target)
    if not target or not target:FindFirstChild("HumanoidRootPart") then return end
    if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then return end
    
    local char = LocalPlayer.Character
    local hrp = char.HumanoidRootPart
    
    -- Teleport to target
    hrp.CFrame = target.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
    
    -- Find best attack tool
    local weapon = nil
    for _, tool in pairs(char:GetChildren()) do
        if tool:IsA("Tool") and tool:FindFirstChild("Handle") then
            weapon = tool
            break
        end
    end
    
    -- Use melee attack
    if weapon then
        weapon:Activate()
        task.wait(0.1)
    else
        -- Use combat
        local combatFramework = char:FindFirstChild("Combat")
        if combatFramework then
            local remote = combatFramework:FindFirstChild("RemoteEvent")
            if remote then
                remote:FireServer(target)
            end
        end
    end
    
    task.wait(0.5)
    
    -- Equip best melee
    local bestMelee = nil
    for _, item in pairs(LocalPlayer.Backpack:GetChildren()) do
        if item:IsA("Tool") and item.Name:lower():find("melee") then
            bestMelee = item
        end
    end
    
    if bestMelee then
        LocalPlayer.Character.Humanoid:EquipTool(bestMelee)
    end
end

local function GetQuest()
    if not SelectedQuest then return end
    
    local questNPC = nil
    for _, npc in pairs(workspace.NPCs:GetChildren()) do
        if npc.Name == SelectedQuest and npc:FindFirstChild("HumanoidRootPart") then
            questNPC = npc
            break
        end
    end
    
    if questNPC then
        TweenTo(questNPC.HumanoidRootPart.CFrame)
        task.wait(0.5)
        -- Quest alma mekaniği oyuna göre değişir
        fireproximityprompt(questNPC:FindFirstChild("ProximityPrompt"))
    end
end

local function EquipBestWeapon()
    if not LocalPlayer.Character then return end
    
    local bestWeapon = nil
    local highestDamage = 0
    
    for _, tool in pairs(LocalPlayer.Backpack:GetChildren()) do
        if tool:IsA("Tool") then
            local damage = 1
            local config = tool:FindFirstChild("Configuration")
            if config and config:FindFirstChild("Damage") then
                damage = config.Damage.Value
            end
            if damage > highestDamage then
                highestDamage = damage
                bestWeapon = tool
            end
        end
    end
    
    if bestWeapon then
        LocalPlayer.Character.Humanoid:EquipTool(bestWeapon)
    end
end

local function IsPlayerAlive()
    return LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") and LocalPlayer.Character.Humanoid.Health > 0
end

-- // Ana Farm Loops
task.spawn(function()
    while task.wait() do
        -- Auto Farm Level
        if AutoFarmEnabled and IsPlayerAlive() then
            local target = GetNearestEnemy()
            if target then
                AttackTarget(target)
            else
                -- Seviyeye uygun ada/konum ara
                local level = LocalPlayer.Data and LocalPlayer.Data.Level and LocalPlayer.Data.Level.Value or 1
                local mobData = nil
                for lvl, data in pairs(LevelMobs) do
                    if lvl <= level then
                        mobData = data
                    end
                end
                if mobData then
                    TweenTo(workspace.Enemies:FindFirstChild(mobData.MobName).HumanoidRootPart.CFrame)
                end
            end
        end
        
        -- Auto Boss Farm
        if AutoBossEnabled and SelectedBoss and IsPlayerAlive() then
            local boss = workspace.Enemies:FindFirstChild(SelectedBoss)
            if boss and boss:FindFirstChild("HumanoidRootPart") and boss:FindFirstChild("Humanoid") and boss.Humanoid.Health > 0 then
                AttackTarget(boss)
            else
                -- Boss spawn konumuna git
                for _, b in pairs(BossList) do
                    if b.Name == SelectedBoss then
                        local bossLocation = workspace.Enemies:FindFirstChild(b.Name)
                        if bossLocation then
                            TweenTo(bossLocation.HumanoidRootPart.CFrame)
                        end
                        break
                    end
                end
            end
        end
        
        -- Auto Chest Farm
        if AutoChestEnabled then
            for _, chest in pairs(ChestLocations) do
                local chestObj = workspace:FindFirstChild(chest.Name)
                if chestObj then
                    TweenTo(chestObj.CFrame)
                    task.wait(0.5)
                    -- Chest açma mekaniği
                    fireproximityprompt(chestObj:FindFirstChild("ProximityPrompt"))
                    task.wait(1)
                else
                    TweenTo(chest.Position)
                    task.wait(2)
                end
            end
        end
    end
end)

-- // GUI Oluşturma
local Window = Fluent:CreateWindow({
    Title = "Blox Fruits | Premium Script",
    SubTitle = "v2.0 | by LUBV",
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 460),
    Acrylic = true,
    Theme = "Amethyst",
    MinimizeKey = Enum.KeyCode.LeftControl
})

local Tabs = {
    Main = Window:AddTab({Title = "Ana", Icon = "home"}),
    Farm = Window:AddTab({Title = "Farm", Icon = "swords"}),
    Boss = Window:AddTab({Title = "Boss", Icon = "skull"}),
    Chest = Window:AddTab({Title = "Chest", Icon = "treasure-chest"}),
    Stats = Window:AddTab({Title = "Stats", Icon = "trending-up"}),
    Teleport = Window:AddTab({Title = "Işınlanma", Icon = "map-pin"}),
    Player = Window:AddTab({Title = "Oyuncu", Icon = "user"}),
    ESP = Window:AddTab({Title = "ESP", Icon = "eye"}),
    Misc = Window:AddTab({Title = "Diğer", Icon = "settings"}),
    Settings = Window:AddTab({Title = "Ayarlar", Icon = "settings-2"})
}

-- // Ana Tab
local MainSection = Tabs.Main:AddSection("Genel Bilgiler")

MainSection:AddParagraph({
    Title = "Blox Fruits Premium Script",
    Content = "Bu script LUBV tarafından oluşturulmuştur.\nTüm özellikleri kullanmak için tabları gezinebilirsiniz.\n\nÖzellikler:\n✅ Auto Farm Level\n✅ Auto Farm Boss\n✅ Auto Farm Chest\n✅ Auto Stats\n✅ Işınlanma\n✅ ESP\n✅ Ve daha fazlası..."
})

local QuickToggle = Tabs.Main:AddSection("Hızlı Başlat")

QuickToggle:AddToggle("QuickFarm", {
    Title = "Hızlı Farm Başlat",
    Description = "Seviye, Boss ve Chest farm'ı aynı anda açar",
    Default = false,
    Callback = function(state)
        if state then
            AutoFarmEnabled = true
            AutoBossEnabled = true
            AutoChestEnabled = true
            AutoStatsEnabled = true
            SendNotification("Quick Farm", "Tüm farm özellikleri aktif edildi!", 3)
        else
            AutoFarmEnabled = false
            AutoBossEnabled = false
            AutoChestEnabled = false
            AutoStatsEnabled = false
            SendNotification("Quick Farm", "Tüm farm özellikleri devre dışı!", 3)
        end
    end
})

-- // Farm Tab
local FarmSection = Tabs.Farm:AddSection("Auto Farm Seviye")

FarmSection:AddToggle("AutoFarmToggle", {
    Title = "Auto Farm Level",
    Description = "Otomatik level atlar",
    Default = false,
    Callback = function(state)
        AutoFarmEnabled = state
        if state then
            SendNotification("Farm", "Auto Farm Level açıldı!", 3)
        else
            SendNotification("Farm", "Auto Farm Level kapandı!", 3)
        end
    end
})

FarmSection:AddDropdown("FarmMethod", {
    Title = "Farm Metodu",
    Description = "Hangi şekilde farm yapılacağını seçin",
    Values = {"Level", "Belly", "Fragment", "Mastery"},
    Default = "Level",
    Callback = function(value)
        FarmMethod = value
    end
})

FarmSection:AddSlider("AttackRange", {
    Title = "Saldırı Menzili",
    Description = "Mob'lara ne kadar uzaktan saldırılacağını ayarlar",
    Default = 5,
    Min = 1,
    Max = 50,
    Rounding = 1,
    Callback = function(value)
        -- Attack range ayarı
    end
})

FarmSection:AddSlider("AttackSpeed", {
    Title = "Saldırı Hızı",
    Description = "Saldırılar arası bekleme süresi (ms)",
    Default = 500,
    Min = 100,
    Max = 2000,
    Rounding = 50,
    Callback = function(value)
        -- Attack speed ayarı
    end
})

local FarmWeaponSection = Tabs.Farm:AddSection("Silah Ayarları")

FarmWeaponSection:AddToggle("AutoEquip", {
    Title = "Otomatik En İyi Silahı Kuşan",
    Description = "En yüksek hasarlı silahı otomatik kuşanır",
    Default = true,
    Callback = function(state)
        -- Auto equip logic
    end
})

FarmWeaponSection:AddToggle("AutoBuySword", {
    Title = "Otomatik Kılıç Satın Al",
    Description = "Yeterli para varsa kılıç satın alır",
    Default = false,
    Callback = function(state)
        -- Auto buy sword logic
    end
})

-- // Boss Tab
local BossSection = Tabs.Boss:AddSection("Auto Farm Boss")

BossSection:AddToggle("AutoBossToggle", {
    Title = "Auto Farm Boss",
    Description = "Seçilen boss'u otomatik farmlar",
    Default = false,
    Callback = function(state)
        AutoBossEnabled = state
        if state then
            SendNotification("Boss", "Auto Farm Boss açıldı!", 3)
        end
    end
})

local bossNames = {}
for _, boss in pairs(BossList) do
    table.insert(bossNames, boss.Name)
end

BossSection:AddDropdown("BossSelect", {
    Title = "Boss Seçimi",
    Description = "Farmlanacak boss'u seçin",
    Values = bossNames,
    Default = "",
    Callback = function(value)
        SelectedBoss = value
    end
})

BossSection:AddToggle("AutoBossHop", {
    Title = "Auto Server Hop (Boss İçin)",
    Description = "Boss öldüğünde otomatik sunucu değiştirir",
    Default = false,
    Callback = function(state)
        -- Server hop logic
    end
})

local BossInfoSection = Tabs.Boss:AddSection("Boss Bilgileri")

for _, boss in pairs(BossList) do
    BossInfoSection:AddParagraph({
        Title = boss.Name,
        Content = string.format("📍 Konum: %s\n❤️ Can: %d\n📋 Quest: %s", boss.Location, boss.HP, boss.Quest)
    })
end

-- // Chest Tab
local ChestSection = Tabs.Chest:AddSection("Auto Farm Chest")

ChestSection:AddToggle("AutoChestToggle", {
    Title = "Auto Farm Chest",
    Description = "Tüm chest'leri otomatik toplar",
    Default = false,
    Callback = function(state)
        AutoChestEnabled = state
        if state then
            SendNotification("Chest", "Auto Farm Chest açıldı!", 3)
        end
    end
})

ChestSection:AddSlider("ChestWaitTime", {
    Title = "Chest Bekleme Süresi",
    Description = "Chest'ler arası bekleme süresi (saniye)",
    Default = 3,
    Min = 1,
    Max = 10,
    Rounding = 1,
    Callback = function(value)
        -- Chest wait time
    end
})

local ChestListSection = Tabs.Chest:AddSection("Chest Listesi")

for _, chest in pairs(ChestLocations) do
    ChestListSection:AddButton({
        Title = chest.Name,
        Description = "Bu chest'e ışınlan",
        Callback = function()
            TweenTo(chest.Position)
        end
    })
end

-- // Stats Tab
local StatsSection = Tabs.Stats:AddSection("Auto Stats")

StatsSection:AddToggle("AutoStatsToggle", {
    Title = "Auto Stats",
    Description = "Otomatik stat dağıtır",
    Default = false,
    Callback = function(state)
        AutoStatsEnabled = state
    end
})

StatsSection:AddDropdown("StatSelect", {
    Title = "Stat Seçimi",
    Description = "Hangi stat'a puan verileceğini seçin",
    Values = {"Melee", "Defense", "Sword", "Gun", "Blox Fruit"},
    Default = "Melee",
    Callback = function(value)
        SelectedStat = value
    end
})

StatsSection:AddSlider("StatPoints", {
    Title = "Kaçar Puan",
    Description = "Her seferde kaç puan verileceği",
    Default = 10,
    Min = 1,
    Max = 100,
    Rounding = 5,
    Callback = function(value)
        -- Stat point amount
    end
})

StatsSection:AddButton({
    Title = "Tüm Statları Sıfırla",
    Description = "Stat puanlarını sıfırlar (Kod gerektirir)",
    Callback = function()
        -- Stat reset logic
        SendNotification("Stats", "Stat sıfırlama kodu bulunamadı!", 3)
    end
})

-- // Teleport Tab
local TeleportSection = Tabs.Teleport:AddSection("Ada Işınlanma")

local islandNames = {
    "Starter Island", "Jungle", "Pirate Village", "Desert", "Frozen Village",
    "Marine Fortress", "Skylands", "Prison", "Colosseum", "Magma Village",
    "Underwater City", "Fountain City", "Kingdom of Rose", "Green Zone",
    "Graveyard", "Snow Mountain", "Hot and Cold", "Cursed Ship",
    "Ice Castle", "Forgotten Island", "Sea of Treats", "Port Town",
    "Hydra Island", "Great Tree", "Castle on the Sea", "Haunted Castle"
}

TeleportSection:AddDropdown("IslandSelect", {
    Title = "Ada Seçimi",
    Description = "Işınlanmak istediğiniz adayı seçin",
    Values = islandNames,
    Default = "",
    Callback = function(value)
        -- Island teleport logic
        local island = workspace:FindFirstChild(value)
        if island then
            local spawn = island:FindFirstChild("SpawnLocation")
            if spawn then
                TweenTo(spawn.CFrame)
                SendNotification("Işınlanma", value .. " adasına ışınlandı!", 3)
            end
        end
    end
})

local SeaSection = Tabs.Teleport:AddSection("Deniz Işınlanma")

SeaSection:AddDropdown("SeaSelect", {
    Title = "Deniz Seçimi",
    Description = "Hangi denize ışınlanacağınızı seçin",
    Values = {"First Sea", "Second Sea", "Third Sea"},
    Default = "First Sea",
    Callback = function(value)
        -- Sea teleport logic
    end
})

SeaSection:AddButton({
    Title = "Rastgele Oyuncuya Işınlan",
    Description = "Rastgele bir oyuncunun yanına ışınlanır",
    Callback = function()
        local players = Players:GetPlayers()
        table.remove(players, table.find(players, LocalPlayer))
        if #players > 0 then
            local randomPlayer = players[math.random(1, #players)]
            if randomPlayer.Character and randomPlayer.Character:FindFirstChild("HumanoidRootPart") then
                TweenTo(randomPlayer.Character.HumanoidRootPart.CFrame)
                SendNotification("Işınlanma", randomPlayer.Name .. " oyuncusuna ışınlandı!", 3)
            end
        end
    end
})

-- // Player Tab
local PlayerSection = Tabs.Player:AddSection("Oyuncu Özellikleri")

PlayerSection:AddSlider("WalkSpeed", {
    Title = "Yürüme Hızı",
    Description = "Karakterin yürüme hızını ayarlar",
    Default = 16,
    Min = 16,
    Max = 500,
    Rounding = 1,
    Callback = function(value)
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.WalkSpeed = value
            SpeedEnabled = value > 16
        end
    end
})

PlayerSection:AddSlider("JumpPower", {
    Title = "Zıplama Gücü",
    Description = "Karakterin zıplama gücünü ayarlar",
    Default = 50,
    Min = 50,
    Max = 500,
    Rounding = 10,
    Callback = function(value)
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.JumpPower = value
        end
    end
})

PlayerSection:AddToggle("InfiniteJumpToggle", {
    Title = "Sonsuz Zıplama",
    Description = "Sınırsız zıplama sağlar",
    Default = false,
    Callback = function(state)
        InfiniteJumpEnabled = state
    end