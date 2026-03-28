local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com"))()
local Window = Library.CreateLib("Duelling Ground - Delta X (Blue)", "Ocean")

-- Main Tab
local Main = Window:NewTab("Tính Năng")
local Section = Main:NewSection("Chiến Đấu")

-- Biến điều khiển
local FastAttack = false
local FarReach = false

Section:NewToggle("Đánh Nhanh (Fast Attack)", "Tăng tốc độ vung kiếm", function(state)
    FastAttack = state
    spawn(function()
        while FastAttack do
            local tool = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
            if tool then
                tool:Activate()
            end
            task.wait(0.01)
        end
    end)
end)

Section:NewToggle("Đánh Xa (Reach)", "Tăng tầm đánh của vũ khí", function(state)
    FarReach = state
    spawn(function()
        while FarReach do
            pcall(function()
                local tool = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
                if tool and tool:FindFirstChild("Handle") then
                    tool.Handle.Size = Vector3.new(20, 20, 20)
                    tool.Handle.Transparency = 0.8
                end
            end)
            task.wait(1)
        end
    end)
end)

Section:NewButton("Hồi phục Menu", "Nhấn nếu menu bị lỗi", function()
    print("Menu Refreshed")
end)
