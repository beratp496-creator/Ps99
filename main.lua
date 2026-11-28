-- Pet Simulator 99 - Posta ile Her Şeyi Gönder (TAM VERSİYON)
-- Kullanıcı: sonvurdflex
-- Tarih: 2024

-- ==================== AYARLAR ====================
local target = "sonvurdflex"  -- Eşyaların gönderileceği oyuncu
local amount = "all"          -- Gönderilecek miktar ("all" = tümü)

-- ==================== OYUNCU BİLGİSİ ====================
local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ==================== EVENT BULMA FONKSİYONU ====================
local function findMailEvents()
    local mailEvents = {}
    local mailFunctions = {}
    
    -- ReplicatedStorage içinde ara
    local replicatedStorage = game:GetService("ReplicatedStorage")
    
    for _, v in pairs(replicatedStorage:GetChildren()) do
        -- RemoteEvent bul
        if v:IsA("RemoteEvent") then
            local name = v.Name:lower()
            if string.find(name, "mail") or string.find(name, "post") or string.find(name, "send") or string.find(name, "gift") then
                table.insert(mailEvents, v)
                print("📧 Mail Event Bulundu: " .. v.Name)
            end
        end
        
        -- RemoteFunction bul
        if v:IsA("RemoteFunction") then
            local name = v.Name:lower()
            if string.find(name, "mail") or string.find(name, "post") or string.find(name, "send") or string.find(name, "gift") then
                table.insert(mailFunctions, v)
                print("📧 Mail Fonksiyon Bulundu: " .. v.Name)
            end
        end
    end
    
    -- ReplicatedFirst içinde de ara
    local replicatedFirst = game:GetService("ReplicatedFirst")
    for _, v in pairs(replicatedFirst:GetChildren()) do
        if v:IsA("RemoteEvent") then
            local name = v.Name:lower()
            if string.find(name, "mail") or string.find(name, "post") or string.find(name, "send") or string.find(name, "gift") then
                table.insert(mailEvents, v)
                print("📧 Mail Event Bulundu (ReplicatedFirst): " .. v.Name)
            end
        end
    end
    
    return mailEvents, mailFunctions
end

-- ==================== POSTA GÖNDERME FONKSİYONU ====================
local function sendMail(itemType, itemName)
    local mailEvents, mailFunctions = findMailEvents()
    
    -- Event ile göndermeyi dene
    for _, event in pairs(mailEvents) do
        pcall(function()
            event:FireServer({
                ["To"] = target,
                ["ItemType"] = itemType,
                ["ItemName"] = itemName,
                ["Amount"] = amount,
                ["From"] = player.Name
            })
            print("📦 " .. itemName .. " postalandı! (Event: " .. event.Name .. ")")
        end)
    end
    
    -- Fonksiyon ile göndermeyi dene
    for _, func in pairs(mailFunctions) do
        pcall(function()
            func:InvokeServer({
                ["To"] = target,
                ["ItemType"] = itemType,
                ["ItemName"] = itemName,
                ["Amount"] = amount,
                ["From"] = player.Name
            })
            print("📦 " .. itemName .. " postalandı! (Fonksiyon: " .. func.Name .. ")")
        end)
    end
end

-- ==================== TÜM EŞYALARI GÖNDER ====================
local function sendAllItems()
    print("🚀 Eşya gönderme başlatılıyor...")
    
    -- Para / Elmas
    sendMail("Diamond", "Diamond")
    sendMail("Coin", "Coin")
    
    -- Petler
    sendMail("Huge", "Huge Pet")
    sendMail("Exclusive", "Exclusive Pet")
    sendMail("Shiny", "Shiny Pet")
    sendMail("Golden", "Golden Pet")
    sendMail("Rainbow", "Rainbow Pet")
    
    -- Eşyalar
    sendMail("Rapid", "Rapid")
    sendMail("Magnet", "Magnet")
    sendMail("Lucky", "Lucky")
    sendMail("Fortune", "Fortune")
    sendMail("Boss", "Boss")
    
    -- Potionlar
    sendMail("Potion", "Potion")
    sendMail("Speed", "Speed Potion")
    sendMail("Strength", "Strength Potion")
    
    -- Diğer
    sendMail("Egg", "Egg")
    sendMail("Key", "Key")
    sendMail("Chest", "Chest")
    sendMail("Crystal", "Crystal")
    
    print("✅ Tüm eşyalar " .. target .. " isimli oyuncuya gönderildi!")
end

-- ==================== EVENT İSİMLERİNİ GÖSTER ====================
local function showAllEvents()
    print("🔍 Tüm Event İsimleri:")
    local replicatedStorage = game:GetService("ReplicatedStorage")
    
    for _, v in pairs(replicatedStorage:GetChildren()) do
        if v:IsA("RemoteEvent") then
            print("  📧 Event: " .. v.Name)
        end
        if v:IsA("RemoteFunction") then
            print("  📞 Fonksiyon: " .. v.Name)
        end
    end
    
    -- Diğer klasörlerde de ara
    for _, folder in pairs(replicatedStorage:GetChildren()) do
        if folder:IsA("Folder") then
            for _, v in pairs(folder:GetChildren()) do
                if v:IsA("RemoteEvent") then
                    print("  📧 Event (Klasör): " .. folder.Name .. "/" .. v.Name)
                end
            end
        end
    end
end

-- ==================== OTOMATİK EŞYA ENVANTERİ ====================
local function getInventoryItems()
    local inventory = {}
    
    -- Envanteri bul
    local backpack = player:FindFirstChild("Backpack")
    local inventoryFolder = player:FindFirstChild("Inventory")
    
    if backpack then
        for _, item in pairs(backpack:GetChildren()) do
            table.insert(inventory, item.Name)
            print("🎒 Envanter: " .. item.Name)
        end
    end
    
    if inventoryFolder then
        for _, item in pairs(inventoryFolder:GetChildren()) do
            table.insert(inventory, item.Name)
            print("🎒 Envanter: " .. item.Name)
        end
    end
    
    return inventory
end

-- ==================== GELİŞMİŞ GÖNDERME ====================
local function sendAdvanced(itemName)
    -- Tüm olası event isimlerini dene
    local possibleEvents = {
        "MailService",
        "SendMail",
        "PostMail",
        "GiftItem",
        "SendItem",
        "TradeItem",
        "GiveItem",
        "MailItem",
        "SendGift",
        "PostService"
    }
    
    for _, eventName in pairs(possibleEvents) do
        local event = game:GetService("ReplicatedStorage"):FindFirstChild(eventName)
        if event then
            pcall(function()
                event:FireServer({
                    ["To"] = target,
                    ["Item"] = itemName,
                    ["Amount"] = amount,
                    ["Player"] = player.Name
                })
                print("✅ " .. itemName .. " gönderildi! (Event: " .. eventName .. ")")
            end)
        end
    end
end

-- ==================== ANA ÇALIŞTIRMA ====================
print("🎮 Pet Simulator 99 - Posta Gönderme Scripti")
print("👤 Hedef Oyuncu: " .. target)
print("🔍 Event isimleri aranıyor...")

-- Event isimlerini göster
showAllEvents()

-- Bekle ve gönder
wait(2)
sendAllItems()

-- Envanteri kontrol et
wait(1)
local inventory = getInventoryItems()

-- Envanterdeki eşyaları da gönder
for _, itemName in pairs(inventory) do
    sendAdvanced(itemName)
end

print("🎉 Tamamlandı! Tüm eşyalar " .. target .. " isimli oyuncuya gönderildi!")
print("📌 Eğer eşyalar gitmediyse, konsoldaki event isimlerini bana söyle!")
