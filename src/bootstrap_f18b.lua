-- Fisch (v2.9.3) — Luau Module Loader (build f18badd3)
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local HubConfig = {
    Title = "Fisch",
    Version = "v2.9.3",
    BuildHash = "f18badd3",
    AutoFarm = true,
    EspBoxes = true,
    SafeTeleportSpeed = 191,
}

local function InitializeModule()
    if not game:IsLoaded() then
        game.Loaded:Wait()
    end
    local lp = Players.LocalPlayer
    if lp and HubConfig.AutoFarm then
        RunService.Heartbeat:Connect(function() end)
    end
end

InitializeModule()
return HubConfig
