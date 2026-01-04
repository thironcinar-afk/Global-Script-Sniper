-- [[ 🛡️ GLOBAL SCRIPT SNIPER - GITHUB OFFICIAL VERSION ]] --
-- Yapımcı: Reis | Lisans: MIT
-- Bu script GitHub üzerinden Raw link ile çalıştırılmaya uygundur.

local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))() [cite: 1]
local HttpService = game:GetService("HttpService") [cite: 1]
local UserInputService = game:GetService("UserInputService") [cite: 1]

local Window = Fluent:CreateWindow({
    Title = "🛡️ GLOBAL SCRIPT SNIPER | aoalper_ao",
    SubTitle = "by Reis",
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 460),
    Acrylic = true,
    Theme = "Dark",
    MinimizeKey = Enum.KeyCode.RightControl
}) [cite: 1]

local Tabs = { 
    Search = Window:AddTab({ Title = "Script Ara", Icon = "search" }), [cite: 1]
    Settings = Window:AddTab({ Title = "Ayarlar", Icon = "settings" }) [cite: 2]
}

local StatusLabel = Tabs.Search:AddParagraph({Title = "Arama Durumu", Content = "Henüz arama yapılmadı..."}) [cite: 2]
local ResultSection = Tabs.Search:AddSection("Arama Sonuçları") [cite: 2]
local CurrentResults = {}
local SearchLimit = 50 [cite: 2]
local toggleKey = Enum.KeyCode.RightControl [cite: 2]

-- AÇ/KAPAT SİSTEMİ
UserInputService.InputBegan:Connect(function(input, gpe)
    if not gpe and input.KeyCode == toggleKey then
        Window:Minimize() 
    end
end) [cite: 2]

-- ARAMA MOTORU
local function SearchInternet(query)
    for _, element in pairs(CurrentResults) do pcall(function() element:Destroy() end) end [cite: 2]
    CurrentResults = {}
    StatusLabel:SetTitle("🔍 Tarama: " .. query) [cite: 2]
    
    local url = "https://scriptblox.com/api/script/search?q=" .. HttpService:UrlEncode(query) .. "&mode=free&max=" .. SearchLimit [cite: 3]
    
    task.spawn(function()
        local success, response = pcall(function() return game:HttpGet(url) end) [cite: 3]
        if success then
            local data = HttpService:JSONDecode(response) [cite: 3]
            if data and data.result and data.result.scripts then
                local count = 0
                for _, script in pairs(data.result.scripts) do [cite: 4]
                    count = count + 1
                    if count % 15 == 0 then task.wait(0.01) end [cite: 4]
                    StatusLabel:SetDesc("Eşleşme: {" .. count .. " / " .. SearchLimit .. "}") [cite: 4]
                    
                    local NewButton = ResultSection:AddButton({
                        Title = "📜 " .. (script.game.name or "Universal"), [cite: 5]
                        Description = script.title, [cite: 5]
                        Callback = function() 
                            setclipboard(script.script) [cite: 6]
                            Fluent:Notify({Title = "Kopyalandı", Content = "Script panoya alındı!", Duration = 2})
                        end
                    })
                    table.insert(CurrentResults, NewButton) [cite: 6]
                end
                StatusLabel:SetTitle("✅ Tarama Tamamlandı!") [cite: 7]
            end
        end
    end)
end

Tabs.Search:AddInput("SearchInput", {
    Title = "Oyun, Script veya Hub Adı",
    Finished = true,
    Callback = function(Value) if Value ~= "" then SearchInternet(Value) end end
}) [cite: 7]

local SettingsSection = Tabs.Settings:AddSection("Sistem Ayarları") [cite: 7]

SettingsSection:AddSlider("LimitSlider", {
    Title = "Script Sınırı",
    Default = 50, Min = 20, Max = 1000, Rounding = 0,
    Callback = function(Value) SearchLimit = Value end
}) [cite: 8]

SettingsSection:AddKeybind("MenuKeybind", {
    Title = "Menü Tuşu",
    Mode = "Toggle",
    Default = "RightControl",
    ChangedCallback = function(New)
        toggleKey = New
        Window.MinimizeKey = New
    end
}) [cite: 8]

SettingsSection:AddDropdown("ThemeDropdown", {
    Title = "Arayüz Teması",
    Values = {"Dark", "Light", "Amethyst", "Rose"},
    Default = "Dark",
    Callback = function(Value) Window:SetTheme(Value) end
}) [cite: 8]

print("--- GLOBAL SNIPER AKTİF ---")
