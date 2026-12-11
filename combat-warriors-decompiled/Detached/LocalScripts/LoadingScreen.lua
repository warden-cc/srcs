--[[
	NOMBRE: LoadingScreen
	RUTA:   LoadingScreen
	CLASE:  LocalScript
	METODO: decompile
	FECHA:  2026-12-11 14:23:25
]]

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local UILibrary = require(game.ReplicatedFirst.Framework.UILibrary);
local NumberUtil = require(game.ReplicatedFirst.Framework.NumberUtil);
local u1 = false;
local colors = UILibrary.colors;
local LocalPlayer = game.Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local ScreenGui = Instance.new("ScreenGui");
ScreenGui.Name = "LoadingScreen";
ScreenGui.IgnoreGuiInset = true;
ScreenGui.DisplayOrder = 8888;
ScreenGui.Parent = PlayerGui;
local u2 = UILibrary.createFrame({
    includeCorner = false,
    active = true,
    size = UDim2.new(1, 0, 1, 0)
});
u2.Parent = ScreenGui;
local Frame = Instance.new("Frame");
Frame.BackgroundTransparency = 1;
Frame.Size = UDim2.new(1, 0, 0, 0);
Frame.AutomaticSize = Enum.AutomaticSize.Y;
Frame.Position = UDim2.new(0.5, 0, 0.5, 0);
Frame.AnchorPoint = Vector2.new(0.5, 0.5);
Frame.Parent = u2;
local UIListLayout = Instance.new("UIListLayout");
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
UIListLayout.Padding = UDim.new(0, 5);
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center;
UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
UIListLayout.Parent = Frame;
local u3 = UILibrary.createTextLabel({
    text = "--",
    textSize = 16,
    size = UDim2.new(0, 380, 0, 0),
    automaticSize = Enum.AutomaticSize.Y
});
u3.Parent = Frame;
local u4 = UILibrary.createLoadingBar({
    size = UDim2.new(0, 380, 0, 4),
    barColor = colors.white
});
u4.Parent = Frame;
local u5 = UILibrary.createTextLabel({
    text = "--",
    textSize = 12,
    size = UDim2.new(1, 0, 0, 0),
    automaticSize = Enum.AutomaticSize.Y
});
u5.Parent = Frame;
local u10 = {
    {
        name = "Waiting For Server",

        yield = function() -- Line: 73, Name: yield
            game.ReplicatedStorage:WaitForChild("ServerInitFinished");
        end
    },
    {
        name = "Loading Data",

        yield = function() -- Line: 80, Name: yield
            -- upvalues: u1 (ref), LocalPlayer (copy)
            task.spawn(function() -- Line: 82
                -- upvalues: u1 (ref)
                if not game:IsLoaded() then
                    game.Loaded:Wait();
                end;

                local Source = game.ReplicatedStorage:WaitForChild("Client"):WaitForChild("Source");
                require(Source:WaitForChild("UI"):WaitForChild("MainMenuUIController"):WaitForChild("MainMenuGuis")).preloadAsync();
                u1 = true;
            end);
            LocalPlayer:WaitForChild("DataLoaded");
            LocalPlayer:WaitForChild("DataLoadedClient");
        end
    },
    {
        name = "Initializing Framework",

        yield = function() -- Line: 101, Name: yield
            local Eden = require(game.ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Source"):WaitForChild("Eden"));

            if not Eden:AreModulesInitialized() then
                Eden.ModulesInitializedEvent:Wait();
            end;
        end
    },
    {
        name = "Preparing Menu",

        yield = function() -- Line: 112, Name: yield
            require(game.ReplicatedStorage.Client.Source.MainMenu.MainMenuVariantClient).getResolvedPromise():await();
        end
    },
    {
        name = "Loading Menu",

        yield = function() -- Line: 122, Name: yield
            -- upvalues: u1 (ref)
            if not require(game.ReplicatedStorage.Client.Source.MainMenu.MainMenuVariantClient).getIsRedesignActive() then
                return;
            end;

            local v6 = os.clock() + 5;

            while not u1 and os.clock() < v6 do
                task.wait(0.1);
            end;
        end
    },
    {
        name = "Loading Map",

        yield = function() -- Line: 139, Name: yield
            local MapHandler = require(game.ReplicatedStorage.Shared.Source.Map.MapHandler);
            local RoduxStore = require(game.ReplicatedStorage.Shared.Source.Rodux.RoduxStore);
            local ServerTypesConfigs = require(game.ReplicatedStorage.Shared.Source.Server_.ServerTypesConfigs);
            MapHandler.getMapLoadedPromise():timeout(60):await();
            local v7 = ServerTypesConfigs[RoduxStore.store:getState().server.type];

            if v7 and v7.spawnImmediately then
                local v8 = os.clock() + 15;

                while RoduxStore.store:getState().mainMenuClient.isIn and os.clock() < v8 do
                    task.wait(0.1);
                end;
            end;
        end
    },
    {
        name = "Loading Finished!",

        yield = function() -- Line: 161, Name: yield
            -- upvalues: u2 (copy), ScreenGui (copy), TweenService (copy)
            u2.Active = false;
            local TweenInfo_new_ret = TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);

            for _, descendant in pairs(ScreenGui:GetDescendants()) do
                local v9 = descendant:IsA("TextLabel") and {
                    TextTransparency = 1,
                    TextStrokeTransparency = 1
                } or (descendant:IsA("Frame") and {
                    BackgroundTransparency = 1
                } or (descendant:IsA("ImageLabel") and {
                    ImageTransparency = 1,
                    BackgroundTransparency = 1
                } or nil));

                if v9 then
                    TweenService:Create(descendant, TweenInfo_new_ret, v9):Play();
                end;
            end;

            task.wait(1);
        end
    }
};

local function destroyAll() -- Line: 194
    -- upvalues: ScreenGui (copy)
    ScreenGui:Destroy();
    script:Destroy();
end;

local u11 = tick();
task.spawn(function() -- Line: 201
    -- upvalues: RunService (copy), u11 (copy), u5 (copy), NumberUtil (copy), u10 (copy), u3 (copy), UILibrary (copy), u4 (copy), ScreenGui (copy)
    local v13 = RunService.Heartbeat:Connect(function() -- Line: 203
        -- upvalues: u11 (ref), u5 (ref), NumberUtil (ref)
        debug.profilebegin("heartbeat_loadingScreenSecsElapsed");
        local v12 = tick() - u11;
        u5.Text = string.format("%ss %s", NumberUtil.truncateNumber(v12), v12 > 4 and "\nThis is taking longer than usual" or "");
        debug.profileend();
    end);

    for i, v in pairs(u10) do
        u3.Text = v.name;
        UILibrary.setLoadingBarPercentageFraction(u4, i / #u10);

        if #u10 <= i then
            v13:Disconnect();
        end;

        local success, result = pcall(function() -- Line: 220
            -- upvalues: v (copy)
            v.yield();
        end);

        if not success then
            warn((`Loading error: {result}`));
        end;
    end;

    ScreenGui:Destroy();
    script:Destroy();
end);
game.ReplicatedFirst:RemoveDefaultLoadingScreen();
