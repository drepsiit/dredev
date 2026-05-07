local HitboxSize = 25 
task.spawn(function()
    while true do
        for _, v in pairs(game:GetService("Players"):GetPlayers()) do
            if v ~= game:GetService("Players").LocalPlayer and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
                local root = v.Character.HumanoidRootPart
                root.Size = Vector3.new(HitboxSize, HitboxSize, HitboxSize)
                root.Transparency = 0.8
                root.CanCollide = false
            end
        end
        task.wait(0.5) 
    end
end)
