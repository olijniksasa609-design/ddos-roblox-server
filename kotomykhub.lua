-- [[ ФУНКЦІЯ SERVER STRESSER TOOL ]]

makeBtn("GET LAG TOOL", function()
    local tool = Instance.new("Tool")
    tool.Name = "💎 DIAMOND STRESSER"
    tool.RequiresHandle = false
    tool.Parent = localPlayer.Backpack

    local isSpamming = false

    -- Функція пошуку вразливих подій на сервері
    local function findRemote()
        -- Шукаємо будь-який RemoteEvent, який зазвичай відповідає за стрільбу або чат
        return game:GetService("ReplicatedStorage"):FindFirstChildOfClass("RemoteEvent") 
            or game:GetService("ReplicatedStorage"):FindFirstChild("SayMessageRequest", true)
    end

    tool.Activated:Connect(function()
        isSpamming = true
        print("STRESS TEST STARTED!")
        
        local remote = findRemote()
        
        -- Цикл швидкого спаму (поки затиснута мишка або поки не відпустиш інструмент)
        while isSpamming and task.wait() do
            if remote then
                -- Надсилаємо 50 запитів за один кадр
                for i = 1, 50 do
                    remote:FireServer("💎", "Project Diamond X lag test")
                end
            end
        end
    end)

    tool.Deactivated:Connect(function()
        isSpamming = false
        print("STRESS TEST STOPPED.")
    end)

    print("Tool added to your backpack!")
end)
