local replicatedStorage = game:GetService("ReplicatedStorage")
local userInputService = game:GetService("UserInputService")
local players = game:GetService("Players")

local localPlayer = players.LocalPlayer
local character = localPlayer.Character

local root = character.HumanoidRootPart

local GOAL_ATTRIBUTE_NAME = "_gd"

local goals = {} do
    for _, goal in workspace:GetDescendants() do
        if goal:IsA("BasePart") and goal.Name == replicatedStorage:GetAttribute(GOAL_ATTRIBUTE_NAME) then
            table.insert(goals, goal)
        end
    end
end

local function getBall()
    return character:FindFirstChild("Ball")
end

local function getGoal()
    local distance, getClosestGoal = 9e9

    for _, goal in goals do
        local magnitude = (root.Position - goal.Position).Magnitude

        if magnitude < distance then
            distance = magnitude
            getClosestGoal = goal 
        end
    end
    return getClosestGoal, distance
end

local function dunk()
    local goal = getGoal()
    local ball = getBall()
    
    if ball then
        ball.ShootRequest:FireServer("DUNK", goal)
    end
end

userInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    
    if input.KeyCode == Enum.KeyCode.X then
        dunk()
    end
end)