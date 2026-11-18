local runService = game:GetService("RunService")
local players = game:GetService("Players")
local v1 = game:GetService("Workspace")
local replicatedStorage = game:GetService("ReplicatedStorage")
local collectionService = game:GetService("CollectionService")
local lighting = game:GetService("Lighting")
local virtualInputManager = game:GetService("VirtualInputManager")
local httpService = game:GetService("HttpService")
local userInputService = game:GetService("UserInputService")
local logService = game:GetService("LogService")
local scriptContext = game:GetService("ScriptContext")
local starterGui = game:GetService("StarterGui")
local stats = game:GetService("Stats")
local teleportService = game:GetService("TeleportService")
local guiService = game:GetService("GuiService")
local virtualUser = game:GetService("VirtualUser")
local tweenService = game:GetService("TweenService")
local getService = not game and game.GetService and runService

local v2 = getService or game.ClassName ~= "DataModel"
  or typeof and typeof(game.Players) ~= "Instance"
  or not (getmetatable and setmetatable and type and pcall and rawget and rawset)

if v2 then
  while true do
    task.wait()
    warn("stop skidding - flazhy")
  end
end

local v3 = cloneref(players)
local v4 = cloneref(v1)
local v5 = cloneref(replicatedStorage)
local v6 = cloneref(collectionService)
local v7 = cloneref(runService)
local v8 = cloneref(lighting)
local v9 = cloneref(virtualInputManager)
local v10 = cloneref(httpService)

cloneref(userInputService)
cloneref(logService)
cloneref(scriptContext)
cloneref(starterGui)

local v11 = cloneref(stats)
cloneref(teleportService)
local v12 = cloneref(guiService)
local v13 = cloneref(virtualUser)
local v14 = cloneref(tweenService)
local localPlayer = v3.LocalPlayer or v3:GetPropertyChangedSignal("LocalPlayer"):Wait()
local dataLoaded

repeat
  task.wait()
  local isLoaded = game:IsLoaded()

  dataLoaded = isLoaded
  dataLoaded = isLoaded and localPlayer:FindFirstChild("DataLoaded")
until dataLoaded

local textButton

if localPlayer.PlayerGui:FindFirstChild("Main (minimal)") then
  if not getgenv().Team or getgenv().Team == "" then
    getgenv().Team = "Pirates"
  end

  local container = localPlayer.PlayerGui["Main (minimal)"]:WaitForChild("ChooseTeam"):WaitForChild("Container")
  textButton = nil

  if getgenv().Team == "Pirates" then
    textButton = container:WaitForChild("Pirates"):WaitForChild("Frame"):WaitForChild("TextButton")
  elseif getgenv().Team == "Marines" then
    textButton = container:WaitForChild("Marines"):WaitForChild("Frame"):WaitForChild("TextButton")
  end

  if textButton then
    while true do
      task.wait()
      pcall(function() firesignal(textButton.Activated) end)

      if not localPlayer.PlayerGui:FindFirstChild("Main (minimal)") then
        break
      end
    end
  end
end

while true do
  task.wait()

  if localPlayer.PlayerGui:FindFirstChild("Main") then
    break
  end
end

local utilBloxFruitModulePreloadDataLua, f1, v15, v16, v17, f2, f3, f4, f5, f6, f7, bossMap,
  bossHopNames, v18, f8, spawn, v19, v20, v21, v22, v23, character, waitForChild, waitForChild2,
  data, level, fragments, beli, enemies, seaBeasts, boats, map, worldOrigin, v24, v25, v26,
  remotes, commF, commE, net, v27, v28, v29, v30, v31, v32, f9, v33, v34, devNiulaiLua,
  materialEnemies, quests, bossList, itemsToBuy, islands, v35, swordData, v36, clearNew, v37,
  v38, tweenManager, f10, fastAttack, shootGun, customShoot, serverStatus, utilities, f11, f12,
  f13, f14, v39, v40, v41, f15, f16, f17, v42, color, quantumBerryAnchors, v43, f18, f19, v44,
  gameData, subFunction, v45

if getgenv().QuantumOnyxActive then
  return print("already running")
else
  getgenv().QuantumOnyxActive = true
  v18 = nil

  if syn and syn.request then
    v18 = syn.request
  elseif http_request then
    v18 = http_request
  elseif http and http.request then
    v18 = http.request
  elseif request then
    v18 = request
  elseif httprequest then
    v18 = httprequest
  end

  function f8(p1)
    if not v18 then
      return nil
    end

    return v18(p1)
  end

  spawn = task.spawn
  v19 = {}
  v20 = {}
  v21 = {}
  v22 = {}
  v23 = {}
  character = localPlayer.Character or localPlayer.CharacterAdded:Wait()
  waitForChild = character:WaitForChild("Humanoid", 10)
  waitForChild2 = character:WaitForChild("HumanoidRootPart", 10)
  data = localPlayer:WaitForChild("Data")
  level = data:WaitForChild("Level")
  fragments = data:WaitForChild("Fragments")
  beli = data:WaitForChild("Beli")

  localPlayer.CharacterAdded:Connect(function(character2)
    if not character2 then
      return
    else
      local waitForChild3 = character2.WaitForChild
      character = character2
      waitForChild = waitForChild3(character2, "Humanoid", 10)
      waitForChild2 = character2:WaitForChild("HumanoidRootPart", 10)
      return
    end
  end)

  enemies = v4:WaitForChild("Enemies")
  seaBeasts = v4:WaitForChild("SeaBeasts")
  boats = v4:WaitForChild("Boats")
  map = v4:WaitForChild("Map")
  worldOrigin = v4:WaitForChild("_WorldOrigin")
  local map2 = v4:GetAttribute("MAP")
  v24 = map2 == "Sea1"
  v25 = map2 == "Sea2"
  v26 = map2 == "Sea3"
  remotes = v5:WaitForChild("Remotes")
  commF = remotes:WaitForChild("CommF_")
  commE = v5.Remotes.CommE
  net = v5:WaitForChild("Modules"):WaitForChild("Net")
  v27 = require(v5:WaitForChild("GuideModule"))
  v28 = require(v5.Util.GetWaterHeightAtLocation)
  require(v5.DangerDistance)
  v29 = require(game.ReplicatedStorage.Modules.Net)
  v30 = require(game.ReplicatedStorage.ItemConfig)
  v15 = require(replicatedStorage.NPCManager)

  function f1(p2, p3)
    return (p2 - v32:byte((p3 - 1) % #v32 + 1) - p3) % 32
  end

  function DetectNpc(p4)
    local humanoidRootPart = localPlayer.Character
      and localPlayer.Character:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart then
      return
    else
      local huge = math.huge
      local v46 = nil

      for key, value in next, { v4.NPCs, v5.NPCs }, nil do
        local v47 = next
        local v48, v49 = value:GetChildren()

        for v50, v51 in v47, v48, v49 do
          if v51:GetAttribute("NPCLoaded") and v51:GetAttribute("NPCReady") and v51.Name == p4
            and v51:FindFirstChild("HumanoidRootPart") then
            local magnitude = (humanoidRootPart.Position - v51.HumanoidRootPart.Position).Magnitude

            if magnitude < huge then
              huge = magnitude
              v46 = v51
            end
          end
        end
      end

      if not v46 then
        local v52, v53 = pcall(function()
          return v15.getNPCsByName(p4)[1]._modelState._instance
        end)

        if v52 and v53 then
          v46 = v53
        end
      end

      return v46, huge
    end
  end

  v31 = "kQ9mZ2xW7nR4vB1jY6tF3hD8pL5cG0sA"
  v32 = "QnTmOnyX"

  function f9(p5)
    local gsub = p5:gsub("^%.", ""):gsub("%.$", "")
    local v54 = {}
    local count = 0

    for i = 1, #gsub do
      count = count + 1

      if count % 5 ~= 0 then
        table.insert(v54, gsub:sub(i, i))
      end
    end

    local v55 = table.concat(v54)
    local v56 = {}
    local v57 = 1
    local v58 = 1

    while v57 <= #v55 do
      local sub = v55:sub(v57, v57)
      local sub2 = v55:sub(v57 + 1, v57 + 1)
      local find = v31:find(sub, 1, true)
      local find2 = v31:find(sub2, 1, true)
      table.insert(v56, string.char(f1(find - 1, v58) + f1(find2 - 1, v58 + 100) * 32))
      v57 = v57 + 2
      v58 = v58 + 1
    end

    return table.concat(v56)
  end

  v33 = {}

  function v33.FireInvoke(p6, ...)
    return commF:InvokeServer(...)
  end

  v34 = {}

  local function f20(p7, p8)
    if not p7 then
      return nil
    end

    if v34[p7] then
      return v34[p7]
    end

    for j = 1, p8 or 2 do
      local v59, v60 = pcall(function()
        return loadstring(game:HttpGet("https://raw.githubusercontent.com/flazhy/QuantumOnyx/main/"
          .. p7))()
      end)

      if v59 and v60 ~= nil then
        v34[p7] = v60
        return v60
      end

      task.wait(0.3)
    end

    return nil
  end

  utilBloxFruitModulePreloadDataLua = f20("Util/BloxFruitModule/Preload/Data.lua") or {}

  if not f20("Util/BloxFruitModule/Preload/Visuals.lua") then
  end

  -- Embedded experimental reconstruction of the UI library; avoids reloading the original title.
  local uiLibrarySource = [====[
local runService = game:GetService("RunService")
local players = game:GetService("Players")
local userInputService = game:GetService("UserInputService")
local tweenService = game:GetService("TweenService")
local textService = game:GetService("TextService")
local httpService = game:GetService("HttpService")
local teleportService = game:GetService("TeleportService")
local marketplaceService = game:GetService("MarketplaceService")
local coreGui = game:GetService("CoreGui")
local getService = not game and game.GetService and runService

local v1 = getService or game.ClassName ~= "DataModel"
  or typeof and typeof(game.Players) ~= "Instance"
  or not (getmetatable and setmetatable and type and pcall and rawget and rawset)

if v1 then
  while true do
    task.wait()
    warn("stop skidding - flazhy")
  end
end

local v2 = {}
local v3 = {}
local v4 = {}
v3.Notification = {}
v2.Notify = v3.Notification
local localPlayer = players.LocalPlayer

if not localPlayer then
  pcall(function() localPlayer = players:GetPropertyChangedSignal("LocalPlayer"):Wait() end)
  localPlayer = localPlayer or players.LocalPlayer
end

local getMouse = localPlayer and localPlayer:GetMouse() or { X = 0, Y = 0 }
local v5 = gethui and gethui() or coreGui

v2.Services = {
  Players = players,
  UIS = userInputService,
  Tween = tweenService,
  Text = textService,
  Http = httpService,
  LocalPlayer = localPlayer,
  Mouse = getMouse,
}

v2.ENV = getgenv and getgenv() or _G
v2.CoreGui = v5

local notify = v2.Notify
local env = v2.ENV
local new = TweenInfo.new
v3._CurrentGui = nil

v2.Save = {
  FolderName = "Quantum Onyx Hub",
  Settings = {},
  _Keys = {},
  RegisteredControls = {},
  ActiveProfile = "[Auto]",
}

local save = v2.Save

function save:RegisterKey(p1)
  self._Keys[p1] = true
end

function save:RegisterControl(p2, p3)
  if not p2 then
    return
  end

  self._Keys[p2] = true
  self.RegisteredControls[p2] = p3
end

function save.PruneStaleKeys(p4)
  if not next(p4._Keys) then
    return
  else
    local v6 = false

    for key in pairs(p4.Settings) do
      if key:sub(1, 1) ~= "_" and not p4._Keys[key] then
        p4.Settings[key] = nil
        v6 = true
      end
    end

    local get = p4:Get("_saveSlots", {})
    local v7 = false

    for index, value in ipairs(get) do
      if value.data then
        for key2 in pairs(value.data) do
          if not p4._Keys[key2] then
            value.data[key2] = nil
            v7 = true
          end
        end
      end
    end

    if v6 then
      p4:Save()
    end

    if v7 then
      p4:Save("_saveSlots", get)
    end

    return
  end
end

function JsonEncode(p5)
  return httpService:JSONEncode(p5)
end

function JsonDecode(p6)
  return httpService:JSONDecode(p6)
end

function save:GetPlayerName()
  local localPlayer2 = localPlayer or players and players.LocalPlayer

  if not localPlayer2 then
    pcall(function() localPlayer2 = players.LocalPlayer end)
  end

  local name = localPlayer2 and localPlayer2.Name

  if not name or name == "" then
    name = "User_" .. tostring(localPlayer2 and localPlayer2.UserId or "0")
  end

  return name:gsub("[^%w]", "")
end

function save:GetGameId()
  local placeId = 0

  if not placeId or placeId == 0 then
    pcall(function() placeId = game.PlaceId end)
  end

  return tostring(placeId or 0)
end

local getFileName

function save:GetFileName(p7)
  local getPlayerName = self:GetPlayerName()
  local v8 = p7
  local getGameId = self:GetGameId()

  if p7 then
    v8 = type(p7) == "string" and p7 ~= ""
  end

  if v8 then
    return getPlayerName .. "-" .. p7:gsub("[^%w%s]", ""):gsub("%s+", "_") .. "-" .. getGameId
      .. ".json"
  end

  if not getFileName then
    local v9, v10 = pcall(function()
      return marketplaceService:GetProductInfo(game.PlaceId).Name
    end)

    getFileName = getPlayerName .. "-"
      .. (v9 and v10 and v10:gsub("[^%w%s]", ""):gsub("%s+", "_") or getGameId) .. "-"
      .. getGameId .. ".json"
  end

  return getFileName
end

function save:Save(p8, p9)
  if p8 ~= nil then
    self.Settings[p8] = p9
  end

  if not isfolder(self.FolderName) then
    pcall(makefolder, self.FolderName)
  end

  pcall(writefile, self.FolderName .. "/" .. self:GetFileName(), JsonEncode(self.Settings))
end

function save:Load()
  if not isfolder(self.FolderName) then
    pcall(makefolder, self.FolderName)
  end

  local v11, v12 = pcall(readfile, self.FolderName .. "/" .. self:GetFileName())

  if not v11 or not v12 then
    local getPlayerName2 = self:GetPlayerName()

    for index2, value2 in ipairs({
      self.FolderName .. "/" .. getPlayerName2 .. "-" .. self:GetGameId() .. ".json",
      self.FolderName .. "/" .. getPlayerName2 .. ".json",
    }) do
      local v13, v14 = pcall(readfile, value2)

      if v13 and v14 then
        v12 = v14
        v11 = true
        break
      end
    end
  end

  if v11 and v12 then
    if type(nil) == "table" then
      self.Settings = nil
      return nil
    end
  end

  self:Save()
  return {}
end

function save:Get(p10, p11)
  local v15 = self.Settings[p10]
  return v15 ~= nil and v15 or p11
end

function save:GetSnapshot()
  local v16 = {}

  for key3, value3 in pairs(self.Settings) do
    if key3:sub(1, 1) ~= "_" and self._Keys[key3] then
      v16[key3] = value3
    end
  end

  for key4, value4 in pairs(self.RegisteredControls) do
    if v16[key4] == nil and value4.Get then
      local v17, v18 = pcall(value4.Get)

      if v17 and v18 ~= nil then
        v16[key4] = v18
      end
    end
  end

  return v16
end

function save:ApplySnapshot(p12, p13)
  if type(p12) ~= "table" then
    return false
  else
    local v19 = p13 ~= false

    for key5, value5 in pairs(p12) do
      if key5:sub(1, 1) ~= "_" then
        self.Settings[key5] = value5
        local v20 = self.RegisteredControls[key5]

        if v20 and v20.Set then
          pcall(v20.Set, value5, v19)
        end
      end
    end

    self:Save()
    return true
  end
end

function save:ResetToDefaults(p14)
  local v21 = p14 ~= false

  for key6, value6 in pairs(self.RegisteredControls) do
    if value6 and value6.Default ~= nil and value6.Set then
      self.Settings[key6] = value6.Default
      pcall(value6.Set, value6.Default, v21)
    end
  end

  self:Save()
end

function save:ElementSave(p15, p16)
  local isAutoSave

  if self.IsAutoSave then
    isAutoSave = self:IsAutoSave()
  else
    isAutoSave = self:Get("_opt_AutoSave", true)
  end

  if not isAutoSave then
    return
  else
    self:Save(p15, p16)
    local get2 = self:Get("_saveSlots", {})
    local v22 = nil

    for index3, value7 in ipairs(get2) do
      if value7.name == "[Auto]" then
        v22 = index3
        break
      end
    end

    local getSnapshot = self:GetSnapshot()

    if v22 then
      get2[v22].data = getSnapshot
      get2[v22].updated = os.date("%Y-%m-%d %H:%M")
    else
      table.insert(get2, 1, {
        name = "[Auto]",
        data = getSnapshot,
        created = os.date("%Y-%m-%d %H:%M"),
        updated = os.date("%Y-%m-%d %H:%M"),
      })
    end

    self:Save("_saveSlots", get2)
    return
  end
end

function save:ClearAll()
  self.Settings = {}

  if isfolder(self.FolderName) then
    pcall(writefile, self.FolderName .. "/" .. self:GetFileName(), "{}")
  end
end

save.Set = save.ElementSave
save.set = save.ElementSave

v3.SaveSystem = save
v3.Modules = v2

v2.Util = {}
v2.Tween = {}
v2.Media = {}
v2.Theme = {}
v2.UI = {}

local tween = v2.Tween
local media = v2.Media
local theme = v2.Theme

local util = v2.Util

function util.Set(p17, p18, p19)
  p17[p18] = p19
end

function util.Protect(p20)
  if env.HIDEUI then
    p20.Parent = env.HIDEUI
  elseif gethui then
    p20.Parent = gethui()
  elseif syn and syn.protect_gui then
    pcall(syn.protect_gui, p20)
    p20.Parent = v5
  else
    p20.Parent = v5
  end
end

local v23 = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"

function util.RandomName()
  local v24 = {}

  for i = 1, 16 do
    local v25 = math.random(1, #v23)
    v24[i] = v23:sub(v25, v25)
  end

  return table.concat(v24)
end

function util:Create(p21, p22)
  local instance = Instance.new(self)

  if p21 then
    for key7, value8 in pairs(p21) do
      if key7 ~= "Children" and key7 ~= "Parent" then
        pcall(util.Set, instance, key7, value8)
      end
    end

    local children = p21.Children

    if children then
      for j = 1, #children do
        local v26 = children[j]

        if v26 then
          v26.Parent = instance
        end
      end
    end

    if p21.Parent then
      instance.Parent = p21.Parent
    elseif p22 then
      instance.Parent = p22
    end
  elseif p22 then
    instance.Parent = p22
  end

  return instance
end

function util.GuiCenterLocal(p23, p24, p25)
  local v27 = p25 and p25 ~= 0 and p25 or 1
  local absolutePosition = p24 and p24.AbsolutePosition or Vector2.zero
  local v28 = p23.AbsolutePosition + p23.AbsoluteSize * 0.5
  return (v28.X - absolutePosition.X) / v27, (v28.Y - absolutePosition.Y) / v27
end

function util.PinAbsToOffset(p26, p27, p28)
  local v29 = p28 and p28 ~= 0 and p28 or 1
  local absolutePosition2 = p27 and p27.AbsolutePosition or Vector2.zero
  local absolutePosition3 = p26.AbsolutePosition

  p26.Position = UDim2.fromOffset(
    (absolutePosition3.X - absolutePosition2.X) / v29,
    (absolutePosition3.Y - absolutePosition2.Y) / v29
  )

  return p26.Position
end

function util.MakeDraggable(p29, p30)
  local v30 = false
  local v31 = false

  local touchEnabled = userInputService.TouchEnabled and not userInputService.KeyboardEnabled
      and 12
    or 6

  local v32, vector, position, connect

  local function f1()
    v30 = false
    v32 = nil
    vector = nil
    position = nil
    v31 = false

    if connect then
      connect:Disconnect()
      connect = nil
    end
  end

  local function f2(p31)
    if v30 then
      return
    end

    if p31.UserInputType ~= Enum.UserInputType.MouseButton1
      and p31.UserInputType ~= Enum.UserInputType.Touch then
      return
    end

    if not p30 or not p30.Parent then
      return
    end

    v30 = true
    v32 = p31
    vector = Vector2.new(p31.Position.X, p31.Position.Y)
    position = p30.Position
    v31 = false

    if connect then
      connect:Disconnect()
      connect = nil
    end

    connect = p31.Changed:Connect(function()
      if p31.UserInputState == Enum.UserInputState.End
        or p31.UserInputState == Enum.UserInputState.Cancel then
        f1()
      end
    end)
  end

  local function f3(p32)
    if not p32 or not p32:IsA("GuiObject") then
      return
    end

    if p32:IsA("TextButton") or p32:IsA("ImageButton") or p32:IsA("TextBox") then
      return
    end

    p32.InputBegan:Connect(f2)
  end

  if p29 then
    f3(p29)

    for index4, value9 in ipairs(p29:GetChildren()) do
      f3(value9)
    end

    p29.ChildAdded:Connect(f3)
  elseif p30 then
    p30.InputBegan:Connect(function(input)
      if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        local scale = MainUIScale and MainUIScale.Scale > 0 and MainUIScale.Scale or 1
        local v33 = input.Position.Y - p30.AbsolutePosition.Y

        if v33 >= 0 and v33 <= 34 * scale then
          f2(input)
        end
      end
    end)
  end

  userInputService.InputChanged:Connect(function(input2)
    if not v30 or not p30 or not p30.Parent or not vector or not position then
      return
    end

    if v32 and v32.UserInputType == Enum.UserInputType.MouseButton1 then
      local v34, v35 = pcall(function()
        return userInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
      end)

      if v34 and v35 == false then
        f1()
        return
      end
    end

    if input2 == v32
      or v32 and v32.UserInputType == Enum.UserInputType.MouseButton1
        and input2.UserInputType == Enum.UserInputType.MouseMovement
      or input2.UserInputType == Enum.UserInputType.Touch then
      local v36 = Vector2.new(input2.Position.X, input2.Position.Y) - vector

      if not v31 and v36.Magnitude >= touchEnabled then
        v31 = true
      end

      if v31 then
        p30.Position = UDim2.new(
          position.X.Scale, position.X.Offset + v36.X, position.Y.Scale,
          position.Y.Offset + v36.Y
        )
      end
    end
  end)

  userInputService.InputEnded:Connect(function(input3)
    if not v30 then
      return
    end

    if input3 == v32 or input3.UserInputType == Enum.UserInputType.MouseButton1
      or input3.UserInputType == Enum.UserInputType.Touch then
      f1()
    end
  end)

  if userInputService.WindowFocusReleased then
    pcall(function() userInputService.WindowFocusReleased:Connect(f1) end)
  end
end

function util.BindHover(p33, p34, p35, p36, p37, p38)
  p33.MouseEnter:Connect(function()
    tween.Play(p33, p34, 0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

    if p38 and p36 then
      tween.Play(p38, p36, 0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    end
  end)

  p33.MouseLeave:Connect(function()
    tween.Play(p33, p35, 0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

    if p38 and p37 then
      tween.Play(p38, p37, 0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    end
  end)
end

function util.Trim(p39)
  if type(p39) ~= "string" then
    return ""
  end

  return p39:gsub("^%s+", ""):gsub("%s+$", ""):gsub("[ \t]+", " "):gsub("\n[ \t]+", "\n"):gsub([[
[ 	]+
]], "\n")
end

local v37 = {}

function util.TextHeight(p40, p41, p42, p43)
  if not p40 or p40 == "" then
    return 0
  else
    local gotham = p41 or Enum.Font.Gotham
    local v38 = p42 or 11
    local v39 = p43 or 150
    local name2 = typeof(gotham) == "EnumItem" and gotham.Name or tostring(gotham)
    local v40 = tostring(p40) .. "\0" .. name2 .. "\0" .. tostring(v38) .. "\0" .. tostring(v39)
    local v41 = v37[v40]

    if v41 then
      return v41
    else
      local gsub = tostring(p40):gsub("<[^>]->", "")
      local count = 0

      for match in gsub:gmatch("\n") do
        count = count + 1
      end

      local v42 = textService:GetTextSize(gsub, v38, gotham, Vector2.new(v39, 10000)).Y
        + count * 4 + 2

      v37[v40] = v42
      return v42
    end
  end
end

function util.WrapText(p44, p45, p46, p47)
  if type(p44) ~= "string" or p44 == "" then
    return ""
  end

  return p44
end

function util.DescMetrics(p48, p49, p50, p51)
  local gotham2 = p49 or Enum.Font.Gotham
  local v43 = p50 or 11
  local v44 = p51 or 150

  if typeof(p48) ~= "string" or p48 == "" then
    return "", 0
  end

  return p48, math.max(util.TextHeight(p48, gotham2, v43, v44), 14)
end

local v45 = setmetatable({}, { __mode = "k" })

function tween.Info(p52, p53, p54, p55, p56, p57)
  return new(
    p52, p53 or Enum.EasingStyle.Quart, p54 or Enum.EasingDirection.Out, p55 or 0, p56 or false,
    p57 or 0
  )
end

function tween:Play(p58, p59, p60, p61, p62)
  if not self then
    return nil
  end

  local v46 = v45[self]

  if not v46 then
    v46 = {}
    v45[self] = v46
  end

  for key8 in pairs(p58) do
    local v47 = v46[key8]

    if v47 then
      pcall(function() v47:Cancel() end)
      v46[key8] = nil
    end
  end

  if typeof(p59) == "number" and p59 == 0 then
    for key9, value10 in pairs(p58) do
      pcall(util.Set, self, key9, value10)
    end

    if typeof(p62) == "function" then
      p62()
    end

    return nil
  end

  local create = tweenService:Create(self, typeof(p59) == "TweenInfo" and p59
    or tween.Info(p59 or 0.25, p60, p61), p58)

  for key10 in pairs(p58) do
    v46[key10] = create
  end

  local connect2 = nil

  connect2 = create.Completed:Connect(function(p63)
    if connect2 then
      connect2:Disconnect()
      connect2 = nil
    end

    if v46 then
      for key11, value11 in pairs(v46) do
        if value11 == create then
          v46[key11] = nil
        end
      end
    end

    if p63 == Enum.PlaybackState.Completed and typeof(p62) == "function" then
      p62()
    end
  end)

  create:Play()
  return create
end

function tween.Group()
  local v48 = {}

  return {
    Play = function(p64, p65, p66, p67, p68, p69, p70)
      local v49 = tween.Play(p65, p66, p67, p68, p69, p70)

      if v49 then
        v48[#v48 + 1] = v49
      end

      return v49
    end,
    Cancel = function()
      for k = 1, #v48 do
        local v50 = v48[k]

        if v50 then
          pcall(function() v50:Cancel() end)
        end
      end

      table.clear(v48)
    end,
  }
end

function media.PathToAsset(p71)
  if type(p71) ~= "string" or p71 == "" then
    return nil
  end

  local gsub2 = p71:gsub("^%s+", ""):gsub("%s+$", "")

  if gsub2 == "" then
    return nil
  elseif gsub2:match("^%d+$") then
    return "rbxassetid://" .. gsub2
  elseif gsub2:find("^rbxassetid://") or gsub2:find("^rbxasset://") or gsub2:find("^http://")
    or gsub2:find("^https://") then
    return gsub2
  else
    local v51 = getcustomasset or getgenv and getgenv().getcustomasset or getsynasset
      or getgenv and getgenv().getsynasset

    if v51 then
      local v52, v53 = pcall(v51, gsub2)

      if v52 and type(v53) == "string" and v53 ~= "" then
        return v53
      else
        if save and save.FolderName then
          local v54, v55 = pcall(v51, save.FolderName .. "/" .. gsub2)

          if v54 and type(v55) == "string" and v55 ~= "" then
            return v55
          else
            local v56, v57 = pcall(v51, save.FolderName .. "\\" .. gsub2)

            if v56 and type(v57) == "string" and v57 ~= "" then
              return v57
            end
          end
        end

        local v58, v59 = pcall(function() return v51(gsub2, true) end)

        if v58 and type(v59) == "string" and v59 ~= "" then
          return v59
        end

        return gsub2
      end
    else
      return gsub2
    end
  end
end

function media.ListImages(p72)
  local v60 = {}

  if not (isfolder and listfiles and isfolder(p72)) then
    return v60
  else
    local v61, v62 = pcall(listfiles, p72)

    if not v61 or not v62 then
      return v60
    end

    for index5, value12 in ipairs(v62) do
      local v63 = string.lower(value12)

      if v63:find("%.png") or v63:find("%.jpe?g") or v63:find("%.webp") or v63:find("%.gif")
        or v63:find("%.bmp") then
        table.insert(v60, value12)
      end
    end

    table.sort(v60)
    return v60
  end
end

function media.ListVideos(p73)
  local v64 = {}

  if not (isfolder and listfiles and isfolder(p73)) then
    return v64
  else
    local v65, v66 = pcall(listfiles, p73)

    if not v65 or not v66 then
      return v64
    end

    for index6, value13 in ipairs(v66) do
      local v67 = string.lower(value13)

      if v67:find("%.webm") or v67:find("%.mp4") or v67:find("%.mov") or v67:find("%.mkv")
        or v67:find("%.avi") then
        table.insert(v64, value13)
      end
    end

    table.sort(v64)
    return v64
  end
end

function media.IsVideo(p74)
  if type(p74) ~= "string" then
    return false
  else
    local gsub3 = string.lower(p74):gsub("%s+$", "")

    return gsub3:find("%.webm") ~= nil or gsub3:find("%.mp4") ~= nil
      or gsub3:find("%.mov") ~= nil or gsub3:find("%.mkv") ~= nil or gsub3:find("%.avi") ~= nil
      or gsub3:find("%[vid%]") ~= nil
  end
end

local create2 = util.Create
local randomName = util.RandomName
local protect = util.Protect
local wrapText = util.WrapText
local textHeight = util.TextHeight
local listImages = media.ListImages
local listVideos = media.ListVideos
local isVideo = media.IsVideo
local pathToAsset = media.PathToAsset

function v4:Tween(p75, p76, p77, p78, p79, p80)
  return tween.Play(p75, p76, p77, p78, p79, p80)
end

function v3:DestroyGui()
  if self._CurrentGui and self._CurrentGui.Parent then
    self._CurrentGui:Destroy()
    self._CurrentGui = nil
  end
end

function CircleClick(p81, p82, p83)
  if not p81 or not p81.Parent then
    return
  end

  task.spawn(function()
    pcall(function()
      local absolutePosition4 = p81.AbsolutePosition
      local absoluteSize = p81.AbsoluteSize
      local v68 = absoluteSize.X <= 0 or absoluteSize.Y <= 0
      local v69, v70, clipsDescendants, v71

      if v68 then
        return
      else
        local scale2 = 1
        local parent = p81

        while parent and parent ~= workspace do
          local uiScale = parent:FindFirstChildOfClass("UIScale")

          if uiScale and uiScale.Scale > 0 then
            scale2 = scale2 * uiScale.Scale
          end

          parent = parent.Parent
        end

        if scale2 <= 0 then
          scale2 = MainUIScale and MainUIScale.Scale > 0 and MainUIScale.Scale or 1
        end

        local v72 = tonumber(p82) or 0
        local v73 = v72 >= absolutePosition4.X
        local v74 = tonumber(p83) or 0

        if v73 and v72 <= absolutePosition4.X + absoluteSize.X and v74 >= absolutePosition4.Y
          and v74 <= absolutePosition4.Y + absoluteSize.Y and (v72 > 0 or v74 > 0) then
          v69 = (v72 - absolutePosition4.X) / scale2
          v70 = (v74 - absolutePosition4.Y) / scale2
        else
          v69 = absoluteSize.X * 0.5 / scale2
          v70 = absoluteSize.Y * 0.5 / scale2
        end

        clipsDescendants = p81.ClipsDescendants
        p81.ClipsDescendants = true
        local v75 = math.max(absoluteSize.X, absoluteSize.Y) / scale2 * 2.3

        v71 = create2("ImageLabel", {
          Name = "Circle",
          Image = "rbxassetid://266543268",
          ImageColor3 = Color3.fromRGB(240, 230, 255),
          ImageTransparency = 0.7,
          BackgroundTransparency = 1,
          BorderSizePixel = 0,
          ZIndex = (p81.ZIndex or 1) + 4,
          AnchorPoint = Vector2.new(0.5, 0.5),
          Size = UDim2.new(0, 4, 0, 4),
          Position = UDim2.new(0, v69, 0, v70),
        }, p81)

        tween.Play(v71, { Size = UDim2.new(0, v75, 0, v75), ImageTransparency = 1 }, 0.38, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out, function()
          pcall(function()
            v71:Destroy()

            if not clipsDescendants and not p81:FindFirstChild("Circle") then
              p81.ClipsDescendants = false
            end
          end)
        end)

        return
      end
    end)
  end)
end

local quantumThemeManager = env.QuantumThemeManager

if not quantumThemeManager then
  local v76, v77 = pcall(function()
    return game:HttpGet("https://raw.githubusercontent.com/flazhy/QuantumOnyx/refs/heads/main/Util/LibraryModule/Themes.lua")
  end)

  if v76 and type(v77) == "string" and v77 ~= "" then
    local v78, v79 = pcall(loadstring, v77)

    if v78 and type(v79) == "function" then
      local v80, v81 = pcall(v79)

      if v80 and type(v81) == "table" then
        quantumThemeManager = v81
      end
    end
  end

  if not quantumThemeManager then
    quantumThemeManager = {
      Current = {
        Primary = Color3.fromRGB(20, 15, 30),
        Secondary = Color3.fromRGB(30, 22, 45),
        Body = Color3.fromRGB(15, 12, 22),
        Lit = ColorSequence.new({
          ColorSequenceKeypoint.new(0, Color3.fromRGB(175, 115, 255)),
          ColorSequenceKeypoint.new(1, Color3.fromRGB(120, 60, 210)),
        }),
        Text = Color3.fromRGB(240, 235, 255),
        SubText = Color3.fromRGB(160, 150, 180),
      },
      Themes = {},
    }
  end

  env.QuantumThemeManager = quantumThemeManager
end

theme.Manager = quantumThemeManager

function theme.Color(p84)
  if quantumThemeManager and quantumThemeManager.Current and quantumThemeManager.Current[p84] then
    return quantumThemeManager.Current[p84]
  end

  return Color3.fromRGB(175, 115, 255)
end

function ThemeColor(p85)
  return theme.Color(p85)
end

function notify:Init()
  if not self.GUI then
    local instance2 = Instance.new("ScreenGui", v5)
    instance2.Name = randomName()
    instance2.ZIndexBehavior = Enum.ZIndexBehavior.Global
    instance2.ResetOnSpawn = false
    instance2.IgnoreGuiInset = true

    protect(instance2)

    self.GUI = create2("Frame", {
      Name = "STX_Notification",
      BackgroundTransparency = 1,
      Size = UDim2.new(1, -20, 1, -52),
      Position = UDim2.new(1, -10, 0, 10),
      AnchorPoint = Vector2.new(1, 0),
      ClipsDescendants = false,
      ZIndex = 999,
      Parent = instance2,
      Children = {
        create2("UIListLayout", {
          Name = "STX_NotificationUIListLayout",
          HorizontalAlignment = Enum.HorizontalAlignment.Right,
          SortOrder = Enum.SortOrder.LayoutOrder,
          VerticalAlignment = Enum.VerticalAlignment.Top,
          Padding = UDim.new(0, 6),
        }),
      },
    })
  end
end

notify.ActiveMessages = notify.ActiveMessages or {}
notify.ActiveById = notify.ActiveById or {}

function notify:Notify(p86, p87)
  local v82 = p86
  assert(self.GUI, "Notification GUI not initialized. Call :Init(parent) first.")
  v82 = v82 or {}
  local v83 = p87 or {}
  local title = v82.Title or "Notification"
  local description = v82.Description or ""
  local time = v83.Time or 3
  local gotham3 = Enum.Font.Gotham

  if v82.Id then
    local v84 = notify.ActiveById[v82.Id]

    if v84 and v84.Host and v84.Host.Parent and not v84.isDismissed then
      if v84.TitleLabel and v84.TitleLabel.Parent then
        v84.TitleLabel.Text = title
      end

      if v84.DescLabel and v84.DescLabel.Parent then
        v84.DescLabel.Text = wrapText(description, gotham3, 12, 176)
      end

      if v84.ResetTimer then
        v84.ResetTimer(time)
      end

      return v84
    end
  end

  local v85 = title .. "||" .. description
  local v86, v87, v88, v89, v90, v91, v92, progressBarFill, v93, f4, v94

  if notify.ActiveMessages[v85] then
    return
  else
    notify.ActiveMessages[v85] = true

    local buttons = v82.Buttons or v82.Button or v82.Actions or v82.Options
      or v83 and (v83.Buttons or v83.Actions)

    local v95 = {}

    if type(buttons) == "string" then
      table.insert(v95, { Text = buttons, Callback = v82.Callback })
    elseif type(buttons) == "table" then
      if buttons.Text or buttons.Name or buttons.Title then
        table.insert(v95, {
          Text = buttons.Text or buttons.Name or buttons.Title or "Okay",
          Callback = buttons.Callback or buttons.OnClick or buttons.Function,
          Primary = buttons.Primary or buttons.IsPrimary,
        })
      elseif #buttons > 0 then
        for index7, value14 in ipairs(buttons) do
          if type(value14) == "string" then
            table.insert(v95, { Text = value14 })
          elseif type(value14) == "table" then
            table.insert(v95, {
              Text = value14.Text or value14.Name or value14.Title or "Button",
              Callback = value14.Callback or value14.OnClick or value14.Function,
              Primary = value14.Primary or value14.IsPrimary,
            })
          end
        end
      else
        for key12, value15 in pairs(buttons) do
          table.insert(v95, {
            Text = tostring(key12),
            Callback = type(value15) == "function" and value15
              or type(value15) == "table"
                and (value15.Callback or value15.OnClick or value15.Function),
            Primary = type(value15) == "table" and (value15.Primary or value15.IsPrimary),
          })
        end
      end
    end

    local v96 = #v95 > 0
    local v97 = v96 and 30 or 0
    local v98 = wrapText(description, gotham3, 12, 176)
    local v99 = textHeight(v98, gotham3, 12, 176)
    local v100 = 28 + v99 + v97 + 14

    v86 = create2("Frame", {
      AnchorPoint = Vector2.new(1, 0),
      BackgroundTransparency = 1,
      BorderSizePixel = 0,
      Position = UDim2.new(1, -10, 0, 10),
      Size = UDim2.new(0, 46, 0, 0),
      ClipsDescendants = false,
      ZIndex = 1000,
    }, self.GUI)

    v87 = create2("TextLabel", {
      BackgroundTransparency = 1,
      Position = UDim2.new(0, 8, 0, 2),
      Size = UDim2.new(1, -16, 0, 18),
      ZIndex = 1002,
      Font = Enum.Font.FredokaOne,
      Text = title,
      TextColor3 = Color3.fromRGB(220, 220, 220),
      TextSize = 12,
      TextTransparency = 1,
      TextXAlignment = Enum.TextXAlignment.Left,
    })

    v88 = create2("TextLabel", {
      BackgroundTransparency = 1,
      AnchorPoint = Vector2.new(1, 0),
      Position = UDim2.new(1, -8, 0, 2),
      Size = UDim2.new(0, 40, 0, 18),
      ZIndex = 1002,
      Font = Enum.Font.Gotham,
      Text = "(" .. time .. "s)",
      TextColor3 = Color3.fromRGB(180, 180, 180),
      TextSize = 11,
      TextTransparency = 1,
      TextXAlignment = Enum.TextXAlignment.Right,
    })

    v89 = create2("TextLabel", {
      BackgroundTransparency = 1,
      Position = UDim2.new(0, 8, 0, 22),
      Size = UDim2.new(0, 184, 0, v99),
      ZIndex = 1002,
      Font = gotham3,
      Text = v98,
      TextColor3 = Color3.fromRGB(180, 180, 180),
      TextSize = 12,
      TextTransparency = 1,
      TextWrapped = true,
      TextXAlignment = Enum.TextXAlignment.Left,
      TextYAlignment = Enum.TextYAlignment.Top,
    })

    local v101 = create2("ImageLabel", {
      Name = "PillLogo",
      AnchorPoint = Vector2.new(0.5, 0.5),
      BackgroundTransparency = 1,
      Position = UDim2.new(0.5, 0, 0.5, 0),
      Size = UDim2.new(0, 0, 0, 0),
      Image = "rbxassetid://87383580130479",
      ImageTransparency = 1,
      ScaleType = Enum.ScaleType.Fit,
      ZIndex = 1002,
    })

    v90 = create2("TextLabel", {
      Name = "DoneLabel",
      AnchorPoint = Vector2.new(0.5, 0.5),
      BackgroundTransparency = 1,
      Position = UDim2.new(0.5, 0, 0.5, 0),
      Size = UDim2.new(1, -8, 1, 0),
      ZIndex = 1002,
      Font = Enum.Font.GothamBold,
      Text = "Done",
      TextColor3 = Color3.fromRGB(220, 220, 220),
      TextSize = 11,
      TextTransparency = 1,
      TextXAlignment = Enum.TextXAlignment.Center,
      TextYAlignment = Enum.TextYAlignment.Center,
    })

    v91 = create2("Frame", {
      Name = "ProgressBarBackground",
      BackgroundColor3 = Color3.fromRGB(40, 40, 40),
      BackgroundTransparency = 1,
      BorderSizePixel = 0,
      Position = UDim2.new(0, 8, 1, -10),
      Size = UDim2.new(1, -16, 0, 4),
      ZIndex = 1002,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
        create2("Frame", {
          Name = "ProgressBarFill",
          BackgroundTransparency = 1,
          BorderSizePixel = 0,
          Size = UDim2.new(1, 0, 1, 0),
          ZIndex = 1003,
          Children = {
            create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
            create2("UIGradient", { Color = ThemeColor("Lit"), Rotation = 0 }),
          },
        }),
      },
    })

    local v102 = nil
    v92 = {}

    if v96 then
      local v103 = #v95

      v102 = create2("Frame", {
        Name = "ButtonContainer",
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 8, 0, 22 + v99 + 6),
        Size = UDim2.new(1, -16, 0, 22),
        ZIndex = 1002,
        Children = {
          create2("UIListLayout", {
            Name = "ButtonsLayout",
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 6),
          }),
        },
      })

      local v104 = 1 / v103
      local v105 = -math.floor((v103 - 1) * 6 / v103)

      for index8, value16 in ipairs(v95) do
        local text = value16.Text or "Button"
        local primary = value16.Primary

        if primary == nil then
          local v106 = string.lower(text)

          if v103 == 1 or v106 == "okay" or v106 == "ok" or v106 == "yes" or v106 == "confirm"
            or v106 == "accept" or v106 == "apply" then
            primary = true
          else
            primary = false
          end
        end

        local color = primary
        color = primary and Color3.fromRGB(38, 38, 38)

        local color2 = color
        color2 = color or Color3.fromRGB(28, 28, 28)

        local color3 = primary
        color3 = primary and Color3.fromRGB(52, 52, 52)

        local color4 = color3
        color4 = color3 or Color3.fromRGB(40, 40, 40)

        local color5 = primary
        color5 = primary and Color3.fromRGB(255, 255, 255)

        local color6 = color5
        color6 = color5 or Color3.fromRGB(180, 180, 180)

        local v107 = create2("UIStroke", {
          Color = primary and Color3.fromRGB(80, 80, 80) or Color3.fromRGB(48, 48, 48),
          Transparency = 1,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        })

        table.insert(v92, {
          Instance = create2("TextButton", {
            Name = "Button_" .. tostring(index8),
            BackgroundColor3 = color2,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(v104, v105, 1, 0),
            LayoutOrder = index8,
            ZIndex = 1003,
            AutoButtonColor = false,
            Font = Enum.Font.GothamMedium,
            Text = text,
            TextColor3 = color6,
            TextSize = 11,
            TextTransparency = 1,
            Parent = v102,
            Children = { create2("UICorner", { CornerRadius = UDim.new(0, 6) }), v107 },
          }),
          Stroke = v107,
          DefaultBg = color2,
          HoverBg = color4,
          IsPrimary = primary,
          Data = value16,
        })
      end
    end

    local v108 = {
      create2("UICorner", { CornerRadius = UDim.new(0, 13) }), v101, v90, v87, v88, v89, v91,
    }

    if v102 then
      table.insert(v108, v102)
    end

    create2("Frame", {
      BackgroundColor3 = Color3.fromRGB(25, 25, 25),
      BorderSizePixel = 0,
      ClipsDescendants = true,
      Position = UDim2.new(0, 0, 0, 0),
      Size = UDim2.new(1, 0, 1, 0),
      ZIndex = 1001,
      Children = v108,
    }, v86)

    progressBarFill = v91.ProgressBarFill
    v93 = false

    function f4()
      if v93 then
        return
      end

      v93 = true

      v4:Tween(
        v87, { TextTransparency = 1 }, 0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.In
      )

      v4:Tween(
        v88, { TextTransparency = 1 }, 0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.In
      )

      v4:Tween(
        v89, { TextTransparency = 1 }, 0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.In
      )

      v4:Tween(
        v91, { BackgroundTransparency = 1 }, 0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.In
      )

      v4:Tween(
        progressBarFill, { BackgroundTransparency = 1 }, 0.2, Enum.EasingStyle.Sine,
        Enum.EasingDirection.In
      )

      for index9, value17 in ipairs(v92) do
        v4:Tween(
          value17.Instance, { BackgroundTransparency = 1, TextTransparency = 1 }, 0.2,
          Enum.EasingStyle.Sine, Enum.EasingDirection.In
        )

        if value17.Stroke then
          v4:Tween(
            value17.Stroke, { Transparency = 1 }, 0.2, Enum.EasingStyle.Sine,
            Enum.EasingDirection.In
          )
        end
      end

      task.wait(0.2)

      v4:Tween(
        v86, { Size = UDim2.new(0, 46, 0, 26) }, 0.28, Enum.EasingStyle.Quad,
        Enum.EasingDirection.InOut
      )

      task.wait(0.28)

      v4:Tween(
        v90, { TextTransparency = 0 }, 0.18, Enum.EasingStyle.Sine, Enum.EasingDirection.Out
      )

      task.wait(0.35)

      v4:Tween(
        v86, { Size = UDim2.new(0, 0, 0, 0) }, 0.18, Enum.EasingStyle.Quad,
        Enum.EasingDirection.In
      )

      v4:Tween(
        v90, { TextTransparency = 1 }, 0.12, Enum.EasingStyle.Sine, Enum.EasingDirection.In
      )

      task.wait(0.18)

      if v86 and v86.Parent then
        v86:Destroy()
      end

      notify.ActiveMessages[v85] = nil

      if v82.Id then
        notify.ActiveById[v82.Id] = nil
      end
    end

    for index10, value18 in ipairs(v92) do
      local v109 = value18
      local instance3 = v109.Instance
      local stroke = v109.Stroke
      local data = v109.Data

      instance3.MouseEnter:Connect(function()
        if not v93 then
          tween.Play(
            instance3, { BackgroundColor3 = v109.HoverBg }, 0.15, Enum.EasingStyle.Quint
          )

          if stroke then
            tween.Play(stroke, { Transparency = 0.5 }, 0.15)
          end
        end
      end)

      instance3.MouseLeave:Connect(function()
        if not v93 then
          tween.Play(
            instance3, { BackgroundColor3 = v109.DefaultBg }, 0.15, Enum.EasingStyle.Quint
          )

          if stroke then
            tween.Play(stroke, { Transparency = 0.8 }, 0.15)
          end
        end
      end)

      instance3.MouseButton1Click:Connect(function()
        if v93 then
          return
        end

        CircleClick(instance3, getMouse.X, getMouse.Y)

        if type(data.Callback) == "function" then
          task.spawn(function()
            local v110, v111 = pcall(data.Callback)

            if not v110 then
              warn("[Notification Callback Error]: " .. tostring(v111))
            end
          end)
        end

        task.spawn(f4)
      end)
    end

    tween.Play(
      v86, { Size = UDim2.new(0, 200, 0, v100) }, 0.35, Enum.EasingStyle.Back,
      Enum.EasingDirection.Out
    )

    task.delay(0.12, function()
      tween.Play(
        v87, { TextTransparency = 0 }, 0.22, Enum.EasingStyle.Sine, Enum.EasingDirection.Out
      )

      tween.Play(
        v88, { TextTransparency = 0 }, 0.22, Enum.EasingStyle.Sine, Enum.EasingDirection.Out
      )

      tween.Play(
        v89, { TextTransparency = 0 }, 0.22, Enum.EasingStyle.Sine, Enum.EasingDirection.Out
      )

      tween.Play(
        v91, { BackgroundTransparency = 0 }, 0.22, Enum.EasingStyle.Sine,
        Enum.EasingDirection.Out
      )

      tween.Play(
        progressBarFill, { BackgroundTransparency = 0 }, 0.22, Enum.EasingStyle.Sine,
        Enum.EasingDirection.Out
      )

      for index11, value19 in ipairs(v92) do
        tween.Play(
          value19.Instance, { BackgroundTransparency = 0, TextTransparency = 0 }, 0.22,
          Enum.EasingStyle.Sine, Enum.EasingDirection.Out
        )

        if value19.Stroke then
          tween.Play(
            value19.Stroke, { Transparency = 0.8 }, 0.22, Enum.EasingStyle.Sine,
            Enum.EasingDirection.Out
          )
        end
      end

      tween.Play(
        progressBarFill, { Size = UDim2.new(0, 0, 1, 0) }, time, Enum.EasingStyle.Linear,
        Enum.EasingDirection.Out
      )
    end)

    v94 = time

    task.spawn(function()
      while v94 > 0 and not v93 do
        if v88 and v88.Parent then
          v88.Text = "(" .. v94 .. "s)"
        end

        task.wait(1)
        v94 = v94 - 1
      end

      if not v93 then
        f4()
      end
    end)

    local v112 = {
      Host = v86,
      TitleLabel = v87,
      DescLabel = v89,
      CooldownLabel = v88,
      ResetTimer = function(p88)
        v94 = p88 or time

        if v88 and v88.Parent then
          v88.Text = "(" .. v94 .. "s)"
        end
      end,
      Dismiss = f4,
      isDismissed = false,
    }

    if v82.Id then
      notify.ActiveById[v82.Id] = v112
    end

    return v112
  end
end

local v113 = {
  Languages = {
    English = "en",
    Filipino = "fil",
    Indonesian = "id",
    Spanish = "es",
    French = "fr",
    German = "de",
    Japanese = "ja",
    Korean = "ko",
    Vietnamese = "vi",
    Thai = "th",
    Russian = "ru",
    Portuguese = "pt",
    Turkish = "tr",
    Hindi = "hi",
    ["Chinese Simplified"] = "zh-cn",
    ["Chinese Traditional"] = "zh-tw",
    Arabic = "ar",
    Italian = "it",
    Polish = "pl",
    Dutch = "nl",
    Ukrainian = "uk",
    Malay = "ms",
    Bengali = "bn",
    Urdu = "ur",
    Persian = "fa",
    Romanian = "ro",
    Czech = "cs",
    Greek = "el",
    Swedish = "sv",
    Hungarian = "hu",
    Danish = "da",
    Finnish = "fi",
    Norwegian = "no",
    Hebrew = "he",
    Slovak = "sk",
    Bulgarian = "bg",
    Croatian = "hr",
    Serbian = "sr",
    Lithuanian = "lt",
    Latvian = "lv",
    Slovenian = "sl",
  },
  RegisteredElements = {},
  Cache = {},
}

function TranslateText(p89, p90)
  if not p90 or p90 == "" then
    return p90 or ""
  else
    local v114 = p89 .. ":" .. p90

    if v113.Cache[v114] then
      return v113.Cache[v114]
    else
      local v115, v116 = pcall(function()
        local jsonDecode = httpService:JSONDecode((game:HttpGet("https://translate.googleapis.com/translate_a/single?client=gtx&sl=auto&tl="
          .. p89 .. "&dt=t&q=" .. httpService:UrlEncode(p90))))

        local text2 = ""

        if jsonDecode and jsonDecode[1] then
          for index12, value20 in ipairs(jsonDecode[1]) do
            if value20[1] then
              text2 = text2 .. value20[1]
            end
          end
        end

        return text2
      end)

      if v115 and v116 and v116 ~= "" then
        v113.Cache[v114] = v116
        return v116
      end

      return p90
    end
  end
end

function RegisterTranslatable(p91, p92)
  if not p91 or not p92 or p92 == "" then
    return
  end

  v113.RegisteredElements[p91] = { original = p92 }
end

function ApplyTranslation(p93)
  if v113._busy then
    v113._pending = p93
    return
  end

  v113._busy = true
  v113._pending = nil

  local f5

  function f5()
    v113._busy = false

    if v113._pending and v113._pending ~= p93 then
      local pending = v113._pending
      v113._pending = nil
      task.defer(ApplyTranslation, pending)
    end
  end

  if p93 == "en" then
    for key13, value21 in pairs(v113.RegisteredElements) do
      local v117 = key13
      local v118 = value21

      if v117 and v117.Parent then
        pcall(function() v117.Text = v118.original end)
      end
    end

    f5()
    return
  end

  task.spawn(function()
    local v119 = {}
    local v120 = {}

    for key14, value22 in pairs(v113.RegisteredElements) do
      if key14 and key14.Parent then
        local original = value22.original

        if not v119[original] then
          v119[original] = true
          table.insert(v120, original)
        end
      end
    end

    local function f6(p94, text3)
      for key15, value23 in pairs(v113.RegisteredElements) do
        local v121 = key15

        if v121 and v121.Parent and value23.original == p94 then
          pcall(function() v121.Text = text3 end)
        end
      end
    end

    for index13, value24 in ipairs(v120) do
      local v122 = p93 .. ":" .. value24
      local v123 = v113.Cache[v122]
      local v124 = v123 ~= nil

      if not v123 then
        v123 = TranslateText(p93, value24)
        v113.Cache[v122] = v123
      end

      f6(value24, v123 or value24)

      if not v124 then
        task.wait()
      end
    end

    f5()
  end)
end

function v3.CreateWindow(p95, p96)
  local subtitle, version, theme2, credits, v125, v132, v133, v136, v138, v139, v143, v145,
    v150, v153, v154, v155, v156, v162, touchEnabled2, v163, v164, v165, v179, v180, v181, v182,
    bodyVideo, v187, rightControl, v189, v192, v193, v194, v195, v202, v203, v204, v205, v206,
    v207, v222, v223, v224, v225, v226, v227, f11, v228, v229, v230, v231, v232, v233, f12,
    v266, isAutoSave2, get13, v293, v294, text8, v296, v302, v303, v304, v307, v308, v310, v311,
    v312, v313, v316, v317, v319, v320, v321, v322, v323, v393, v394, v395, v412, v417, v418,
    v419, v420, v422, v423, v424, v459, v629

  if type(p96) == "table" then
    p96.Title = "PersianJJS"
  end

  if p96.SaveFile and type(p96.SaveFile) == "string" and p96.SaveFile ~= "" then
    getFileName = save:GetFileName(p96.SaveFile)
    save.Settings = {}
    save:Load()
  elseif not getFileName then
    getFileName = save:GetFileName()
    save:Load()
  end

  subtitle = p96.Subtitle or "Untitled"
  version = p96.Version or "v1.0"
  theme2 = p96.Theme or "Purple"
  credits = p96.Credits or {}

  v125 = {}

  function v125.ColorToHex(p97)
    return string.format(
      "#%02X%02X%02X", math.clamp(math.floor(p97.R * 255 + 0.5), 0, 255),
      math.clamp(math.floor(p97.G * 255 + 0.5), 0, 255),
      (math.clamp(math.floor(p97.B * 255 + 0.5), 0, 255))
    )
  end

  function v125.HexToColor(p98, p99)
    local color7 = p99 or Color3.fromRGB(160, 110, 255)

    if typeof(p98) == "Color3" then
      return p98
    elseif type(p98) ~= "string" then
      return color7
    else
      local gsub4 = p98:gsub("#", ""):gsub("%s+", "")

      if #gsub4 == 6 then
        local v126 = tonumber(gsub4:sub(1, 2), 16)
        local v127 = tonumber(gsub4:sub(3, 4), 16)
        local v128 = tonumber(gsub4:sub(5, 6), 16)

        if v126 and v127 and v128 then
          return Color3.fromRGB(v126, v127, v128)
        end

        return color7
      end

      return color7
    end
  end

  function v125.IsDeveloperBuild()
    local v129 = string.lower(tostring(version))

    return v129 == "developer" or v129 == "v.developer"
      or string.find(v129, "developer", 1, true) ~= nil
  end

  quantumThemeManager.Current = quantumThemeManager.Themes[theme2]
    or quantumThemeManager.Themes.Purple

  function ParseKeySetting(p100)
    if p100 == true then
      return true, nil
    elseif type(p100) ~= "table" then
      return false, nil
    else
      local v130 = nil
      local v131 = false

      for index14, value25 in ipairs(p100) do
        if value25 == true then
          v131 = true
        elseif type(value25) == "string" then
          v130 = value25
        end
      end

      return v131, v130
    end
  end

  do
    v132, v133 = ParseKeySetting(p96.Key)
    local v134 = v133 == "Full"
    local v135 = {}
    v136 = {}
    local v137 = false
    v138 = false
    v139 = p96.Intro ~= false

    function LoadKeyValid()
      local v140 = save.FolderName .. "/Key.json"

      if not isfolder(save.FolderName) or not isfile(v140) then
        return false
      else
        local v141, v142 = pcall(function() return JsonDecode(readfile(v140)) end)

        if not v141 or type(v142) ~= "table" then
          return false
        end

        if type(v142.key) ~= "string" or v142.key == "" then
          return false
        end

        return v142.verified == true
      end
    end

    v143 = v132 and LoadKeyValid() or false

    function v125.HasKeyAccess()
      if not v132 then
        return true
      end

      return v143
    end

    function v125.CreateDummy()
      local v144 = {}

      setmetatable(v144, {
        __index = function(object, key16) return function() return v144 end end,
      })

      return v144
    end

    v145 = v125.CreateDummy()

    function checkCondition(p101)
      if p101 == nil then
        return true
      end

      if type(p101) == "function" then
        local v146, v147 = pcall(p101)
        return v146 and v147
      end

      if type(p101) == "table" and type(p101.fn) == "function" then
        local v148, v149 = pcall(p101.fn)

        if not (v148 and v149) then
          return false
        end

        return true
      end

      return not not p101
    end

    function IsFullLocked()
      return v132 and v134 and not v143 and not v138
    end

    function RefreshKeyLock()
      if not v143 then
        v137 = false
        return
      elseif v137 then
        return
      else
        v137 = true

        if v134 and v150 then
          v150.Visible = false
        end

        for index15, value26 in ipairs(v135) do
          local frame = value26.frame

          if frame and frame.Parent then
            for index16, value27 in ipairs(frame:GetChildren()) do
            end

            frame.BackgroundTransparency = 0.4
            local accentBar = frame:FindFirstChild("AccentBar")

            if accentBar then
              accentBar.BackgroundTransparency = 0
            end
          end
        end

        task.defer(function()
          for index17, value28 in ipairs(v136) do
            local v151 = value28

            pcall(function()
              if v151.saveKey then
                local get3 = save:Get(v151.saveKey, nil)

                if get3 ~= nil then
                  save.Settings[v151.saveKey] = get3
                end
              end

              if v151.UpdateFn then
                v151.UpdateFn()
              end
            end)

            if index17 % 12 == 0 then
              task.wait()
            end
          end
        end)

        return
      end
    end

    function RegisterKeyLocked(p102, p103)
      if not v132 or not p103 then
        return
      elseif v125.HasKeyAccess() then
        return
      else
        p102.BackgroundTransparency = 0.55
        local accentBar2 = p102:FindFirstChild("AccentBar")

        if accentBar2 then
          accentBar2.BackgroundTransparency = 0.8
        end

        for index18, value29 in ipairs(p102:GetDescendants()) do
          if value29:IsA("TextLabel") or value29:IsA("TextButton") then
            if value29.Name == "ButtonLabel" or value29.Name == "ToggleTitle"
              or value29.Name == "SliderTitle" then
              value29.TextColor3 = Color3.fromRGB(130, 110, 160)
            end
          end
        end

        create2("ImageLabel", {
          BackgroundTransparency = 1,
          AnchorPoint = Vector2.new(1, 0),
          Position = UDim2.new(1, -6, 0, 6),
          Size = UDim2.new(0, 11, 0, 11),
          Image = "rbxassetid://7733992528",
          ImageColor3 = Color3.fromRGB(140, 110, 190),
          ImageTransparency = 0.3,
          ZIndex = 10,
        }, p102)

        local v152 = create2("TextButton", {
          Name = "_KeyBlocker",
          BackgroundTransparency = 1,
          Size = UDim2.new(1, 0, 1, 0),
          Text = "",
          ZIndex = 10,
          AutoButtonColor = false,
        }, p102)

        v152.Activated:Connect(function()
          v3.Notification:Notify({
            Title = "Key Required",
            Description = "Verify your key in the Key System panel to unlock this feature.",
          }, { Time = 3 })
        end)

        table.insert(v135, { frame = p102, blocker = v152 })
        return
      end
    end
  end

  v153 = {
    body = nil,
    accentElements = {},
    litGradients = {},
    buttonGradients = {},
  }

  v154 = { List = save:Get("_favorites", {}), Entries = {}, Refresh = nil }

  function ApplyTheme(p104)
    local v157 = quantumThemeManager.Themes[p104]

    if not v157 then
      return
    end

    quantumThemeManager.Current = v157
    save:Save("_activeTheme", p104)

    if v153.body then
      v4:Tween(v153.body, { BackgroundColor3 = v157.Body }, 0.28, Enum.EasingStyle.Quint)
    end

    for index19, value30 in ipairs(v153.accentElements) do
      local v158 = value30[2]
      local v159 = value30[1]
      local accent = v157[value30[3]] or v157.Accent

      if v159 and v159.Parent then
        v4:Tween(v159, { [v158] = accent }, 0.28, Enum.EasingStyle.Quint)
      end
    end

    for index20, value31 in ipairs(v153.litGradients) do
      if value31 and value31.Parent then
        value31.Color = v157.Lit
      end
    end

    for index21, value32 in ipairs(v153.buttonGradients) do
      if value32 and value32.Parent then
        value32.Color = ColorSequence.new({
          ColorSequenceKeypoint.new(0, v157.AccentLight),
          ColorSequenceKeypoint.new(1, v157.AccentDark),
        })
      end
    end

    pcall(function()
      if v156 then
        local uiStroke = v156:FindFirstChildOfClass("UIStroke")

        if uiStroke then
          uiStroke.Color = v157.Accent
        end
      end

      for index22, value33 in ipairs(v155 or {}) do
        if value33.tabUnderline then
          value33.tabUnderline.BackgroundColor3 = v157.Accent
        end
      end
    end)
  end

  function RegisterThemeElement(p105, p106, p107)
    table.insert(v153.accentElements, { p105, p106, p107 or "Accent" })
  end

  function RegisterLitGradient(p108)
    table.insert(v153.litGradients, p108)
  end

  function RegisterButtonGradient(p109)
    table.insert(v153.buttonGradients, p109)
  end

  function CreateAccentBar(p110, p111)
    local v160 = p111 or {}

    local v161 = create2("Frame", {
      Name = "AccentBar",
      BackgroundColor3 = ThemeColor("Accent") or v160.Color or Color3.fromRGB(192, 132, 252),
      BackgroundTransparency = v160.Transparency or 0,
      BorderSizePixel = 0,
      AnchorPoint = Vector2.new(0, 0.5),
      Position = UDim2.new(0, 0, 0.5, 0),
      Size = v160.Size or UDim2.new(0, 2, 0, 14),
      ZIndex = 3,
      Children = { create2("UICorner", { CornerRadius = UDim.new(1, 0) }) },
    }, p110)

    if v160.Gradient then
      RegisterButtonGradient((create2("UIGradient", {
        Color = ColorSequence.new({
          ColorSequenceKeypoint.new(
            0, ThemeColor("AccentLight") or Color3.fromRGB(216, 180, 254)
          ),
          ColorSequenceKeypoint.new(1, ThemeColor("AccentDark") or Color3.fromRGB(139, 92, 246)),
        }),
        Rotation = v160.Gradient and v160.Gradient.Rotation or 90,
      }, v161)))
    end

    RegisterThemeElement(v161, "BackgroundColor3", "Accent")
    return v161
  end

  v162 = create2(
    "ScreenGui", { Name = randomName(), ZIndexBehavior = Enum.ZIndexBehavior.Sibling }, v5
  )

  touchEnabled2 = userInputService.TouchEnabled and not userInputService.KeyboardEnabled
  v163 = touchEnabled2 and 0.45 or 0.5
  v164 = touchEnabled2 and 0.7 or 1

  do
    v165 = create2("UIScale", { Name = "LibraryUIScale", Scale = v164 })

    function UnscaledLayout(p112)
      local scale3 = v165.Scale

      if scale3 == 0 then
        return p112
      end

      return p112 / scale3
    end

    function FitScrollCanvas(p113, p114, p115, p116)
      local v166 = not p113 or not p114
      local v167

      if v166 then
        return
      else
        local v168 = p116 or 4
        local v169 = p115 or "Y"
        local x = v169 == "X" and p114.AbsoluteContentSize.X or p114.AbsoluteContentSize.Y
        local x2 = v169 == "X" and p113.AbsoluteSize.X or p113.AbsoluteSize.Y

        if x2 < 2 then
          x2 = v169 == "X" and p113.Size.X.Offset or p113.Size.Y.Offset
        end

        local v170 = UnscaledLayout(x)
        local v171 = UnscaledLayout(math.max(x2, 0))

        if v170 > 0 then
          v170 = v170 + v168
        end

        local v172 = math.max(v170, 0)
        v167 = v170 > v171 + 1

        if v169 == "X" then
          p113.CanvasSize = UDim2.new(0, v172, 0, 0)

          if not v167 then
            p113.CanvasPosition = Vector2.new(0, p113.CanvasPosition.Y)
          end
        else
          p113.CanvasSize = UDim2.new(0, 0, 0, v172)

          if not v167 then
            p113.CanvasPosition = Vector2.new(p113.CanvasPosition.X, 0)
          end
        end

        p113.ScrollingEnabled = true

        pcall(function()
          p113.ElasticBehavior = v167 and Enum.ElasticBehavior.WhenScrollable
            or Enum.ElasticBehavior.Never
        end)

        return
      end
    end

    local v173 = {}
    local v174 = false

    function DebouncedFitScrollCanvas(p117, p118, p119, p120)
      if not p117 or not p118 then
        return
      end

      v173[p117] = { layout = p118, axis = p119 or "Y", pad = p120 or 2 }

      if not v174 then
        v174 = true

        task.defer(function()
          v174 = false

          for key17, value34 in pairs(v173) do
            v173[key17] = nil
            FitScrollCanvas(key17, value34.layout, value34.axis, value34.pad)
          end
        end)
      end
    end

    function RegisterLayoutRefresh(p121)
    end

    function ScaledFontSize(p122, p123)
      local scale4 = v165.Scale

      if scale4 <= 0 then
        scale4 = 1
      end

      if scale4 < 1 then
        return math.max(math.floor(p122 * scale4), 4), 1
      end

      return math.min(p122 + math.min(math.floor((scale4 - 1) * 10 + 0.5), 6), 18), 1
    end

    function MakeTextConstraint(p124, p125)
      local v175 = create2("UITextSizeConstraint", {
        MaxTextSize = ScaledFontSize(p124, p125),
        MinTextSize = 1,
      })

      RegisterLayoutRefresh(function()
        v175.MaxTextSize = ScaledFontSize(p124, p125)
        v175.MinTextSize = 1
      end)

      return v175
    end

    function BindScaledText(p126, p127)
      RegisterLayoutRefresh(function() p126.TextSize = ScaledFontSize(p127) end)
    end

    local v176 = false

    function RefreshAllLayouts()
    end

    function ScheduleRefreshAllLayouts()
      if v176 then
        return
      end

      v176 = true

      task.defer(function()
        v176 = false
        RefreshAllLayouts()
      end)
    end
  end

  do
    function v125.SetUIScalePreview(p128)
      local v177 = math.clamp(p128, v163, 1.8)
      v165.Scale = v177
      v125.CurrentEffectiveScale = v177

      if v125.ToggleClose then
        local uiScale2 = v125.ToggleClose:FindFirstChildOfClass("UIScale")

        if not uiScale2 then
          uiScale2 = create2("UIScale", { Name = "ToggleUIScale" }, v125.ToggleClose)
        end

        uiScale2.Scale = v177

        if v125.ClampToggleClose then
          pcall(v125.ClampToggleClose)
        end
      end

      local parent2 = v3.Notification.GUI and v3.Notification.GUI.Parent

      if parent2 then
        local uiScale3 = parent2:FindFirstChildOfClass("UIScale")

        if not uiScale3 then
          uiScale3 = create2("UIScale", { Name = "LibraryUIScale" }, parent2)
        end

        uiScale3.Scale = v177
      end

      return v177
    end

    function v125.ApplyUIScale(p129)
      local v178 = v125.SetUIScalePreview(p129)
      ScheduleRefreshAllLayouts()
      return v178
    end

    v179 = v164

    local function f7()
      local currentCamera = workspace.CurrentCamera

      if not currentCamera then
        return
      else
        local viewportSize = currentCamera.ViewportSize

        if viewportSize.X < 50 or viewportSize.Y < 50 then
          return
        end

        v125.SetUIScalePreview((math.clamp(v179 * math.min(
          viewportSize.X / (touchEnabled2 and 800 or 1000),
          viewportSize.Y / (touchEnabled2 and 460 or 600), 1
        ), v163, 1.8)))

        ScheduleRefreshAllLayouts()
        return
      end
    end

    local currentCamera2 = workspace.CurrentCamera

    if currentCamera2 then
      currentCamera2:GetPropertyChangedSignal("ViewportSize"):Connect(f7)
      task.defer(f7)
    end

    local applyUIScale = v125.ApplyUIScale

    function v125.ApplyUIScale(p130)
      v179 = p130
      return applyUIScale(p130)
    end

    v180 = create2("Frame", {
      BackgroundColor3 = ThemeColor("Body"),
      BackgroundTransparency = 0.05,
      BorderSizePixel = 0,
      AnchorPoint = Vector2.new(0.5, 0.5),
      Position = UDim2.new(0.5, 0, 0.5, 0),
      Size = UDim2.new(0, 510, 0, 330),
      Visible = not v139,
      Active = true,
      ClipsDescendants = false,
      ZIndex = 10,
      Children = { create2("UICorner", { CornerRadius = UDim.new(0, 10) }) },
    }, v162)

    v165.Parent = v180

    v181 = create2("ImageLabel", {
      Name = "BodyBackground",
      BackgroundTransparency = 1,
      BorderSizePixel = 0,
      Size = UDim2.new(1, 0, 1, 0),
      Image = "",
      ImageTransparency = 0.88,
      ScaleType = Enum.ScaleType.Crop,
      ZIndex = 0,
      Children = { create2("UICorner", { CornerRadius = UDim.new(0, 10) }) },
    }, v180)

    v182 = create2("Frame", {
      Name = "BodyVideoHolder",
      BackgroundColor3 = Color3.fromRGB(0, 0, 0),
      BackgroundTransparency = 1,
      BorderSizePixel = 0,
      Size = UDim2.new(1, 0, 1, 0),
      Visible = false,
      ClipsDescendants = true,
      ZIndex = 0,
      Children = { create2("UICorner", { CornerRadius = UDim.new(0, 10) }) },
    }, v180)
  end

  do
    function ClearBackgroundMedia()
      v181.Image = ""
      v181.Visible = false

      if v182 then
        v182.Visible = false
      end

      if bodyVideo then
        pcall(function() bodyVideo.Playing = false end)
        pcall(function() bodyVideo:Pause() end)
        pcall(function() bodyVideo.Video = "" end)
      end
    end

    local v183

    function ApplyBackgroundImage(p131, p132)
      local get4 = p132 or save:Get("_opt_BgImageTransparency", 0.88)
      local v184

      if type(p131) ~= "string" or p131 == "" then
        ClearBackgroundMedia()
        save:Save("_opt_BgImage", "")
        return
      elseif isVideo(p131) then
        v181.Image = ""
        v181.Visible = false

        v184 = pathToAsset(p131)

        if not v184 then
          v3.Notification:Notify({
            Title = "Video BG",
            Description = "Could not load video asset. File not found or unsupported.",
          }, { Time = 3 })

          ClearBackgroundMedia()
          return
        end

        if not bodyVideo or not bodyVideo.Parent then
          pcall(function()
            if bodyVideo then
              bodyVideo:Destroy()
            end

            bodyVideo = Instance.new("VideoFrame")
            bodyVideo.Name = "BodyVideo"
            bodyVideo.BackgroundTransparency = 1
            bodyVideo.BorderSizePixel = 0
            bodyVideo.Size = UDim2.new(1, 0, 1, 0)
            bodyVideo.Visible = true
            bodyVideo.Looped = true
            bodyVideo.Volume = 0
            bodyVideo.ZIndex = 0
            bodyVideo.Parent = v182
          end)
        end

        if v182 then
          v182.Visible = true
        end

        if bodyVideo then
          pcall(function()
            bodyVideo.Visible = true
            bodyVideo.Looped = true
            bodyVideo.Volume = 0
            bodyVideo.Video = v184
            bodyVideo.Playing = true
            bodyVideo:Play()
          end)

          task.spawn(function()
            task.wait(0.08)

            pcall(function()
              bodyVideo.Playing = true
              bodyVideo:Play()
            end)

            local v185 = tick()

            while tick() - v185 < 5 do
              local isLoaded = false
              pcall(function() isLoaded = bodyVideo.IsLoaded end)

              if isLoaded then
                pcall(function()
                  bodyVideo.Playing = true
                  bodyVideo:Play()
                end)

                break
              end

              task.wait(0.2)
            end
          end)

          if not v183 then
            v183 = task.spawn(function()
              while true do
                task.wait(1.5)

                if v182 and v182.Visible and bodyVideo and bodyVideo.Parent then
                  local playing = false
                  pcall(function() playing = bodyVideo.Playing end)

                  if not playing then
                    pcall(function()
                      bodyVideo.Playing = true
                      bodyVideo:Play()
                    end)
                  end
                end
              end
            end)
          end
        end

        save:Save("_opt_BgImage", p131)
        return
      else
        local v186 = pathToAsset(p131)

        if not v186 then
          return
        end

        ClearBackgroundMedia()

        v181.Visible = true
        v181.Image = v186
        v181.ImageTransparency = get4

        save:Save("_opt_BgImage", p131)
        return
      end
    end

    local get5 = save:Get("_opt_BgImage", "")

    if get5 ~= "" then
      task.defer(function() ApplyBackgroundImage(get5) end)
    end

    v181.ImageTransparency = save:Get("_opt_BgImageTransparency", 0.88)
    v180.BackgroundTransparency = save:Get("_opt_UITransparency", 0.05)
    v153.body = v180
    protect(v162)

    p95:DestroyGui()
    p95._CurrentGui = v162
  end

  do
    v3.Notification:Init(v180)

    v150 = create2("Frame", {
      Name = "FullLockOverlay",
      BackgroundColor3 = Color3.fromRGB(6, 4, 12),
      BackgroundTransparency = 0.08,
      BorderSizePixel = 0,
      Size = UDim2.new(1, 0, 1, 0),
      Position = UDim2.new(0, 0, 0, 0),
      Visible = false,
      ZIndex = 1003,
      Active = true,
      Children = {
        create2("TextButton", {
          Name = "ClickBlocker",
          BackgroundTransparency = 1,
          Size = UDim2.new(1, 0, 1, 0),
          Position = UDim2.new(0, 0, 0, 0),
          Text = "",
          AutoButtonColor = false,
          ZIndex = 1004,
          Active = true,
        }),
        create2("UICorner", { CornerRadius = UDim.new(0, 10) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(140, 80, 220),
          Transparency = 0.55,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
        create2("ImageLabel", {
          BackgroundTransparency = 1,
          AnchorPoint = Vector2.new(0.5, 0.5),
          Position = UDim2.new(0.5, 0, 0.38, 0),
          Size = UDim2.new(0, 28, 0, 28),
          Image = "rbxassetid://7733992528",
          ImageColor3 = Color3.fromRGB(160, 100, 240),
          ImageTransparency = 0.1,
          ZIndex = 1004,
        }),
        create2("TextLabel", {
          Name = "LockTitle",
          BackgroundTransparency = 1,
          AnchorPoint = Vector2.new(0.5, 0.5),
          Position = UDim2.new(0.5, 0, 0.52, 0),
          Size = UDim2.new(0.85, 0, 0, 22),
          Font = Enum.Font.FredokaOne,
          Text = "Premium Privilege Only",
          TextColor3 = Color3.fromRGB(210, 160, 255),
          TextSize = 14,
          TextXAlignment = Enum.TextXAlignment.Center,
          ZIndex = 1004,
        }),
        create2("TextLabel", {
          Name = "LockDesc",
          BackgroundTransparency = 1,
          AnchorPoint = Vector2.new(0.5, 0.5),
          Position = UDim2.new(0.5, 0, 0.66, 0),
          Size = UDim2.new(0.88, 0, 0, 36),
          Font = Enum.Font.Gotham,
          RichText = true,
          Text = [[
Premium features require a valid key.
<font color="#34D399">Freemium</font> is still available below.]],
          TextColor3 = Color3.fromRGB(180, 160, 210),
          TextSize = 10,
          TextWrapped = true,
          TextXAlignment = Enum.TextXAlignment.Center,
          ZIndex = 1004,
        }),
        create2("TextButton", {
          Name = "FreemiumBtn",
          BackgroundColor3 = Color3.fromRGB(30, 18, 52),
          BackgroundTransparency = 0.15,
          AnchorPoint = Vector2.new(0.5, 0.5),
          Position = UDim2.new(0.5, 0, 0.82, 0),
          Size = UDim2.new(0.62, 0, 0, 26),
          Font = Enum.Font.GothamBold,
          Text = "Continue Freemium",
          TextColor3 = Color3.fromRGB(130, 230, 180),
          TextSize = 11,
          AutoButtonColor = false,
          ZIndex = 1005,
          Children = {
            create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
            create2("UIStroke", {
              Color = Color3.fromRGB(80, 200, 140),
              Transparency = 0.45,
              Thickness = 1,
              ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            }),
          },
        }),
        create2("Frame", {
          BackgroundColor3 = Color3.fromRGB(140, 80, 220),
          BackgroundTransparency = 0.7,
          BorderSizePixel = 0,
          AnchorPoint = Vector2.new(0.5, 0.5),
          Position = UDim2.new(0.5, 0, 0.44, 0),
          Size = UDim2.new(0.55, 0, 0, 1),
          ZIndex = 1004,
          Children = {
            create2("UIGradient", {
              Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, 0),
                NumberSequenceKeypoint.new(0.8, 0), NumberSequenceKeypoint.new(1, 1),
              }),
            }),
          },
        }),
      },
    }, v180)

    if IsFullLocked() then
      v150.Visible = true
    end

    v187 = create2("Frame", {
      BackgroundColor3 = ThemeColor("Body"),
      BackgroundTransparency = 1,
      BorderSizePixel = 0,
      Position = UDim2.new(0, 0, 0, 0),
      Size = UDim2.new(1, 0, 0, 34),
      ZIndex = 1005,
      Active = true,
      ClipsDescendants = true,
      Children = { create2("UICorner", { CornerRadius = UDim.new(1, 0) }) },
    }, v180)

    create2("TextLabel", {
      Name = "TitleHub",
      BackgroundTransparency = 1,
      Position = UDim2.new(0, 12, 0, 2),
      Size = UDim2.new(0, 240, 0, 16),
      Font = Enum.Font.FredokaOne,
      RichText = true,
      Text = "PersianJJS",
      TextColor3 = Color3.fromRGB(255, 255, 255),
      TextSize = 13,
      TextTruncate = Enum.TextTruncate.AtEnd,
      TextXAlignment = Enum.TextXAlignment.Left,
    }, v187)

    local v188 = create2("TextLabel", {
      Name = "SubtitleHub",
      BackgroundTransparency = 1,
      Position = UDim2.new(0, 12, 0, 18),
      Size = UDim2.new(0, 160, 0, 12),
      Font = Enum.Font.Gotham,
      RichText = true,
      Text = string.format(
        "<font color=\"#C084FC\">%s</font> • <font color=\"#FF9E9E\">%s</font>", subtitle,
        os.date("%A")
      ),
      TextColor3 = Color3.fromRGB(200, 200, 200),
      TextSize = 10,
      TextTruncate = Enum.TextTruncate.AtEnd,
      TextXAlignment = Enum.TextXAlignment.Left,
    }, v187)

    function v125.SetSubtitleTier()
      if v125.IsDeveloperBuild() then
        v188.Text = string.format(
          "<font color=\"#C084FC\">%s</font> • <font color=\"#7286FF\">v.Developer</font> • <font color=\"#FF9E9E\">%s</font>",
          subtitle, os.date("%A")
        )
      elseif v125.HasKeyAccess() then
        v188.Text = string.format(
          "<font color=\"#C084FC\">%s</font> • <font color=\"#FFD700\">v.Premium</font> • <font color=\"#FF9E9E\">%s</font>",
          subtitle, os.date("%A")
        )
      elseif v132 then
        v188.Text = string.format(
          "<font color=\"#C084FC\">%s</font> • <font color=\"#34D399\">v.Freemium</font> • <font color=\"#FF9E9E\">%s</font>",
          subtitle, os.date("%A")
        )
      else
        v188.Text = string.format(
          "<font color=\"#C084FC\">%s</font> • <font color=\"#34D399\">%s</font> • <font color=\"#FF9E9E\">%s</font>",
          subtitle, version, os.date("%A")
        )
      end
    end

    function SetSubtitlePremium()
      v125.SetSubtitleTier()
    end

    v125.SetSubtitleTier()
    local findFirstChild = v150 and v150:FindFirstChild("FreemiumBtn", true)

    if findFirstChild then
      findFirstChild.MouseButton1Click:Connect(function()
        v138 = true
        v150.Visible = false
        v125.SetSubtitleTier()
      end)
    end

    function v125.SyncKeyAccess()
      if v132 then
        v143 = LoadKeyValid()
      end

      if v143 then
        RefreshKeyLock()
      end

      v125.SetSubtitleTier()
    end
  end

  rightControl = Enum.KeyCode.RightControl
  v189 = false
  local v190 = true

  do
    save:RegisterKey("_opt_UIKeybind")
    local v191 = Enum.KeyCode[save:Get("_opt_UIKeybind", "RightControl")]

    if v191 then
      rightControl = v191
    end
  end

  local function f8()
    v190 = not v190
    v180.Visible = v190
  end

  do
    v192 = create2("ImageButton", {
      BackgroundTransparency = 1,
      AnchorPoint = Vector2.new(1, 0.5),
      Position = UDim2.new(1, -34, 0, 16),
      Size = UDim2.new(0, 20, 0, 20),
      ZIndex = 1005,
      Image = "rbxassetid://92966930061759",
    }, v180)

    v193 = create2("ImageButton", {
      BackgroundTransparency = 1,
      AnchorPoint = Vector2.new(1, 0.5),
      Position = UDim2.new(1, -8, 0, 16),
      Size = UDim2.new(0, 20, 0, 20),
      ZIndex = 1005,
      Image = "rbxassetid://79324227570635",
    }, v180)

    v194 = create2("TextButton", {
      Name = "CreditsBtn",
      BackgroundColor3 = Color3.fromRGB(14, 10, 22),
      BackgroundTransparency = 0,
      AnchorPoint = Vector2.new(1, 0.5),
      Position = UDim2.new(1, -62, 0, 16),
      Size = UDim2.new(0, 83, 0, 23),
      Text = "",
      AutoButtonColor = false,
      ZIndex = 1005,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(160, 100, 240),
          Transparency = 0.72,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
        create2("Frame", {
          BackgroundColor3 = Color3.fromRGB(160, 100, 240),
          BackgroundTransparency = 0,
          BorderSizePixel = 0,
          Position = UDim2.new(0, 0, 0.5, -7),
          Size = UDim2.new(0, 2, 0, 14),
          ZIndex = 1006,
          Children = {
            create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
            create2("UIGradient", {
              Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(210, 160, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(120, 60, 220)),
              }),
              Rotation = 90,
            }),
          },
        }),
        create2("ImageLabel", {
          BackgroundTransparency = 1,
          Position = UDim2.new(0, 8, 0.5, -7),
          Size = UDim2.new(0, 14, 0, 14),
          Image = "rbxassetid://83474083071373",
          ImageColor3 = Color3.fromRGB(185, 140, 255),
          ZIndex = 1006,
        }),
        create2("TextLabel", {
          BackgroundTransparency = 1,
          Position = UDim2.new(0, 27, 0, 0),
          Size = UDim2.new(1, -30, 1, 0),
          Font = Enum.Font.GothamBold,
          Text = "Credits",
          TextColor3 = Color3.fromRGB(195, 155, 255),
          TextSize = 11,
          TextXAlignment = Enum.TextXAlignment.Left,
          ZIndex = 1006,
        }),
      },
    }, v180)

    local uiStroke2 = v194:FindFirstChildOfClass("UIStroke")

    util.BindHover(
      v194, { BackgroundColor3 = Color3.fromRGB(22, 14, 38) },
      { BackgroundColor3 = Color3.fromRGB(14, 10, 22) }, { Transparency = 0.38 },
      { Transparency = 0.72 }, uiStroke2
    )

    v195 = create2("TextButton", {
      Name = "SettingsBtn",
      BackgroundColor3 = Color3.fromRGB(14, 10, 22),
      BackgroundTransparency = 0,
      AnchorPoint = Vector2.new(1, 0.5),
      Position = UDim2.new(1, -153, 0, 16),
      Size = UDim2.new(0, 83, 0, 23),
      Text = "",
      AutoButtonColor = false,
      ZIndex = 1005,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(160, 100, 240),
          Transparency = 0.72,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
        create2("Frame", {
          BackgroundColor3 = Color3.fromRGB(160, 100, 240),
          BackgroundTransparency = 0,
          BorderSizePixel = 0,
          Position = UDim2.new(0, 0, 0.5, -7),
          Size = UDim2.new(0, 2, 0, 14),
          ZIndex = 1006,
          Children = {
            create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
            create2("UIGradient", {
              Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(210, 160, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(120, 60, 220)),
              }),
              Rotation = 90,
            }),
          },
        }),
        create2("ImageLabel", {
          BackgroundTransparency = 1,
          Position = UDim2.new(0, 8, 0.5, -7),
          Size = UDim2.new(0, 14, 0, 14),
          Image = "rbxassetid://81151604784579",
          ImageColor3 = Color3.fromRGB(185, 140, 255),
          ZIndex = 1006,
        }),
        create2("TextLabel", {
          BackgroundTransparency = 1,
          Position = UDim2.new(0, 27, 0, 0),
          Size = UDim2.new(1, -30, 1, 0),
          Font = Enum.Font.GothamBold,
          Text = "Settings",
          TextColor3 = Color3.fromRGB(195, 155, 255),
          TextSize = 11,
          TextXAlignment = Enum.TextXAlignment.Left,
          ZIndex = 1006,
        }),
      },
    }, v180)

    local uiStroke3 = v195:FindFirstChildOfClass("UIStroke")

    util.BindHover(
      v195, { BackgroundColor3 = Color3.fromRGB(22, 14, 38) },
      { BackgroundColor3 = Color3.fromRGB(14, 10, 22) }, { Transparency = 0.38 },
      { Transparency = 0.72 }, uiStroke3
    )

    local v196 = false

    function v125.MakeOverlay(text4, image, p133, p134, p135)
      local v197 = create2("Frame", {
        Visible = false,
        Active = true,
        BackgroundTransparency = 0.5,
        BackgroundColor3 = Color3.fromRGB(4, 2, 10),
        Size = UDim2.new(1, 0, 1, 0),
        ZIndex = 20,
      }, v180)

      local v198 = create2("Frame", {
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        BackgroundColor3 = Color3.fromRGB(11, 8, 18),
        BackgroundTransparency = 0,
        Size = UDim2.new(0, p133, 0, p134),
        ZIndex = 2000,
        Children = {
          create2("UICorner", { CornerRadius = UDim.new(0, 12) }),
          create2("UIStroke", {
            Color = Color3.fromRGB(140, 90, 220),
            Transparency = 0.6,
            Thickness = 1,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
          }),
          create2("Frame", {
            BackgroundColor3 = Color3.fromRGB(80, 40, 160),
            BackgroundTransparency = 0.92,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0.45, 0),
            Position = UDim2.new(0, 0, 0, 0),
            ZIndex = 21,
            Children = {
              create2("UICorner", { CornerRadius = UDim.new(0, 12) }),
              create2("UIGradient", {
                Transparency = NumberSequence.new({
                  NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1),
                }),
                Rotation = 90,
              }),
            },
          }),
          create2("ImageLabel", {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, 14),
            Size = UDim2.new(0, 20, 0, 20),
            Image = image,
            ImageColor3 = Color3.fromRGB(190, 140, 255),
            ZIndex = 22,
          }),
          create2("TextLabel", {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, 38),
            Size = UDim2.new(1, -24, 0, 16),
            Font = Enum.Font.FredokaOne,
            Text = text4,
            TextColor3 = Color3.fromRGB(210, 175, 255),
            TextSize = 15,
            TextXAlignment = Enum.TextXAlignment.Center,
            ZIndex = 22,
          }),
          create2("Frame", {
            BackgroundColor3 = Color3.fromRGB(160, 100, 255),
            BackgroundTransparency = 0.72,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, 57),
            Size = UDim2.new(0.65, 0, 0, 1),
            ZIndex = 22,
            Children = {
              create2("UIGradient", {
                Transparency = NumberSequence.new({
                  NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, 0),
                  NumberSequenceKeypoint.new(0.8, 0), NumberSequenceKeypoint.new(1, 1),
                }),
              }),
            },
          }),
        },
      }, v180)

      local vector2 = Vector2.new(0.5, 0)
      local udim = UDim2.new(0.5, 0, 0, 64)
      local udim2 = UDim2.new(1, -16, 1, -100)
      local y = Enum.ScrollingDirection.Y

      local v199 = create2("ScrollingFrame", {
        BackgroundTransparency = 1,
        AnchorPoint = vector2,
        Position = udim,
        Size = udim2,
        Active = true,
        ScrollBarThickness = 0,
        ScrollBarImageTransparency = 1,
        ScrollingDirection = y,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        ZIndex = 22,
        Children = {
          create2("UIListLayout", {
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 4),
          }),
          create2("UIPadding", {
            PaddingTop = UDim.new(0, 3),
            PaddingBottom = UDim.new(0, 3),
            PaddingLeft = UDim.new(0, 2),
            PaddingRight = UDim.new(0, 2),
          }),
        },
      }, v198)

      local v200 = create2("TextButton", {
        Name = "CloseBtn",
        BackgroundColor3 = Color3.fromRGB(30, 18, 52),
        BackgroundTransparency = 0,
        AnchorPoint = Vector2.new(0.5, 1),
        Size = UDim2.new(0.52, 0, 0, 24),
        Position = UDim2.new(0.5, 0, 1, -9),
        Text = "Close",
        TextColor3 = Color3.fromRGB(180, 135, 255),
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        AutoButtonColor = false,
        ZIndex = 22,
        Children = {
          create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
          create2("UIStroke", {
            Color = Color3.fromRGB(140, 90, 220),
            Transparency = 0.65,
            Thickness = 1,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
          }),
        },
      }, v198)

      v200.MouseEnter:Connect(function()
        v4:Tween(
          v200, { BackgroundColor3 = Color3.fromRGB(50, 28, 85) }, 0.15, Enum.EasingStyle.Quint
        )
      end)

      v200.MouseLeave:Connect(function()
        v4:Tween(
          v200, { BackgroundColor3 = Color3.fromRGB(30, 18, 52) }, 0.2, Enum.EasingStyle.Quint
        )
      end)

      local v201 = false

      local function f9()
        if not v201 then
          return
        end

        v201 = false

        v4:Tween(
          v197, { BackgroundTransparency = 1 }, 0.2, Enum.EasingStyle.Quad,
          Enum.EasingDirection.In
        )

        v4:Tween(v198, { Size = UDim2.new(0, p133 * 0.7, 0, p134 * 0.7), BackgroundTransparency = 0.5 }, 0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.In, function()
          if not v201 then
            v198.Visible = false
            v197.Visible = false

            v198.Size = UDim2.new(0, p133, 0, p134)
            v198.BackgroundTransparency = 0

            if p135 then
              p135()
            end
          end
        end)
      end

      v200.MouseButton1Click:Connect(f9)

      v197.InputBegan:Connect(function(input4)
        if v196 then
          return
        end

        if input4.UserInputType == Enum.UserInputType.MouseButton1
          or input4.UserInputType == Enum.UserInputType.Touch then
          f9()
        end
      end)

      return v198, v199, v197, function()
        v201 = true

        v197.BackgroundTransparency = 1
        v197.Visible = true

        v198.Visible = true
        v198.Size = UDim2.new(0, p133 * 0.7, 0, p134 * 0.7)
        v198.BackgroundTransparency = 0.5

        v4:Tween(
          v197, { BackgroundTransparency = 0.5 }, 0.24, Enum.EasingStyle.Quad,
          Enum.EasingDirection.Out
        )

        v4:Tween(
          v198, { Size = UDim2.new(0, p133, 0, p134), BackgroundTransparency = 0 }, 0.28,
          Enum.EasingStyle.Back, Enum.EasingDirection.Out
        )
      end, f9, function() return v201 end
    end

    v202, v203, v204, v205, v206, v207 = v125.MakeOverlay(
      "Credits", "rbxassetid://83474083071373", 270, 270, nil
    )

    local v208 = {
      ServerOwner = Color3.fromRGB(255, 200, 80),
      MainDeveloper = Color3.fromRGB(175, 115, 255),
      WebDesigner = Color3.fromRGB(100, 200, 255),
      Tester = Color3.fromRGB(80, 225, 160),
    }

    if #credits > 0 then
      create2("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 14),
        Font = Enum.Font.GothamBold,
        Text = "TEAM",
        TextColor3 = Color3.fromRGB(130, 90, 200),
        TextSize = 9,
        TextXAlignment = Enum.TextXAlignment.Center,
        ZIndex = 23,
      }, v203)
    end

    for index23, value35 in ipairs(credits) do
      local role = value35.Role or "Developer"
      local name3 = value35.Name or "Unknown"
      local url = value35.Url or ""
      local urlIcon = value35.UrlIcon or "rbxassetid://83474083071373"
      local urlTag = value35.UrlTag or "View Profile"
      local color8 = v208[role] or Color3.fromRGB(175, 115, 255)
      local g = color8.G
      local b = color8.B
      local r = color8.R
      local v209 = url ~= "" and 80 or 60

      local v210 = create2("Frame", {
        BackgroundColor3 = Color3.fromRGB(10, 7, 18),
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, v209),
        ZIndex = 23,
        ClipsDescendants = true,
        Children = { create2("UICorner", { CornerRadius = UDim.new(0, 12) }) },
      }, v203)

      create2("Frame", {
        BackgroundColor3 = color8,
        BackgroundTransparency = 0.86,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 1, 0),
        ZIndex = 23,
        Children = {
          create2("UICorner", { CornerRadius = UDim.new(0, 12) }),
          create2("UIGradient", {
            Color = ColorSequence.new({
              ColorSequenceKeypoint.new(0, Color3.new(r * 0.5, g * 0.5, b * 0.5)),
              ColorSequenceKeypoint.new(1, Color3.fromRGB(6, 4, 12)),
            }),
            Rotation = 135,
          }),
        },
      }, v210)

      local v211 = create2("UIStroke", {
        Color = color8,
        Transparency = 0.65,
        Thickness = 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
      }, v210)

      create2("Frame", {
        BackgroundColor3 = color8,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 8),
        Size = UDim2.new(0, 3, 1, -16),
        ZIndex = 25,
        Children = {
          create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
          create2("UIGradient", {
            Color = ColorSequence.new({
              ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
              ColorSequenceKeypoint.new(1, color8),
            }),
            Rotation = 90,
          }),
        },
      }, v210)

      local v212 = create2("Frame", {
        BackgroundColor3 = Color3.new(r * 0.18, g * 0.18, b * 0.18),
        BorderSizePixel = 0,
        Position = UDim2.new(0, 12, 0, 10),
        Size = UDim2.new(0, 36, 0, 36),
        ZIndex = 25,
        Children = {
          create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
          create2("UIStroke", {
            Color = color8,
            Transparency = 0.4,
            Thickness = 1.5,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
          }),
          create2("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            Font = Enum.Font.FredokaOne,
            Text = string.upper(string.sub(tostring(name3 or "?"), 1, 1)),
            TextColor3 = color8,
            TextSize = 18,
            TextXAlignment = Enum.TextXAlignment.Center,
            ZIndex = 26,
          }),
        },
      }, v210)

      create2("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 58, 0, 10),
        Size = UDim2.new(1, -148, 0, 16),
        Font = Enum.Font.FredokaOne,
        Text = name3,
        TextColor3 = Color3.fromRGB(242, 235, 255),
        TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 25,
      }, v210)

      create2("Frame", {
        AnchorPoint = Vector2.new(1, 0),
        BackgroundColor3 = Color3.new(r * 0.12, g * 0.12, b * 0.12),
        BorderSizePixel = 0,
        Position = UDim2.new(1, -8, 0, 10),
        Size = UDim2.new(0, 76, 0, 20),
        ZIndex = 25,
        Children = {
          create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
          create2("UIStroke", {
            Color = color8,
            Transparency = 0.5,
            Thickness = 1,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
          }),
          create2("UIGradient", {
            Color = ColorSequence.new({
              ColorSequenceKeypoint.new(0, Color3.new(r * 0.24, g * 0.24, b * 0.24)),
              ColorSequenceKeypoint.new(1, Color3.new(r * 0.08, g * 0.08, b * 0.08)),
            }),
            Rotation = 90,
          }),
          create2("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            Font = Enum.Font.GothamBold,
            Text = role,
            TextColor3 = color8,
            TextSize = 9,
            TextXAlignment = Enum.TextXAlignment.Center,
            ZIndex = 26,
          }),
        },
      }, v210)

      create2("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 58, 0, 28),
        Size = UDim2.new(1, -148, 0, 12),
        Font = Enum.Font.Gotham,
        Text = string.lower(role),
        TextColor3 = Color3.new(r * 0.82, g * 0.82, b * 0.82),
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 25,
      }, v210)

      if url ~= "" then
        create2("Frame", {
          BackgroundColor3 = color8,
          BackgroundTransparency = 0.78,
          BorderSizePixel = 0,
          Position = UDim2.new(0, 10, 0, 52),
          Size = UDim2.new(1, -20, 0, 1),
          ZIndex = 25,
          Children = {
            create2("UIGradient", {
              Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.15, 0),
                NumberSequenceKeypoint.new(0.85, 0), NumberSequenceKeypoint.new(1, 1),
              }),
            }),
          },
        }, v210)

        create2("ImageLabel", {
          BackgroundTransparency = 1,
          Position = UDim2.new(0, 14, 0, 57),
          Size = UDim2.new(0, 13, 0, 13),
          Image = urlIcon,
          ImageColor3 = Color3.new(r * 0.8, g * 0.8, b * 0.8),
          ZIndex = 26,
        }, v210)

        create2("TextLabel", {
          BackgroundTransparency = 1,
          Position = UDim2.new(0, 32, 0, 56),
          Size = UDim2.new(1, -140, 0, 14),
          Font = Enum.Font.Gotham,
          Text = urlTag,
          TextColor3 = Color3.new(r * 0.75, g * 0.75, b * 0.75),
          TextSize = 10,
          TextXAlignment = Enum.TextXAlignment.Left,
          ZIndex = 26,
        }, v210)

        local v213 = create2("TextButton", {
          AnchorPoint = Vector2.new(1, 0),
          BackgroundColor3 = Color3.new(r * 0.12, g * 0.12, b * 0.12),
          BackgroundTransparency = 0,
          BorderSizePixel = 0,
          Position = UDim2.new(1, -8, 0, 55),
          Size = UDim2.new(0, 68, 0, 20),
          AutoButtonColor = false,
          Text = "",
          ZIndex = 26,
          Children = {
            create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
            create2("UIStroke", {
              Color = color8,
              Transparency = 0.5,
              Thickness = 1,
              ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            }),
            create2("UIGradient", {
              Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.new(r * 0.26, g * 0.26, b * 0.26)),
                ColorSequenceKeypoint.new(1, Color3.new(r * 0.08, g * 0.08, b * 0.08)),
              }),
              Rotation = 90,
            }),
          },
        }, v210)

        local v214 = create2("TextLabel", {
          BackgroundTransparency = 1,
          Size = UDim2.new(1, 0, 1, 0),
          Font = Enum.Font.GothamBold,
          Text = "COPY LINK",
          TextColor3 = color8,
          TextSize = 9,
          TextXAlignment = Enum.TextXAlignment.Center,
          ZIndex = 27,
        }, v213)

        local uiStroke4 = v213:FindFirstChildOfClass("UIStroke")

        v213.MouseEnter:Connect(function()
          v4:Tween(
            v213, { BackgroundColor3 = Color3.new(r * 0.28, g * 0.28, b * 0.28) }, 0.12,
            Enum.EasingStyle.Quint
          )

          v4:Tween(uiStroke4, { Transparency = 0.15 }, 0.12)
        end)

        v213.MouseLeave:Connect(function()
          v4:Tween(
            v213, { BackgroundColor3 = Color3.new(r * 0.12, g * 0.12, b * 0.12) }, 0.18,
            Enum.EasingStyle.Quint
          )

          v4:Tween(uiStroke4, { Transparency = 0.5 }, 0.18)
        end)

        v213.MouseButton1Click:Connect(function()
          CircleClick(v213, getMouse.X, getMouse.Y)
          pcall(function() (setclipboard or toclipboard)(url) end)

          v214.Text = "COPIED"
          v214.TextColor3 = Color3.fromRGB(100, 255, 160)

          v4:Tween(
            v213, { BackgroundColor3 = Color3.fromRGB(14, 60, 32) }, 0.12,
            Enum.EasingStyle.Quint
          )

          task.delay(1.4, function()
            v214.Text = "COPY LINK"
            v214.TextColor3 = color8

            v4:Tween(
              v213, { BackgroundColor3 = Color3.new(r * 0.12, g * 0.12, b * 0.12) }, 0.25,
              Enum.EasingStyle.Quint
            )
          end)

          v3.Notification:Notify({
            Title = name3,
            Description = "Profile link copied to clipboard!",
          }, { Time = 2 })
        end)
      end

      local v215 = create2("TextButton", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, url ~= "" and 54 or v209),
        Text = "",
        ZIndex = 28,
        AutoButtonColor = false,
      }, v210)

      v215.MouseEnter:Connect(function()
        v4:Tween(
          v210, { BackgroundColor3 = Color3.new(r * 0.06, g * 0.04, b * 0.11) }, 0.14,
          Enum.EasingStyle.Quint
        )

        v4:Tween(v211, { Transparency = 0.28 }, 0.14)

        v4:Tween(
          v212, { Size = UDim2.new(0, 39, 0, 39), Position = UDim2.new(0, 11, 0, 9) }, 0.18,
          Enum.EasingStyle.Back, Enum.EasingDirection.Out
        )
      end)

      v215.MouseLeave:Connect(function()
        v4:Tween(
          v210, { BackgroundColor3 = Color3.fromRGB(10, 7, 18) }, 0.2, Enum.EasingStyle.Quint
        )

        v4:Tween(v211, { Transparency = 0.65 }, 0.2)

        v4:Tween(
          v212, { Size = UDim2.new(0, 36, 0, 36), Position = UDim2.new(0, 12, 0, 10) }, 0.2,
          Enum.EasingStyle.Quint
        )
      end)
    end

    create2("Frame", {
      BackgroundColor3 = Color3.fromRGB(140, 90, 220),
      BackgroundTransparency = 0.78,
      BorderSizePixel = 0,
      Size = UDim2.new(1, 0, 0, 1),
      ZIndex = 23,
      Children = {
        create2("UIGradient", {
          Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.12, 0),
            NumberSequenceKeypoint.new(0.88, 0), NumberSequenceKeypoint.new(1, 1),
          }),
        }),
      },
    }, v203)

    local v216 = create2("Frame", {
      BackgroundTransparency = 1,
      Size = UDim2.new(1, 0, 0, 22),
      ZIndex = 23,
    }, v203)

    create2("TextLabel", {
      BackgroundTransparency = 1,
      Position = UDim2.new(0, 0, 0, 4),
      Size = UDim2.new(1, 0, 0, 14),
      Font = Enum.Font.GothamBold,
      Text = "COMMUNITY",
      TextColor3 = Color3.fromRGB(130, 90, 200),
      TextSize = 9,
      TextXAlignment = Enum.TextXAlignment.Center,
      ZIndex = 24,
    }, v216)

    function v125.MakePremiumSocialCard(p136, p137)
      local accentColor = p137.AccentColor
      local g2 = accentColor.G
      local b2 = accentColor.B
      local r2 = accentColor.R

      local v217 = create2("Frame", {
        BackgroundColor3 = Color3.fromRGB(10, 7, 18),
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 72),
        ZIndex = 23,
        ClipsDescendants = true,
        Children = { create2("UICorner", { CornerRadius = UDim.new(0, 12) }) },
      }, p136)

      create2("Frame", {
        BackgroundColor3 = accentColor,
        BackgroundTransparency = 0.88,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 1, 0),
        ZIndex = 23,
        Children = {
          create2("UICorner", { CornerRadius = UDim.new(0, 12) }),
          create2("UIGradient", {
            Color = ColorSequence.new({
              ColorSequenceKeypoint.new(0, Color3.new(r2 * 0.6, g2 * 0.6, b2 * 0.6)),
              ColorSequenceKeypoint.new(1, Color3.fromRGB(6, 4, 12)),
            }),
            Rotation = 135,
          }),
        },
      }, v217)

      create2("UIStroke", {
        Color = accentColor,
        Transparency = 0.65,
        Thickness = 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
      }, v217)

      create2("Frame", {
        BackgroundColor3 = accentColor,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 10),
        Size = UDim2.new(0, 3, 1, -20),
        ZIndex = 25,
        Children = {
          create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
          create2("UIGradient", {
            Color = ColorSequence.new({
              ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
              ColorSequenceKeypoint.new(1, accentColor),
            }),
            Rotation = 90,
          }),
        },
      }, v217)

      local v218 = create2("Frame", {
        BackgroundColor3 = Color3.new(r2 * 0.18, g2 * 0.18, b2 * 0.18),
        BorderSizePixel = 0,
        Position = UDim2.new(0, 14, 0.5, -20),
        Size = UDim2.new(0, 40, 0, 40),
        ZIndex = 25,
        Children = {
          create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
          create2("UIStroke", {
            Color = accentColor,
            Transparency = 0.4,
            Thickness = 1.5,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
          }),
          create2("ImageLabel", {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(0, 20, 0, 20),
            Image = p137.IconImg,
            ImageColor3 = accentColor,
            ZIndex = 26,
          }),
        },
      }, v217)

      create2("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 64, 0, 14),
        Size = UDim2.new(1, -160, 0, 18),
        Font = Enum.Font.FredokaOne,
        Text = p137.Label,
        TextColor3 = Color3.fromRGB(240, 235, 255),
        TextSize = 15,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 25,
      }, v217)

      create2("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 64, 0, 34),
        Size = UDim2.new(1, -160, 0, 12),
        Font = Enum.Font.Gotham,
        Text = p137.SubLabel,
        TextColor3 = Color3.new(r2 * 0.8, g2 * 0.8, b2 * 0.8),
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 25,
      }, v217)

      local v219 = create2("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5),
        BackgroundColor3 = Color3.new(r2 * 0.14, g2 * 0.14, b2 * 0.14),
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.new(0, 68, 0, 28),
        AutoButtonColor = false,
        Text = "",
        ZIndex = 26,
        Children = {
          create2("UICorner", { CornerRadius = UDim.new(0, 8) }),
          create2("UIStroke", {
            Color = accentColor,
            Transparency = 0.45,
            Thickness = 1,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
          }),
          create2("UIGradient", {
            Color = ColorSequence.new({
              ColorSequenceKeypoint.new(0, Color3.new(r2 * 0.28, g2 * 0.28, b2 * 0.28)),
              ColorSequenceKeypoint.new(1, Color3.new(r2 * 0.1, g2 * 0.1, b2 * 0.1)),
            }),
            Rotation = 90,
          }),
        },
      }, v217)

      local v220 = create2("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Font = Enum.Font.GothamBold,
        Text = p137.BadgeText or "COPY",
        TextColor3 = accentColor,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Center,
        ZIndex = 27,
      }, v219)

      local uiStroke5 = v219:FindFirstChildOfClass("UIStroke")
      local uiStroke6 = v217:FindFirstChildOfClass("UIStroke")

      local v221 = create2("TextButton", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Text = "",
        ZIndex = 28,
        AutoButtonColor = false,
      }, v217)

      v221.MouseEnter:Connect(function()
        v4:Tween(
          v217, { BackgroundColor3 = Color3.new(r2 * 0.07, g2 * 0.04, b2 * 0.12) }, 0.14,
          Enum.EasingStyle.Quint
        )

        v4:Tween(uiStroke6, { Transparency = 0.3 }, 0.14)

        v4:Tween(
          v218, { Size = UDim2.new(0, 43, 0, 43), Position = UDim2.new(0, 12, 0.5, -21) }, 0.18,
          Enum.EasingStyle.Back, Enum.EasingDirection.Out
        )
      end)

      v221.MouseLeave:Connect(function()
        v4:Tween(
          v217, { BackgroundColor3 = Color3.fromRGB(10, 7, 18) }, 0.2, Enum.EasingStyle.Quint
        )

        v4:Tween(uiStroke6, { Transparency = 0.65 }, 0.2)

        v4:Tween(
          v218, { Size = UDim2.new(0, 40, 0, 40), Position = UDim2.new(0, 14, 0.5, -20) }, 0.2,
          Enum.EasingStyle.Quint
        )
      end)

      v219.MouseEnter:Connect(function()
        v4:Tween(
          v219, { BackgroundColor3 = Color3.new(r2 * 0.28, g2 * 0.28, b2 * 0.28) }, 0.12,
          Enum.EasingStyle.Quint
        )

        v4:Tween(uiStroke5, { Transparency = 0.15 }, 0.12)
      end)

      v219.MouseLeave:Connect(function()
        v4:Tween(
          v219, { BackgroundColor3 = Color3.new(r2 * 0.14, g2 * 0.14, b2 * 0.14) }, 0.18,
          Enum.EasingStyle.Quint
        )

        v4:Tween(uiStroke5, { Transparency = 0.45 }, 0.18)
      end)

      local function f10()
        CircleClick(v219, getMouse.X, getMouse.Y)
        pcall(function() (setclipboard or toclipboard)(p137.CopyText) end)

        v220.Text = "COPIED"
        v220.TextColor3 = Color3.fromRGB(100, 255, 160)

        v4:Tween(
          v219, { BackgroundColor3 = Color3.new(r2 * 0.1, g2 * 0.4, b2 * 0.25) }, 0.12,
          Enum.EasingStyle.Quint
        )

        v4:Tween(uiStroke5, { Transparency = 0 }, 0.12)
        v4:Tween(uiStroke6, { Transparency = 0.15 }, 0.12)

        task.delay(1.4, function()
          v220.Text = p137.BadgeText or "COPY"
          v220.TextColor3 = accentColor

          v4:Tween(
            v219, { BackgroundColor3 = Color3.new(r2 * 0.14, g2 * 0.14, b2 * 0.14) }, 0.35,
            Enum.EasingStyle.Quint
          )

          v4:Tween(uiStroke5, { Transparency = 0.45 }, 0.35)
          v4:Tween(uiStroke6, { Transparency = 0.65 }, 0.35)
        end)

        if p137.OnClick then
          p137.OnClick(p137.CopyText)
        end
      end

      v219.MouseButton1Click:Connect(f10)
      v221.MouseButton1Click:Connect(f10)
      return v217
    end

    local color9 = Color3.fromRGB(210, 145, 255)

    v125.MakePremiumSocialCard(v203, {
      Label = "TikTok",
      SubLabel = "@trustmenotcondom",
      IconImg = "http://www.roblox.com/asset/?id=14620084334",
      AccentColor = color9,
      BadgeText = "COPY",
      CopyText = "https://www.tiktok.com/@trustmenotcondom?_t=ZS-8syewdU3Bxq&_r=1",
      OnClick = function()
        v3.Notification:Notify({
          Title = "TikTok",
          Description = "TikTok link copied to clipboard.",
        }, { Time = 2 })
      end,
    })

    v125.MakePremiumSocialCard(v203, {
      Label = "Discord",
      SubLabel = "discord.gg/YEvpu5St2Z",
      IconImg = "rbxassetid://129297846250682",
      AccentColor = Color3.fromRGB(114, 137, 255),
      BadgeText = "COPY",
      CopyText = "https://discord.gg/YEvpu5St2Z",
      OnClick = function()
        v3.Notification:Notify({
          Title = "Discord",
          Description = "Discord invite copied to clipboard.",
        }, { Time = 3 })
      end,
    })

    v222, v223, v224, v225, v226, v227 = v125.MakeOverlay(
      "Settings", "rbxassetid://81151604784579", 270, 270, nil
    )

    f11 = v226

    v228, v229, v230, v231, v232, v233 = v125.MakeOverlay(
      "Save Manager", "rbxassetid://7733715400", 270, 270, nil
    )

    f12 = v232

    v194.MouseButton1Click:Connect(function()
      CircleClick(v194, getMouse.X, getMouse.Y)

      if v227 and v227() then
        f11()
      end

      if v233 and v233() then
        f12()
      end

      v205()
    end)

    function CloseFullLock()
      if IsFullLocked() and v150 then
        v150.Visible = true
      end
    end

    function v125.MakeMiniToggle(p138, p139, p140, p141, p142, p143, p144)
      local v234 = p142 or 23
      local v235 = p143 and not v125.HasKeyAccess()

      if v235 then
        save:Save(p140, false)
      end

      local get6 = save:Get(p140, p141)

      if v235 then
        get6 = false
      end

      local v236 = create2("Frame", {
        BackgroundColor3 = Color3.fromRGB(18, 12, 30),
        BackgroundTransparency = 0.2,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 34),
        ZIndex = v234,
        Children = { create2("UICorner", { CornerRadius = UDim.new(0, 8) }) },
      }, p138)

      local v237 = create2("UIStroke", {
        Color = Color3.fromRGB(140, 90, 220),
        Transparency = get6 and not v235 and 0.45 or 0.82,
        Thickness = 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
      }, v236)

      local v238 = create2("Frame", {
        BackgroundColor3 = Color3.fromRGB(160, 100, 255),
        BackgroundTransparency = get6 and not v235 and 0 or 0.8,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0.5, -10),
        Size = UDim2.new(0, 3, 0, 20),
        ZIndex = v234 + 1,
        Children = {
          create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
          create2("UIGradient", {
            Color = ColorSequence.new({
              ColorSequenceKeypoint.new(0, Color3.fromRGB(220, 170, 255)),
              ColorSequenceKeypoint.new(1, Color3.fromRGB(110, 55, 210)),
            }),
            Rotation = 90,
          }),
        },
      }, v236)

      local v239 = create2("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 14, 0, 0),
        Size = UDim2.new(1, -70, 1, 0),
        Font = Enum.Font.GothamBold,
        Text = p139 .. (v235 and " (Premium)" or ""),
        TextColor3 = get6 and not v235 and Color3.fromRGB(215, 185, 255)
          or Color3.fromRGB(155, 130, 195),
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = v234 + 1,
      }, v236)

      if v235 then
        create2("ImageLabel", {
          BackgroundTransparency = 1,
          AnchorPoint = Vector2.new(1, 0.5),
          Position = UDim2.new(1, -54, 0.5, 0),
          Size = UDim2.new(0, 12, 0, 12),
          Image = "rbxassetid://7733992528",
          ImageColor3 = Color3.fromRGB(140, 110, 190),
          ZIndex = v234 + 3,
        }, v236)
      end

      local v240 = create2("Frame", {
        BackgroundColor3 = get6 and not v235 and Color3.fromRGB(90, 45, 170)
          or Color3.fromRGB(14, 9, 26),
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.new(0, 38, 0, 20),
        BorderSizePixel = 0,
        ZIndex = v234 + 2,
        Children = { create2("UICorner", { CornerRadius = UDim.new(1, 0) }) },
      }, v236)

      local v241 = {
        Color = Color3.fromRGB(140, 90, 220),
        Transparency = get6 and not v235 and 0.4 or 0.72,
        Thickness = 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
      }

      local v242 = get6
      local v243 = create2("UIStroke", v241, v240)
      local vector3 = Vector2.new(0, 0.5)
      v242 = get6 and not v235

      local udim3 = v242
      udim3 = v242 and UDim2.new(0, 20, 0.5, 0)

      local udim4 = udim3
      udim4 = udim3 or UDim2.new(0, 3, 0.5, 0)

      local udim5 = UDim2.new(0, 14, 0, 14)

      local v244 = create2("Frame", {
        AnchorPoint = vector3,
        Position = udim4,
        Size = udim5,
        BorderSizePixel = 0,
        ZIndex = v234 + 3,
        Children = {
          create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
          create2("UIGradient", {
            Color = ColorSequence.new({
              ColorSequenceKeypoint.new(0, get6 and not v235 and Color3.fromRGB(235, 205, 255)
                or Color3.fromRGB(120, 100, 150)),
              ColorSequenceKeypoint.new(1, get6 and not v235 and Color3.fromRGB(170, 105, 255)
                or Color3.fromRGB(60, 50, 90)),
            }),
            Rotation = 135,
          }),
        },
      }, v240)

      local uiGradient = v244:FindFirstChildOfClass("UIGradient")

      local v245 = create2("TextButton", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Text = "",
        ZIndex = v234 + 4,
      }, v236)

      local v246 = get6

      v245.MouseButton1Click:Connect(function()
        if v235 then
          v3.Notification:Notify({
            Title = "Premium Only",
            Description = "This feature requires a premium key.",
          }, { Time = 3 })

          return
        end

        v246 = not v246

        v4:Tween(
          v244, { Position = v246 and UDim2.new(0, 20, 0.5, 0) or UDim2.new(0, 3, 0.5, 0) },
          0.22, Enum.EasingStyle.Back
        )

        v4:Tween(v240, {
          BackgroundColor3 = v246 and Color3.fromRGB(90, 45, 170) or Color3.fromRGB(14, 9, 26),
        }, 0.2, Enum.EasingStyle.Quint)

        v4:Tween(v243, { Transparency = v246 and 0.4 or 0.72 }, 0.2)
        v4:Tween(v237, { Transparency = v246 and 0.45 or 0.82 }, 0.2)
        v4:Tween(v238, { BackgroundTransparency = v246 and 0 or 0.8 }, 0.2)

        v4:Tween(v239, {
          TextColor3 = v246 and Color3.fromRGB(215, 185, 255) or Color3.fromRGB(155, 130, 195),
        }, 0.2)

        if uiGradient then
          uiGradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, v246 and Color3.fromRGB(235, 205, 255)
              or Color3.fromRGB(120, 100, 150)),
            ColorSequenceKeypoint.new(1, v246 and Color3.fromRGB(170, 105, 255)
              or Color3.fromRGB(60, 50, 90)),
          })
        end

        save:Save(p140, v246)

        if typeof(p144) == "function" then
          pcall(p144, v246)
        end
      end)

      return function() return v246 end
    end

    function v125.MakeMiniSlider(p145, text5, p146, p147, p148, p149, p150, p151, p152, p153)
      local v247 = p152 or 23
      local v248 = p150
      local v249 = p149
      local v250 = p153
      v248 = v248 or 0.05
      v250 = v250 == true
      save:RegisterKey(p146)
      local get7 = save:Get(p146, v249)

      if get7 ~= nil then
        v249 = get7
      end

      local v251 = math.clamp(v249, p147, p148)
      local v252 = touchEnabled2 and 16 or 12
      local v253 = touchEnabled2 and 20 or 14

      local function f13(p154)
        return math.floor(p154 / v248 + 0.5) * v248
      end

      local function f14(p155)
        return math.floor(p155 * 100 + 0.5) .. "%"
      end

      local parent3 = p145
      local v254

      while parent3 do
        if parent3:IsA("ScrollingFrame") then
          v254 = parent3
          break
        end

        parent3 = parent3.Parent
      end

      local v255 = create2("Frame", {
        BackgroundColor3 = Color3.fromRGB(18, 12, 30),
        BackgroundTransparency = 0.2,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, touchEnabled2 and 52 or 48),
        Active = true,
        ZIndex = v247,
        Children = { create2("UICorner", { CornerRadius = UDim.new(0, 8) }) },
      }, p145)

      create2("UIStroke", {
        Color = Color3.fromRGB(140, 90, 220),
        Transparency = 0.7,
        Thickness = 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
      }, v255)

      create2("Frame", {
        BackgroundColor3 = Color3.fromRGB(160, 100, 255),
        BackgroundTransparency = 0.15,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0.5, -12),
        Size = UDim2.new(0, 3, 0, 24),
        ZIndex = v247 + 1,
        Children = {
          create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
          create2("UIGradient", {
            Color = ColorSequence.new({
              ColorSequenceKeypoint.new(0, Color3.fromRGB(220, 170, 255)),
              ColorSequenceKeypoint.new(1, Color3.fromRGB(110, 55, 210)),
            }),
            Rotation = 90,
          }),
        },
      }, v255)

      create2("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 14, 0, 6),
        Size = UDim2.new(1, -70, 0, 14),
        Font = Enum.Font.GothamBold,
        Text = text5,
        TextColor3 = Color3.fromRGB(215, 185, 255),
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = v247 + 1,
      }, v255)

      local v256 = create2("TextLabel", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -10, 0, 6),
        Size = UDim2.new(0, 44, 0, 14),
        Font = Enum.Font.GothamBold,
        Text = f14(v251),
        TextColor3 = Color3.fromRGB(192, 132, 252),
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Right,
        ZIndex = v247 + 1,
      }, v255)

      local v257 = create2("Frame", {
        BackgroundColor3 = Color3.fromRGB(10, 10, 16),
        BackgroundTransparency = 0.1,
        Position = UDim2.new(0, 12, 0, touchEnabled2 and 30 or 28),
        Size = UDim2.new(1, -24, 0, touchEnabled2 and 14 or 10),
        Active = true,
        ZIndex = v247 + 2,
        Children = {
          create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
          create2("UIStroke", {
            Color = Color3.fromRGB(140, 90, 220),
            Transparency = 0.72,
            Thickness = 1,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
          }),
        },
      }, v255)

      local v258 = create2("Frame", {
        BackgroundColor3 = Color3.fromRGB(160, 100, 255),
        BackgroundTransparency = 0,
        Size = UDim2.new((v251 - p147) / (p148 - p147), 0, 1, 0),
        ZIndex = v247 + 3,
        Children = {
          create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
          create2("UIGradient", {
            Color = ColorSequence.new({
              ColorSequenceKeypoint.new(0, Color3.fromRGB(139, 92, 246)),
              ColorSequenceKeypoint.new(1, Color3.fromRGB(216, 180, 254)),
            }),
          }),
        },
      }, v257)

      local v259 = create2("Frame", {
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new((v251 - p147) / (p148 - p147), 0, 0.5, 0),
        Size = UDim2.new(0, v252, 0, v252),
        Active = true,
        ZIndex = v247 + 4,
        Children = {
          create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
          create2("UIStroke", {
            Color = Color3.fromRGB(192, 132, 252),
            Transparency = 0.3,
            Thickness = 1.5,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
          }),
        },
      }, v257)

      create2("TextButton", {
        Name = "TouchHitbox",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0, math.max(v252 + 14, 28), 0, math.max(v252 + 14, 28)),
        Text = "",
        ZIndex = v247 + 5,
      }, v259)

      local function f15(p156, p157)
        if not p151 then
          return
        end

        if v250 then
          p151(p156, p157)
        elseif p157 then
          p151(p156, true)
        end
      end

      local v260 = v251
      local v261 = false
      local f16

      local function f17(p158)
        f16(p147
          + (p148 - p147)
            * math.clamp((p158 - v257.AbsolutePosition.X) / v257.AbsoluteSize.X, 0, 1), false)
      end

      function f16(p159, p160)
        local v262 = p160 ~= false
        local v263 = f13(math.clamp(p159, p147, p148))
        v260 = v263
        local v264 = (v263 - p147) / (p148 - p147)
        local udim6 = UDim2.new(v264, 0, 1, 0)
        local udim7 = UDim2.new(v264, 0, 0.5, 0)

        if v262 then
          v4:Tween(v258, { Size = udim6 }, 0.12, Enum.EasingStyle.Quint)
          v4:Tween(v259, { Position = udim7 }, 0.12, Enum.EasingStyle.Quint)
        else
          v258.Size = udim6
          v259.Position = udim7
        end

        v256.Text = f14(v263)

        if v262 then
          save:Save(p146, v263)
        end

        f15(v263, v262)
      end

      local v265 = nil

      local function f18(p161)
        if not v261 then
          return
        elseif p161 ~= v265 then
          return
        else
          v261 = false
          v265 = nil
          v196 = false

          if v254 then
            v254.ScrollingEnabled = true
          end

          v4:Tween(v259, { Size = UDim2.new(0, v252, 0, v252) }, 0.15, Enum.EasingStyle.Quint)
          save:Save(p146, v260)
          f15(v260, true)
          return
        end
      end

      local function f19(p162)
        if v265 ~= nil then
          return
        end

        if p162.UserInputType == Enum.UserInputType.Touch
          or p162.UserInputType == Enum.UserInputType.MouseButton1 then
          v261 = true
          v265 = p162
          v196 = true

          if v254 then
            v254.ScrollingEnabled = false
          end

          f17(p162.Position.X)
          v4:Tween(v259, { Size = UDim2.new(0, v253, 0, v253) }, 0.12, Enum.EasingStyle.Back)
        end
      end

      v257.InputBegan:Connect(f19)
      v259.InputBegan:Connect(f19)
      local touchHitbox = v259:FindFirstChild("TouchHitbox")

      if touchHitbox then
        touchHitbox.InputBegan:Connect(f19)
      end

      v255.InputBegan:Connect(function(input5)
        if input5.UserInputType == Enum.UserInputType.Touch
          or input5.UserInputType == Enum.UserInputType.MouseButton1 then
          if input5.Position.Y - v255.AbsolutePosition.Y >= (touchEnabled2 and 26 or 24) then
            f19(input5)
          end
        end
      end)

      userInputService.InputChanged:Connect(function(input6)
        if not v261 or not v265 then
          return
        end

        if input6 == v265
          or v265.UserInputType == Enum.UserInputType.MouseButton1
            and input6.UserInputType == Enum.UserInputType.MouseMovement then
          f17(input6.Position.X)
        end
      end)

      userInputService.InputEnded:Connect(function(input7)
        if input7 == v265 or input7.UserInputType == Enum.UserInputType.MouseButton1
          or input7.UserInputType == Enum.UserInputType.Touch then
          f18(input7)
        end
      end)

      f16(v251, true)
      return function() return v260 end
    end
  end

  do
    function v125.MakeKeybindRow(p163, text6, p164, p165)
      local v267 = create2("Frame", {
        BackgroundColor3 = Color3.fromRGB(18, 12, 30),
        BackgroundTransparency = 0.2,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 34),
        ZIndex = 23,
        Children = { create2("UICorner", { CornerRadius = UDim.new(0, 8) }) },
      }, p163)

      create2("UIStroke", {
        Color = Color3.fromRGB(140, 90, 220),
        Transparency = 0.7,
        Thickness = 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
      }, v267)

      create2("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 14, 0, 0),
        Size = UDim2.new(1, -90, 1, 0),
        Font = Enum.Font.GothamBold,
        Text = text6,
        TextColor3 = Color3.fromRGB(215, 185, 255),
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 24,
      }, v267)

      v266 = create2("TextLabel", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.new(0, 72, 0, 14),
        Font = Enum.Font.GothamBold,
        Text = rightControl.Name,
        TextColor3 = Color3.fromRGB(192, 132, 252),
        TextSize = 10,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextXAlignment = Enum.TextXAlignment.Right,
        ZIndex = 24,
      }, v267)

      create2("TextButton", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Text = "",
        ZIndex = 25,
      }, v267).MouseButton1Click:Connect(function()
        v189 = true
        v266.Text = "..."
      end)
    end

    isAutoSave2 = v125.MakeMiniToggle(v223, "Auto Save changes", "_opt_AutoSave", true)
    local v268 = v125.MakeMiniToggle(v223, "Auto Translate UI", "_opt_AutoTranslate", false)

    v125.MakeMiniSlider(v223, "UI Scale", "_opt_UIScale", v163, 1.8, v164, 0.05, function(p166, p167)
      if p167 then
        v125.ApplyUIScale(p166)
      else
        v125.SetUIScalePreview(p166)
      end
    end, nil, true)

    v125.MakeKeybindRow(v223, "UI Keybind", "_opt_UIKeybind", "RightControl")

    local v269 = {
      "English", "Filipino", "Hindi", "Turkish", "Indonesian", "Spanish", "French", "German",
      "Japanese", "Korean", "Vietnamese", "Thai", "Russian", "Portuguese", "Chinese Simplified",
      "Chinese Traditional", "Arabic", "Italian", "Polish", "Dutch", "Ukrainian", "Malay",
      "Bengali", "Urdu", "Persian", "Romanian", "Czech", "Greek", "Swedish", "Hungarian",
      "Danish", "Finnish", "Norwegian", "Hebrew", "Slovak", "Bulgarian", "Croatian", "Serbian",
      "Lithuanian", "Latvian", "Slovenian",
    }

    local text7 = ""
    local v270 = false

    local v271 = create2("Frame", {
      BackgroundColor3 = Color3.fromRGB(14, 10, 24),
      BackgroundTransparency = 0.2,
      BorderSizePixel = 0,
      Size = UDim2.new(1, 0, 0, 34),
      ZIndex = 23,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 7) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(140, 90, 220),
          Transparency = 0.7,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
        create2("TextLabel", {
          BackgroundTransparency = 1,
          Position = UDim2.new(0, 14, 0, 0),
          Size = UDim2.new(0.45, 0, 1, 0),
          Font = Enum.Font.GothamBold,
          Text = "Language",
          TextColor3 = Color3.fromRGB(155, 130, 195),
          TextSize = 11,
          TextXAlignment = Enum.TextXAlignment.Left,
          ZIndex = 24,
        }),
      },
    }, v223)

    local get8 = save:Get("_opt_Language", "English")

    local v272 = create2("TextLabel", {
      BackgroundTransparency = 1,
      AnchorPoint = Vector2.new(1, 0.5),
      Position = UDim2.new(1, -30, 0.5, 0),
      Size = UDim2.new(0, 130, 0, 20),
      Font = Enum.Font.GothamBold,
      Text = get8,
      TextColor3 = Color3.fromRGB(192, 132, 252),
      TextSize = 11,
      TextXAlignment = Enum.TextXAlignment.Right,
      ZIndex = 24,
    }, v271)

    create2("TextLabel", {
      BackgroundTransparency = 1,
      AnchorPoint = Vector2.new(1, 0.5),
      Position = UDim2.new(1, -10, 0.5, 0),
      Size = UDim2.new(0, 14, 0, 14),
      Font = Enum.Font.GothamBold,
      Text = "›",
      TextColor3 = Color3.fromRGB(192, 132, 252),
      TextSize = 14,
      ZIndex = 24,
    }, v271)

    local v273 = create2("Frame", {
      BackgroundTransparency = 1,
      BorderSizePixel = 0,
      AnchorPoint = Vector2.new(0.5, 0),
      Position = UDim2.new(0.5, 0, 0, 0),
      Size = UDim2.new(1, -20, 0, 0),
      ClipsDescendants = true,
      ZIndex = 24,
    }, v223)

    local v274 = create2("TextBox", {
      BackgroundColor3 = Color3.fromRGB(18, 13, 30),
      BackgroundTransparency = 0.1,
      BorderSizePixel = 0,
      Position = UDim2.new(0, 0, 0, 0),
      Size = UDim2.new(1, 0, 0, 30),
      Font = Enum.Font.GothamBold,
      PlaceholderText = "Search language...",
      Text = "",
      TextColor3 = Color3.fromRGB(230, 230, 230),
      PlaceholderColor3 = Color3.fromRGB(120, 110, 145),
      TextSize = 11,
      ClearTextOnFocus = false,
      Visible = false,
      ZIndex = 30,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 7) }),
        create2("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }),
      },
    }, v273)

    local v275 = create2("ScrollingFrame", {
      BackgroundColor3 = Color3.fromRGB(14, 10, 20),
      BackgroundTransparency = 0.05,
      BorderSizePixel = 0,
      Position = UDim2.new(0, 0, 0, 36),
      Size = UDim2.new(1, 0, 0, 0),
      CanvasSize = UDim2.new(0, 0, 0, 0),
      ScrollBarThickness = 0,
      ScrollBarImageTransparency = 1,
      ScrollingDirection = Enum.ScrollingDirection.Y,
      AutomaticCanvasSize = Enum.AutomaticSize.None,
      ClipsDescendants = true,
      ZIndex = 24,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 7) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(140, 90, 220),
          Transparency = 0.55,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
      },
    }, v273)

    create2(
      "UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 3) }, v275
    )

    create2("UIPadding", {
      PaddingTop = UDim.new(0, 4),
      PaddingBottom = UDim.new(0, 4),
      PaddingLeft = UDim.new(0, 4),
      PaddingRight = UDim.new(0, 4),
    }, v275)

    function v125.GetFilteredLanguages()
      if text7 == "" then
        return table.clone(v269)
      else
        local v276 = string.lower(text7)
        local v277 = {}

        for index24, value36 in ipairs(v269) do
          if string.find(string.lower(value36), v276, 1, true) then
            table.insert(v277, value36)
          end
        end

        return v277
      end
    end

    function v125.CalcListHeight(p168)
      local v278 = math.min(p168, 4)

      if v278 == 0 then
        return 0
      end

      return 8 + v278 * 26 + (v278 - 1) * 3
    end

    function v125.SetCanvasHeight(p169)
      local v279 = 8 + p169 * 26 + math.max(p169 - 1, 0) * 3
      local v280 = v279 > UnscaledLayout(v275.AbsoluteSize.Y) + 1

      v275.CanvasSize = UDim2.new(0, 0, 0, v280 and v279 or 0)
      v275.ScrollingEnabled = v280
      v275.ElasticBehavior = Enum.ElasticBehavior.Never

      if not v280 then
        v275.CanvasPosition = Vector2.new(0, 0)
      end
    end

    function v125.BuildLangItems()
      for index25, value37 in ipairs(v275:GetChildren()) do
        if value37:IsA("TextButton") then
          value37:Destroy()
        end
      end

      local get9 = save:Get("_opt_Language", "English")
      local v281 = v125.GetFilteredLanguages()

      for index26, value38 in ipairs(v281) do
        local v282 = value38
        local v283 = v282 == get9

        local color10 = v283
        color10 = v283 and Color3.fromRGB(30, 18, 52)

        local color11 = color10
        color11 = color10 or Color3.fromRGB(18, 13, 30)

        local backgroundTransparency = v283 and 0.2 or 0.5
        local udim8 = UDim2.new(1, -2, 0, 26)
        local v284 = create2("UICorner", { CornerRadius = UDim.new(0, 5) })

        create2("TextButton", {
          BackgroundColor3 = color11,
          BackgroundTransparency = backgroundTransparency,
          BorderSizePixel = 0,
          Size = udim8,
          LayoutOrder = index26,
          Text = "",
          AutoButtonColor = false,
          ZIndex = 25,
          Children = {
            v284,
            create2("UIStroke", {
              Color = Color3.fromRGB(140, 90, 220),
              Transparency = v283 and 0.42 or 0.82,
              Thickness = 1,
              ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            }),
            create2("Frame", {
              BackgroundColor3 = Color3.fromRGB(160, 100, 255),
              BackgroundTransparency = v283 and 0 or 1,
              BorderSizePixel = 0,
              Position = UDim2.new(0, 0, 0.5, -9),
              Size = UDim2.new(0, 3, 0, 18),
              ZIndex = 26,
              Children = { create2("UICorner", { CornerRadius = UDim.new(1, 0) }) },
            }),
            create2("TextLabel", {
              BackgroundTransparency = 1,
              Position = UDim2.new(0, 12, 0, 0),
              Size = UDim2.new(1, -24, 1, 0),
              Font = Enum.Font.GothamBold,
              Text = v282,
              TextColor3 = v283 and Color3.fromRGB(215, 185, 255)
                or Color3.fromRGB(175, 155, 210),
              TextSize = 11,
              TextXAlignment = Enum.TextXAlignment.Left,
              ZIndex = 26,
            }),
          },
        }, v275).MouseButton1Click:Connect(function()
          save:Save("_opt_Language", v282)
          v272.Text = v282
          v270 = false
          text7 = ""

          v274.Text = ""
          v274.Visible = false

          v125.BuildLangItems()
          v275.Size = UDim2.new(1, 0, 0, (v125.CalcListHeight(#v125.GetFilteredLanguages())))

          v4:Tween(
            v273, { Size = UDim2.new(1, -20, 0, 0) }, 0.22, Enum.EasingStyle.Quint,
            Enum.EasingDirection.In
          )

          v4:Tween(
            v275, { Size = UDim2.new(1, 0, 0, 0) }, 0.22, Enum.EasingStyle.Quint,
            Enum.EasingDirection.In
          )

          if v268() then
            local v285 = v113.Languages[v282]

            if v285 then
              task.spawn(ApplyTranslation, v285)
            end
          end
        end)
      end

      v125.SetCanvasHeight(#v281)
    end

    v274:GetPropertyChangedSignal("Text"):Connect(function()
      text7 = v274.Text
      v125.BuildLangItems()

      if v270 then
        local v286 = v125.CalcListHeight(#v125.GetFilteredLanguages())
        v275.Size = UDim2.new(1, 0, 0, v286)
        v273.Size = UDim2.new(1, -20, 0, 36 + v286)
      end
    end)

    v125.BuildLangItems()

    create2("TextButton", {
      BackgroundTransparency = 1,
      Size = UDim2.new(1, 0, 1, 0),
      Text = "",
      ZIndex = 25,
    }, v271).MouseButton1Click:Connect(function()
      v270 = not v270
      text7 = ""

      v274.Text = ""
      v274.Visible = v270

      v125.BuildLangItems()
      local v287 = v125.CalcListHeight(#v125.GetFilteredLanguages())
      local v288 = v270 and 36 + v287 or 0
      local out = v270 and Enum.EasingDirection.Out or Enum.EasingDirection.In

      v4:Tween(v273, { Size = UDim2.new(1, -20, 0, v288) }, 0.25, Enum.EasingStyle.Quint, out)
      v4:Tween(v275, { Size = UDim2.new(1, 0, 0, v287) }, 0.25, Enum.EasingStyle.Quint, out)
    end)

    local get10 = save:Get("_opt_AutoTranslate", false)
    local get11 = save:Get("_opt_Language", "English")

    task.spawn(function()
      while true do
        task.wait(0.45)
        local v289 = v268()
        local get12 = save:Get("_opt_Language", "English")

        if v289 ~= get10 or v289 and get12 ~= get11 then
          get10 = v289
          get11 = get12
          local v290 = v113.Languages[get12]

          if v289 and v290 and v290 ~= "en" then
            ApplyTranslation(v290)
          elseif not v289 then
            ApplyTranslation("en")
          end
        end
      end
    end)
  end

  do
    task.defer(function()
      if save:Get("_opt_AutoTranslate", false) then
        local v291 = v113.Languages[save:Get("_opt_Language", "English")]

        if v291 and v291 ~= "en" then
          ApplyTranslation(v291)
        end
      end
    end)

    create2("Frame", {
      BackgroundColor3 = Color3.fromRGB(100, 60, 180),
      BackgroundTransparency = 0.82,
      BorderSizePixel = 0,
      Size = UDim2.new(1, 0, 0, 1),
      ZIndex = 23,
      Children = {
        create2("UIGradient", {
          Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.15, 0),
            NumberSequenceKeypoint.new(0.85, 0), NumberSequenceKeypoint.new(1, 1),
          }),
        }),
      },
    }, v223)

    save.IsAutoSave = isAutoSave2

    local v292 = create2("TextButton", {
      BackgroundColor3 = Color3.fromRGB(22, 14, 38),
      BackgroundTransparency = 0,
      BorderSizePixel = 0,
      Size = UDim2.new(1, 0, 0, 36),
      Text = "",
      AutoButtonColor = false,
      ZIndex = 23,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 8) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(140, 90, 220),
          Transparency = 0.55,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
        create2("TextLabel", {
          BackgroundTransparency = 1,
          Position = UDim2.new(0, 12, 0, 0),
          Size = UDim2.new(1, -40, 1, 0),
          Font = Enum.Font.GothamBold,
          Text = "Open Save Manager",
          TextColor3 = Color3.fromRGB(210, 180, 255),
          TextSize = 11,
          TextXAlignment = Enum.TextXAlignment.Left,
          ZIndex = 24,
        }),
        create2("TextLabel", {
          BackgroundTransparency = 1,
          AnchorPoint = Vector2.new(1, 0.5),
          Position = UDim2.new(1, -10, 0.5, 0),
          Size = UDim2.new(0, 16, 0, 16),
          Font = Enum.Font.GothamBold,
          Text = "›",
          TextColor3 = Color3.fromRGB(192, 132, 252),
          TextSize = 14,
          ZIndex = 24,
        }),
      },
    }, v223)

    v292.MouseEnter:Connect(function()
      v4:Tween(
        v292, { BackgroundColor3 = Color3.fromRGB(30, 18, 52) }, 0.15, Enum.EasingStyle.Quint
      )
    end)

    v292.MouseLeave:Connect(function()
      v4:Tween(
        v292, { BackgroundColor3 = Color3.fromRGB(22, 14, 38) }, 0.2, Enum.EasingStyle.Quint
      )
    end)

    v292.MouseButton1Click:Connect(function()
      CircleClick(v292, getMouse.X, getMouse.Y)
      f11()
      v231()
    end)

    create2("TextLabel", {
      BackgroundTransparency = 1,
      Size = UDim2.new(1, 0, 0, 28),
      Font = Enum.Font.Gotham,
      Text = "Saves are stored per Roblox account",
      TextColor3 = Color3.fromRGB(130, 110, 170),
      TextSize = 9,
      TextWrapped = true,
      TextXAlignment = Enum.TextXAlignment.Center,
      ZIndex = 23,
    }, v223)

    get13 = save:Get("_saveSlots", {})
    v293 = {}
    v294 = false
    text8 = ""
  end

  do
    local v295 = create2("Frame", {
      BackgroundColor3 = Color3.fromRGB(18, 12, 30),
      BackgroundTransparency = 0.2,
      BorderSizePixel = 0,
      Size = UDim2.new(1, 0, 0, 52),
      ZIndex = 23,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 8) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(140, 90, 220),
          Transparency = 0.65,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
        create2("UIGradient", {
          Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(28, 18, 48)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 10, 24)),
          }),
          Rotation = 135,
        }),
      },
    }, v229)

    create2("TextLabel", {
      BackgroundTransparency = 1,
      Position = UDim2.new(0, 10, 0, 7),
      Size = UDim2.new(1, -20, 0, 16),
      Font = Enum.Font.GothamBold,
      RichText = true,
      TextTruncate = Enum.TextTruncate.AtEnd,
      Text = string.format(
        "Account: <font color=\"#C084FC\"><b>%s</b></font>", save:GetPlayerName()
      ),
      TextColor3 = Color3.fromRGB(225, 200, 255),
      TextSize = 10,
      TextXAlignment = Enum.TextXAlignment.Left,
      ZIndex = 24,
    }, v295)

    v296 = create2("TextLabel", {
      BackgroundTransparency = 1,
      Position = UDim2.new(0, 10, 0, 26),
      Size = UDim2.new(1, -20, 0, 16),
      Font = Enum.Font.Gotham,
      RichText = true,
      TextTruncate = Enum.TextTruncate.AtEnd,
      Text = string.format(
        "Profile: <font color=\"#C084FC\"><b>%s</b></font>  •  ID: <font color=\"#34D399\">%s</font>",
        save.ActiveProfile or "[Auto]", save:GetGameId()
      ),
      TextColor3 = Color3.fromRGB(165, 140, 205),
      TextSize = 10,
      TextXAlignment = Enum.TextXAlignment.Left,
      ZIndex = 24,
    }, v295)

    local v297 = create2("Frame", {
      BackgroundTransparency = 1,
      BorderSizePixel = 0,
      Size = UDim2.new(1, 0, 0, 28),
      ZIndex = 23,
      Children = {
        create2("UIListLayout", {
          FillDirection = Enum.FillDirection.Horizontal,
          SortOrder = Enum.SortOrder.LayoutOrder,
          Padding = UDim.new(0, 4),
        }),
      },
    }, v229)

    local v298 = create2("TextButton", {
      BackgroundColor3 = Color3.fromRGB(70, 35, 150),
      BackgroundTransparency = 0.35,
      BorderSizePixel = 0,
      Size = UDim2.new(0.32, 0, 1, 0),
      Text = "Quick Save",
      TextColor3 = Color3.fromRGB(215, 185, 255),
      Font = Enum.Font.GothamBold,
      TextSize = 10,
      AutoButtonColor = false,
      LayoutOrder = 1,
      ZIndex = 24,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(150, 100, 235),
          Transparency = 0.6,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
      },
    }, v297)

    local v299 = create2("TextButton", {
      BackgroundColor3 = Color3.fromRGB(80, 50, 25),
      BackgroundTransparency = 0.4,
      BorderSizePixel = 0,
      Size = UDim2.new(0.32, 0, 1, 0),
      Text = "Reset All",
      TextColor3 = Color3.fromRGB(255, 190, 110),
      Font = Enum.Font.GothamBold,
      TextSize = 10,
      AutoButtonColor = false,
      LayoutOrder = 2,
      ZIndex = 24,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(255, 170, 80),
          Transparency = 0.65,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
      },
    }, v297)

    local v300 = create2("TextButton", {
      BackgroundColor3 = Color3.fromRGB(110, 18, 36),
      BackgroundTransparency = 0.4,
      BorderSizePixel = 0,
      Size = UDim2.new(0.33, 0, 1, 0),
      Text = "Clear All",
      TextColor3 = Color3.fromRGB(255, 110, 130),
      Font = Enum.Font.GothamBold,
      TextSize = 10,
      AutoButtonColor = false,
      LayoutOrder = 3,
      ZIndex = 24,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(255, 95, 120),
          Transparency = 0.65,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
      },
    }, v297)

    v298.MouseEnter:Connect(function()
      v4:Tween(v298, { BackgroundTransparency = 0.15 }, 0.12)
    end)

    v298.MouseLeave:Connect(function()
      v4:Tween(v298, { BackgroundTransparency = 0.35 }, 0.18)
    end)

    v299.MouseEnter:Connect(function() v4:Tween(v299, { BackgroundTransparency = 0.2 }, 0.12) end)
    v299.MouseLeave:Connect(function() v4:Tween(v299, { BackgroundTransparency = 0.4 }, 0.18) end)

    v300.MouseEnter:Connect(function() v4:Tween(v300, { BackgroundTransparency = 0.2 }, 0.12) end)
    v300.MouseLeave:Connect(function() v4:Tween(v300, { BackgroundTransparency = 0.4 }, 0.18) end)

    v298.MouseButton1Click:Connect(function()
      CircleClick(v298, getMouse.X, getMouse.Y)
      local getSnapshot2 = save:GetSnapshot()
      local get14 = save:Get("_saveSlots", {})
      local activeProfile = save.ActiveProfile or "[Auto]"
      local v301 = false

      for index27, value39 in ipairs(get14) do
        if value39.name == activeProfile then
          value39.data = getSnapshot2
          value39.updated = os.date("%Y-%m-%d %H:%M")

          v301 = true
          break
        end
      end

      if not v301 then
        table.insert(get14, {
          name = activeProfile,
          data = getSnapshot2,
          created = os.date("%Y-%m-%d %H:%M"),
          updated = os.date("%Y-%m-%d %H:%M"),
        })
      end

      save:Save("_saveSlots", get14)

      v3.Notification:Notify({
        Title = "Save Manager",
        Description = "Saved state to \"" .. activeProfile .. "\".",
      }, { Time = 2 })

      RefreshSlots()
    end)

    v299.MouseButton1Click:Connect(function()
      CircleClick(v299, getMouse.X, getMouse.Y)
      save:ResetToDefaults(true)

      v3.Notification:Notify({
        Title = "Save Manager",
        Description = "All controls have been reset to default values.",
      }, { Time = 3 })
    end)

    v300.MouseButton1Click:Connect(function()
      CircleClick(v300, getMouse.X, getMouse.Y)

      save:ClearAll()
      save:Save("_saveSlots", {})
      save:Save("_autoLoadTarget", nil)
      save.ActiveProfile = "[Auto]"

      if v296 then
        v296.Text = "Active Profile: <font color=\"#C084FC\"><b>[Auto]</b></font>"
      end

      RefreshSlots()

      v3.Notification:Notify({
        Title = "Save Manager",
        Description = "All saved profiles and data have been cleared.",
      }, { Time = 3 })
    end)
  end

  do
    v302 = create2("Frame", {
      BackgroundTransparency = 1,
      Size = UDim2.new(1, 0, 0, 0),
      AutomaticSize = Enum.AutomaticSize.Y,
      ZIndex = 22,
      Children = {
        create2("UIListLayout", {
          HorizontalAlignment = Enum.HorizontalAlignment.Center,
          SortOrder = Enum.SortOrder.LayoutOrder,
          Padding = UDim.new(0, 4),
        }),
        create2("UIPadding", { PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 4) }),
      },
    }, v229)

    v303 = create2("Frame", {
      BackgroundTransparency = 1,
      Size = UDim2.new(1, 0, 0, 0),
      AutomaticSize = Enum.AutomaticSize.Y,
      Visible = false,
      ZIndex = 22,
      Children = {
        create2("UIListLayout", {
          HorizontalAlignment = Enum.HorizontalAlignment.Center,
          SortOrder = Enum.SortOrder.LayoutOrder,
          Padding = UDim.new(0, 4),
        }),
      },
    }, v229)

    v304 = create2("TextButton", {
      BackgroundColor3 = Color3.fromRGB(20, 14, 34),
      BackgroundTransparency = 0,
      BorderSizePixel = 0,
      Size = UDim2.new(1, 0, 0, 26),
      Text = "",
      AutoButtonColor = false,
      LayoutOrder = 1,
      ZIndex = 23,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(140, 90, 220),
          Transparency = 0.6,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
        create2("TextLabel", {
          BackgroundTransparency = 1,
          Position = UDim2.new(0, 8, 0, 0),
          Size = UDim2.new(0, 16, 1, 0),
          Font = Enum.Font.GothamBold,
          Text = "‹",
          TextColor3 = Color3.fromRGB(192, 132, 252),
          TextSize = 16,
          TextXAlignment = Enum.TextXAlignment.Center,
          ZIndex = 24,
        }),
        create2("TextLabel", {
          Name = "BackLabel",
          BackgroundTransparency = 1,
          Position = UDim2.new(0, 28, 0, 0),
          Size = UDim2.new(1, -34, 1, 0),
          Font = Enum.Font.GothamBold,
          Text = "Back to Profiles",
          TextColor3 = Color3.fromRGB(210, 180, 255),
          TextSize = 11,
          TextXAlignment = Enum.TextXAlignment.Left,
          ZIndex = 24,
        }),
      },
    }, v303)

    local v305 = create2("Frame", {
      BackgroundTransparency = 1,
      Size = UDim2.new(1, 0, 0, 0),
      AutomaticSize = Enum.AutomaticSize.Y,
      LayoutOrder = 2,
      ZIndex = 23,
      Children = {
        create2("UIListLayout", {
          HorizontalAlignment = Enum.HorizontalAlignment.Center,
          SortOrder = Enum.SortOrder.LayoutOrder,
          Padding = UDim.new(0, 4),
        }),
        create2("UIPadding", { PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4) }),
      },
    }, v303)

    function v125.SectionLabel(text9, layoutOrder)
      return create2("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 13),
        LayoutOrder = layoutOrder,
        Font = Enum.Font.GothamBold,
        Text = text9,
        TextColor3 = Color3.fromRGB(140, 105, 200),
        TextSize = 9,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 24,
      }, v305)
    end

    v125.SectionLabel("PROFILE NAME", 1)

    local v306 = create2("Frame", {
      BackgroundColor3 = Color3.fromRGB(16, 11, 26),
      BorderSizePixel = 0,
      Size = UDim2.new(1, 0, 0, 28),
      LayoutOrder = 2,
      ZIndex = 23,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(130, 80, 210),
          Transparency = 0.68,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
      },
    }, v305)

    v307 = create2("TextBox", {
      BackgroundTransparency = 1,
      Position = UDim2.new(0, 10, 0, 0),
      Size = UDim2.new(1, -70, 1, 0),
      Font = Enum.Font.GothamBold,
      Text = "",
      TextColor3 = Color3.fromRGB(220, 200, 255),
      PlaceholderText = "Enter profile name...",
      PlaceholderColor3 = Color3.fromRGB(110, 85, 150),
      TextSize = 11,
      TextXAlignment = Enum.TextXAlignment.Left,
      ClearTextOnFocus = false,
      ZIndex = 24,
    }, v306)

    v308 = create2("TextButton", {
      AnchorPoint = Vector2.new(1, 0.5),
      BackgroundColor3 = Color3.fromRGB(80, 45, 160),
      BackgroundTransparency = 0.3,
      BorderSizePixel = 0,
      Position = UDim2.new(1, -4, 0.5, 0),
      Size = UDim2.new(0, 54, 0, 20),
      Text = "Rename",
      TextColor3 = Color3.fromRGB(220, 190, 255),
      Font = Enum.Font.GothamBold,
      TextSize = 10,
      AutoButtonColor = false,
      Visible = false,
      ZIndex = 25,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 5) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(150, 100, 230),
          Transparency = 0.5,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
      },
    }, v306)

    v125.SectionLabel("AUTO LOAD SETTING", 3)

    local v309 = create2("Frame", {
      BackgroundColor3 = Color3.fromRGB(16, 11, 26),
      BorderSizePixel = 0,
      Size = UDim2.new(1, 0, 0, 30),
      LayoutOrder = 4,
      ZIndex = 23,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(130, 80, 210),
          Transparency = 0.68,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
        create2("TextLabel", {
          BackgroundTransparency = 1,
          Position = UDim2.new(0, 10, 0, 0),
          Size = UDim2.new(1, -60, 1, 0),
          Font = Enum.Font.GothamBold,
          Text = "Auto Load this Profile on Game Start",
          TextColor3 = Color3.fromRGB(200, 175, 240),
          TextSize = 10,
          TextXAlignment = Enum.TextXAlignment.Left,
          ZIndex = 24,
        }),
      },
    }, v305)

    v310 = create2("Frame", {
      AnchorPoint = Vector2.new(1, 0.5),
      BackgroundColor3 = Color3.fromRGB(14, 9, 26),
      BorderSizePixel = 0,
      Position = UDim2.new(1, -8, 0.5, 0),
      Size = UDim2.new(0, 36, 0, 18),
      ZIndex = 24,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(130, 80, 210),
          Transparency = 0.7,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
      },
    }, v309)

    v311 = create2("Frame", {
      AnchorPoint = Vector2.new(0, 0.5),
      Position = UDim2.new(0, 3, 0.5, 0),
      Size = UDim2.new(0, 12, 0, 12),
      BorderSizePixel = 0,
      ZIndex = 25,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
        create2("UIGradient", {
          Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(110, 90, 140)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(55, 45, 85)),
          }),
          Rotation = 135,
        }),
      },
    }, v310)

    v312 = create2("TextButton", {
      BackgroundTransparency = 1,
      Size = UDim2.new(1, 0, 1, 0),
      Text = "",
      ZIndex = 26,
    }, v309)

    v125.SectionLabel("DATA INSPECTOR & PREVIEW", 5)

    v313 = create2("TextBox", {
      BackgroundColor3 = Color3.fromRGB(10, 8, 16),
      BorderSizePixel = 0,
      Size = UDim2.new(1, 0, 0, 22),
      LayoutOrder = 6,
      Font = Enum.Font.Gotham,
      PlaceholderText = "Search saved keys...",
      PlaceholderColor3 = Color3.fromRGB(110, 85, 150),
      Text = "",
      TextColor3 = Color3.fromRGB(215, 190, 255),
      TextSize = 10,
      TextXAlignment = Enum.TextXAlignment.Left,
      ClearTextOnFocus = false,
      ZIndex = 24,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 5) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(120, 75, 200),
          Transparency = 0.75,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
        create2("UIPadding", { PaddingLeft = UDim.new(0, 8) }),
      },
    }, v305)

    local v314 = create2("ScrollingFrame", {
      BackgroundColor3 = Color3.fromRGB(9, 6, 16),
      BorderSizePixel = 0,
      Size = UDim2.new(1, 0, 0, 74),
      LayoutOrder = 7,
      ScrollBarThickness = 0,
      ScrollBarImageTransparency = 1,
      AutomaticCanvasSize = Enum.AutomaticSize.Y,
      ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
      CanvasSize = UDim2.new(0, 0, 0, 0),
      ZIndex = 23,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(120, 75, 200),
          Transparency = 0.72,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
        create2("UIListLayout", {
          SortOrder = Enum.SortOrder.LayoutOrder,
          Padding = UDim.new(0, 2),
        }),
        create2("UIPadding", {
          PaddingLeft = UDim.new(0, 8),
          PaddingRight = UDim.new(0, 6),
          PaddingTop = UDim.new(0, 5),
          PaddingBottom = UDim.new(0, 5),
        }),
      },
    }, v305)

    v125.SectionLabel("ACTIONS", 8)

    local v315 = create2("Frame", {
      BackgroundTransparency = 1,
      Size = UDim2.new(1, 0, 0, 26),
      LayoutOrder = 9,
      ZIndex = 23,
      Children = {
        create2("UIListLayout", {
          FillDirection = Enum.FillDirection.Horizontal,
          HorizontalAlignment = Enum.HorizontalAlignment.Center,
          VerticalAlignment = Enum.VerticalAlignment.Center,
          SortOrder = Enum.SortOrder.LayoutOrder,
          Padding = UDim.new(0, 4),
        }),
      },
    }, v305)

    v316 = create2("TextButton", {
      BackgroundColor3 = Color3.fromRGB(80, 40, 170),
      BackgroundTransparency = 0.25,
      BorderSizePixel = 0,
      Size = UDim2.new(0.48, 0, 1, 0),
      LayoutOrder = 1,
      Text = "Load & Apply",
      TextColor3 = Color3.fromRGB(230, 205, 255),
      Font = Enum.Font.GothamBold,
      TextSize = 10,
      AutoButtonColor = false,
      ZIndex = 24,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(190, 150, 255),
          Transparency = 0.5,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
      },
    }, v315)

    v317 = create2("TextButton", {
      BackgroundColor3 = Color3.fromRGB(40, 80, 140),
      BackgroundTransparency = 0.25,
      BorderSizePixel = 0,
      Size = UDim2.new(0.48, 0, 1, 0),
      LayoutOrder = 2,
      Text = "Overwrite Current",
      TextColor3 = Color3.fromRGB(180, 220, 255),
      Font = Enum.Font.GothamBold,
      TextSize = 10,
      AutoButtonColor = false,
      ZIndex = 24,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(140, 190, 255),
          Transparency = 0.5,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
      },
    }, v315)

    local v318 = create2("Frame", {
      BackgroundTransparency = 1,
      Size = UDim2.new(1, 0, 0, 26),
      LayoutOrder = 10,
      ZIndex = 23,
      Children = {
        create2("UIListLayout", {
          FillDirection = Enum.FillDirection.Horizontal,
          HorizontalAlignment = Enum.HorizontalAlignment.Center,
          VerticalAlignment = Enum.VerticalAlignment.Center,
          SortOrder = Enum.SortOrder.LayoutOrder,
          Padding = UDim.new(0, 4),
        }),
      },
    }, v305)

    v319 = create2("TextButton", {
      BackgroundColor3 = Color3.fromRGB(24, 18, 40),
      BackgroundTransparency = 0.2,
      BorderSizePixel = 0,
      Size = UDim2.new(0.32, 0, 1, 0),
      LayoutOrder = 1,
      Text = "Clone",
      TextColor3 = Color3.fromRGB(205, 180, 245),
      Font = Enum.Font.GothamBold,
      TextSize = 10,
      AutoButtonColor = false,
      ZIndex = 24,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(130, 90, 210),
          Transparency = 0.65,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
      },
    }, v318)

    v320 = create2("TextButton", {
      BackgroundColor3 = Color3.fromRGB(20, 75, 35),
      BackgroundTransparency = 0.25,
      BorderSizePixel = 0,
      Size = UDim2.new(0.32, 0, 1, 0),
      LayoutOrder = 2,
      Text = "Export Code",
      TextColor3 = Color3.fromRGB(120, 240, 160),
      Font = Enum.Font.GothamBold,
      TextSize = 10,
      AutoButtonColor = false,
      ZIndex = 24,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(90, 220, 130),
          Transparency = 0.6,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
      },
    }, v318)

    v321 = create2("TextButton", {
      BackgroundColor3 = Color3.fromRGB(110, 18, 36),
      BackgroundTransparency = 0.25,
      BorderSizePixel = 0,
      Size = UDim2.new(0.32, 0, 1, 0),
      LayoutOrder = 3,
      Text = "Delete",
      TextColor3 = Color3.fromRGB(255, 110, 130),
      Font = Enum.Font.GothamBold,
      TextSize = 10,
      AutoButtonColor = false,
      ZIndex = 24,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(255, 95, 120),
          Transparency = 0.6,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
      },
    }, v318)

    v322 = create2("TextLabel", {
      BackgroundTransparency = 1,
      Size = UDim2.new(1, 0, 0, 16),
      LayoutOrder = 9,
      Font = Enum.Font.GothamBold,
      Text = "PROFILES & SLOTS",
      TextColor3 = Color3.fromRGB(150, 115, 215),
      TextSize = 10,
      TextXAlignment = Enum.TextXAlignment.Left,
      ZIndex = 23,
    }, v302)

    v323 = create2("Frame", {
      BackgroundTransparency = 1,
      Size = UDim2.new(1, 0, 0, 0),
      AutomaticSize = Enum.AutomaticSize.Y,
      LayoutOrder = 10,
      ZIndex = 23,
      Children = {
        create2("UIListLayout", {
          HorizontalAlignment = Enum.HorizontalAlignment.Center,
          SortOrder = Enum.SortOrder.LayoutOrder,
          Padding = UDim.new(0, 4),
        }),
      },
    }, v302)

    local v324 = create2("Frame", {
      BackgroundColor3 = Color3.fromRGB(14, 10, 24),
      BackgroundTransparency = 0.2,
      BorderSizePixel = 0,
      Size = UDim2.new(1, 0, 0, 34),
      LayoutOrder = 11,
      ZIndex = 23,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 7) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(140, 90, 220),
          Transparency = 0.7,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
        create2("UIGradient", {
          Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 18, 55)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 10, 24)),
          }),
          Rotation = 135,
        }),
      },
    }, v302)

    local v325 = create2("TextBox", {
      BackgroundColor3 = Color3.fromRGB(8, 6, 14),
      BackgroundTransparency = 0,
      BorderSizePixel = 0,
      ClearTextOnFocus = false,
      Position = UDim2.new(0, 8, 0.5, -10),
      Size = UDim2.new(1, -82, 0, 20),
      PlaceholderText = "New profile name...",
      PlaceholderColor3 = Color3.fromRGB(110, 85, 150),
      Text = "",
      TextColor3 = Color3.fromRGB(220, 200, 255),
      Font = Enum.Font.Gotham,
      TextSize = 11,
      TextXAlignment = Enum.TextXAlignment.Left,
      ZIndex = 24,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 5) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(130, 80, 210),
          Transparency = 0.72,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
        create2("UIPadding", { PaddingLeft = UDim.new(0, 6) }),
      },
    }, v324)

    local v326 = create2("TextButton", {
      AnchorPoint = Vector2.new(1, 0.5),
      BackgroundColor3 = Color3.fromRGB(80, 40, 160),
      BackgroundTransparency = 0.25,
      BorderSizePixel = 0,
      Position = UDim2.new(1, -6, 0.5, 0),
      Size = UDim2.new(0, 62, 0, 22),
      Text = "+ Create",
      TextColor3 = Color3.fromRGB(220, 195, 255),
      Font = Enum.Font.GothamBold,
      TextSize = 10,
      AutoButtonColor = false,
      ZIndex = 24,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
        create2("UIGradient", {
          Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(140, 80, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(70, 35, 150)),
          }),
          Rotation = 90,
        }),
      },
    }, v324)

    local v327 = create2("Frame", {
      BackgroundColor3 = Color3.fromRGB(12, 9, 22),
      BackgroundTransparency = 0.2,
      BorderSizePixel = 0,
      Size = UDim2.new(1, 0, 0, 34),
      LayoutOrder = 12,
      ZIndex = 23,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 7) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(80, 180, 120),
          Transparency = 0.7,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
        create2("UIGradient", {
          Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 38, 28)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 9, 22)),
          }),
          Rotation = 135,
        }),
      },
    }, v302)

    local v328 = create2("TextBox", {
      BackgroundColor3 = Color3.fromRGB(8, 6, 14),
      BackgroundTransparency = 0,
      BorderSizePixel = 0,
      ClearTextOnFocus = false,
      Position = UDim2.new(0, 8, 0.5, -10),
      Size = UDim2.new(1, -82, 0, 20),
      PlaceholderText = "Paste share code...",
      PlaceholderColor3 = Color3.fromRGB(80, 130, 100),
      Text = "",
      TextColor3 = Color3.fromRGB(160, 240, 200),
      Font = Enum.Font.Gotham,
      TextSize = 11,
      TextXAlignment = Enum.TextXAlignment.Left,
      ZIndex = 24,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 5) }),
        create2("UIStroke", {
          Color = Color3.fromRGB(80, 180, 120),
          Transparency = 0.72,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }),
        create2("UIPadding", { PaddingLeft = UDim.new(0, 6) }),
      },
    }, v327)

    local v329 = create2("TextButton", {
      AnchorPoint = Vector2.new(1, 0.5),
      BackgroundColor3 = Color3.fromRGB(30, 120, 70),
      BackgroundTransparency = 0.3,
      BorderSizePixel = 0,
      Position = UDim2.new(1, -6, 0.5, 0),
      Size = UDim2.new(0, 62, 0, 22),
      Text = "Import",
      TextColor3 = Color3.fromRGB(160, 250, 195),
      Font = Enum.Font.GothamBold,
      TextSize = 10,
      AutoButtonColor = false,
      ZIndex = 24,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
        create2("UIGradient", {
          Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(60, 200, 120)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 100, 60)),
          }),
          Rotation = 90,
        }),
      },
    }, v327)

    function v125.ShowSettingsPage()
      v303.Visible = false
      v302.Visible = true
      v229.CanvasPosition = Vector2.new(0, 0)
    end

    function v125.ShowSlotPage(p170)
      v302.Visible = false
      v303.Visible = true
      v229.CanvasPosition = Vector2.new(0, 0)
      local v330 = save:Get("_saveSlots", {})[p170]
      local backLabel = v304:FindFirstChild("BackLabel")

      if backLabel and v330 then
        backLabel.Text = v330.name or "Slot " .. p170
      end
    end

    function v125.EncodeShareCode(p171)
      local v331, v332 = pcall(function() return JsonEncode(p171) end)

      if v331 and v332 then
        return "QH-SAVE:" .. v332
      end

      return nil
    end

    function v125.DecodeShareCode(p172)
      local gsub5 = p172

      if not gsub5 then
        return nil
      else
        gsub5 = gsub5:gsub("^%s+", ""):gsub("%s+$", "")

        if gsub5:match("^QH%-SAVE:") then
          gsub5 = gsub5:sub(9)
        end

        local v333, v334 = pcall(function() return JsonDecode(gsub5) end)

        if v333 and type(v334) == "table" then
          return v334
        end

        return nil
      end
    end

    function v125.UpdatePreview(p173, p174)
      for index28, value40 in ipairs(v314:GetChildren()) do
        if value40:IsA("TextLabel") or value40:IsA("Frame") then
          value40:Destroy()
        end
      end

      if not p173 or not p173.data then
        create2("TextLabel", {
          BackgroundTransparency = 1,
          Size = UDim2.new(1, 0, 0, 16),
          Font = Enum.Font.Gotham,
          Text = "(empty slot)",
          TextColor3 = Color3.fromRGB(110, 85, 140),
          TextSize = 10,
          TextXAlignment = Enum.TextXAlignment.Left,
          ZIndex = 24,
        }, v314)

        return
      else
        local v335 = p174 and string.lower(p174) or ""
        local count2 = 0

        for key18, value41 in pairs(p173.data) do
          if v335 == "" or string.find(string.lower(tostring(key18)), v335, 1, true)
            or string.find(string.lower(tostring(value41)), v335, 1, true) then
            count2 = count2 + 1

            if count2 > 40 then
              create2("TextLabel", {
                BackgroundTransparency = 1,
                LayoutOrder = count2,
                Size = UDim2.new(1, 0, 0, 14),
                Font = Enum.Font.Gotham,
                Text = "… + more items",
                TextColor3 = Color3.fromRGB(130, 95, 170),
                TextSize = 9,
                ZIndex = 24,
              }, v314)

              break
            end

            local v336 = tostring(value41)

            if type(value41) == "table" then
              local v337, v338 = pcall(JsonEncode, value41)
              v336 = v337 and v338 or "[table]"
            end

            if #v336 > 32 then
              v336 = v336:sub(1, 30) .. "…"
            end

            local v339 = "#88bb99"

            if type(value41) == "boolean" then
              v339 = value41 and "#34D399" or "#F87171"
            elseif type(value41) == "number" then
              v339 = "#60A5FA"
            elseif type(value41) == "table" then
              v339 = "#FBBF24"
            end

            create2("TextLabel", {
              BackgroundTransparency = 1,
              LayoutOrder = count2,
              Size = UDim2.new(1, 0, 0, 14),
              Font = Enum.Font.Gotham,
              RichText = true,
              Text = string.format(
                "<font color=\"#C084FC\">%s</font> <font color=\"#6B7280\">=</font> <font color=\"%s\">%s</font>",
                tostring(key18), v339, v336
              ),
              TextSize = 10,
              TextXAlignment = Enum.TextXAlignment.Left,
              ZIndex = 24,
            }, v314)
          end
        end

        if count2 == 0 then
          create2("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 16),
            Font = Enum.Font.Gotham,
            Text = v335 ~= "" and "(no matching keys)" or "(no data keys saved)",
            TextColor3 = Color3.fromRGB(110, 85, 140),
            TextSize = 10,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 24,
          }, v314)
        end

        return
      end
    end

    local v340

    v313:GetPropertyChangedSignal("Text"):Connect(function()
      text8 = v313.Text

      if v340 then
        local v341 = save:Get("_saveSlots", {})[v340]

        if v341 then
          v125.UpdatePreview(v341, text8)
        end
      end
    end)

    function v125.OpenSlotPanel(p175)
      v340 = p175
      v294 = true
      local v342 = save:Get("_saveSlots", {})[p175]

      if not v342 then
        return
      else
        v307.Text = v342.name or "Slot " .. p175
        v308.Visible = false
        v313.Text = ""
        text8 = ""
        local v343 = save:Get("_autoLoadTarget", nil) == v342.name

        v310.BackgroundColor3 = v343 and Color3.fromRGB(90, 45, 170)
          or Color3.fromRGB(14, 9, 26)

        v311.Position = v343 and UDim2.new(0, 21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
        local uiGradient2 = v311:FindFirstChildOfClass("UIGradient")

        if uiGradient2 then
          uiGradient2.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, v343 and Color3.fromRGB(235, 205, 255)
              or Color3.fromRGB(110, 90, 140)),
            ColorSequenceKeypoint.new(1, v343 and Color3.fromRGB(170, 105, 255)
              or Color3.fromRGB(55, 45, 85)),
          })
        end

        v125.UpdatePreview(v342)
        v125.ShowSlotPage(p175)

        return
      end
    end

    function v125.CloseSlotPanel()
      v294 = false
      v340 = nil
      v125.ShowSettingsPage()
      RefreshSlots()
    end

    v304.MouseButton1Click:Connect(function()
      CircleClick(v304, getMouse.X, getMouse.Y)
      v125.CloseSlotPanel()
    end)

    v326.MouseButton1Click:Connect(function()
      CircleClick(v326, getMouse.X, getMouse.Y)
      local get15 = save:Get("_saveSlots", {})

      if #get15 >= 10 then
        v3.Notification:Notify({
          Title = "Save Manager",
          Description = "Maximum 10 profiles reached.",
        }, { Time = 2 })

        return
      else
        local text10 = v325.Text ~= "" and v325.Text or "Profile " .. #get15 + 1

        table.insert(get15, {
          name = text10,
          data = save:GetSnapshot(),
          created = os.date("%Y-%m-%d %H:%M"),
          updated = os.date("%Y-%m-%d %H:%M"),
        })

        save:Save("_saveSlots", get15)
        v325.Text = ""

        v3.Notification:Notify({
          Title = "Save Manager",
          Description = "Created profile \"" .. text10 .. "\".",
        }, { Time = 2 })

        RefreshSlots()
        return
      end
    end)

    v307:GetPropertyChangedSignal("Text"):Connect(function()
      if not v340 then
        return
      else
        local v344 = save:Get("_saveSlots", {})[v340]

        if v344 then
          v308.Visible = v307.Text ~= v344.name and v307.Text ~= ""
        end

        return
      end
    end)

    v308.MouseButton1Click:Connect(function()
      if not v340 then
        return
      else
        local get16 = save:Get("_saveSlots", {})
        local v345 = get16[v340]

        if not v345 then
          return
        else
          local name4 = v345.name
          local text11 = v307.Text ~= "" and v307.Text or name4
          get16[v340].name = text11

          if save:Get("_autoLoadTarget", nil) == name4 then
            save:Save("_autoLoadTarget", text11)
          end

          if save.ActiveProfile == name4 then
            save.ActiveProfile = text11

            if v296 then
              v296.Text = string.format(
                "Active Profile: <font color=\"#C084FC\"><b>%s</b></font>", text11
              )
            end
          end

          save:Save("_saveSlots", get16)
          v308.Visible = false
          local backLabel2 = v304:FindFirstChild("BackLabel")

          if backLabel2 then
            backLabel2.Text = text11
          end

          v3.Notification:Notify({
            Title = "Save Manager",
            Description = "Renamed to \"" .. text11 .. "\".",
          }, { Time = 2 })

          RefreshSlots()
          return
        end
      end
    end)

    v312.MouseButton1Click:Connect(function()
      if not v340 then
        return
      else
        local v346 = save:Get("_saveSlots", {})[v340]

        if not v346 then
          return
        else
          local v347 = not (save:Get("_autoLoadTarget", nil) == v346.name)
          save:Save("_autoLoadTarget", v347 and v346.name or nil)

          v4:Tween(
            v311, { Position = v347 and UDim2.new(0, 21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0) },
            0.22, Enum.EasingStyle.Back
          )

          v4:Tween(v310, {
            BackgroundColor3 = v347 and Color3.fromRGB(90, 45, 170) or Color3.fromRGB(14, 9, 26),
          }, 0.2, Enum.EasingStyle.Quint)

          local uiGradient3 = v311:FindFirstChildOfClass("UIGradient")

          if uiGradient3 then
            uiGradient3.Color = ColorSequence.new({
              ColorSequenceKeypoint.new(0, v347 and Color3.fromRGB(235, 205, 255)
                or Color3.fromRGB(110, 90, 140)),
              ColorSequenceKeypoint.new(1, v347 and Color3.fromRGB(170, 105, 255)
                or Color3.fromRGB(55, 45, 85)),
            })
          end

          v3.Notification:Notify({
            Title = "Auto Load",
            Description = v347 and "\"" .. v346.name .. "\" set as default auto-load profile."
              or "Auto Load disabled.",
          }, { Time = 2 })

          RefreshSlots()
          return
        end
      end
    end)

    v316.MouseButton1Click:Connect(function()
      if not v340 then
        return
      else
        CircleClick(v316, getMouse.X, getMouse.Y)
        local v348 = save:Get("_saveSlots", {})[v340]

        if v348 and v348.data then
          save:ApplySnapshot(v348.data, true)
          save.ActiveProfile = v348.name or "Slot " .. v340

          if v296 then
            v296.Text = string.format(
              "Active Profile: <font color=\"#C084FC\"><b>%s</b></font>", save.ActiveProfile
            )
          end

          v3.Notification:Notify({
            Title = "Save Manager",
            Description = "Applied profile \"" .. (v348.name or "Slot") .. "\" to all controls.",
          }, { Time = 3 })

          RefreshSlots()
        end

        return
      end
    end)

    v317.MouseButton1Click:Connect(function()
      if not v340 then
        return
      else
        CircleClick(v317, getMouse.X, getMouse.Y)
        local get17 = save:Get("_saveSlots", {})
        local v349 = get17[v340]

        if v349 then
          v349.data = save:GetSnapshot()
          v349.updated = os.date("%Y-%m-%d %H:%M")

          save:Save("_saveSlots", get17)
          v125.UpdatePreview(v349, text8)

          v3.Notification:Notify({
            Title = "Save Manager",
            Description = "Overwrote \"" .. (v349.name or "profile") .. "\" with current state.",
          }, { Time = 2 })

          RefreshSlots()
        end

        return
      end
    end)

    v319.MouseButton1Click:Connect(function()
      if not v340 then
        return
      else
        CircleClick(v319, getMouse.X, getMouse.Y)
        local get18 = save:Get("_saveSlots", {})

        if #get18 >= 10 then
          v3.Notification:Notify({
            Title = "Save Manager",
            Description = "Maximum 10 profiles reached.",
          }, { Time = 2 })

          return
        else
          local v350 = get18[v340]

          if v350 then
            local v351 = {}

            for key19, value42 in pairs(v350.data or {}) do
              v351[key19] = value42
            end

            table.insert(get18, {
              name = (v350.name or "Profile") .. " (Copy)",
              data = v351,
              created = os.date("%Y-%m-%d %H:%M"),
              updated = os.date("%Y-%m-%d %H:%M"),
            })

            save:Save("_saveSlots", get18)

            v3.Notification:Notify({
              Title = "Save Manager",
              Description = "Cloned \"" .. (v350.name or "profile") .. "\".",
            }, { Time = 2 })

            RefreshSlots()
          end

          return
        end
      end
    end)

    v321.MouseButton1Click:Connect(function()
      if not v340 then
        return
      else
        CircleClick(v321, getMouse.X, getMouse.Y)
        local get19 = save:Get("_saveSlots", {})
        local name5 = get19[v340] and get19[v340].name
        table.remove(get19, v340)
        save:Save("_saveSlots", get19)

        if name5 and save:Get("_autoLoadTarget", nil) == name5 then
          save:Save("_autoLoadTarget", nil)
        end

        if name5 and save.ActiveProfile == name5 then
          save.ActiveProfile = "[Auto]"

          if v296 then
            v296.Text = "Active Profile: <font color=\"#C084FC\"><b>[Auto]</b></font>"
          end
        end

        v3.Notification:Notify({ Title = "Save Manager", Description = "Profile deleted." }, {
          Time = 2,
        })

        v125.CloseSlotPanel()
        return
      end
    end)

    v320.MouseButton1Click:Connect(function()
      if not v340 then
        return
      else
        CircleClick(v320, getMouse.X, getMouse.Y)
        local v352 = save:Get("_saveSlots", {})[v340]

        if not v352 then
          return
        else
          local v353 = v125.EncodeShareCode({ name = v352.name, data = v352.data })

          if v353 then
            local v354 = setclipboard or toclipboard or getgenv and getgenv().setclipboard

            if v354 then
              pcall(v354, v353)
            end

            v3.Notification:Notify({
              Title = "Share Saved",
              Description = "Share code copied to clipboard!",
            }, { Time = 3 })
          else
            v3.Notification:Notify({
              Title = "Share Saved",
              Description = "Failed to encode save.",
            }, { Time = 2 })
          end

          return
        end
      end
    end)

    v329.MouseButton1Click:Connect(function()
      CircleClick(v329, getMouse.X, getMouse.Y)
      local gsub6 = v328.Text:gsub("`", "")

      if gsub6 == "" then
        return
      else
        local v355 = v125.DecodeShareCode(gsub6)

        if not v355 then
          v3.Notification:Notify(
            { Title = "Import", Description = "Invalid share code format." }, { Time = 2 }
          )

          return
        else
          local get20 = save:Get("_saveSlots", {})

          if #get20 >= 10 then
            v3.Notification:Notify({
              Title = "Import",
              Description = "Maximum 10 profiles reached.",
            }, { Time = 2 })

            return
          else
            local v356 = (v355.name or "Imported") .. " (imported)"

            table.insert(get20, {
              name = v356,
              data = v355.data or {},
              created = os.date("%Y-%m-%d %H:%M"),
              updated = os.date("%Y-%m-%d %H:%M"),
            })

            save:Save("_saveSlots", get20)
            v328.Text = ""

            v3.Notification:Notify({
              Title = "Import",
              Description = "Imported profile \"" .. v356 .. "\".",
            }, { Time = 3 })

            RefreshSlots()
            return
          end
        end
      end
    end)

    local v357 = f11

    function f11()
      if v294 then
        v294 = false
        v340 = nil
        v125.ShowSettingsPage()
      end

      v357()
    end

    local v358 = f12

    function f12()
      if v294 then
        v294 = false
        v340 = nil
        v125.ShowSettingsPage()
      end

      v358()
    end

    function RefreshSlots()
      for index29, value43 in ipairs(v293) do
      end

      v293 = {}
      get13 = save:Get("_saveSlots", {})
      local get21 = save:Get("_autoLoadTarget", nil)

      if v322 then
        v322.Text = string.format("PROFILES & SLOTS (%d/10)", #get13)
      end

      if #get13 == 0 then
        table.insert(v293, (create2("TextLabel", {
          BackgroundTransparency = 1,
          Size = UDim2.new(1, 0, 0, 24),
          Font = Enum.Font.Gotham,
          Text = "No saved profiles. Create or Quick Save above!",
          TextColor3 = Color3.fromRGB(130, 105, 160),
          TextSize = 10,
          TextXAlignment = Enum.TextXAlignment.Center,
          ZIndex = 23,
        }, v323)))
      end

      for index30, value44 in ipairs(get13) do
        local v359 = get21 == value44.name
        local v360 = save.ActiveProfile == value44.name
        local v361 = v340 == index30 and v294

        local v362 = create2("Frame", {
          BackgroundColor3 = v361 and Color3.fromRGB(24, 16, 42) or Color3.fromRGB(15, 10, 26),
          BackgroundTransparency = 0,
          BorderSizePixel = 0,
          Size = UDim2.new(1, 0, 0, 42),
          LayoutOrder = index30,
          ZIndex = 23,
          Children = {
            create2("UICorner", { CornerRadius = UDim.new(0, 7) }),
            create2("UIStroke", {
              Color = v361 and Color3.fromRGB(190, 130, 255)
                or v359 and Color3.fromRGB(160, 105, 240) or Color3.fromRGB(90, 60, 150),
              Transparency = v361 and 0.2 or v359 and 0.4 or 0.75,
              Thickness = 1,
              ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            }),
          },
        }, v323)

        create2("Frame", {
          BackgroundColor3 = v359 and Color3.fromRGB(190, 140, 255)
            or Color3.fromRGB(120, 70, 200),
          BorderSizePixel = 0,
          Position = UDim2.new(0, 0, 0, 6),
          Size = UDim2.new(0, 3, 1, -12),
          ZIndex = 24,
          Children = { create2("UICorner", { CornerRadius = UDim.new(1, 0) }) },
        }, v362)

        create2("Frame", {
          BackgroundColor3 = Color3.fromRGB(38, 22, 70),
          BackgroundTransparency = 0.2,
          BorderSizePixel = 0,
          Position = UDim2.new(0, 10, 0.5, -10),
          Size = UDim2.new(0, 20, 0, 20),
          ZIndex = 24,
          Children = {
            create2("UICorner", { CornerRadius = UDim.new(0, 5) }),
            create2("TextLabel", {
              BackgroundTransparency = 1,
              Size = UDim2.new(1, 0, 1, 0),
              Font = Enum.Font.GothamBold,
              Text = tostring(index30),
              TextColor3 = Color3.fromRGB(200, 160, 255),
              TextSize = 10,
              TextXAlignment = Enum.TextXAlignment.Center,
              ZIndex = 25,
            }),
          },
        }, v362)

        local count3 = 0

        if value44.data then
          for key20 in pairs(value44.data) do
            count3 = count3 + 1
          end
        end

        create2("TextLabel", {
          BackgroundTransparency = 1,
          Position = UDim2.new(0, 36, 0, 6),
          Size = UDim2.new(1, -105, 0, 15),
          Font = Enum.Font.GothamBold,
          Text = value44.name or "Profile " .. index30,
          TextColor3 = v361 and Color3.fromRGB(240, 220, 255)
            or v360 and Color3.fromRGB(225, 195, 255) or Color3.fromRGB(190, 170, 230),
          TextSize = 11,
          TextXAlignment = Enum.TextXAlignment.Left,
          TextTruncate = Enum.TextTruncate.AtEnd,
          ZIndex = 24,
        }, v362)

        local v363 = string.format("%d keys", count3)

        if v359 then
          v363 = v363 .. "  •  auto load"
        elseif v360 then
          v363 = v363 .. "  •  active"
        end

        create2("TextLabel", {
          BackgroundTransparency = 1,
          Position = UDim2.new(0, 36, 0, 22),
          Size = UDim2.new(1, -105, 0, 13),
          Font = Enum.Font.Gotham,
          Text = v363,
          TextColor3 = v359 and Color3.fromRGB(180, 130, 255)
            or v360 and Color3.fromRGB(140, 220, 170) or Color3.fromRGB(135, 115, 165),
          TextSize = 9,
          TextXAlignment = Enum.TextXAlignment.Left,
          ZIndex = 24,
        }, v362)

        local v364 = create2("TextButton", {
          AnchorPoint = Vector2.new(1, 0.5),
          BackgroundColor3 = Color3.fromRGB(70, 35, 140),
          BackgroundTransparency = 0.35,
          BorderSizePixel = 0,
          Position = UDim2.new(1, -8, 0.5, 0),
          Size = UDim2.new(0, 48, 0, 22),
          Text = "Load",
          TextColor3 = Color3.fromRGB(215, 185, 255),
          Font = Enum.Font.GothamBold,
          TextSize = 10,
          AutoButtonColor = false,
          ZIndex = 25,
          Children = {
            create2("UICorner", { CornerRadius = UDim.new(0, 5) }),
            create2("UIStroke", {
              Color = Color3.fromRGB(150, 100, 230),
              Transparency = 0.6,
              Thickness = 1,
              ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            }),
          },
        }, v362)

        v364.MouseEnter:Connect(function()
          v4:Tween(v364, { BackgroundTransparency = 0.15 }, 0.12)
        end)

        v364.MouseLeave:Connect(function()
          v4:Tween(v364, { BackgroundTransparency = 0.35 }, 0.18)
        end)

        local v365 = index30
        local v366 = value44

        v364.MouseButton1Click:Connect(function()
          CircleClick(v364, getMouse.X, getMouse.Y)

          if v366 and v366.data then
            save:ApplySnapshot(v366.data, true)
            save.ActiveProfile = v366.name or "Slot " .. v365

            if v296 then
              v296.Text = string.format(
                "Active Profile: <font color=\"#C084FC\"><b>%s</b></font>", save.ActiveProfile
              )
            end

            v3.Notification:Notify({
              Title = "Save Manager",
              Description = "Loaded profile \"" .. (v366.name or "Slot") .. "\".",
            }, { Time = 2 })

            RefreshSlots()
          end
        end)

        local v367 = create2("TextButton", {
          BackgroundTransparency = 1,
          Size = UDim2.new(1, -62, 1, 0),
          Position = UDim2.new(0, 0, 0, 0),
          Text = "",
          ZIndex = 24,
        }, v362)

        v367.MouseEnter:Connect(function()
          if not v361 then
            v4:Tween(v362, { BackgroundColor3 = Color3.fromRGB(22, 14, 38) }, 0.12)
          end
        end)

        v367.MouseLeave:Connect(function()
          v4:Tween(v362, {
            BackgroundColor3 = v361 and Color3.fromRGB(24, 16, 42) or Color3.fromRGB(15, 10, 26),
          }, 0.18)
        end)

        v367.MouseButton1Click:Connect(function()
          CircleClick(v367, getMouse.X, getMouse.Y)

          if v294 and v340 == v365 then
            v125.CloseSlotPanel()
          else
            v125.OpenSlotPanel(v365)
            RefreshSlots()
          end
        end)

        table.insert(v293, v362)
      end
    end
  end

  do
    RefreshSlots()

    task.defer(function()
      local get22 = save:Get("_autoLoadTarget", nil)

      if get22 then
        for index31, value45 in ipairs((save:Get("_saveSlots", {}))) do
          if value45.name == get22 and value45.data then
            save:ApplySnapshot(value45.data, true)
            save.ActiveProfile = value45.name

            if v296 then
              v296.Text = string.format(
                "Active Profile: <font color=\"#C084FC\"><b>%s</b></font>", value45.name
              )
            end

            break
          end
        end
      end
    end)

    create2("TextLabel", {
      BackgroundTransparency = 1,
      Size = UDim2.new(1, 0, 0, 16),
      Font = Enum.Font.GothamBold,
      Text = "Theme Manager",
      TextColor3 = Color3.fromRGB(150, 105, 220),
      TextSize = 10,
      TextXAlignment = Enum.TextXAlignment.Center,
      ZIndex = 23,
    }, v223)

    local v368 = create2("Frame", {
      BackgroundTransparency = 1,
      Size = UDim2.new(1, 0, 0, 0),
      AutomaticSize = Enum.AutomaticSize.Y,
      ZIndex = 23,
      Children = {
        create2("UIListLayout", {
          HorizontalAlignment = Enum.HorizontalAlignment.Center,
          SortOrder = Enum.SortOrder.LayoutOrder,
          Padding = UDim.new(0, 5),
        }),
      },
    }, v223)

    local v369 = {}
    local get23 = save:Get("_activeTheme", theme2)

    if quantumThemeManager.Themes[get23] then
      quantumThemeManager.Current = quantumThemeManager.Themes[get23]
      v180.BackgroundColor3 = quantumThemeManager.Current.Body
    end

    function v125.BuildThemeCards()
      for index32, value46 in ipairs(v369) do
      end

      v369 = {}

      for index33, value47 in ipairs({ "Purple", "Crimson", "Ocean", "Emerald", "Sunset" }) do
        local v370 = quantumThemeManager.Themes[value47]
        local v371 = get23 == value47
        local accent2 = v370.Accent
        local accentDark = v370.AccentDark
        local previewColors = v370.PreviewColors

        local v372 = create2("TextButton", {
          BackgroundColor3 = v371 and Color3.fromRGB(20, 13, 36) or Color3.fromRGB(14, 10, 22),
          BackgroundTransparency = 0,
          BorderSizePixel = 0,
          Size = UDim2.new(1, 0, 0, 44),
          Text = "",
          AutoButtonColor = false,
          ZIndex = 23,
          Children = { create2("UICorner", { CornerRadius = UDim.new(0, 9) }) },
        }, v368)

        local v373 = create2("UIStroke", {
          Color = v371 and accent2 or Color3.fromRGB(90, 60, 140),
          Transparency = v371 and 0.3 or 0.78,
          Thickness = 1,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }, v372)

        create2("Frame", {
          BackgroundColor3 = accent2,
          BackgroundTransparency = v371 and 0 or 0.5,
          BorderSizePixel = 0,
          Position = UDim2.new(0, 0, 0, 7),
          Size = UDim2.new(0, 3, 1, -14),
          ZIndex = 24,
          Children = {
            create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
            create2("UIGradient", {
              Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, v370.AccentLight),
                ColorSequenceKeypoint.new(1, accentDark),
              }),
              Rotation = 90,
            }),
          },
        }, v372)

        local v374 = 12

        for index34, value48 in ipairs(previewColors) do
          create2("Frame", {
            BackgroundColor3 = value48,
            BorderSizePixel = 0,
            Position = UDim2.new(0, v374, 0.5, -10),
            Size = UDim2.new(0, 20, 0, 20),
            ZIndex = 24,
            Children = {
              create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
              create2("UIStroke", {
                Color = Color3.fromRGB(255, 255, 255),
                Transparency = 0.85,
                Thickness = 1,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
              }),
            },
          }, v372)

          v374 = v374 + 16
        end

        create2("TextLabel", {
          BackgroundTransparency = 1,
          Position = UDim2.new(0, 72, 0, 0),
          Size = UDim2.new(1, -130, 1, 0),
          Font = Enum.Font.GothamBold,
          Text = v370.DisplayName,
          TextColor3 = v371 and v370.AccentLight or Color3.fromRGB(185, 165, 215),
          TextSize = 12,
          TextXAlignment = Enum.TextXAlignment.Left,
          ZIndex = 24,
        }, v372)

        local color12 = v371
        local vector4 = Vector2.new(1, 0.5)

        color12 = v371
          and Color3.new(accentDark.R * 0.5, accentDark.G * 0.5, accentDark.B * 0.5)

        local color13 = color12
        color13 = color12 or Color3.fromRGB(18, 12, 28)

        local udim9 = UDim2.new(1, -8, 0.5, 0)
        local udim10 = UDim2.new(0, 62, 0, 22)

        create2("Frame", {
          AnchorPoint = vector4,
          BackgroundColor3 = color13,
          BackgroundTransparency = 0,
          BorderSizePixel = 0,
          Position = udim9,
          Size = udim10,
          ZIndex = 24,
          Children = {
            create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
            create2("UIStroke", {
              Color = v371 and accent2 or Color3.fromRGB(90, 65, 130),
              Transparency = v371 and 0.35 or 0.72,
              Thickness = 1,
              ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            }),
            create2("TextLabel", {
              BackgroundTransparency = 1,
              Size = UDim2.new(1, 0, 1, 0),
              Font = Enum.Font.GothamBold,
              Text = v371 and "Active" or "Apply",
              TextColor3 = v371 and v370.AccentLight or Color3.fromRGB(160, 130, 200),
              TextSize = 10,
              TextXAlignment = Enum.TextXAlignment.Center,
              ZIndex = 25,
            }),
          },
        }, v372)

        table.insert(v369, v372)
        local v375 = value47

        v372.MouseEnter:Connect(function()
          if get23 ~= v375 then
            v4:Tween(
              v372, { BackgroundColor3 = Color3.fromRGB(18, 13, 30) }, 0.15,
              Enum.EasingStyle.Quint
            )

            v4:Tween(v373, { Transparency = 0.55 }, 0.15)
          end
        end)

        v372.MouseLeave:Connect(function()
          if get23 ~= v375 then
            v4:Tween(
              v372, { BackgroundColor3 = Color3.fromRGB(14, 10, 22) }, 0.2,
              Enum.EasingStyle.Quint
            )

            v4:Tween(v373, { Transparency = 0.78 }, 0.2)
          end
        end)

        v372.MouseButton1Click:Connect(function()
          if get23 == v375 then
            return
          end

          CircleClick(v372, getMouse.X, getMouse.Y)
          get23 = v375
          ApplyTheme(v375)
          v125.BuildThemeCards()

          v3.Notification:Notify({
            Title = "Theme Manager",
            Description = v375 .. " theme applied.",
          }, { Time = 2 })
        end)
      end
    end

    v125.BuildThemeCards()

    create2("TextLabel", {
      BackgroundTransparency = 1,
      Size = UDim2.new(1, 0, 0, 16),
      Font = Enum.Font.GothamBold,
      Text = "Background Media",
      TextColor3 = Color3.fromRGB(150, 105, 220),
      TextSize = 10,
      TextXAlignment = Enum.TextXAlignment.Center,
      ZIndex = 23,
    }, v223)

    create2("TextLabel", {
      BackgroundTransparency = 1,
      Size = UDim2.new(1, 0, 0, 28),
      Font = Enum.Font.Gotham,
      Text = "Drop .png/.jpg/.webm/.mp4 into Quantum Onyx Hub folder",
      TextColor3 = Color3.fromRGB(130, 110, 170),
      TextSize = 9,
      TextWrapped = true,
      TextXAlignment = Enum.TextXAlignment.Center,
      ZIndex = 23,
    }, v223)

    local v376 = create2("ScrollingFrame", {
      BackgroundTransparency = 1,
      BorderSizePixel = 0,
      Size = UDim2.new(1, 0, 0, 72),
      CanvasSize = UDim2.new(0, 0, 0, 0),
      ScrollBarThickness = 0,
      ScrollBarImageTransparency = 1,
      ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
      ScrollingEnabled = true,
      ZIndex = 23,
      Children = {
        create2("UIListLayout", {
          SortOrder = Enum.SortOrder.LayoutOrder,
          Padding = UDim.new(0, 4),
        }),
        create2("UIPadding", { PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4) }),
      },
    }, v223)

    function v125.BuildBgImageCards()
      for index35, value49 in ipairs(v376:GetChildren()) do
        if value49:IsA("TextButton") then
          value49:Destroy()
        end
      end

      local v377 = listImages(save.FolderName)
      local v378 = listVideos(save.FolderName)
      local v379 = {}

      for index36, value50 in ipairs(v377) do
        table.insert(v379, value50)
      end

      for index37, value51 in ipairs(v378) do
        table.insert(v379, value51)
      end

      local get24 = save:Get("_opt_BgImage", "")

      create2("TextButton", {
        BackgroundColor3 = get24 == "" and Color3.fromRGB(22, 14, 38)
          or Color3.fromRGB(14, 10, 22),
        BorderSizePixel = 0,
        Size = UDim2.new(1, -8, 0, 28),
        Font = Enum.Font.GothamBold,
        Text = "None (theme default)",
        TextColor3 = Color3.fromRGB(185, 165, 215),
        TextSize = 10,
        ZIndex = 24,
        LayoutOrder = 0,
        Children = { create2("UICorner", { CornerRadius = UDim.new(0, 7) }) },
      }, v376).MouseButton1Click:Connect(function()
        ApplyBackgroundImage("")
        save:Save("_opt_BgImage", "")
        v125.BuildBgImageCards()
      end)

      for index38, value52 in ipairs(v379) do
        local match2 = value52:match("([^/\\]+)$") or value52
        local v380 = isVideo(value52)
        local v381 = get24 == value52

        local v382 = create2("TextButton", {
          BackgroundColor3 = v381 and Color3.fromRGB(22, 14, 38) or Color3.fromRGB(14, 10, 22),
          BorderSizePixel = 0,
          Size = UDim2.new(1, -8, 0, 28),
          Font = Enum.Font.GothamBold,
          Text = (v381 and "✓ " or "") .. (v380 and "[VID] " or "") .. match2,
          TextColor3 = v381 and Color3.fromRGB(210, 180, 255) or Color3.fromRGB(160, 140, 200),
          TextSize = 10,
          TextTruncate = Enum.TextTruncate.AtEnd,
          TextXAlignment = Enum.TextXAlignment.Left,
          ZIndex = 24,
          LayoutOrder = index38,
          Children = {
            create2("UICorner", { CornerRadius = UDim.new(0, 7) }),
            create2("UIPadding", { PaddingLeft = UDim.new(0, 10) }),
          },
        }, v376)

        local v383 = value52

        v382.MouseButton1Click:Connect(function()
          ApplyBackgroundImage(v383)
          v125.BuildBgImageCards()

          v3.Notification:Notify({ Title = "Background", Description = "Applied " .. match2 }, {
            Time = 2,
          })
        end)
      end

      local uiListLayout = v376:FindFirstChildOfClass("UIListLayout")

      if uiListLayout then
        FitScrollCanvas(v376, uiListLayout, "Y", 4)
      end
    end
  end

  do
    v125.BuildBgImageCards()

    v125.MakeMiniSlider(v223, "BG Image Fade", "_opt_BgImageTransparency", 0.5, 1, save:Get("_opt_BgImageTransparency", 0.88), 0.02, function(p176, p177)
      if v181 then
        v181.ImageTransparency = p176
      end

      if p177 then
        save:Save("_opt_BgImageTransparency", p176)
      end
    end, nil, true)

    local v384 = {
      {
        Name = "Default",
        Regular = Enum.Font.Gotham,
        Bold = Enum.Font.GothamBold,
        Display = Enum.Font.FredokaOne,
      },
      {
        Name = "Gotham",
        Regular = Enum.Font.Gotham,
        Bold = Enum.Font.GothamBold,
        Display = Enum.Font.FredokaOne,
      },
      {
        Name = "Source Sans",
        Regular = Enum.Font.SourceSans,
        Bold = Enum.Font.SourceSansBold,
        Display = Enum.Font.SourceSansBold,
      },
      {
        Name = "Nunito",
        Regular = Enum.Font.Nunito,
        Bold = Enum.Font.Nunito,
        Display = Enum.Font.Nunito,
      },
      {
        Name = "Oswald",
        Regular = Enum.Font.Oswald,
        Bold = Enum.Font.Oswald,
        Display = Enum.Font.Oswald,
      },
      {
        Name = "Ubuntu",
        Regular = Enum.Font.Ubuntu,
        Bold = Enum.Font.Ubuntu,
        Display = Enum.Font.Ubuntu,
      },
      {
        Name = "Roboto",
        Regular = Enum.Font.Roboto,
        Bold = Enum.Font.Roboto,
        Display = Enum.Font.RobotoCondensed,
      },
      {
        Name = "Arcade",
        Regular = Enum.Font.Arcade,
        Bold = Enum.Font.Arcade,
        Display = Enum.Font.Arcade,
      },
      {
        Name = "Code",
        Regular = Enum.Font.Code,
        Bold = Enum.Font.Code,
        Display = Enum.Font.Code,
      },
    }

    local v385 = {
      [Enum.Font.Gotham] = "Regular",
      [Enum.Font.SourceSans] = "Regular",
      [Enum.Font.Nunito] = "Regular",
      [Enum.Font.Oswald] = "Regular",
      [Enum.Font.Ubuntu] = "Regular",
      [Enum.Font.Roboto] = "Regular",
      [Enum.Font.Arcade] = "Regular",
      [Enum.Font.Code] = "Regular",
      [Enum.Font.GothamBold] = "Bold",
      [Enum.Font.GothamSemibold] = "Bold",
      [Enum.Font.SourceSansBold] = "Bold",
      [Enum.Font.FredokaOne] = "Display",
      [Enum.Font.RobotoCondensed] = "Display",
    }

    function v125.ResolveFontPreset(p178)
      for index39, value53 in ipairs(v384) do
        if value53.Name == p178 then
          return value53
        end
      end

      return v384[1]
    end

    function v125.ApplyUIFont(p179)
      local v386 = v125.ResolveFontPreset(p179)
      save:Save("_opt_UIFont", v386.Name)
      local v387 = { Regular = v386.Regular, Bold = v386.Bold, Display = v386.Display }

      for index40, value54 in ipairs(v180:GetDescendants()) do
        local v388 = value54

        if v388:IsA("TextLabel") or v388:IsA("TextButton") or v388:IsA("TextBox") then
          local v389 = v385[v388.Font] or "Regular"
          pcall(function() v388.Font = v387[v389] or v386.Regular end)
        end
      end
    end

    create2("TextLabel", {
      BackgroundTransparency = 1,
      Size = UDim2.new(1, 0, 0, 16),
      Font = Enum.Font.GothamBold,
      Text = "UI Font",
      TextColor3 = Color3.fromRGB(150, 105, 220),
      TextSize = 10,
      TextXAlignment = Enum.TextXAlignment.Center,
      ZIndex = 23,
    }, v223)

    local v390 = create2("ScrollingFrame", {
      BackgroundTransparency = 1,
      BorderSizePixel = 0,
      Size = UDim2.new(1, 0, 0, 90),
      CanvasSize = UDim2.new(0, 0, 0, 0),
      ScrollBarThickness = 0,
      ScrollBarImageTransparency = 1,
      ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
      ScrollingEnabled = true,
      ZIndex = 23,
      Children = {
        create2("UIListLayout", {
          SortOrder = Enum.SortOrder.LayoutOrder,
          Padding = UDim.new(0, 4),
        }),
        create2("UIPadding", { PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4) }),
      },
    }, v223)

    function v125.BuildFontCards()
      for index41, value55 in ipairs(v390:GetChildren()) do
        if value55:IsA("TextButton") then
          value55:Destroy()
        end
      end

      local get25 = save:Get("_opt_UIFont", "Gotham")

      for index42, value56 in ipairs(v384) do
        local v391 = get25 == value56.Name

        local v392 = create2("TextButton", {
          BackgroundColor3 = v391 and Color3.fromRGB(22, 14, 38) or Color3.fromRGB(14, 10, 22),
          BorderSizePixel = 0,
          Size = UDim2.new(1, -8, 0, 26),
          Font = value56.Bold,
          Text = (v391 and "✓ " or "") .. value56.Name,
          TextColor3 = v391 and Color3.fromRGB(210, 180, 255) or Color3.fromRGB(160, 140, 200),
          TextSize = 11,
          ZIndex = 24,
          LayoutOrder = index42,
          Children = { create2("UICorner", { CornerRadius = UDim.new(0, 7) }) },
        }, v390)

        local name6 = value56.Name

        v392.MouseButton1Click:Connect(function()
          v125.ApplyUIFont(name6)
          v125.BuildFontCards()

          v3.Notification:Notify({ Title = "Font", Description = "Applied " .. name6 }, {
            Time = 2,
          })
        end)
      end

      local uiListLayout2 = v390:FindFirstChildOfClass("UIListLayout")

      if uiListLayout2 then
        FitScrollCanvas(v390, uiListLayout2, "Y", 4)
      end
    end

    v125.BuildFontCards()

    task.defer(function()
      local get26 = save:Get("_opt_UIFont", "Default")

      if get26 and get26 ~= "Default" and get26 ~= "Gotham" then
        v125.ApplyUIFont(get26)
      end
    end)

    v125.MakeMiniSlider(v223, "UI Transparency", "_opt_UITransparency", 0, 0.55, save:Get("_opt_UITransparency", 0.05), 0.01, function(p180, p181)
      if v180 then
        v180.BackgroundTransparency = p180
      end

      if p181 then
        save:Save("_opt_UITransparency", p180)
      end
    end, nil, true)
  end

  do
    v195.MouseButton1Click:Connect(function()
      CircleClick(v195, getMouse.X, getMouse.Y)

      if v207 and v207() then
        v206()
      end

      if v233 and v233() then
        f12()
      end

      if v125.BuildBgImageCards then
        v125.BuildBgImageCards()
      end

      v225()
    end)

    v393 = create2("Frame", {
      BackgroundColor3 = Color3.fromRGB(60, 60, 60),
      BackgroundTransparency = 1,
      BorderSizePixel = 0,
      Position = UDim2.new(0.0160791595, 0, 0.219451368, 0),
      Size = UDim2.new(0, 60, 0, 60),
      Visible = not v139,
      Active = true,
      Children = { create2("UICorner", { CornerRadius = UDim.new(1, 0) }) },
    }, v162)

    v125.ToggleClose = v393

    create2(
      "UIScale",
      { Name = "ToggleUIScale", Scale = v165 and v165.Scale > 0 and v165.Scale or 1 }, v393
    )

    v394 = create2("ImageButton", {
      Name = "ToggleLogo",
      BackgroundTransparency = 1,
      BorderSizePixel = 0,
      AnchorPoint = Vector2.new(0.5, 0.5),
      Position = UDim2.new(0.5, 0, 0.5, 0),
      Size = UDim2.new(1, 0, 1, 0),
      Image = "rbxassetid://87383580130479",
      Active = true,
      Children = { create2("UICorner", { CornerRadius = UDim.new(1, 0) }) },
    }, v393)

    v395 = {
      on = false,
      moved = false,
      start = nil,
      origin = nil,
      input = nil,
    }

    function v125.ClampToggleClose()
      if not v393 then
        return
      else
        local currentCamera3 = workspace.CurrentCamera

        local viewportSize2 = currentCamera3 and currentCamera3.ViewportSize
          or Vector2.new(1920, 1080)

        if viewportSize2.X < 50 or viewportSize2.Y < 50 then
          return
        else
          local v396 = 60
            * (v393:FindFirstChildOfClass("UIScale")
                and v393:FindFirstChildOfClass("UIScale").Scale > 0
                and v393:FindFirstChildOfClass("UIScale").Scale
              or 1)

          local offset = v393.Position.X.Offset
          local offset2 = v393.Position.Y.Offset
          local v397 = math.clamp(offset, 4, math.max(4, viewportSize2.X - v396 - 4))
          local v398 = math.clamp(offset2, 4, math.max(4, viewportSize2.Y - v396 - 4))

          if v397 ~= offset or v398 ~= offset2 then
            v393.Position = UDim2.fromOffset(v397, v398)
          end

          return
        end
      end
    end

    function v125.PinToggleToOffset()
      local absolutePosition5 = v393.AbsolutePosition
      v393.Position = UDim2.fromOffset(absolutePosition5.X, absolutePosition5.Y)
      v125.ClampToggleClose()
    end

    local v399 = touchEnabled2 and 16 or 8

    local function f20(p182)
      if v395.on then
        return
      end

      if p182.UserInputType ~= Enum.UserInputType.MouseButton1
        and p182.UserInputType ~= Enum.UserInputType.Touch then
        return
      end

      v395.on = true
      v395.input = p182
      v395.moved = false
      v395.start = Vector2.new(p182.Position.X, p182.Position.Y)

      v125.PinToggleToOffset()
      v395.origin = v393.Position
    end

    v393.InputBegan:Connect(f20)
    v394.InputBegan:Connect(f20)

    userInputService.InputChanged:Connect(function(input8)
      if not v395.on or not v395.start or not v395.origin or not v395.input then
        return
      end

      if input8 == v395.input
        or v395.input.UserInputType == Enum.UserInputType.MouseButton1
          and input8.UserInputType == Enum.UserInputType.MouseMovement then
        local v400 = not v395.moved
        local v401 = Vector2.new(input8.Position.X, input8.Position.Y) - v395.start

        if v400 and v401.Magnitude > v399 then
          v395.moved = true
        end

        if v395.moved then
          local currentCamera4 = workspace.CurrentCamera

          local viewportSize3 = currentCamera4 and currentCamera4.ViewportSize
            or Vector2.new(1920, 1080)

          local v402 = 60
            * (v393:FindFirstChildOfClass("UIScale")
                and v393:FindFirstChildOfClass("UIScale").Scale > 0
                and v393:FindFirstChildOfClass("UIScale").Scale
              or 1)

          v393.Position = UDim2.fromOffset(math.clamp(
            v395.origin.X.Offset + v401.X, 4, math.max(4, viewportSize3.X - v402 - 4)
          ), (math.clamp(
            v395.origin.Y.Offset + v401.Y, 4, math.max(4, viewportSize3.Y - v402 - 4)
          )))
        end
      end
    end)
  end

  do
    userInputService.InputEnded:Connect(function(input9)
      if not v395.on then
        return
      end

      if input9 == v395.input or input9.UserInputType == Enum.UserInputType.MouseButton1
        or input9.UserInputType == Enum.UserInputType.Touch then
        v395.on = false
        v395.input = nil
        v395.start = nil
        v395.origin = nil

        v125.ClampToggleClose()
        task.delay(0.12, function() v395.moved = false end)
      end
    end)

    function v125.ClampWindowPosition(p183, p184)
      local currentCamera5 = workspace.CurrentCamera

      local viewportSize4 = currentCamera5 and currentCamera5.ViewportSize
        or Vector2.new(1920, 1080)

      local scale5 = v165 and v165.Scale > 0 and v165.Scale or 1
      local v403 = p184.X.Offset * scale5 / 2
      local v404 = p184.Y.Offset * scale5 / 2

      local v405 = math.clamp(
        p183.X.Scale * viewportSize4.X + p183.X.Offset, v403 + 6,
        math.max(v403 + 6, viewportSize4.X - v403 - 6)
      )

      local v406 = math.clamp(
        p183.Y.Scale * viewportSize4.Y + p183.Y.Offset, v404 + 6,
        math.max(v404 + 6, viewportSize4.Y - v404 - 6)
      )

      return UDim2.new(0, math.floor(v405), 0, math.floor(v406))
    end

    local v407 = false
    v125._minTween = false
    local f21

    local function f22()
      if not v407 or v125._minTween then
        return
      else
        v125._minTween = true
        f21()
        local scale6 = v165 and v165.Scale > 0 and v165.Scale or 1
        local udim11 = UDim2.new(0, 510, 0, 330)

        local udim12 = UDim2.fromOffset(
          v180.Position.X.Offset + 135 * scale6, v180.Position.Y.Offset + 148 * scale6
        )

        v192.Image = "rbxassetid://92966930061759"
        v180.ClipsDescendants = true

        if TabContainer then
          TabContainer.Visible = true
        end

        if MainContainer then
          MainContainer.Visible = true
        end

        v4:Tween(v180, { Position = udim12, Size = udim11 }, 0.24, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out, function()
          v180.ClipsDescendants = false

          if v194 then
            v194.Visible = true
          end

          if v195 then
            v195.Visible = true
          end

          if bodyVideo and v182 and v182.Visible then
            pcall(function()
              bodyVideo.Playing = true
              bodyVideo:Play()
            end)
          end

          v407 = false
          v125._minTween = false
        end)

        task.delay(0.28, function()
          if v125._minTween then
            if TabContainer then
              TabContainer.Visible = true
            end

            if MainContainer then
              MainContainer.Visible = true
            end

            if v194 then
              v194.Visible = true
            end

            if v195 then
              v195.Visible = true
            end

            v180.ClipsDescendants = false
            v407 = false
            v125._minTween = false
          end
        end)

        return
      end
    end

    local function f23()
      if v407 or v125._minTween then
        return
      else
        v125._minTween = true

        if v207 and v207() then
          v206()
        end

        if v227 and v227() then
          f11()
        end

        if v233 and v233() then
          f12()
        end

        if bodyVideo and v182 and v182.Visible then
          pcall(function()
            bodyVideo.Playing = false
            bodyVideo:Pause()
          end)
        end

        if v194 then
          v194.Visible = false
        end

        if v195 then
          v195.Visible = false
        end

        v192.Image = "rbxassetid://124967485209478"
        v180.ClipsDescendants = true
        f21()
        local scale7 = v165 and v165.Scale > 0 and v165.Scale or 1
        local udim13 = UDim2.new(0, 240, 0, 34)

        v4:Tween(v180, {
          Position = UDim2.fromOffset(
            v180.Position.X.Offset - 135 * scale7, v180.Position.Y.Offset - 148 * scale7
          ),
          Size = udim13,
        }, 0.22, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out, function()
          if TabContainer then
            TabContainer.Visible = false
          end

          if MainContainer then
            MainContainer.Visible = false
          end

          v407 = true
          v125._minTween = false
        end)

        task.delay(0.26, function()
          if v125._minTween then
            if TabContainer then
              TabContainer.Visible = false
            end

            if MainContainer then
              MainContainer.Visible = false
            end

            v407 = true
            v125._minTween = false
          end
        end)

        return
      end
    end

    function f21()
      local anchorPoint = v180.AnchorPoint
      local absolutePosition6 = v180.AbsolutePosition
      local absoluteSize2 = v180.AbsoluteSize

      v180.Position = UDim2.fromOffset(
        absolutePosition6.X + absoluteSize2.X * anchorPoint.X,
        absolutePosition6.Y + absoluteSize2.Y * anchorPoint.Y
      )
    end

    v192.MouseButton1Click:Connect(function()
      if v407 then
        f22()
      else
        f23()
      end
    end)

    local v408 = create2("Frame", {
      Name = "BlurOverlay",
      BackgroundColor3 = Color3.fromRGB(8, 6, 12),
      BackgroundTransparency = 0.35,
      BorderSizePixel = 0,
      Size = UDim2.new(1, 0, 1, 0),
      Position = UDim2.new(0, 0, 0, 0),
      Visible = false,
      Active = true,
      ZIndex = 4000,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 10) }),
        create2("TextButton", {
          Name = "ClickBlocker",
          BackgroundTransparency = 1,
          BorderSizePixel = 0,
          Size = UDim2.new(1, 0, 1, 0),
          Position = UDim2.new(0, 0, 0, 0),
          Text = "",
          AutoButtonColor = false,
          Active = true,
          ZIndex = 4000,
        }),
      },
    }, v180)

    local v409 = create2("Frame", {
      Name = "ComfirmDialog",
      BackgroundColor3 = Color3.fromRGB(18, 14, 26),
      BackgroundTransparency = 0.02,
      BorderSizePixel = 0,
      AnchorPoint = Vector2.new(0.5, 0.5),
      Position = UDim2.new(0.5, 0, 0.5, 0),
      Size = UDim2.new(0, 240, 0, 112),
      Visible = false,
      Active = true,
      ZIndex = 4001,
      ClipsDescendants = true,
      Children = { create2("UICorner", { CornerRadius = UDim.new(0, 10) }) },
    }, v408)

    create2("TextLabel", {
      Name = "DialogTitle",
      BackgroundTransparency = 1,
      AnchorPoint = Vector2.new(0.5, 0),
      Position = UDim2.new(0.5, 0, 0, 16),
      Size = UDim2.new(1, -24, 0, 18),
      Text = "Are you sure?",
      TextColor3 = Color3.fromRGB(250, 245, 255),
      Font = Enum.Font.GothamBold,
      TextSize = 13,
      TextXAlignment = Enum.TextXAlignment.Center,
      ZIndex = 4002,
    }, v409)

    create2("TextLabel", {
      Name = "DialogSubtitle",
      BackgroundTransparency = 1,
      AnchorPoint = Vector2.new(0.5, 0),
      Position = UDim2.new(0.5, 0, 0, 36),
      Size = UDim2.new(1, -24, 0, 16),
      Text = "Close and destroy interface?",
      TextColor3 = Color3.fromRGB(165, 150, 190),
      Font = Enum.Font.Gotham,
      TextSize = 10,
      TextXAlignment = Enum.TextXAlignment.Center,
      ZIndex = 4002,
    }, v409)

    local v410 = create2("TextButton", {
      BackgroundColor3 = Color3.fromRGB(225, 45, 75),
      BackgroundTransparency = 0.05,
      TextColor3 = Color3.fromRGB(255, 255, 255),
      AnchorPoint = Vector2.new(0, 1),
      Position = UDim2.new(0, 16, 1, -14),
      Size = UDim2.new(0, 96, 0, 28),
      Text = "Yes",
      Font = Enum.Font.GothamBold,
      TextSize = 11,
      AutoButtonColor = false,
      Active = true,
      ZIndex = 4002,
      Children = { create2("UICorner", { CornerRadius = UDim.new(0, 6) }) },
    }, v409)

    local v411 = create2("TextButton", {
      Name = "CancelButton",
      BackgroundColor3 = Color3.fromRGB(28, 22, 38),
      BackgroundTransparency = 0.05,
      TextColor3 = Color3.fromRGB(200, 190, 225),
      AnchorPoint = Vector2.new(1, 1),
      Position = UDim2.new(1, -16, 1, -14),
      Size = UDim2.new(0, 96, 0, 28),
      Text = "No",
      Font = Enum.Font.GothamBold,
      TextSize = 11,
      AutoButtonColor = false,
      Active = true,
      ZIndex = 4002,
      Children = { create2("UICorner", { CornerRadius = UDim.new(0, 6) }) },
    }, v409)

    v193.MouseButton1Click:Connect(function()
      if v407 then
        f22()
      end

      if v207 and v207() then
        v206()
      end

      if v227 and v227() then
        f11()
      end

      if v233 and v233() then
        f12()
      end

      v408.Visible = true
      v409.Visible = true
    end)

    v410.MouseButton1Click:Connect(function()
      v408.Visible = false
      v409.Visible = false
      p95:DestroyGui()
    end)

    v411.MouseButton1Click:Connect(function()
      v408.Visible = false
      v409.Visible = false
    end)
  end

  do
    userInputService.InputBegan:Connect(function(input10)
      if input10.UserInputType ~= Enum.UserInputType.Keyboard then
        return
      elseif input10.KeyCode == Enum.KeyCode.Unknown then
        return
      elseif v189 then
        rightControl = input10.KeyCode
        save:Save("_opt_UIKeybind", input10.KeyCode.Name)
        v189 = false

        if v266 then
          v266.Text = input10.KeyCode.Name
        end

        return
      else
        if userInputService:GetFocusedTextBox() then
          return
        end

        if input10.KeyCode == rightControl then
          f8()
        end

        return
      end
    end)

    v412 = true
    v125._togTween = false

    function f8(p185)
      local v413 = p185

      if v413 == nil then
        v413 = not v412
      end

      if v413 == v412 then
        return
      else
        v412 = v413
        v393.Visible = true
        v394.Visible = true

        local currentEffectiveScale = v125.CurrentEffectiveScale
            and v125.CurrentEffectiveScale > 0 and v125.CurrentEffectiveScale
          or v165 and v165.Scale > 0 and v165.Scale
          or v179 and v179 > 0 and v179
          or 1

        local get27 = save:Get("_opt_UITransparency", 0.05)
        v165.Scale = currentEffectiveScale

        v180.BackgroundTransparency = get27
        v180.Visible = v413

        if v413 then
          if bodyVideo and v182 and v182.Visible then
            pcall(function()
              bodyVideo.Playing = true
              bodyVideo:Play()
            end)
          end
        elseif bodyVideo and v182 and v182.Visible then
          pcall(function()
            bodyVideo.Playing = false
            bodyVideo:Pause()
          end)
        end

        v125._togTween = false
        return
      end
    end

    local v414 = 0
    local activated = v394.Activated

    local function f24()
      if v395.moved then
        return
      else
        local v415 = tick()

        if v415 - v414 < 0.22 then
          return
        end

        v414 = v415
        f8()
        return
      end
    end

    activated:Connect(f24)
    v394.MouseButton1Click:Connect(f24)
    v125.MakeDraggable = util.MakeDraggable
    util.MakeDraggable(v187, v180)

    local v416 = create2("Frame", {
      BackgroundTransparency = 1,
      BorderSizePixel = 0,
      Size = UDim2.new(1, 0, 0, 40),
      Position = UDim2.new(0, 0, 0, 36),
      ClipsDescendants = false,
    }, v180)

    v156 = create2("Frame", {
      Name = "SearchBarFrame",
      BackgroundColor3 = Color3.fromRGB(22, 17, 34),
      BackgroundTransparency = 0.4,
      BorderSizePixel = 0,
      Position = UDim2.new(0, 8, 0, 1),
      Size = UDim2.new(0, 126, 0, 22),
      ZIndex = 6,
      Children = { create2("UICorner", { CornerRadius = UDim.new(0, 6) }) },
    }, v416)

    create2("ImageLabel", {
      BackgroundTransparency = 1,
      Position = UDim2.new(0, 6, 0.5, -6),
      Size = UDim2.new(0, 12, 0, 12),
      Image = "rbxassetid://3926305904",
      ImageRectOffset = Vector2.new(964, 324),
      ImageRectSize = Vector2.new(36, 36),
      ImageColor3 = Color3.fromRGB(175, 140, 230),
      ZIndex = 7,
    }, v156)

    v417 = create2("TextBox", {
      Name = "SearchBox",
      BackgroundTransparency = 1,
      Position = UDim2.new(0, 21, 0, 0),
      Size = UDim2.new(1, -36, 1, 0),
      Font = Enum.Font.Gotham,
      PlaceholderText = "Search...",
      PlaceholderColor3 = Color3.fromRGB(135, 120, 165),
      Text = "",
      TextColor3 = Color3.fromRGB(235, 230, 250),
      TextSize = 10,
      TextXAlignment = Enum.TextXAlignment.Left,
      ClearTextOnFocus = false,
      ZIndex = 7,
    }, v156)

    v418 = create2("TextButton", {
      Name = "SearchClear",
      BackgroundTransparency = 1,
      AnchorPoint = Vector2.new(1, 0.5),
      Position = UDim2.new(1, -3, 0.5, 0),
      Size = UDim2.new(0, 14, 0, 14),
      Font = Enum.Font.GothamBold,
      Text = "×",
      TextColor3 = Color3.fromRGB(175, 145, 215),
      TextSize = 12,
      Visible = false,
      ZIndex = 8,
      AutoButtonColor = false,
    }, v156)

    v419 = create2("TextLabel", {
      Name = "SearchCount",
      BackgroundColor3 = Color3.fromRGB(110, 60, 190),
      BackgroundTransparency = 0.2,
      AnchorPoint = Vector2.new(1, 0),
      Position = UDim2.new(1, -2, 0, -6),
      Size = UDim2.new(0, 22, 0, 13),
      Font = Enum.Font.GothamBold,
      Text = "0",
      TextColor3 = Color3.fromRGB(240, 225, 255),
      TextSize = 9,
      Visible = false,
      ZIndex = 9,
      Children = { create2("UICorner", { CornerRadius = UDim.new(1, 0) }) },
    }, v156)

    v420 = create2("ScrollingFrame", {
      Active = true,
      BackgroundTransparency = 1,
      BorderSizePixel = 0,
      Position = UDim2.new(0, 140, 0, -3),
      Size = UDim2.new(1, -148, 0, 30),
      CanvasPosition = Vector2.new(0, 0),
      CanvasSize = UDim2.new(0, 0, 0, 0),
      ScrollBarThickness = 0,
      ScrollBarImageTransparency = 1,
      ScrollingDirection = Enum.ScrollingDirection.X,
      ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
      Children = { create2("UICorner", { CornerRadius = UDim.new(0, 7) }) },
    }, v416)
  end

  do
    local v421 = create2("UIListLayout", {
      FillDirection = Enum.FillDirection.Horizontal,
      VerticalAlignment = Enum.VerticalAlignment.Top,
      SortOrder = Enum.SortOrder.LayoutOrder,
      Padding = UDim.new(0, 5),
    }, v420)

    function v125.RefreshTabScrollCanvas()
      DebouncedFitScrollCanvas(v420, v421, "X", 4)
    end

    RegisterLayoutRefresh(function() FitScrollCanvas(v420, v421, "X", 4) end)
    v421:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(v125.RefreshTabScrollCanvas)

    v420:GetPropertyChangedSignal("AbsoluteSize"):Connect(v125.RefreshTabScrollCanvas)
    v420.ChildAdded:Connect(v125.RefreshTabScrollCanvas)

    v422 = create2("Folder", { Name = "Container" }, (create2("Frame", {
      BackgroundTransparency = 1,
      BorderSizePixel = 0,
      Size = UDim2.new(0, 590, 0, 400),
      Position = UDim2.new(0, 5, 0, 70),
    }, v180)))

    v423 = {}
    v155 = {}
    v424 = false
    local v425 = {}
    local v426

    function v125.ActivateScroll(p186, p187, p188, p189)
      if not p189 and v426 == p186 then
        return
      else
        local v427 = nil

        for index43, value57 in ipairs(v155) do
          if value57.scrollFrame == v426 then
            v427 = value57
            break
          end
        end

        if v427 and v427.tabButton ~= p187 then
          v427.tabButton.BackgroundTransparency = 1
          local tabTitle = v427.tabButton:FindFirstChild("TabTitle")

          if tabTitle then
            if not p189 then
              v4:Tween(
                tabTitle, { TextColor3 = Color3.fromRGB(145, 130, 175) }, 0.12,
                Enum.EasingStyle.Quad, Enum.EasingDirection.Out
              )
            else
              tabTitle.TextColor3 = Color3.fromRGB(145, 130, 175)
            end
          else
            v427.tabButton.TextColor3 = Color3.fromRGB(145, 130, 175)
          end

          local tabIcon = v427.tabButton:FindFirstChild("TabIcon")

          if tabIcon then
            if not p189 then
              v4:Tween(
                tabIcon, { ImageColor3 = Color3.fromRGB(150, 135, 180) }, 0.12,
                Enum.EasingStyle.Quad, Enum.EasingDirection.Out
              )
            else
              tabIcon.ImageColor3 = Color3.fromRGB(150, 135, 180)
            end
          end

          if v427.tabUnderline then
            v427.tabUnderline.Visible = false
            v427.tabUnderline.Size = UDim2.new(0, 0, 0, 2.5)
          end

          if v427.scrollFrame then
            v427.scrollFrame.Visible = false
          end
        end

        p187.BackgroundTransparency = 1
        local tabTitle2 = p187:FindFirstChild("TabTitle")

        if tabTitle2 then
          if not p189 then
            v4:Tween(
              tabTitle2, { TextColor3 = Color3.fromRGB(255, 255, 255) }, 0.12,
              Enum.EasingStyle.Quad, Enum.EasingDirection.Out
            )
          else
            tabTitle2.TextColor3 = Color3.fromRGB(255, 255, 255)
          end
        else
          p187.TextColor3 = Color3.fromRGB(255, 255, 255)
        end

        local tabIcon2 = p187:FindFirstChild("TabIcon")

        if tabIcon2 then
          if not p189 then
            v4:Tween(
              tabIcon2, { ImageColor3 = Color3.fromRGB(255, 255, 255) }, 0.12,
              Enum.EasingStyle.Quad, Enum.EasingDirection.Out
            )
          else
            tabIcon2.ImageColor3 = Color3.fromRGB(255, 255, 255)
          end
        end

        if p188 then
          p188.Visible = true

          if not p189 then
            p188.Size = UDim2.new(0, 0, 0, 2.5)

            v4:Tween(
              p188, { Size = UDim2.new(0.85, 0, 0, 2.5) }, 0.14, Enum.EasingStyle.Quad,
              Enum.EasingDirection.Out
            )
          else
            p188.Size = UDim2.new(0.85, 0, 0, 2.5)
          end
        end

        p186.Position = UDim2.new(0, 0, 0, 0)
        p186.Visible = true

        pcall(function()
          if v420 and p187 then
            local x3 = v420.AbsolutePosition.X
            local x4 = v420.AbsoluteSize.X
            local x5 = p187.AbsolutePosition.X
            local x6 = p187.AbsoluteSize.X
            local x7 = v420.CanvasPosition.X

            if x5 < x3 then
              v4:Tween(
                v420, { CanvasPosition = Vector2.new(math.max(0, x7 - (x3 - x5) - 10), 0) },
                0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
              )
            elseif x5 + x6 > x3 + x4 then
              v4:Tween(
                v420, { CanvasPosition = Vector2.new(x7 + (x5 + x6 - (x3 + x4)) + 10, 0) },
                0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
              )
            end
          end
        end)

        v426 = p186
        return
      end
    end

    function v125.RefreshSectionVisibility()
      local v428 = {}
      local v429 = {}

      for index44, value58 in ipairs(v423) do
        if not v429[value58.sectionScroll] then
          v429[value58.sectionScroll] = true
          table.insert(v428, value58.sectionScroll)
        end
      end

      for index45, value59 in ipairs(v428) do
        local visible = false

        for index46, value60 in ipairs(value59:GetChildren()) do
          if value60.Name == "Section" then
            local v430 = false

            for index47, value61 in ipairs(v423) do
              if value61.sectionScroll == value59 and value61.sectionFrame == value60
                and value61.elementFrame.Visible then
                v430 = true
                break
              end
            end

            value60.Visible = v430

            if v430 then
              visible = true
            end
          end
        end

        value59.Visible = visible
      end

      local v431 = {}
      local v432 = {}

      for index48, value62 in ipairs(v423) do
        if not v432[value62.scrollFrame] then
          v432[value62.scrollFrame] = true
          v431[value62.scrollFrame] = {}
        end
      end

      for index49, value63 in ipairs(v423) do
      end

      for key21, value64 in pairs(v431) do
        for index50, value65 in ipairs(value64) do
          if value65.Visible then
            value65.Size = UDim2.new(0, 240, 0, 260)
          end
        end
      end
    end

    local v433 = create2("Frame", {
      Name = "SearchHistoryFrame",
      BackgroundColor3 = Color3.fromRGB(16, 12, 24),
      BackgroundTransparency = 0.08,
      Position = UDim2.new(0, 8, 0, 26),
      Size = UDim2.new(0, 220, 0, 0),
      Visible = false,
      ZIndex = 50,
      ClipsDescendants = true,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 8) }),
        create2("UIListLayout", {
          SortOrder = Enum.SortOrder.LayoutOrder,
          Padding = UDim.new(0, 2),
        }),
        create2("UIPadding", {
          PaddingTop = UDim.new(0, 6),
          PaddingBottom = UDim.new(0, 6),
          PaddingLeft = UDim.new(0, 6),
          PaddingRight = UDim.new(0, 6),
        }),
      },
    }, v180)

    local v434 = create2("ScrollingFrame", {
      Name = "SearchTreeScroll",
      BackgroundTransparency = 1,
      BorderSizePixel = 0,
      Size = UDim2.new(1, -8, 0, 0),
      CanvasSize = UDim2.new(0, 0, 0, 0),
      ScrollBarThickness = 0,
      ScrollBarImageTransparency = 1,
      ZIndex = 51,
      Visible = false,
      AutomaticCanvasSize = Enum.AutomaticSize.None,
      ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
      ScrollingEnabled = true,
      Children = {
        create2("UIListLayout", {
          SortOrder = Enum.SortOrder.LayoutOrder,
          Padding = UDim.new(0, 2),
        }),
      },
    }, v433)

    local function f25()
      v433.Visible = false
      v433.Size = UDim2.new(0, 220, 0, 0)

      v434.Visible = false
      v434.Size = UDim2.new(1, -8, 0, 0)
      v434.CanvasSize = UDim2.new(0, 0, 0, 0)
    end

    function v125.fuzzyMatch(p190, p191)
      local v435 = 1
      local v436 = 1
      local lower = p190:lower()
      local lower2 = p191:lower()

      while v435 <= #lower2 and v436 <= #lower do
        if lower2:sub(v435, v435) == lower:sub(v436, v436) then
          v435 = v435 + 1
        end

        v436 = v436 + 1
      end

      return v435 > #lower2
    end

    function v125.SplitWords(p192)
      local v437 = {}

      for match3 in string.gmatch(string.lower(p192), "%S+") do
        table.insert(v437, match3)
      end

      return v437
    end

    function v125.ScoreSearchEntry(p193, p194)
      local lower3 = p194:lower()
      local lower4 = (p193.title or ""):lower()
      local lower5 = (p193.menuTitle or ""):lower()
      local lower6 = (p193.tabTitle or ""):lower()
      local v438 = lower6 .. " " .. lower5 .. " " .. lower4
      local v439 = 0

      if lower4 == lower3 then
        return 200
      else
        if lower4:sub(1, #lower3) == lower3 then
          v439 = math.max(v439, 160)
        end

        if lower4:find(lower3, 1, true) then
          v439 = math.max(v439, 120)
        end

        if lower5:find(lower3, 1, true) then
          v439 = math.max(v439, 90)
        end

        if lower6:find(lower3, 1, true) then
          v439 = math.max(v439, 70)
        end

        local v440 = v125.SplitWords(lower3)

        if #v440 > 1 then
          local v441 = true
          local total = 0

          for index51, value66 in ipairs(v440) do
            if v438:find(value66, 1, true) then
              total = total + 25
            else
              v441 = false
            end
          end

          if v441 then
            v439 = math.max(v439, 100 + total)
          end
        end

        if v125.fuzzyMatch(lower4, p194) then
          v439 = math.max(v439, 45)
        end

        if v125.fuzzyMatch(v438, p194) then
          v439 = math.max(v439, 35)
        end

        return v439
      end
    end

    local get28 = save:Get("_opt_SearchHistory", {})

    function v125.SaveSearchToHistory(p195)
      local gsub7 = p195:gsub("^%s+", ""):gsub("%s+$", "")

      if gsub7 == "" or #gsub7 < 2 then
        return
      end

      for m = #get28, 1, -1 do
        if get28[m] == gsub7 then
          table.remove(get28, m)
        end
      end

      table.insert(get28, 1, gsub7)

      if #get28 > 8 then
        table.remove(get28, 9)
      end

      save:Save("_opt_SearchHistory", get28)
    end

    function v125.NavigateToSearchEntry(p196)
      if not p196 then
        return
      end

      for index52, value67 in ipairs(v155) do
        if value67.scrollFrame == p196.scrollFrame then
          v125.ActivateScroll(
            value67.scrollFrame, value67.tabButton, value67.tabUnderline, true
          )

          break
        end
      end

      p196.elementFrame.Visible = true
      p196.sectionFrame.Visible = true
      p196.sectionScroll.Visible = true

      v125.RefreshSectionVisibility()

      task.defer(function()
        local elementFrame = p196.elementFrame
        local sectionScroll = p196.sectionScroll

        if not (elementFrame and elementFrame.Parent and sectionScroll and sectionScroll.Parent) then
          return
        end

        v4:Tween(sectionScroll, {
          CanvasPosition = Vector2.new(0, (math.max(0, elementFrame.AbsolutePosition.Y
                - sectionScroll.AbsolutePosition.Y
              + sectionScroll.CanvasPosition.Y
            - 40))),
        }, 0.28, Enum.EasingStyle.Quint)

        local v442 = create2("Frame", {
          BackgroundColor3 = ThemeColor("Accent") or Color3.fromRGB(180, 120, 255),
          BackgroundTransparency = 0.35,
          BorderSizePixel = 0,
          Size = UDim2.new(1, 0, 1, 0),
          ZIndex = 50,
          Children = { create2("UICorner", { CornerRadius = UDim.new(0, 6) }) },
        }, elementFrame)

        v4:Tween(v442, { BackgroundTransparency = 1 }, 0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, function()
          if v442 then
            v442:Destroy()
          end
        end)

        local uiStroke7 = elementFrame:FindFirstChildOfClass("UIStroke")
        local transparency

        if not uiStroke7 then
          uiStroke7 = create2("UIStroke", {
            Color = ThemeColor("Accent") or Color3.fromRGB(180, 120, 255),
            Transparency = 0.2,
            Thickness = 1.5,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
          }, elementFrame)

          task.delay(0.8, function()
            if uiStroke7 and uiStroke7.Parent then
              uiStroke7:Destroy()
            end
          end)
        else
          transparency = uiStroke7.Transparency
          uiStroke7.Transparency = 0.15

          task.delay(0.8, function()
            if uiStroke7 and uiStroke7.Parent then
              uiStroke7.Transparency = transparency
            end
          end)
        end
      end)
    end

    function v125.UpdateSearchTreeUI(p197, p198)
      for index53, value68 in ipairs(v434:GetChildren()) do
        if value68:IsA("GuiObject") then
          value68:Destroy()
        end
      end

      local count4 = 0
      local v443 = 0

      if p198 == "" or not p197 or #p197 == 0 then
        v434.Visible = false
        v434.Size = UDim2.new(1, -8, 0, 0)
        v434.CanvasSize = UDim2.new(0, 0, 0, 0)

        return 0
      else
        local v444 = {}

        for index54, value69 in ipairs(p197) do
          local tabTitle3 = value69.tabTitle or "Tab"
          v444[tabTitle3] = v444[tabTitle3] or {}
          local v445 = v444[tabTitle3]
          local menuTitle = value69.menuTitle or "Section"
          v445[menuTitle] = v444[tabTitle3][menuTitle] or {}
          table.insert(v444[tabTitle3][menuTitle], value69)
        end

        for key22, value70 in pairs(v444) do
          count4 = count4 + 1
          v443 = v443 + 16 + 2

          create2("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 16),
            Font = Enum.Font.GothamBold,
            Text = "" .. key22,
            TextColor3 = Color3.fromRGB(192, 132, 252),
            TextSize = 10,
            TextXAlignment = Enum.TextXAlignment.Left,
            LayoutOrder = count4,
            ZIndex = 10001,
          }, v434)

          for key23, value71 in pairs(value70) do
            count4 = count4 + 1
            v443 = v443 + 14 + 2

            create2("TextLabel", {
              BackgroundTransparency = 1,
              Size = UDim2.new(1, -8, 0, 14),
              Font = Enum.Font.GothamSemibold,
              Text = "  └ " .. key23,
              TextColor3 = Color3.fromRGB(160, 130, 200),
              TextSize = 9,
              TextXAlignment = Enum.TextXAlignment.Left,
              LayoutOrder = count4,
              ZIndex = 10001,
            }, v434)

            for index55, value72 in ipairs(value71) do
              local v446 = value72
              count4 = count4 + 1
              v443 = v443 + 20 + 2

              create2("TextButton", {
                BackgroundColor3 = Color3.fromRGB(22, 20, 28),
                BackgroundTransparency = 0.35,
                Size = UDim2.new(1, -12, 0, 20),
                Font = Enum.Font.Gotham,
                Text = "      • " .. (v446.title or ""),
                TextColor3 = Color3.fromRGB(210, 195, 230),
                TextSize = 9,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                LayoutOrder = count4,
                ZIndex = 10001,
                Children = { create2("UICorner", { CornerRadius = UDim.new(0, 4) }) },
              }, v434).MouseButton1Click:Connect(function()
                v125.NavigateToSearchEntry(v446)
                f25()
              end)
            end
          end
        end

        if count4 <= 0 or v443 <= 0 then
          v434.Visible = false
          v434.Size = UDim2.new(1, -8, 0, 0)
          v434.CanvasSize = UDim2.new(0, 0, 0, 0)
          v434.ScrollingEnabled = false

          return 0
        else
          local v447 = v443 > math.max(UnscaledLayout(v434.AbsoluteSize.Y), 1) + 1

          v434.CanvasSize = UDim2.new(0, 0, 0, v447 and v443 or 0)
          v434.ScrollingEnabled = v447
          v434.ElasticBehavior = Enum.ElasticBehavior.Never
          v434.Visible = true

          return v443
        end
      end
    end

    function v125.UpdateHistoryUI(p199)
      for index56, value73 in ipairs(v433:GetChildren()) do
        if value73:IsA("TextButton") or value73:IsA("TextLabel") then
          if value73.Name ~= "SearchTreeScroll" and value73 ~= v434 then
            value73:Destroy()
          end
        end
      end

      local v448

      if p199 then
        local offset3 = 0

        if v434.Visible then
          offset3 = v434.CanvasSize.Y.Offset
        end

        if offset3 <= 0 then
          f25()
          return
        end

        local v449 = math.min(offset3, 180)
        v434.Size = UDim2.new(1, -8, 0, v449)
        v448 = v449 + 12
      else
        v434.Visible = false
        v434.Size = UDim2.new(1, -8, 0, 0)

        if #get28 <= 0 then
          f25()
          return
        end

        create2("TextLabel", {
          Name = "HistoryHeader",
          BackgroundTransparency = 1,
          Size = UDim2.new(1, 0, 0, 14),
          Font = Enum.Font.GothamBold,
          Text = "Recent",
          TextColor3 = Color3.fromRGB(140, 110, 190),
          TextSize = 9,
          TextXAlignment = Enum.TextXAlignment.Left,
          LayoutOrder = 1,
          ZIndex = 10000,
        }, v433)

        for index57, value74 in ipairs(get28) do
          local v450 = value74

          create2("TextButton", {
            BackgroundColor3 = Color3.fromRGB(22, 20, 28),
            BackgroundTransparency = 0.5,
            Size = UDim2.new(1, 0, 0, 20),
            Font = Enum.Font.Gotham,
            Text = "  " .. v450,
            TextColor3 = Color3.fromRGB(180, 160, 200),
            TextSize = 10,
            TextXAlignment = Enum.TextXAlignment.Left,
            LayoutOrder = index57 + 1,
            ZIndex = 10000,
            Children = { create2("UICorner", { CornerRadius = UDim.new(0, 4) }) },
          }, v433).MouseButton1Click:Connect(function()
            v417.Text = v450
            DoSearch(v450)
            f25()
          end)
        end

        v448 = (#get28 + 1) * 22 + 12
      end

      if v448 <= 0 then
        f25()
        return
      end

      v433.Size = UDim2.new(0, 220, 0, v448)
      v433.Visible = true
    end

    local v451

    function DoSearch(p200)
      local gsub8 = p200:lower():gsub("^%s+", ""):gsub("%s+$", "")
      v418.Visible = gsub8 ~= ""

      if gsub8 == "" then
        v424 = false
        v425 = {}
        v419.Visible = false
        v125.UpdateSearchTreeUI({}, "")
        f25()

        for index58, value75 in ipairs(v423) do
          value75.elementFrame.Visible = true
          value75.sectionFrame.Visible = true
          value75.sectionScroll.Visible = true
          value75.sectionScroll.Size = UDim2.new(0, 240, 0, 260)
        end

        for index59, value76 in ipairs(v155) do
          value76.tabButton.Visible = true
        end

        if v451 then
          for index60, value77 in ipairs(v155) do
            if value77.scrollFrame == v451 then
              v125.ActivateScroll(
                value77.scrollFrame, value77.tabButton, value77.tabUnderline, true
              )

              break
            end
          end

          v451 = nil
        elseif #v155 > 0 then
          local v452 = v155[1]
          v125.ActivateScroll(v452.scrollFrame, v452.tabButton, v452.tabUnderline)
        end

        return
      else
        if not v424 then
          v424 = true
          v451 = v426
        end

        for index61, value78 in ipairs(v423) do
          value78.elementFrame.Visible = false
        end

        for index62, value79 in ipairs(v155) do
          value79.tabButton.Visible = false
          value79.scrollFrame.Visible = false
          value79.tabButton.TextColor3 = Color3.fromRGB(200, 200, 200)

          local tabTitle4 = value79.tabButton:FindFirstChild("TabTitle")

          if tabTitle4 then
            tabTitle4.TextColor3 = Color3.fromRGB(200, 200, 200)
          end

          value79.tabUnderline.Visible = false
        end

        local v453 = {}
        local v454 = {}
        local v455 = {}

        for index63, value80 in ipairs(v423) do
          local v456 = v125.ScoreSearchEntry(value80, gsub8)

          if v456 > 0 then
            table.insert(v454, { entry = value80, score = v456 })
          end
        end

        table.sort(v454, function(p201, p202) return p201.score > p202.score end)
        v425 = {}

        for index64, value81 in ipairs(v454) do
          local entry = value81.entry
          table.insert(v425, entry)
          entry.elementFrame.Visible = true

          if not v453[entry.scrollFrame] then
            v453[entry.scrollFrame] = true
            table.insert(v455, entry.scrollFrame)
          end

          for index65, value82 in ipairs(v155) do
            if value82.scrollFrame == entry.scrollFrame then
              value82.tabButton.Visible = true
              break
            end
          end
        end

        local v457 = #v425

        v419.Visible = v457 > 0
        v419.Text = tostring(v457)
        v419.Size = UDim2.new(0, math.max(22, #tostring(v457) * 8 + 10), 0, 14)

        if v125.UpdateSearchTreeUI(v425, gsub8) <= 0 then
          f25()
        else
          v125.UpdateHistoryUI(true)
        end

        if #v455 == 0 then
          return
        end

        v125.RefreshSectionVisibility()

        for index66, value83 in ipairs(v155) do
          if value83.scrollFrame == v455[1] then
            v125.ActivateScroll(
              value83.scrollFrame, value83.tabButton, value83.tabUnderline, true
            )

            break
          end
        end

        return
      end
    end

    local count5 = 0

    v417:GetPropertyChangedSignal("Text"):Connect(function()
      local text12 = v417.Text
      v418.Visible = text12 ~= ""
      count5 = count5 + 1
      local v458 = count5

      task.delay(0.08, function()
        if v458 ~= count5 then
          return
        end

        DoSearch(text12)

        if text12 == "" then
          f25()
        end
      end)
    end)

    v418.MouseButton1Click:Connect(function()
      v417.Text = ""
      DoSearch("")
      f25()
      v417:CaptureFocus()
    end)

    v417.Focused:Connect(function()
      v4:Tween(v156, { BackgroundTransparency = 0.2 }, 0.15)
      local gsub9 = v417.Text:gsub("^%s+", ""):gsub("%s+$", "")

      if gsub9 ~= "" and #v425 > 0 then
        v125.UpdateSearchTreeUI(v425, gsub9)
        v125.UpdateHistoryUI(true)
      elseif gsub9 == "" and #get28 > 0 then
        v125.UpdateHistoryUI(false)
      else
        f25()
      end
    end)

    v417.FocusLost:Connect(function(p203)
      v4:Tween(v156, { BackgroundTransparency = 0.4 }, 0.2)

      if p203 then
        v125.SaveSearchToHistory(v417.Text)
      end

      task.delay(0.25, function()
        if not v417:IsFocused() then
          f25()
        end
      end)
    end)

    v459 = {}
    local v460 = true

    function v459:AddTab(p204, p205, p206)
      local condition = p206
      local name7 = p204
      local icon = p205

      if type(name7) == "table" then
        local v461 = name7
        name7 = v461.Name or v461.Title or v461[1] or "Tab"
        icon = v461.Icon or v461[2] or icon
        condition = v461.Condition or condition
      end

      local v462, v463, tabTitle5, tabIcon3, v464, v465, v466, general, f26

      if not checkCondition(condition) then
        return v145
      else
        v462 = nil

        v463 = create2("TextButton", {
          BackgroundColor3 = Color3.fromRGB(20, 16, 28),
          BackgroundTransparency = 1,
          BorderSizePixel = 0,
          AutoButtonColor = false,
          Font = Enum.Font.FredokaOne,
          TextColor3 = Color3.fromRGB(145, 130, 175),
          TextSize = 14,
          TextXAlignment = Enum.TextXAlignment.Right,
          Text = "",
          ClipsDescendants = false,
          Children = {
            create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
            create2("ImageLabel", {
              Name = "TabIcon",
              BackgroundTransparency = 1,
              AnchorPoint = Vector2.new(0, 0.5),
              Size = UDim2.new(0, 16, 0, 16),
              Position = UDim2.new(0, 5, 0.5, 0),
              Image = ({
                ["cat-quantum"] = "rbxassetid://82115431450716",
                ["home-quantum"] = "rbxassetid://130439434919073",
                ["swords-quantum"] = "rbxassetid://88173691221304",
                ["rabbit-quantum"] = "rbxassetid://138575837887336",
                ["ship-quantum"] = "rbxassetid://115481449706054",
                ["visual-quantum"] = "rbxassetid://102173201308116",
                ["info-quantum"] = "rbxassetid://88050097561287",
                ["misc-quantum"] = "rbxassetid://137985950260873",
                ["cart-quantum"] = "rbxassetid://137995400175306",
                ["cherry-quantum"] = "rbxassetid://122029349593217",
                ["map-quantum"] = "rbxassetid://125480398387209",
                ["raid-quantum"] = "rbxassetid://104575804564229",
                ["user-quantum"] = "rbxassetid://83474083071373",
                ["settings-quantum"] = "rbxassetid://81151604784579",
                ["bio-quantum"] = "rbxassetid://132316362727024",
                ["craft-quantum"] = "rbxassetid://118197342073112",
              })[icon] or "",
              ImageColor3 = Color3.fromRGB(150, 135, 180),
              ScaleType = Enum.ScaleType.Fit,
            }),
            create2("TextLabel", {
              Name = "TabTitle",
              BackgroundTransparency = 1,
              Font = Enum.Font.FredokaOne,
              TextColor3 = Color3.fromRGB(145, 130, 175),
              TextSize = 14,
              TextXAlignment = Enum.TextXAlignment.Left,
              Text = name7,
              AnchorPoint = Vector2.new(0, 0.5),
              Position = UDim2.new(0, 24, 0.5, 0),
              Size = UDim2.new(0, 0, 1, 0),
            }),
          },
        }, nil)

        tabTitle5 = v463:FindFirstChild("TabTitle")
        tabIcon3 = v463:FindFirstChild("TabIcon")

        v463.MouseEnter:Connect(function()
          if v426 ~= v462 then
            if tabTitle5 then
              v4:Tween(
                tabTitle5, { TextColor3 = Color3.fromRGB(215, 200, 245) }, 0.12,
                Enum.EasingStyle.Quad, Enum.EasingDirection.Out
              )
            end

            if tabIcon3 then
              v4:Tween(
                tabIcon3, { ImageColor3 = Color3.fromRGB(205, 190, 235) }, 0.12,
                Enum.EasingStyle.Quad, Enum.EasingDirection.Out
              )
            end
          end
        end)

        v463.MouseLeave:Connect(function()
          if v426 ~= v462 then
            if tabTitle5 then
              v4:Tween(
                tabTitle5, { TextColor3 = Color3.fromRGB(145, 130, 175) }, 0.12,
                Enum.EasingStyle.Quad, Enum.EasingDirection.Out
              )
            end

            if tabIcon3 then
              v4:Tween(
                tabIcon3, { ImageColor3 = Color3.fromRGB(150, 135, 180) }, 0.12,
                Enum.EasingStyle.Quad, Enum.EasingDirection.Out
              )
            end
          end
        end)

        local function f27()
          local x8 = textService:GetTextSize(
            name7, 14, Enum.Font.FredokaOne, Vector2.new(4096, 24)
          ).X

          v463.Size = UDim2.new(0, 34 + x8, 0, 24)

          if tabTitle5 then
            tabTitle5.Size = UDim2.new(0, x8 + 4, 1, 0)
          end
        end

        RegisterLayoutRefresh(f27)
        f27()

        v464 = create2("Frame", {
          Name = "Tab_Underline",
          BackgroundColor3 = Color3.fromRGB(110, 55, 190),
          BorderSizePixel = 0,
          AnchorPoint = Vector2.new(0.5, 0),
          Size = UDim2.new(0.5, 0, 0, 3),
          Position = UDim2.new(0.5, 0, 1, 1),
          Visible = false,
          Children = {
            create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
            create2("UIGradient", {
              Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(160, 100, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(90, 40, 180)),
              }),
              Rotation = 0,
            }),
          },
        }, v463)

        v463.Parent = v420

        v462 = create2("ScrollingFrame", {
          Name = "ScrollingFrame",
          BackgroundTransparency = 1,
          BorderSizePixel = 0,
          Position = UDim2.new(0, 0, 0, 0),
          Size = UDim2.new(1, 0, 1, 0),
          CanvasSize = UDim2.new(0, 0, 0, 0),
          ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0),
          ScrollBarThickness = 0,
          ScrollBarImageTransparency = 1,
          ScrollingDirection = Enum.ScrollingDirection.X,
          ElasticBehavior = Enum.ElasticBehavior.Never,
          ScrollingEnabled = false,
          Visible = false,
          ClipsDescendants = true,
        }, v422)

        v465 = create2("UIListLayout", {
          Name = "Scrolling_Layout",
          FillDirection = Enum.FillDirection.Horizontal,
          SortOrder = Enum.SortOrder.LayoutOrder,
          Padding = UDim.new(0, 19),
        }, v462)

        local function f28()
          DebouncedFitScrollCanvas(v462, v465, "X", 4)
        end

        RegisterLayoutRefresh(function() FitScrollCanvas(v462, v465, "X", 4) end)
        v465:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(f28)

        v462:GetPropertyChangedSignal("AbsoluteSize"):Connect(f28)
        v462.ChildAdded:Connect(f28)
        v462.ChildRemoved:Connect(f28)

        table.insert(v155, { tabButton = v463, tabUnderline = v464, scrollFrame = v462 })

        if v460 then
          v460 = false
          v125.ActivateScroll(v462, v463, v464, true)
        end

        v463.MouseButton1Click:Connect(function()
          if v424 then
            v125.ActivateScroll(v462, v463, v464)
            v125.RefreshSectionVisibility()
          else
            if v417.Text ~= "" then
              v417.Text = ""
            end

            v125.ActivateScroll(v462, v463, v464)
          end
        end)

        v466 = {}

        function v466:addSection(p207)
          local v467

          if not checkCondition(p207) then
            return v145
          else
            v467 = create2("ScrollingFrame", {
              Name = "SectionScroll",
              BackgroundTransparency = 1,
              BorderSizePixel = 0,
              Size = UDim2.new(0, 240, 0, 260),
              ScrollBarThickness = 0,
              ScrollBarImageTransparency = 1,
              CanvasSize = UDim2.new(0, 0, 0, 0),
              Active = true,
              ClipsDescendants = true,
              ScrollingDirection = Enum.ScrollingDirection.Y,
              AutomaticCanvasSize = Enum.AutomaticSize.Y,
              ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
              ScrollingEnabled = true,
              Children = { create2("UICorner", { CornerRadius = UDim.new(1, 0) }) },
            }, v462)

            local udim14 = UDim.new(0, 7)

            local v468 = create2("UIListLayout", {
              HorizontalAlignment = Enum.HorizontalAlignment.Center,
              SortOrder = Enum.SortOrder.LayoutOrder,
              Padding = udim14,
            }, v467)

            local function f29()
              DebouncedFitScrollCanvas(v467, v468, "Y", 4)
            end

            RegisterLayoutRefresh(function() FitScrollCanvas(v467, v468, "Y", 4) end)
            v468:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(f29)

            v467:GetPropertyChangedSignal("AbsoluteSize"):Connect(f29)
            v467.ChildAdded:Connect(f29)
            v467.ChildRemoved:Connect(f29)

            local v469 = {}

            function v469:addMenu(p208, p209)
              local v470, v471, v472, f30, v473

              if not checkCondition(p209) then
                return v145
              else
                v470 = create2("Frame", {
                  Name = "Section",
                  BackgroundTransparency = 1,
                  BorderSizePixel = 0,
                  Size = UDim2.new(0.48, 0, 0, 20),
                  ClipsDescendants = false,
                }, v467)

                v471 = create2("Frame", {
                  Name = "InnerSection",
                  BackgroundColor3 = Color3.fromRGB(25, 25, 25),
                  BackgroundTransparency = 0.3,
                  BorderSizePixel = 0,
                  Position = UDim2.new(0, 5, 0, 0),
                  Size = UDim2.new(1, -5, 0, 25),
                  Children = { create2("UICorner", { CornerRadius = UDim.new(0, 6) }) },
                }, v470)

                v472 = create2("UIListLayout", {
                  HorizontalAlignment = Enum.HorizontalAlignment.Center,
                  SortOrder = Enum.SortOrder.LayoutOrder,
                  Padding = UDim.new(0, 3),
                }, v471)

                local v474 = create2("Frame", {
                  BackgroundTransparency = 1,
                  Size = UDim2.new(1, 0, 0, 22),
                  Children = {
                    create2("TextLabel", {
                      BackgroundTransparency = 1,
                      BorderSizePixel = 0,
                      Size = UDim2.new(0.6, 0, 1, 0),
                      Position = UDim2.new(0.2, 0, 0, 0),
                      Font = Enum.Font.FredokaOne,
                      Text = p208,
                      TextColor3 = Color3.fromRGB(255, 255, 255),
                      TextSize = 15,
                      TextTruncate = Enum.TextTruncate.AtEnd,
                      TextXAlignment = Enum.TextXAlignment.Center,
                      ZIndex = 3,
                    }),
                  },
                }, v471)

                local v475 = create2("UIGradient", { Color = ThemeColor("Lit"), Rotation = 60 })
                local v476 = create2("UIGradient", { Color = ThemeColor("Lit"), Rotation = 60 })

                RegisterLitGradient(v475)
                RegisterLitGradient(v476)

                local v477 = create2("Frame", {
                  BackgroundColor3 = ThemeColor("Accent") or Color3.fromRGB(150, 100, 255),
                  BorderSizePixel = 0,
                  Size = UDim2.new(0.2, 0, 0, 10),
                  Position = UDim2.new(0, 0, 0.5, -1),
                  ZIndex = 2,
                  Children = { create2("UICorner", { CornerRadius = UDim.new(0.5) }), v475 },
                }, v474)

                local v478 = create2("Frame", {
                  BackgroundColor3 = ThemeColor("Accent") or Color3.fromRGB(150, 100, 255),
                  BorderSizePixel = 0,
                  Size = UDim2.new(0.2, 0, 0, 10),
                  Position = UDim2.new(0.8, 0, 0.5, -1),
                  ZIndex = 2,
                  Children = { create2("UICorner", { CornerRadius = UDim.new(0.5) }), v476 },
                }, v474)

                RegisterThemeElement(v477, "BackgroundColor3", "Accent")
                RegisterThemeElement(v478, "BackgroundColor3", "Accent")

                local function f31()
                  local v479 = math.max(UnscaledLayout(v472.AbsoluteContentSize.Y) + 4, 22)
                  v470.Size = UDim2.new(1, 0, 0, v479)
                  v471.Size = UDim2.new(1, -10, 0, v479)
                end

                RegisterLayoutRefresh(f31)
                v472:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(f31)
                f31()

                function f30(p210, p211)
                  p210:SetAttribute("STX_SearchElement", true)

                  local v480 = {
                    tabButton = v463,
                    scrollFrame = v462,
                    sectionScroll = v467,
                    sectionFrame = v470,
                    elementFrame = p210,
                    tabTitle = name7,
                    menuTitle = p208,
                    title = p211 or "",
                    favKey = (name7 or "") .. "|" .. (p208 or "") .. "|" .. (p211 or ""),
                  }

                  table.insert(v423, v480)
                  v154.Entries[v480.favKey] = v480

                  local function f32()
                    for index67, value84 in ipairs(v154.List) do
                      if value84 == v480.favKey then
                        return true
                      end
                    end

                    return false
                  end

                  local function f33()
                    local list = v154.List
                    local v481

                    for index68, value85 in ipairs(list) do
                      if value85 == v480.favKey then
                        v481 = index68
                        break
                      end
                    end

                    if v481 then
                      table.remove(list, v481)

                      v3.Notification:Notify({
                        Title = "Favorites",
                        Description = "Removed " .. (v480.title or ""),
                      }, { Time = 2 })
                    else
                      table.insert(list, v480.favKey)

                      v3.Notification:Notify({
                        Title = "Favorites",
                        Description = "Pinned " .. (v480.title or ""),
                      }, { Time = 2 })
                    end

                    save:Save("_favorites", list)

                    if v154.Refresh then
                      v154.Refresh()
                    end

                    local v482 = create2("Frame", {
                      BackgroundColor3 = Color3.fromRGB(255, 200, 80),
                      BackgroundTransparency = 0.4,
                      Size = UDim2.new(1, 0, 1, 0),
                      ZIndex = 40,
                      Children = { create2("UICorner", { CornerRadius = UDim.new(0, 6) }) },
                    }, p210)

                    v4:Tween(v482, { BackgroundTransparency = 1 }, 0.4, Enum.EasingStyle.Quad, nil, function()
                      if v482 then
                        v482:Destroy()
                      end
                    end)
                  end

                  local function f34()
                    local favStar = p210:FindFirstChild("_FavStar")

                    if favStar then
                      favStar:Destroy()
                    end

                    local v483 = f32()

                    local v484 = create2("TextButton", {
                      Name = "_FavStar",
                      AnchorPoint = Vector2.new(1, 0.5),
                      BackgroundTransparency = 1,
                      BorderSizePixel = 0,
                      Position = UDim2.new(1, -6, 0.5, 0),
                      Size = UDim2.new(0, 22, 0, 22),
                      Font = Enum.Font.GothamBold,
                      Text = v483 and "★" or "☆",
                      TextColor3 = v483 and Color3.fromRGB(255, 210, 90)
                        or Color3.fromRGB(210, 180, 255),
                      TextSize = 16,
                      ZIndex = 60,
                      AutoButtonColor = false,
                    }, p210)

                    v484.MouseButton1Click:Connect(function()
                      f33()

                      if v484 and v484.Parent then
                        v484:Destroy()
                      end
                    end)

                    task.delay(3.5, function()
                      if v484 and v484.Parent then
                        v484:Destroy()
                      end
                    end)
                  end

                  local v485 = 0
                  local zero = Vector2.zero

                  p210.InputBegan:Connect(function(input11)
                    if input11.UserInputType == Enum.UserInputType.MouseButton2 then
                      f34()
                      return
                    end

                    if input11.UserInputType == Enum.UserInputType.Touch then
                      local v486 = os.clock()
                      local vector5 = Vector2.new(input11.Position.X, input11.Position.Y)

                      if v486 - v485 <= 0.35 and (vector5 - zero).Magnitude < 40 then
                        v485 = 0
                        f33()
                      else
                        v485 = v486
                        zero = vector5
                      end
                    end
                  end)
                end

                v473 = {}

                function v473:addButton(p212, p213, p214, p215, p216)
                  local v487 = p215
                  local v488 = p214
                  local name8 = p212

                  if type(name8) == "table" then
                    local v489 = name8
                    name8 = v489.Name or v489.Title or v489.Text or "Button"
                    local locked = v489.Locked or v488
                    local condition2 = v489.Condition
                    v488 = locked
                    v487 = condition2 or v487
                  end

                  if not checkCondition(v487) then
                    return v145
                  end

                  local v490 = create2("TextButton", {
                    BackgroundColor3 = ThemeColor("Primary"),
                    BackgroundTransparency = 0.4,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, -25, 0, 32),
                    AutoButtonColor = false,
                    Text = "",
                    ClipsDescendants = true,
                    Children = {
                      create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
                      create2("TextLabel", {
                        Name = "ButtonLabel",
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 12, 0, 0),
                        Size = UDim2.new(1, -36, 1, 0),
                        Font = Enum.Font.GothamBold,
                        Text = name8,
                        TextColor3 = Color3.fromRGB(210, 210, 220),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextWrapped = false,
                        TextScaled = true,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        ZIndex = 3,
                        Children = { MakeTextConstraint(15, 8) },
                      }),
                      create2("TextLabel", {
                        Name = "Arrow",
                        BackgroundTransparency = 1,
                        AnchorPoint = Vector2.new(1, 0.5),
                        Position = UDim2.new(1, -12, 0.5, 0),
                        Size = UDim2.new(0, 14, 0, 14),
                        Font = Enum.Font.GothamBold,
                        Text = "›",
                        TextColor3 = Color3.fromRGB(192, 132, 252),
                        TextScaled = true,
                        ZIndex = 3,
                      }),
                    },
                  }, v471)

                  f30(v490, name8)
                  local arrow = v490:FindFirstChild("Arrow")
                  local buttonLabel = v490:FindFirstChild("ButtonLabel")
                  RegisterTranslatable(buttonLabel, name8)

                  v490.MouseEnter:Connect(function()
                    v4:Tween(
                      v490, { BackgroundTransparency = 0.24 }, 0.16, Enum.EasingStyle.Quart,
                      Enum.EasingDirection.Out
                    )

                    v4:Tween(
                      buttonLabel, { TextColor3 = Color3.fromRGB(242, 240, 252) }, 0.16,
                      Enum.EasingStyle.Quart, Enum.EasingDirection.Out
                    )

                    v4:Tween(arrow, {
                      Position = UDim2.new(1, -8, 0.5, 0),
                      TextColor3 = Color3.fromRGB(225, 195, 255),
                    }, 0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                  end)

                  v490.MouseLeave:Connect(function()
                    v4:Tween(
                      v490, { BackgroundTransparency = 0.4 }, 0.22, Enum.EasingStyle.Quart,
                      Enum.EasingDirection.Out
                    )

                    v4:Tween(
                      buttonLabel, { TextColor3 = Color3.fromRGB(210, 210, 220) }, 0.22,
                      Enum.EasingStyle.Quart, Enum.EasingDirection.Out
                    )

                    v4:Tween(arrow, {
                      Position = UDim2.new(1, -12, 0.5, 0),
                      TextColor3 = Color3.fromRGB(192, 132, 252),
                    }, 0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
                  end)

                  v490.MouseButton1Click:Connect(function()
                    CircleClick(v490, getMouse.X, getMouse.Y)

                    v4:Tween(arrow, { Position = UDim2.new(1, -5, 0.5, 0) }, 0.1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, function()
                      v4:Tween(
                        arrow, { Position = UDim2.new(1, -8, 0.5, 0) }, 0.22,
                        Enum.EasingStyle.Back, Enum.EasingDirection.Out
                      )
                    end)
                  end)

                  RegisterKeyLocked(v490, v488)
                end

                function v473:addToggle(p217, p218, p219, p220, p221, p222, p223, p224, p225)
                  local description2 = p221
                  local condition3 = p223
                  local subToggles = p224
                  local name9 = p217
                  local default = p218
                  local callback = p219
                  local locked2 = p220
                  local flag = p222

                  if type(name9) == "table" then
                    local v491 = name9
                    name9 = v491.Name or v491.Title or v491.Text or "Toggle"

                    default = v491.Default ~= nil and v491.Default
                      or v491.Value ~= nil and v491.Value or default

                    callback = v491.Callback or v491.Function or callback
                    locked2 = v491.Locked or locked2
                    description2 = v491.Description or v491.Desc or description2
                    flag = v491.Flag or v491.SaveKey or v491.savekey or flag
                    condition3 = v491.Condition or condition3
                    subToggles = v491.SubToggles or v491.subtoggles or subToggles
                  end

                  local v492, f35, v493, v494, v495, v496, v497, v498, f36

                  if not checkCondition(condition3) then
                    return v145
                  else
                    callback = callback or function() end
                    default = default or false

                    if flag then
                      save:RegisterKey(flag)
                    end

                    if flag then
                      if (not locked2 or v125.HasKeyAccess()) and not IsFullLocked() then
                        local get29 = save:Get(flag, nil)

                        if get29 ~= nil then
                          default = get29
                        end
                      end
                    end

                    local text13, v499 = util.DescMetrics(
                      description2, Enum.Font.Gotham, 11, 150
                    )

                    local v500 = v499 > 0 and 28 + v499 or 32

                    v493 = create2("TextButton", {
                      BackgroundColor3 = ThemeColor("Primary"),
                      BackgroundTransparency = 0.4,
                      Size = UDim2.new(1, -25, 0, v500),
                      Position = UDim2.new(0, 0, 0, 0),
                      BorderSizePixel = 0,
                      AutoButtonColor = false,
                      Text = "",
                      ClipsDescendants = true,
                      Children = { create2("UICorner", { CornerRadius = UDim.new(0, 6) }) },
                    }, v471)

                    f30(v493, name9)

                    v494 = create2("Frame", {
                      BackgroundColor3 = Color3.fromRGB(15, 15, 15),
                      Position = UDim2.new(1, -50, 0.5, -9),
                      Size = UDim2.new(0, 36, 0, 18),
                      BorderSizePixel = 0,
                      Children = {
                        create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
                        create2("UIStroke", {
                          Color = Color3.fromRGB(100, 100, 100),
                          Transparency = 0.8,
                          Thickness = 2,
                          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        }),
                      },
                    }, v493)

                    v495 = create2("ImageLabel", {
                      AnchorPoint = Vector2.new(0, 0.5),
                      Size = UDim2.fromOffset(14, 14),
                      Position = default and UDim2.new(0, 19, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
                      Image = "http://www.roblox.com/asset/?id=12266946128",
                      ImageTransparency = default and 0 or 0.5,
                      BackgroundTransparency = 1,
                      ImageColor3 = Color3.fromRGB(255, 255, 255),
                    }, v494)

                    v496 = create2(
                      "UIGradient", { Color = ThemeColor("Lit"), Rotation = 90 }, v495
                    )

                    v496.Enabled = default

                    RegisterLitGradient(v496)

                    v492 = create2("TextLabel", {
                      BackgroundTransparency = 1,
                      Position = UDim2.new(0, 10, 0, 4),
                      Size = UDim2.new(1, -66, 0, 20),
                      Font = Enum.Font.GothamBold,
                      Text = name9,
                      TextColor3 = default and Color3.fromRGB(220, 220, 220)
                        or Color3.fromRGB(180, 180, 180),
                      TextXAlignment = Enum.TextXAlignment.Left,
                      TextWrapped = false,
                      TextScaled = true,
                      TextTruncate = Enum.TextTruncate.AtEnd,
                      Children = { MakeTextConstraint(14, 8) },
                    }, v493)

                    RegisterTranslatable(v492, name9)

                    if v499 > 0 then
                      RegisterTranslatable(create2("TextLabel", {
                        Name = "DescLabel",
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 10, 0, 22),
                        Size = UDim2.new(1, -60, 0, v499),
                        Font = Enum.Font.Gotham,
                        Text = text13,
                        TextColor3 = Color3.fromRGB(130, 130, 145),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Top,
                        TextWrapped = true,
                        TextSize = 11,
                        ZIndex = 2,
                      }, v493), description2)
                    end

                    v497 = locked2 and not v125.HasKeyAccess() and false or default
                    v498 = {}

                    function f35()
                      v4:Tween(v495, {
                        Position = v497 and UDim2.new(0, 19, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
                        ImageTransparency = v497 and 0 or 0.5,
                        ImageColor3 = Color3.fromRGB(255, 255, 255),
                      }, 0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

                      v496.Enabled = v497

                      v4:Tween(v494, {
                        BackgroundColor3 = v497 and Color3.fromRGB(25, 18, 40)
                          or Color3.fromRGB(15, 15, 15),
                      }, 0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

                      v4:Tween(v492, {
                        TextColor3 = v497 and Color3.fromRGB(235, 235, 245)
                          or Color3.fromRGB(140, 140, 150),
                      }, 0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

                      if flag and (not locked2 or v125.HasKeyAccess()) then
                        save:ElementSave(flag, v497)
                      end

                      pcall(callback, v497)
                      f36()
                    end

                    function f36()
                      for index69, value86 in ipairs(v498) do
                        if value86.Optional then
                          value86.Frame.Visible = v497
                        end

                        if value86.SetInteractable then
                          value86.SetInteractable(v497)
                        end
                      end
                    end

                    v493.MouseEnter:Connect(function()
                      v4:Tween(
                        v493, { BackgroundTransparency = 0.26 }, 0.16, Enum.EasingStyle.Quart,
                        Enum.EasingDirection.Out
                      )
                    end)

                    v493.MouseLeave:Connect(function()
                      v4:Tween(
                        v493, { BackgroundTransparency = 0.4 }, 0.22, Enum.EasingStyle.Quart,
                        Enum.EasingDirection.Out
                      )
                    end)

                    if flag then
                      save:RegisterControl(flag, {
                        Type = "Toggle",
                        Default = default,
                        Set = function(p226, p227)
                          v497 = p226 == true

                          v4:Tween(v495, {
                            Position = v497 and UDim2.new(0, 19, 0.5, 0)
                              or UDim2.new(0, 2, 0.5, 0),
                            ImageTransparency = v497 and 0 or 0.5,
                            ImageColor3 = Color3.fromRGB(255, 255, 255),
                          }, 0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

                          v496.Enabled = v497

                          v4:Tween(v494, {
                            BackgroundColor3 = v497 and Color3.fromRGB(25, 18, 40)
                              or Color3.fromRGB(15, 15, 15),
                          }, 0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

                          v4:Tween(v492, {
                            TextColor3 = v497 and Color3.fromRGB(235, 235, 245)
                              or Color3.fromRGB(140, 140, 150),
                          }, 0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

                          f36()

                          if p227 ~= false then
                            pcall(callback, v497)
                          end
                        end,
                        Get = function() return v497 end,
                      })
                    end

                    f35()

                    v493.Activated:Connect(function()
                      CircleClick(v493, getMouse.X, getMouse.Y)
                      v497 = not v497
                      f35()
                    end)

                    if locked2 and flag then
                      table.insert(v136, {
                        saveKey = flag,
                        UpdateFn = function()
                          if v125.HasKeyAccess() then
                            local get30 = save:Get(flag, nil)
                            v497 = get30 ~= nil and get30 or default
                            f35()
                          end
                        end,
                      })
                    end

                    RegisterKeyLocked(v493, locked2)

                    if type(subToggles) == "table" then
                      local v501 = flag

                      local gsub10 = v501
                      gsub10 = v501 or name9:lower():gsub("%s+", "")

                      for index70, value87 in ipairs(subToggles) do
                        local title2 = value87.Title or value87[1] or "Sub Toggle"
                        local default2 = value87.Default or value87[2] or false
                        local callback2 = value87.Callback or value87[3] or function() end

                        local saveKey = value87.SaveKey or value87.savekey
                          or gsub10 .. "_sub" .. index70

                        local v502 = value87.Optional == true
                        save:RegisterKey(saveKey)

                        if (not locked2 or v125.HasKeyAccess()) and not IsFullLocked() then
                          local get31 = save:Get(saveKey, nil)

                          if get31 ~= nil then
                            default2 = get31
                          end
                        end

                        local v503 = not v502

                        local v504 = create2("TextButton", {
                          BackgroundColor3 = ThemeColor("Primary"),
                          BackgroundTransparency = 0.48,
                          Size = UDim2.new(1, -38, 0, 28),
                          BorderSizePixel = 0,
                          AutoButtonColor = false,
                          Text = "",
                          Active = v497,
                          Visible = v503 or v497,
                          ClipsDescendants = true,
                          Children = { create2("UICorner", { CornerRadius = UDim.new(0, 6) }) },
                        }, v471)

                        f30(v504, title2 .. " (" .. name9 .. ")")

                        local v505 = create2("Frame", {
                          BackgroundColor3 = Color3.fromRGB(12, 12, 12),
                          Position = UDim2.new(1, -40, 0.5, -8),
                          Size = UDim2.new(0, 30, 0, 16),
                          BorderSizePixel = 0,
                          Children = {
                            create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
                            create2("UIStroke", {
                              Color = Color3.fromRGB(100, 100, 100),
                              Transparency = 0.8,
                              Thickness = 2,
                              ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                            }),
                          },
                        }, v504)

                        local uiStroke8 = v505.UIStroke

                        local v506 = create2("ImageLabel", {
                          AnchorPoint = Vector2.new(0, 0.5),
                          Size = UDim2.fromOffset(12, 12),
                          Position = default2 and UDim2.new(0, 16, 0.5, 0)
                            or UDim2.new(0, 2, 0.5, 0),
                          Image = "http://www.roblox.com/asset/?id=12266946128",
                          ImageTransparency = default2 and 0 or 0.5,
                          BackgroundTransparency = 1,
                          ImageColor3 = Color3.fromRGB(255, 255, 255),
                        }, v505)

                        local v507 = create2(
                          "UIGradient", { Color = ThemeColor("Lit"), Rotation = 90 }, v506
                        )

                        v507.Enabled = default2

                        RegisterLitGradient(v507)

                        local v508 = create2("TextLabel", {
                          BackgroundTransparency = 1,
                          Position = UDim2.new(0, 12, 0, 0),
                          Size = UDim2.new(1, -54, 1, 0),
                          Font = Enum.Font.GothamBold,
                          Text = title2,
                          TextColor3 = default2 and Color3.fromRGB(205, 205, 210)
                            or Color3.fromRGB(145, 145, 150),
                          TextXAlignment = Enum.TextXAlignment.Left,
                          TextWrapped = false,
                          TextScaled = true,
                          TextTruncate = Enum.TextTruncate.AtEnd,
                          Children = { MakeTextConstraint(13, 8) },
                        }, v504)

                        RegisterTranslatable(v508, title2)
                        local v509 = default2

                        local function f37()
                          v4:Tween(v506, {
                            Position = v509 and UDim2.new(0, 16, 0.5, 0)
                              or UDim2.new(0, 2, 0.5, 0),
                            ImageTransparency = v509 and 0 or 0.5,
                          }, 0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

                          v507.Enabled = v509

                          v4:Tween(v508, {
                            TextColor3 = v509 and Color3.fromRGB(205, 205, 210)
                              or Color3.fromRGB(145, 145, 150),
                          }, 0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

                          v4:Tween(
                            v504, { BackgroundTransparency = v509 and 0.35 or 0.48 }, 0.3,
                            Enum.EasingStyle.Sine, Enum.EasingDirection.Out
                          )

                          if not locked2 or v125.HasKeyAccess() then
                            save:ElementSave(saveKey, v509)
                          end

                          callback2(v509)
                        end

                        if saveKey then
                          save:RegisterControl(saveKey, {
                            Type = "SubToggle",
                            Default = value87.Default or value87[2] or false,
                            Set = function(p228, p229)
                              v509 = p228 == true

                              v4:Tween(v506, {
                                Position = v509 and UDim2.new(0, 16, 0.5, 0)
                                  or UDim2.new(0, 2, 0.5, 0),
                                ImageTransparency = v509 and 0 or 0.5,
                              }, 0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

                              v507.Enabled = v509

                              v4:Tween(v508, {
                                TextColor3 = v509 and Color3.fromRGB(205, 205, 210)
                                  or Color3.fromRGB(145, 145, 150),
                              }, 0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

                              v4:Tween(
                                v504, { BackgroundTransparency = v509 and 0.35 or 0.48 }, 0.3,
                                Enum.EasingStyle.Sine, Enum.EasingDirection.Out
                              )

                              if p229 ~= false then
                                pcall(callback2, v509)
                              end
                            end,
                            Get = function() return v509 end,
                          })
                        end

                        local function f38(p230)
                          v504.Active = p230

                          v4:Tween(v504, {
                            BackgroundTransparency = p230 and (v509 and 0.35 or 0.48) or 0.75,
                          }, 0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

                          v4:Tween(v508, {
                            TextTransparency = p230 and 0 or 0.6,
                            TextColor3 = p230
                                and (v509 and Color3.fromRGB(205, 205, 210)
                                  or Color3.fromRGB(145, 145, 150))
                              or Color3.fromRGB(100, 100, 105),
                          }, 0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

                          v4:Tween(
                            v505, { BackgroundTransparency = p230 and 0 or 0.65 }, 0.3,
                            Enum.EasingStyle.Sine, Enum.EasingDirection.Out
                          )

                          v4:Tween(
                            v506, { ImageTransparency = p230 and (v509 and 0 or 0.5) or 0.75 },
                            0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out
                          )

                          v4:Tween(
                            uiStroke8, { Transparency = p230 and 0.8 or 0.9 }, 0.3,
                            Enum.EasingStyle.Sine, Enum.EasingDirection.Out
                          )
                        end

                        v504.Activated:Connect(function()
                          if not v497 then
                            return
                          end

                          CircleClick(v504, getMouse.X, getMouse.Y)
                          v509 = not v509
                          f37()
                        end)

                        f37()
                        f38(v497)

                        table.insert(v498, {
                          Frame = v504,
                          Optional = v502,
                          SetInteractable = f38,
                        })
                      end
                    end

                    return {
                      Update = function(p231)
                        v497 = p231
                        f35()
                      end,
                      Get = function() return v497 end,
                      Frame = v493,
                    }
                  end
                end

                function v473:addSlider(p232, p233, p234, p235, p236, p237, p238, p239, p240, p241)
                  local min = p233
                  local max = p234
                  local name10 = p232
                  local default3 = p235
                  local condition4 = p240
                  local callback3 = p236
                  local locked3 = p237
                  local step = p238
                  local flag2 = p239

                  if type(name10) == "table" then
                    local v510 = name10
                    name10 = v510.Name or v510.Title or v510.Text or "Slider"
                    min = v510.Min or v510.Minimum or min
                    max = v510.Max or v510.Maximum or max

                    default3 = v510.Default ~= nil and v510.Default
                      or v510.Value ~= nil and v510.Value or default3

                    callback3 = v510.Callback or v510.Function or callback3
                    locked3 = v510.Locked or locked3
                    step = v510.Step or v510.Increment or v510.Precise or step
                    flag2 = v510.Flag or v510.SaveKey or v510.savekey or flag2
                    condition4 = v510.Condition or condition4
                  end

                  local f39, v511, f40, v512, v513, v514, v515, v516, v517, v518, f41, v519, f42

                  if not checkCondition(condition4) then
                    return v145
                  else
                    callback3 = callback3 or function() end
                    min = min or 0
                    max = max or 100
                    step = step or 1

                    if flag2 then
                      save:RegisterKey(flag2)
                    end

                    if flag2 then
                      if not locked3 or v125.HasKeyAccess() then
                        local get32 = save:Get(flag2, nil)

                        if get32 ~= nil then
                          default3 = get32
                        end
                      end
                    end

                    default3 = math.clamp(default3 or min, min, max)
                    local v520 = select(2, tostring(step):find("%."))
                    local v521 = v520

                    if v520 then
                      local v522 = tostring(step)
                      local v523 = tostring(step)
                      v521 = #v522 - v523:find("%.")
                    end

                    v511 = "%." .. (v521 or 0) .. "f"

                    function f40(p242)
                      return math.floor(p242 / step + 0.5) * step
                    end

                    v512 = create2("Frame", {
                      BackgroundColor3 = ThemeColor("Primary"),
                      BackgroundTransparency = 0.4,
                      Size = UDim2.new(1, -25, 0, 54),
                      Position = UDim2.new(0, 0, 0, 0),
                      BorderSizePixel = 0,
                      ClipsDescendants = true,
                      Children = { create2("UICorner", { CornerRadius = UDim.new(0, 6) }) },
                    }, v471)

                    v513 = create2("UIStroke", {
                      Color = Color3.fromRGB(192, 132, 252),
                      Transparency = 1,
                      Thickness = 1,
                      ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    }, v512)

                    RegisterTranslatable(create2("TextLabel", {
                      BackgroundTransparency = 1,
                      Size = UDim2.new(1, -70, 0, 18),
                      Position = UDim2.new(0, 12, 0, 8),
                      Font = Enum.Font.GothamBold,
                      Text = name10,
                      TextSize = 13,
                      TextColor3 = Color3.fromRGB(220, 220, 230),
                      TextXAlignment = Enum.TextXAlignment.Left,
                      TextWrapped = false,
                      TextScaled = true,
                      TextTruncate = Enum.TextTruncate.AtEnd,
                      ZIndex = 3,
                      Children = { MakeTextConstraint(15, 8) },
                    }, v512), name10)

                    f30(v512, name10)

                    v514 = create2("TextBox", {
                      BackgroundColor3 = Color3.fromRGB(12, 12, 18),
                      BackgroundTransparency = 0.2,
                      Position = UDim2.new(1, -56, 0, 6),
                      Size = UDim2.new(0, 46, 0, 20),
                      Font = Enum.Font.GothamBold,
                      Text = string.format(v511, default3),
                      TextSize = 12,
                      TextColor3 = Color3.fromRGB(192, 132, 252),
                      TextXAlignment = Enum.TextXAlignment.Center,
                      TextTruncate = Enum.TextTruncate.AtEnd,
                      ClipsDescendants = true,
                      ClearTextOnFocus = false,
                      ZIndex = 3,
                      Children = {
                        create2("UICorner", { CornerRadius = UDim.new(0, 5) }),
                        create2("UIStroke", {
                          Color = Color3.fromRGB(192, 132, 252),
                          Transparency = 0.72,
                          Thickness = 1,
                          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        }),
                      },
                    }, v512)

                    v515 = create2("Frame", {
                      BackgroundColor3 = Color3.fromRGB(10, 10, 16),
                      BackgroundTransparency = 0.1,
                      Position = UDim2.new(0, 12, 0, 34),
                      Size = UDim2.new(1, -24, 0, 10),
                      ZIndex = 2,
                      Children = {
                        create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
                        create2("UIStroke", {
                          Color = Color3.fromRGB(192, 132, 252),
                          Transparency = 0.82,
                          Thickness = 1,
                          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        }),
                      },
                    }, v512)

                    local v524 = create2("UIGradient", {
                      Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(139, 92, 246)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(216, 180, 254)),
                      }),
                      Rotation = 0,
                    })

                    RegisterButtonGradient(v524)

                    v516 = create2("Frame", {
                      BackgroundTransparency = 0,
                      Size = UDim2.new((default3 - min) / (max - min), 0, 1, 0),
                      ZIndex = 3,
                      Children = {
                        create2("UICorner", { CornerRadius = UDim.new(1, 0) }), v524,
                      },
                    }, v515)

                    v517 = create2("Frame", {
                      Name = "Thumb",
                      BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                      AnchorPoint = Vector2.new(0.5, 0.5),
                      Position = UDim2.new((default3 - min) / (max - min), 0, 0.5, 0),
                      Size = UDim2.new(0, 13, 0, 13),
                      ZIndex = 5,
                      Children = {
                        create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
                        create2("UIStroke", {
                          Color = Color3.fromRGB(192, 132, 252),
                          Transparency = 0.3,
                          Thickness = 1.5,
                          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        }),
                        create2("Frame", {
                          BackgroundColor3 = Color3.fromRGB(192, 132, 252),
                          AnchorPoint = Vector2.new(0.5, 0.5),
                          Position = UDim2.new(0.5, 0, 0.5, 0),
                          Size = UDim2.new(0, 5, 0, 5),
                          ZIndex = 6,
                          Children = { create2("UICorner", { CornerRadius = UDim.new(1, 0) }) },
                        }),
                      },
                    }, v515)

                    function f39(p243, p244)
                      local v525 = (p243 - min) / (max - min)

                      if p244 then
                        v516:TweenSize(
                          UDim2.new(v525, 0, 1, 0), Enum.EasingDirection.Out,
                          Enum.EasingStyle.Quint, 0.15, true
                        )

                        v4:Tween(
                          v517, { Position = UDim2.new(v525, 0, 0.5, 0) }, 0.15,
                          Enum.EasingStyle.Quint, Enum.EasingDirection.Out
                        )
                      else
                        v516.Size = UDim2.new(v525, 0, 1, 0)
                        v517.Position = UDim2.new(v525, 0, 0.5, 0)
                      end

                      v514.Text = string.format(v511, p243)

                      if flag2 and (not locked3 or v125.HasKeyAccess()) then
                        save:ElementSave(flag2, p243)
                      end

                      callback3(p243)
                    end

                    v518 = false

                    function f41(p245)
                      f39(f40(min + (max - min) * math.clamp(
                        (p245 - v515.AbsolutePosition.X) / v515.AbsoluteSize.X, 0, 1
                      )), false)
                    end

                    f39(default3, false)
                    v519 = nil

                    v512.MouseEnter:Connect(function()
                      v4:Tween(
                        v512, { BackgroundTransparency = 0.26 }, 0.16, Enum.EasingStyle.Quart,
                        Enum.EasingDirection.Out
                      )
                    end)

                    v512.MouseLeave:Connect(function()
                      if not v518 then
                        v4:Tween(
                          v512, { BackgroundTransparency = 0.4 }, 0.22, Enum.EasingStyle.Quart,
                          Enum.EasingDirection.Out
                        )
                      end
                    end)

                    function f42(p246)
                      if v519 ~= nil then
                        return
                      end

                      if p246.UserInputType == Enum.UserInputType.Touch
                        or p246.UserInputType == Enum.UserInputType.MouseButton1 then
                        v518 = true
                        v519 = p246
                        f41(p246.Position.X)

                        v4:Tween(
                          v513, { Transparency = 0.35 }, 0.16, Enum.EasingStyle.Quart,
                          Enum.EasingDirection.Out
                        )

                        v4:Tween(
                          v517, { Size = UDim2.new(0, 16, 0, 16) }, 0.18, Enum.EasingStyle.Back,
                          Enum.EasingDirection.Out
                        )
                      end
                    end

                    v515.InputBegan:Connect(f42)
                    v517.InputBegan:Connect(f42)

                    v512.InputBegan:Connect(function(input12)
                      if input12.UserInputType == Enum.UserInputType.Touch
                        or input12.UserInputType == Enum.UserInputType.MouseButton1 then
                        if input12.Position.Y - v512.AbsolutePosition.Y >= 28 then
                          f42(input12)
                        end
                      end
                    end)

                    userInputService.InputChanged:Connect(function(input13)
                      if not v518 or not v519 then
                        return
                      end

                      if input13 == v519
                        or v519.UserInputType == Enum.UserInputType.MouseButton1
                          and input13.UserInputType == Enum.UserInputType.MouseMovement then
                        f41(input13.Position.X)
                      end
                    end)

                    userInputService.InputEnded:Connect(function(input14)
                      if input14 == v519
                        or input14.UserInputType == Enum.UserInputType.MouseButton1
                        or input14.UserInputType == Enum.UserInputType.Touch then
                        v518 = false
                        v519 = nil

                        v4:Tween(
                          v513, { Transparency = 1 }, 0.24, Enum.EasingStyle.Quart,
                          Enum.EasingDirection.Out
                        )

                        v4:Tween(
                          v517, { Size = UDim2.new(0, 13, 0, 13) }, 0.22, Enum.EasingStyle.Back,
                          Enum.EasingDirection.Out
                        )

                        v4:Tween(
                          v512, { BackgroundTransparency = 0.4 }, 0.22, Enum.EasingStyle.Quart,
                          Enum.EasingDirection.Out
                        )
                      end
                    end)

                    v514.FocusLost:Connect(function()
                      local v526 = tonumber(v514.Text)

                      if v526 then
                        f39(f40(math.clamp(v526, min, max)), true)
                      else
                        f39(default3, true)
                      end
                    end)

                    if flag2 then
                      save:RegisterControl(flag2, {
                        Type = "Slider",
                        Default = default3,
                        Set = function(p247, p248)
                          local v527 = tonumber(p247) or default3
                          local v528 = math.clamp(v527, min, max)
                          local v529 = (v528 - min) / (max - min)

                          v516:TweenSize(
                            UDim2.new(v529, 0, 1, 0), Enum.EasingDirection.Out,
                            Enum.EasingStyle.Quint, 0.15, true
                          )

                          v4:Tween(
                            v517, { Position = UDim2.new(v529, 0, 0.5, 0) }, 0.15,
                            Enum.EasingStyle.Quint, Enum.EasingDirection.Out
                          )

                          v514.Text = string.format(v511, v528)

                          if p248 ~= false then
                            pcall(callback3, v528)
                          end
                        end,
                        Get = function() return tonumber(v514.Text) or default3 end,
                      })
                    end

                    if locked3 and flag2 then
                      table.insert(v136, {
                        saveKey = flag2,
                        UpdateFn = function()
                          if v125.HasKeyAccess() then
                            local get33 = save:Get(flag2, nil)
                            f39(math.clamp(get33 ~= nil and get33 or default3, min, max))
                          else
                            f39(default3)
                          end
                        end,
                      })
                    end

                    RegisterKeyLocked(v512, locked3)
                    return
                  end
                end

                function v473:addDropdown(p249, p250, p251, p252, p253, p254, p255, p256, p257)
                  local default4 = p250
                  local condition5 = p256
                  local options = p251
                  local name11 = p249
                  local callback4 = p252
                  local locked4 = p253
                  local multi = p254
                  local flag3 = p255

                  if type(name11) == "table" then
                    local v530 = name11
                    name11 = v530.Name or v530.Title or v530.Text or "Dropdown"

                    default4 = v530.Default ~= nil and v530.Default
                      or v530.Value ~= nil and v530.Value or default4

                    options = v530.Options or v530.Values or options
                    callback4 = v530.Callback or v530.Function or callback4
                    locked4 = v530.Locked or locked4
                    multi = v530.Multi or v530.Multimode or v530.multimode or multi
                    flag3 = v530.Flag or v530.SaveKey or v530.savekey or flag3
                    condition5 = v530.Condition or condition5
                  end

                  local f43, f44, f45, f46, v531, v532, v533, v534, v535, v536, v537, v538,
                    v539, udim15, f47, f48, f49

                  if not checkCondition(condition5) then
                    return v145
                  else
                    default4 = default4 or 1
                    options = options or {}
                    callback4 = callback4 or function() end

                    if flag3 then
                      save:RegisterKey(flag3)
                    end

                    if flag3 then
                      if not locked4 or v125.HasKeyAccess() then
                        local get34 = save:Get(flag3, nil)

                        if get34 ~= nil then
                          default4 = get34
                        end
                      end
                    end

                    function f43()
                      local v540 = {}

                      for index71, value88 in ipairs(v531) do
                        v540[#v540 + 1] = options[value88]
                      end

                      return v540
                    end

                    function f44(p258)
                      for index72, value89 in ipairs(v531) do
                        if value89 == p258 then
                          table.remove(v531, index72)
                          return
                        end
                      end
                    end

                    v531 = {}

                    function f45(p259)
                      if not table.find(v531, p259) then
                        table.insert(v531, p259)
                      end
                    end

                    function f46(p260, p261)
                      local v541 = p261 or 2

                      if #p260 == 0 then
                        return "None"
                      elseif #p260 <= v541 then
                        return table.concat(p260, ", ")
                      else
                        local v542 = {}

                        for n = 1, v541 do
                          v542[n] = p260[n]
                        end

                        return table.concat(v542, ", ") .. "  +" .. #p260 - v541
                      end
                    end

                    v532 = {}

                    local function f50()
                      local function f51(p262)
                        if #options < 1 then
                          return
                        end

                        if not (type(p262) == "number" and math.clamp(p262, 1, #options)) then
                          v3318 = type(p262) == "string" and table.find(options, p262)
                        end
                      end

                      if multi then
                        if typeof(default4) == "table" then
                          for index73, value90 in ipairs(default4) do
                          end
                        else
                          f51(default4)
                        end
                      else
                        f51(default4)
                      end
                    end

                    f50()

                    local v543 = create2("Frame", {
                      BackgroundColor3 = ThemeColor("Primary"),
                      BackgroundTransparency = 0.4,
                      BorderSizePixel = 0,
                      Size = UDim2.new(1, -25, 0, 32),
                      ClipsDescendants = true,
                      Children = { create2("UICorner", { CornerRadius = UDim.new(0, 6) }) },
                    }, v471)

                    v533 = create2("UIStroke", {
                      Color = Color3.fromRGB(192, 132, 252),
                      Transparency = 1,
                      Thickness = 1,
                      ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    }, v543)

                    f30(v543, name11)

                    local v544 = create2("TextLabel", {
                      BackgroundTransparency = 1,
                      Position = UDim2.new(0, 12, 0, 0),
                      Size = UDim2.new(1, -95, 1, 0),
                      Font = Enum.Font.GothamBold,
                      TextColor3 = Color3.fromRGB(220, 220, 230),
                      TextXAlignment = Enum.TextXAlignment.Left,
                      Text = name11,
                      TextWrapped = false,
                      TextScaled = true,
                      TextTruncate = Enum.TextTruncate.AtEnd,
                      ZIndex = 3,
                      Children = { MakeTextConstraint(15, 8) },
                    }, v543)

                    local v545 = create2("Frame", {
                      BackgroundColor3 = Color3.fromRGB(12, 12, 18),
                      BackgroundTransparency = 0.15,
                      BorderSizePixel = 0,
                      Position = UDim2.new(1, -90, 0.5, -11),
                      Size = UDim2.new(0, 68, 0, 22),
                      ZIndex = 3,
                      Children = {
                        create2("UICorner", { CornerRadius = UDim.new(0, 5) }),
                        create2("UIStroke", {
                          Color = Color3.fromRGB(192, 132, 252),
                          Transparency = 0.75,
                          Thickness = 1,
                          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        }),
                      },
                    }, v543)

                    v534 = create2("TextLabel", {
                      BackgroundTransparency = 1,
                      Size = UDim2.new(1, -8, 1, 0),
                      Position = UDim2.new(0, 6, 0, 0),
                      Font = Enum.Font.GothamBold,
                      TextColor3 = Color3.fromRGB(192, 132, 252),
                      TextScaled = true,
                      TextTruncate = Enum.TextTruncate.AtEnd,
                      TextXAlignment = Enum.TextXAlignment.Left,
                      Text = multi and f46(f43(), 2) or options[v531[1]] or "None",
                      ZIndex = 4,
                      Children = { MakeTextConstraint(13, 10) },
                    }, v545)

                    v535 = create2("ImageButton", {
                      BackgroundTransparency = 1,
                      AnchorPoint = Vector2.new(1, 0.5),
                      Position = UDim2.new(1, -8, 0.5, 0),
                      Size = UDim2.new(0, 16, 0, 16),
                      Image = "rbxassetid://95968409641902",
                      ImageColor3 = Color3.fromRGB(192, 132, 252),
                      ZIndex = 3,
                    }, v543)

                    v536 = create2("Frame", {
                      Visible = false,
                      Active = true,
                      BackgroundTransparency = 0.6,
                      BackgroundColor3 = Color3.fromRGB(0, 0, 0),
                      Size = UDim2.new(1, 0, 1, 0),
                      ZIndex = 9,
                    }, v180)

                    v537 = create2("Frame", {
                      Visible = false,
                      AnchorPoint = Vector2.new(0.5, 0.5),
                      Position = UDim2.new(0.5, 0, 0.5, 0),
                      BackgroundTransparency = 0.18,
                      Size = UDim2.new(0, 250, 0, 0),
                      BackgroundColor3 = Color3.fromRGB(14, 14, 20),
                      ZIndex = 10,
                      Children = {
                        create2("UICorner", { CornerRadius = UDim.new(0, 10) }),
                        create2("UIStroke", {
                          Color = Color3.fromRGB(192, 132, 252),
                          Transparency = 0.72,
                          Thickness = 1,
                        }),
                      },
                    }, v180)

                    create2("TextLabel", {
                      Size = UDim2.new(1, -40, 0, 20),
                      Position = UDim2.new(0, 12, 0, 8),
                      BackgroundTransparency = 1,
                      Text = name11,
                      Font = Enum.Font.GothamBold,
                      TextSize = 13,
                      TextColor3 = Color3.fromRGB(220, 220, 230),
                      TextXAlignment = Enum.TextXAlignment.Left,
                      ZIndex = 11,
                    }, v537)

                    local v546 = create2("TextButton", {
                      Text = "×",
                      TextColor3 = Color3.fromRGB(192, 132, 252),
                      TextSize = 18,
                      Font = Enum.Font.GothamBold,
                      Size = UDim2.new(0, 22, 0, 22),
                      Position = UDim2.new(1, -28, 0, 5),
                      BackgroundColor3 = Color3.fromRGB(192, 132, 252),
                      BackgroundTransparency = 0.88,
                      AutoButtonColor = false,
                      ZIndex = 12,
                      Children = { create2("UICorner", { CornerRadius = UDim.new(0, 5) }) },
                    }, v537)

                    v538 = create2("TextBox", {
                      Text = "",
                      PlaceholderText = "Search options...",
                      PlaceholderColor3 = Color3.fromRGB(120, 100, 150),
                      Size = UDim2.new(1, -16, 0, 26),
                      Position = UDim2.new(0, 8, 0, 34),
                      TextSize = 12,
                      Font = Enum.Font.Gotham,
                      TextColor3 = Color3.fromRGB(220, 220, 230),
                      TextXAlignment = Enum.TextXAlignment.Left,
                      BackgroundColor3 = Color3.fromRGB(10, 10, 16),
                      BackgroundTransparency = 0.1,
                      ClearTextOnFocus = true,
                      ZIndex = 11,
                      Children = {
                        create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
                        create2("UIStroke", {
                          Color = Color3.fromRGB(192, 132, 252),
                          Transparency = 0.78,
                          Thickness = 1,
                          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        }),
                        create2("UIPadding", { PaddingLeft = UDim.new(0, 8) }),
                      },
                    }, v537)

                    v539 = create2("ScrollingFrame", {
                      Size = UDim2.new(1, -8, 1, -70),
                      Position = UDim2.new(0, 4, 0, 66),
                      CanvasSize = UDim2.new(0, 0, 0, 0),
                      ScrollBarThickness = 0,
                      ScrollBarImageTransparency = 1,
                      AutomaticCanvasSize = Enum.AutomaticSize.Y,
                      ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
                      BackgroundTransparency = 1,
                      Active = true,
                      ZIndex = 11,
                      Children = {
                        create2("UIListLayout", {
                          Padding = UDim.new(0, 4),
                          SortOrder = Enum.SortOrder.LayoutOrder,
                        }),
                        create2("UIPadding", {
                          PaddingLeft = UDim.new(0, 2),
                          PaddingRight = UDim.new(0, 2),
                          PaddingTop = UDim.new(0, 2),
                          PaddingBottom = UDim.new(0, 4),
                        }),
                      },
                    }, v537)

                    udim15 = UDim2.new(0, 250, 0, 230)

                    function f47(p263, p264)
                      local absolutePosition7 = p263.AbsolutePosition
                      local absolutePosition8 = p264.AbsolutePosition

                      return UDim2.new(
                        0, absolutePosition7.X - absolutePosition8.X, 0,
                        absolutePosition7.Y - absolutePosition8.Y
                      )
                    end

                    function f48()
                      local position2 = f47(v535, v180)
                      local absoluteSize3 = v535.AbsoluteSize

                      v4:Tween(
                        v536, { BackgroundTransparency = 1 }, 0.2, Enum.EasingStyle.Quart,
                        Enum.EasingDirection.In
                      )

                      v4:Tween(v537, {
                        Position = position2,
                        Size = UDim2.new(0, absoluteSize3.X, 0, absoluteSize3.Y),
                        BackgroundTransparency = 0.5,
                      }, 0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.In, function()
                        v537.Visible = false
                        v536.Visible = false
                      end)

                      v4:Tween(
                        v535, { Rotation = 0 }, 0.24, Enum.EasingStyle.Quart,
                        Enum.EasingDirection.Out
                      )

                      v4:Tween(v533, { Transparency = 1 }, 0.25)
                    end

                    function f49(p265)
                      for index74, value91 in ipairs(v539:GetChildren()) do
                        if value91:IsA("Frame") then
                          value91:Destroy()
                        end
                      end

                      v532 = {}

                      for index75, value92 in ipairs(options) do
                        if not p265 or p265 == ""
                          or string.find(string.lower(value92), string.lower(p265), 1, true) then
                          table.insert(v532, { index = index75, value = value92 })
                        end
                      end

                      for index76, value93 in ipairs(v532) do
                        local value94 = value93.value
                        local index77 = value93.index
                        local v547 = table.find(v531, index77) ~= nil

                        local v548 = create2("Frame", {
                          Name = "Item_" .. index77,
                          BackgroundColor3 = Color3.fromRGB(22, 22, 32),
                          BackgroundTransparency = v547 and 0.3 or 0.55,
                          BorderSizePixel = 0,
                          Size = UDim2.new(1, 0, 0, 30),
                          LayoutOrder = index76,
                          ZIndex = 12,
                          Children = {
                            create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
                            create2("UIStroke", {
                              Color = Color3.fromRGB(192, 132, 252),
                              Transparency = v547 and 0.55 or 0.9,
                              Thickness = 1,
                              ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                            }),
                          },
                        }, v539)

                        local v549 = create2("Frame", {
                          BackgroundColor3 = Color3.fromRGB(192, 132, 252),
                          BackgroundTransparency = v547 and 0 or 1,
                          AnchorPoint = Vector2.new(0, 0.5),
                          Position = UDim2.new(0, 6, 0.5, 0),
                          Size = UDim2.new(0, 3, 0, 14),
                          ZIndex = 13,
                          Children = {
                            create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
                            create2("UIGradient", {
                              Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, Color3.fromRGB(216, 180, 254)),
                                ColorSequenceKeypoint.new(1, Color3.fromRGB(139, 92, 246)),
                              }),
                              Rotation = 90,
                            }),
                          },
                        }, v548)

                        local v550 = create2("TextLabel", {
                          BackgroundTransparency = 1,
                          Position = UDim2.new(0, 16, 0, 0),
                          Size = UDim2.new(1, -24, 1, 0),
                          Font = Enum.Font.GothamBold,
                          Text = value94,
                          TextSize = 12,
                          TextColor3 = v547 and Color3.fromRGB(216, 180, 254)
                            or Color3.fromRGB(190, 190, 205),
                          TextXAlignment = Enum.TextXAlignment.Left,
                          ZIndex = 13,
                        }, v548)

                        local v551

                        if multi then
                          v551 = create2("TextLabel", {
                            BackgroundTransparency = 1,
                            AnchorPoint = Vector2.new(1, 0.5),
                            Position = UDim2.new(1, -8, 0.5, 0),
                            Size = UDim2.new(0, 14, 0, 14),
                            Font = Enum.Font.GothamBold,
                            Text = v547 and "★" or "",
                            TextSize = 11,
                            TextColor3 = Color3.fromRGB(192, 132, 252),
                            ZIndex = 13,
                          }, v548)
                        end

                        local v552 = create2("TextButton", {
                          BackgroundTransparency = 1,
                          Size = UDim2.new(1, 0, 1, 0),
                          Text = "",
                          ZIndex = 14,
                        }, v548)

                        v552.MouseEnter:Connect(function()
                          v4:Tween(v548, { BackgroundTransparency = 0.35 }, 0.15)
                          v4:Tween(v550, { TextColor3 = Color3.fromRGB(230, 220, 255) }, 0.15)
                        end)

                        v552.MouseLeave:Connect(function()
                          local v553 = table.find(v531, index77) ~= nil

                          v4:Tween(
                            v548, { BackgroundTransparency = v553 and 0.3 or 0.55 }, 0.15
                          )

                          v4:Tween(v550, {
                            TextColor3 = v553 and Color3.fromRGB(216, 180, 254)
                              or Color3.fromRGB(190, 190, 205),
                          }, 0.15)
                        end)

                        v552.MouseButton1Click:Connect(function()
                          CircleClick(v548, getMouse.X, getMouse.Y)
                          local v554

                          if multi then
                            if table.find(v531, index77) then
                              f44(index77)
                              v554 = false
                            else
                              f45(index77)
                              v554 = true
                            end

                            v4:Tween(v549, { BackgroundTransparency = v554 and 0 or 1 }, 0.2)

                            v4:Tween(
                              v548, { BackgroundTransparency = v554 and 0.3 or 0.55 }, 0.2
                            )

                            v4:Tween(v550, {
                              TextColor3 = v554 and Color3.fromRGB(216, 180, 254)
                                or Color3.fromRGB(190, 190, 205),
                            }, 0.2)

                            if v551 then
                              v551.Text = v554 and "✓" or ""
                            end

                            local v555 = f43()
                            v534.Text = f46(v555, 2)

                            if flag3 and (not locked4 or v125.HasKeyAccess()) then
                              save:ElementSave(flag3, v555)
                            end

                            callback4(v555)
                          else
                            table.clear(v531)
                            table.insert(v531, index77)

                            v534.Text = options[index77]

                            if flag3 and (not locked4 or v125.HasKeyAccess()) then
                              save:ElementSave(flag3, options[index77])
                            end

                            callback4(options[index77])
                            f48()
                          end
                        end)
                      end

                      if multi then
                        v534.Text = f46(f43(), 2)
                      else
                        v534.Text = options[v531[1]] or "None"
                      end
                    end

                    v538:GetPropertyChangedSignal("Text"):Connect(function() f49(v538.Text) end)

                    v535.MouseButton1Click:Connect(function()
                      v538.Text = ""
                      f49()
                      local absoluteSize4 = v535.AbsoluteSize

                      v537.Position = f47(v535, v180)
                      v537.Size = UDim2.new(0, absoluteSize4.X, 0, absoluteSize4.Y)
                      v537.BackgroundTransparency = 0.5
                      v537.Visible = true

                      v536.BackgroundTransparency = 1
                      v536.Visible = true

                      v4:Tween(
                        v536, { BackgroundTransparency = 0.45 }, 0.26, Enum.EasingStyle.Quart,
                        Enum.EasingDirection.Out
                      )

                      v4:Tween(v537, {
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        Size = udim15,
                        BackgroundTransparency = 0,
                      }, 0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

                      v4:Tween(
                        v535, { Rotation = 180 }, 0.26, Enum.EasingStyle.Back,
                        Enum.EasingDirection.Out
                      )

                      v4:Tween(v533, { Transparency = 0.35 }, 0.22)
                    end)

                    v546.MouseButton1Click:Connect(f48)

                    v536.InputBegan:Connect(function(input15)
                      if input15.UserInputType == Enum.UserInputType.MouseButton1 then
                        f48()
                      end
                    end)

                    callback4(multi and f43() or options[v531[1]] or "None")

                    if locked4 and flag3 then
                      table.insert(v136, {
                        saveKey = flag3,
                        UpdateFn = function()
                          table.clear(v531)

                          local function f52(p266)
                            if #options < 1 then
                              return
                            end

                            if not (type(p266) == "number" and math.clamp(p266, 1, #options)) then
                              v3399 = type(p266) == "string" and table.find(options, p266)
                            end
                          end

                          if v125.HasKeyAccess() then
                            local get35 = save:Get(flag3, nil)

                            if multi then
                              if typeof(get35) == "table" then
                                for index78, value95 in ipairs(get35) do
                                end
                              end

                              v534.Text = f46(f43(), 2)
                              callback4(f43())
                            else
                              local v556 = get35
                              v556 = get35 and table.find(options, get35)

                              if v556 then
                                f45(v556)
                              else
                                f52(default4)
                              end

                              v534.Text = options[v531[1]] or "None"
                              callback4(options[v531[1]] or "None")
                            end
                          elseif multi then
                            if typeof(default4) == "table" then
                              for index79, value96 in ipairs(default4) do
                              end
                            else
                              f52(default4)
                            end

                            v534.Text = f46(f43(), 2)
                            callback4(f43())
                          else
                            f52(default4)
                            v534.Text = options[v531[1]] or "None"
                            callback4(options[v531[1]] or "None")
                          end
                        end,
                      })
                    end

                    if flag3 then
                      save:RegisterControl(flag3, {
                        Type = "Dropdown",
                        Default = default4,
                        Set = function(p267, p268)
                          if multi then
                            table.clear(v531)

                            if type(p267) == "table" then
                              for index80, value97 in ipairs(p267) do
                                table.find(options, value97)
                              end
                            end

                            v534.Text = f46(f43(), 2)

                            if p268 ~= false then
                              pcall(callback4, f43())
                            end
                          else
                            table.clear(v531)
                            local v557 = type(p267) == "string"

                            local v558 = v557
                            v558 = v557 and table.find(options, p267)

                            local v559 = v558
                            v559 = v558 or type(p267) == "number" and p267

                            if v559 and options[v559] then
                              table.insert(v531, v559)
                              v534.Text = options[v559]

                              if p268 ~= false then
                                pcall(callback4, options[v559])
                              end
                            end
                          end
                        end,
                        Get = function()
                          return multi and f43() or options[v531[1]] or "None"
                        end,
                      })
                    end

                    RegisterKeyLocked(v543, locked4)
                    RegisterTranslatable(v544, name11)

                    return {
                      Clear = function()
                        for index81, value98 in ipairs(v539:GetChildren()) do
                          if value98:IsA("Frame") then
                            value98:Destroy()
                          end
                        end

                        v531 = {}
                        v532 = {}
                        v534.Text = "None"
                        callback4(multi and {} or "None")
                      end,
                      Refresh = function(p269, p270)
                        options = p270 or {}
                        table.clear(v531)
                        v534.Text = multi and f46(f43(), 2) or options[v531[1]] or "None"
                        f49(v538.Text)
                      end,
                    }
                  end
                end

                function v473:addTextbox(p271, p272, p273, p274, p275, p276)
                  local v560 = p271
                  local condition6 = p275
                  local adjustable = p273
                  local v561 = p272
                  local flag4 = p274

                  if type(v560) == "table" then
                    local v562 = v560
                    local name12 = v562.Name

                    local title3 = name12
                    title3 = name12 or v562.Title or v562.Text or "Textbox"

                    local callback5 = v562.Callback
                    v560 = title3
                    v561 = callback5 or v562.Function or v561
                    adjustable = v562.Adjustable or v562.AdjustableTitle or adjustable
                    flag4 = v562.Flag or v562.SaveKey or v562.savekey or flag4
                    condition6 = v562.Condition or condition6
                  end

                  local get36, v563, v564, v565, v566, v567

                  if not checkCondition(condition6) then
                    return v145
                  else
                    v561 = v561 or function() end

                    if flag4 then
                      save:RegisterKey(flag4)
                    end

                    get36 = flag4 and save:Get(flag4, "") or ""

                    local v568 = create2("Frame", {
                      BackgroundColor3 = ThemeColor("Primary"),
                      BackgroundTransparency = 0.4,
                      BorderSizePixel = 0,
                      Size = UDim2.new(1, -25, 0, 96),
                      ClipsDescendants = true,
                      Children = { create2("UICorner", { CornerRadius = UDim.new(0, 8) }) },
                    }, v471)

                    f30(v568, v560 or "Textbox")

                    create2("TextLabel", {
                      BackgroundTransparency = 1,
                      Position = UDim2.new(0, 10, 0, 6),
                      Size = UDim2.new(1, -20, 0, 20),
                      Font = Enum.Font.GothamBold,
                      TextColor3 = Color3.fromRGB(220, 220, 230),
                      TextXAlignment = Enum.TextXAlignment.Left,
                      Text = v560 or "Textbox",
                      TextWrapped = false,
                      TextScaled = true,
                      TextTruncate = Enum.TextTruncate.AtEnd,
                      ZIndex = 3,
                      Children = { MakeTextConstraint(15, 8) },
                    }, v568)

                    create2("Frame", {
                      BackgroundColor3 = Color3.fromRGB(110, 55, 190),
                      BackgroundTransparency = 0.82,
                      BorderSizePixel = 0,
                      Position = UDim2.new(0, 10, 0, 30),
                      Size = UDim2.new(1, -20, 0, 1),
                      ZIndex = 3,
                    }, v568)

                    v563 = create2("Frame", {
                      BackgroundColor3 = Color3.fromRGB(10, 10, 16),
                      BackgroundTransparency = 0.1,
                      BorderSizePixel = 0,
                      Position = UDim2.new(0, 10, 0, 38),
                      Size = UDim2.new(1, -20, 0, 24),
                      ClipsDescendants = true,
                      ZIndex = 3,
                      Children = { create2("UICorner", { CornerRadius = UDim.new(0, 6) }) },
                    }, v568)

                    v564 = create2("UIStroke", {
                      Color = Color3.fromRGB(110, 55, 190),
                      Transparency = 0.78,
                      Thickness = 1,
                      ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    }, v563)

                    v565 = create2("TextBox", {
                      BackgroundTransparency = 1,
                      BorderSizePixel = 0,
                      Position = UDim2.new(0, 10, 0, 0),
                      Size = UDim2.new(1, -18, 1, 0),
                      Font = Enum.Font.GothamSemibold,
                      TextColor3 = Color3.fromRGB(210, 195, 255),
                      PlaceholderColor3 = Color3.fromRGB(110, 85, 150),
                      PlaceholderText = v560 or "Enter here...",
                      TextSize = 12,
                      TextXAlignment = Enum.TextXAlignment.Left,
                      TextTruncate = Enum.TextTruncate.AtEnd,
                      Text = get36,
                      ClearTextOnFocus = false,
                      ZIndex = 4,
                    }, v563)

                    local v569 = create2("Frame", {
                      BackgroundTransparency = 1,
                      Position = UDim2.new(0, 10, 0, 70),
                      Size = UDim2.new(1, -20, 0, 20),
                      ZIndex = 3,
                      Children = {
                        create2("UIListLayout", {
                          FillDirection = Enum.FillDirection.Horizontal,
                          Padding = UDim.new(0, 6),
                          HorizontalAlignment = Enum.HorizontalAlignment.Right,
                          VerticalAlignment = Enum.VerticalAlignment.Center,
                          SortOrder = Enum.SortOrder.LayoutOrder,
                        }),
                      },
                    }, v568)

                    v566 = create2("TextButton", {
                      BackgroundColor3 = Color3.fromRGB(110, 55, 190),
                      BackgroundTransparency = 0.84,
                      BorderSizePixel = 0,
                      LayoutOrder = 1,
                      Size = UDim2.new(0, 54, 0, 20),
                      Text = "Clear",
                      TextColor3 = Color3.fromRGB(170, 120, 240),
                      Font = Enum.Font.GothamBold,
                      TextSize = 11,
                      AutoButtonColor = false,
                      ZIndex = 3,
                      Children = {
                        create2("UICorner", { CornerRadius = UDim.new(0, 5) }),
                        create2("UIStroke", {
                          Color = Color3.fromRGB(110, 55, 190),
                          Transparency = 0.72,
                          Thickness = 1,
                          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        }),
                      },
                    }, v569)

                    v567 = create2("TextButton", {
                      BackgroundColor3 = Color3.fromRGB(110, 55, 190),
                      BackgroundTransparency = 0.45,
                      BorderSizePixel = 0,
                      LayoutOrder = 2,
                      Size = UDim2.new(0, 60, 0, 20),
                      Text = adjustable or "Confirm",
                      TextColor3 = Color3.fromRGB(200, 170, 255),
                      Font = Enum.Font.GothamBold,
                      TextSize = 11,
                      AutoButtonColor = false,
                      ZIndex = 3,
                      Children = {
                        create2("UICorner", { CornerRadius = UDim.new(0, 5) }),
                        create2("UIStroke", {
                          Color = Color3.fromRGB(110, 55, 190),
                          Transparency = 0.6,
                          Thickness = 1,
                          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        }),
                      },
                    }, v569)

                    v565.Focused:Connect(function()
                      v4:Tween(v564, { Transparency = 0.42 }, 0.2)
                      v4:Tween(v563, { BackgroundTransparency = 0 }, 0.2)
                    end)

                    v565.FocusLost:Connect(function()
                      v4:Tween(v564, { Transparency = 0.78 }, 0.28)
                      v4:Tween(v563, { BackgroundTransparency = 0.1 }, 0.28)
                    end)

                    v566.MouseEnter:Connect(function()
                      v4:Tween(v566, { BackgroundTransparency = 0.6 }, 0.15)
                    end)

                    v566.MouseLeave:Connect(function()
                      v4:Tween(v566, { BackgroundTransparency = 0.84 }, 0.2)
                    end)

                    v567.MouseEnter:Connect(function()
                      v4:Tween(v567, { BackgroundTransparency = 0.25 }, 0.15)
                    end)

                    v567.MouseLeave:Connect(function()
                      v4:Tween(v567, { BackgroundTransparency = 0.45 }, 0.2)
                    end)

                    v566.MouseButton1Click:Connect(function()
                      CircleClick(v566, getMouse.X, getMouse.Y)
                      v565.Text = ""

                      if flag4 then
                        save:ElementSave(flag4, "")
                      end

                      v565:CaptureFocus()
                    end)

                    v567.MouseButton1Click:Connect(function()
                      CircleClick(v567, getMouse.X, getMouse.Y)

                      if v565.Text ~= "" then
                        if flag4 then
                          save:ElementSave(flag4, v565.Text)
                        end

                        v561(v565.Text)
                      end
                    end)

                    v565.FocusLost:Connect(function(p277)
                      if p277 and v565.Text ~= "" then
                        if flag4 then
                          save:ElementSave(flag4, v565.Text)
                        end

                        v561(v565.Text)
                      end
                    end)

                    if get36 ~= "" then
                      task.defer(function() v561(get36) end)
                    end

                    if flag4 then
                      save:RegisterControl(flag4, {
                        Type = "Textbox",
                        Default = "",
                        Set = function(p278, p279)
                          local v570 = tostring(p278 or "")
                          v565.Text = v570

                          if p279 ~= false then
                            pcall(v561, v570)
                          end
                        end,
                        Get = function() return v565.Text end,
                      })
                    end

                    return {
                      TextBox = v565,
                      Clear = v566,
                      Join = v567,
                      Frame = v568,
                      SetText = function(p280, p281) v565.Text = p281 or "" end,
                      GetText = function() return v565.Text end,
                    }
                  end
                end

                function v473:addLabel(p282, p283, p284)
                  local locked5 = p284
                  local name13 = p282
                  local description3 = p283

                  if type(name13) == "table" then
                    local v571 = name13
                    name13 = v571.Name or v571.Title or v571.Text or "Label"
                    description3 = v571.Description or v571.Desc or v571.Content or description3
                    locked5 = v571.Locked or locked5
                  end

                  local v572 = {}
                  local gotham4 = Enum.Font.Gotham

                  local v573 = create2("Frame", {
                    BackgroundColor3 = ThemeColor("Primary"),
                    BackgroundTransparency = 0.4,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, -24, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    ClipsDescendants = false,
                    Children = {
                      create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
                      create2("UIStroke", {
                        Color = Color3.fromRGB(110, 55, 190),
                        Transparency = 0.88,
                        Thickness = 1,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                      }),
                      create2("UIPadding", {
                        PaddingTop = UDim.new(0, 10),
                        PaddingBottom = UDim.new(0, 10),
                        PaddingLeft = UDim.new(0, 14),
                        PaddingRight = UDim.new(0, 14),
                      }),
                      create2("UIListLayout", {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 6),
                      }),
                    },
                  }, v471)

                  RegisterKeyLocked(v573, locked5)

                  local v574 = create2("TextLabel", {
                    Name = "TitleLabel",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    LayoutOrder = 1,
                    Font = Enum.Font.GothamBold,
                    TextColor3 = Color3.fromRGB(230, 230, 240),
                    TextSize = 13,
                    TextWrapped = true,
                    RichText = true,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    Text = name13 or "Default Title",
                    ZIndex = 3,
                  }, v573)

                  local visible2 = description3 and description3 ~= ""

                  local v575 = create2("Frame", {
                    Name = "Divider",
                    BackgroundColor3 = Color3.fromRGB(110, 55, 190),
                    BackgroundTransparency = 0.78,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 0, 1),
                    LayoutOrder = 2,
                    Visible = visible2,
                    ZIndex = 3,
                    Children = {
                      create2("UIGradient", {
                        Transparency = NumberSequence.new({
                          NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.7, 0),
                          NumberSequenceKeypoint.new(1, 1),
                        }),
                      }),
                    },
                  }, v573)

                  local v576 = create2("TextLabel", {
                    Name = "DescLabel",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    LayoutOrder = 3,
                    Font = gotham4,
                    TextColor3 = Color3.fromRGB(165, 165, 185),
                    TextSize = 11,
                    TextWrapped = true,
                    RichText = true,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    Text = description3 or "",
                    Visible = visible2,
                    ZIndex = 3,
                  }, v573)

                  RegisterTranslatable(v574, name13)
                  RegisterTranslatable(v576, description3)

                  function v572.RefreshTitle(p285, p286)
                    name13 = p286
                    v574.Text = p286 or ""
                  end

                  function v572.RefreshDesc(p287, p288)
                    description3 = p288
                    v576.Text = p288 or ""
                    local visible3 = p288 and p288 ~= ""
                    v575.Visible = visible3
                    v576.Visible = visible3
                  end

                  return v572
                end

                function v473:addButtonGrid(p289, p290)
                  local v577 = p290 or {}
                  local v578 = math.ceil(#v577 / 3)

                  local v579 = 8 + (p289 and p289 ~= "" and 26 or 0)
                    + (v578 * 26 + math.max(v578 - 1, 0) * 4) + 8

                  local v580 = create2("Frame", {
                    BackgroundColor3 = ThemeColor("Primary"),
                    BackgroundTransparency = 0.4,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, -25, 0, v579),
                    ClipsDescendants = true,
                    Children = { create2("UICorner", { CornerRadius = UDim.new(0, 6) }) },
                  }, v471)

                  f30(v580, p289 or "ButtonGrid")

                  if p289 and p289 ~= "" then
                    create2("TextLabel", {
                      BackgroundTransparency = 1,
                      Position = UDim2.new(0, 12, 0, 8),
                      Size = UDim2.new(1, -20, 0, 20),
                      Font = Enum.Font.GothamBold,
                      Text = p289,
                      TextColor3 = Color3.fromRGB(210, 200, 230),
                      TextSize = 12,
                      TextXAlignment = Enum.TextXAlignment.Left,
                      ZIndex = 3,
                    }, v580)
                  end

                  for index82, value99 in ipairs(v577) do
                    local v581 = value99
                    local v582 = (index82 - 1) % 3
                    local v583 = math.floor((index82 - 1) / 3)
                    local v584 = v581.Locked == true

                    local color14 = v584
                    color14 = v584 and Color3.fromRGB(30, 18, 50)

                    local color15 = color14
                    color15 = color14 or Color3.fromRGB(55, 28, 100)

                    local backgroundTransparency2 = v584 and 0.55 or 0.3

                    local udim16 = UDim2.new(
                      v582 / 3, v582 == 0 and 10 or 2, 0,
                      8 + (p289 and p289 ~= "" and 26 or 0) + v583 * 30
                    )

                    local v585 = create2("TextButton", {
                      BackgroundColor3 = color15,
                      BackgroundTransparency = backgroundTransparency2,
                      BorderSizePixel = 0,
                      Position = udim16,
                      Size = UDim2.new(
                        0.33333333333333, v582 == 0 and -12 or v582 == 2 and -12 or -4, 0, 26
                      ),
                      AutoButtonColor = false,
                      ClipsDescendants = true,
                      Text = "",
                      ZIndex = 3,
                      Children = {
                        create2("UICorner", { CornerRadius = UDim.new(0, 3) }),
                        create2("TextLabel", {
                          Name = "BtnLabel",
                          BackgroundTransparency = 1,
                          Size = UDim2.new(1, v584 and -18 or -4, 1, 0),
                          Position = UDim2.new(0, 2, 0, 0),
                          Font = Enum.Font.GothamBold,
                          Text = v581.Label or "Button " .. index82,
                          TextColor3 = v584 and Color3.fromRGB(130, 110, 160)
                            or Color3.fromRGB(210, 185, 255),
                          TextScaled = true,
                          TextTruncate = Enum.TextTruncate.AtEnd,
                          ZIndex = 4,
                          Children = { MakeTextConstraint(12, 8) },
                        }),
                      },
                    }, v580)

                    if v584 then
                      create2("ImageLabel", {
                        BackgroundTransparency = 1,
                        AnchorPoint = Vector2.new(1, 0.5),
                        Position = UDim2.new(1, -4, 0.5, 0),
                        Size = UDim2.new(0, 10, 0, 10),
                        Image = "rbxassetid://7733992528",
                        ImageColor3 = Color3.fromRGB(140, 110, 190),
                        ImageTransparency = 0.3,
                        ZIndex = 5,
                      }, v585)
                    end

                    local btnLabel = v585:FindFirstChild("BtnLabel")

                    if v584 then
                      v585.MouseButton1Click:Connect(function()
                        CircleClick(v585, getMouse.X, getMouse.Y)

                        if typeof(v581.LockedCallback) == "function" then
                          v581.LockedCallback()
                        else
                          v3.Notification:Notify({
                            Title = "Locked",
                            Description = (v581.Label or "This button")
                              .. " is currently locked.",
                          }, { Time = 2 })
                        end
                      end)
                    else
                      v585.MouseEnter:Connect(function()
                        v4:Tween(
                          v585, { BackgroundTransparency = 0.1 }, 0.15, Enum.EasingStyle.Quint
                        )

                        if btnLabel then
                          v4:Tween(
                            btnLabel, { TextColor3 = Color3.fromRGB(235, 220, 255) }, 0.15
                          )
                        end
                      end)

                      v585.MouseLeave:Connect(function()
                        v4:Tween(
                          v585, { BackgroundTransparency = 0.3 }, 0.2, Enum.EasingStyle.Quint
                        )

                        if btnLabel then
                          v4:Tween(
                            btnLabel, { TextColor3 = Color3.fromRGB(210, 185, 255) }, 0.2
                          )
                        end
                      end)

                      v585.MouseButton1Click:Connect(function()
                        CircleClick(v585, getMouse.X, getMouse.Y)

                        if typeof(v581.Callback) == "function" then
                          v581.Callback()
                        end
                      end)
                    end
                  end

                  return v580
                end

                function v473:addMultiDropdown(p291, p292, p293, p294, p295, p296, p297, p298)
                  if type(p291) == "table" then
                    p291.Multi = true
                    p291.Multimode = true
                    p291.multimode = true

                    return v473:addDropdown(p291)
                  end

                  return v473:addDropdown(p291, p292, p293, p294, p295, true, p296, p297, p298)
                end

                function v473:addKeybind(p299, p300, p301, p302, p303, p304)
                  local v586 = p299
                  local condition7 = p303
                  local key24 = p300
                  local callback6 = p301
                  local flag5 = p302

                  if type(v586) == "table" then
                    local v587 = v586
                    local name14 = v587.Name

                    local title4 = name14
                    title4 = name14 or v587.Title or v587.Text or "Keybind"

                    local default5 = v587.Default
                    v586 = title4
                    key24 = default5 or v587.Key or Enum.KeyCode.RightControl
                    callback6 = v587.Callback or v587.Function or function() end
                    flag5 = v587.Flag or v587.SaveKey or v587.savekey
                    condition7 = v587.Condition
                  end

                  local f53, v588, v589, v590, f54

                  if not checkCondition(condition7) then
                    return v145
                  else
                    callback6 = callback6 or function() end
                    local rightControl2 = key24 or Enum.KeyCode.RightControl

                    if typeof(rightControl2) == "string" then
                      rightControl2 = Enum.KeyCode[rightControl2] or Enum.KeyCode.RightControl
                    end

                    v588 = rightControl2

                    if flag5 then
                      save:RegisterKey(flag5)
                      local get37 = save:Get(flag5, nil)

                      if get37 then
                        if typeof(get37) == "string" and Enum.KeyCode[get37] then
                          v588 = Enum.KeyCode[get37]
                        elseif typeof(get37) == "EnumItem" then
                          v588 = get37
                        end
                      end
                    end

                    v589 = false

                    local v591 = create2("Frame", {
                      BackgroundColor3 = ThemeColor("Primary"),
                      BackgroundTransparency = 0.4,
                      BorderSizePixel = 0,
                      Size = UDim2.new(1, -25, 0, 32),
                      ClipsDescendants = true,
                      Children = {
                        create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
                        create2("TextLabel", {
                          Name = "KeybindTitle",
                          BackgroundTransparency = 1,
                          Position = UDim2.new(0, 12, 0, 0),
                          Size = UDim2.new(1, -95, 1, 0),
                          Font = Enum.Font.GothamBold,
                          Text = v586,
                          TextColor3 = Color3.fromRGB(210, 210, 220),
                          TextXAlignment = Enum.TextXAlignment.Left,
                          TextScaled = true,
                          TextTruncate = Enum.TextTruncate.AtEnd,
                          ZIndex = 3,
                          Children = { MakeTextConstraint(14, 8) },
                        }),
                      },
                    }, v471)

                    RegisterTranslatable(v591:FindFirstChild("KeybindTitle"), v586)
                    f30(v591, v586)

                    v590 = create2("TextButton", {
                      BackgroundColor3 = Color3.fromRGB(15, 12, 24),
                      BackgroundTransparency = 0.2,
                      BorderSizePixel = 0,
                      AnchorPoint = Vector2.new(1, 0.5),
                      Position = UDim2.new(1, -8, 0.5, 0),
                      Size = UDim2.new(0, 75, 0, 22),
                      Font = Enum.Font.GothamBold,
                      Text = v588.Name,
                      TextColor3 = Color3.fromRGB(192, 132, 252),
                      TextSize = 11,
                      TextTruncate = Enum.TextTruncate.AtEnd,
                      AutoButtonColor = false,
                      ZIndex = 4,
                      Children = {
                        create2("UICorner", { CornerRadius = UDim.new(0, 5) }),
                        create2("UIStroke", {
                          Color = Color3.fromRGB(160, 100, 240),
                          Transparency = 0.75,
                          Thickness = 1,
                          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        }),
                      },
                    }, v591)

                    function f53(p305)
                      v588 = p305

                      v590.Text = f54(p305)
                      v590.TextColor3 = Color3.fromRGB(192, 132, 252)

                      if flag5 then
                        save:ElementSave(flag5, p305.Name)
                      end

                      pcall(callback6, p305)
                    end

                    function f54(p306)
                      if typeof(p306) == "EnumItem" then
                        return p306.Name
                      end

                      return tostring(p306 or "None")
                    end

                    v590.MouseButton1Click:Connect(function()
                      if v589 then
                        return
                      end

                      v589 = true

                      v590.Text = "..."
                      v590.TextColor3 = Color3.fromRGB(255, 230, 140)

                      local connect3 = nil

                      connect3 = userInputService.InputBegan:Connect(function(input16)
                        if input16.UserInputType == Enum.UserInputType.Keyboard then
                          if input16.KeyCode ~= Enum.KeyCode.Unknown then
                            if connect3 then
                              connect3:Disconnect()
                              connect3 = nil
                            end

                            v589 = false
                            f53(input16.KeyCode)
                          end
                        elseif input16.UserInputType == Enum.UserInputType.MouseButton1
                          or input16.UserInputType == Enum.UserInputType.MouseButton2
                          or input16.UserInputType == Enum.UserInputType.MouseButton3 then
                          if connect3 then
                            connect3:Disconnect()
                            connect3 = nil
                          end

                          v589 = false
                          f53(input16.UserInputType)
                        end
                      end)

                      task.delay(6, function()
                        if v589 then
                          if connect3 then
                            connect3:Disconnect()
                            connect3 = nil
                          end

                          v589 = false

                          v590.Text = f54(v588)
                          v590.TextColor3 = Color3.fromRGB(192, 132, 252)
                        end
                      end)
                    end)

                    local v592 = {
                      Set = function(p307, p308)
                        if typeof(p308) == "string" and Enum.KeyCode[p308] then
                          f53(Enum.KeyCode[p308])
                        elseif typeof(p308) == "EnumItem" then
                          f53(p308)
                        end
                      end,
                      Get = function(p309) return v588 end,
                      Instance = v591,
                    }

                    if flag5 then
                      save:RegisterControl(flag5, {
                        Type = "Keybind",
                        Default = rightControl2 and rightControl2.Name or "RightControl",
                        Set = function(p310, p311)
                          local v593 = typeof(p310) == "string" and Enum.KeyCode[p310]
                            or typeof(p310) == "EnumItem" and p310

                          if v593 then
                            v588 = v593
                            v590.Text = f54(v593)

                            if p311 ~= false then
                              pcall(callback6, v593)
                            end
                          end
                        end,
                        Get = function() return v588 and v588.Name or "None" end,
                      })
                    end

                    return v592
                  end
                end

                function v473:addLine()
                  return (create2("Frame", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, -25, 0, 8),
                    Children = {
                      create2("Frame", {
                        BackgroundColor3 = Color3.fromRGB(80, 60, 110),
                        BackgroundTransparency = 0.55,
                        BorderSizePixel = 0,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        Size = UDim2.new(1, 0, 0, 1),
                        Children = {
                          create2("UIGradient", {
                            Transparency = NumberSequence.new({
                              NumberSequenceKeypoint.new(0, 1),
                              NumberSequenceKeypoint.new(0.2, 0),
                              NumberSequenceKeypoint.new(0.8, 0),
                              NumberSequenceKeypoint.new(1, 1),
                            }),
                          }),
                        },
                      }),
                    },
                  }, v471))
                end

                function v473:addParagraph(p312, p313)
                  local content = p313
                  local title5 = p312

                  if type(title5) == "table" then
                    local v594 = title5
                    title5 = v594.Title or v594.Name or "Paragraph"
                    content = v594.Content or v594.Text or v594.Description or ""
                  end

                  local v595 = title5 or "Paragraph"
                  local v596 = content or ""
                  local v597, v598 = util.DescMetrics(v596, Enum.Font.Gotham, 11, 180)
                  local v599 = math.max(34 + v598, 42)

                  local v600 = create2("Frame", {
                    BackgroundColor3 = ThemeColor("Primary"),
                    BackgroundTransparency = 0.45,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, -25, 0, v599),
                    ClipsDescendants = true,
                    Children = {
                      create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
                      create2("TextLabel", {
                        Name = "ParaTitle",
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 12, 0, 6),
                        Size = UDim2.new(1, -24, 0, 16),
                        Font = Enum.Font.GothamBold,
                        Text = v595,
                        TextColor3 = Color3.fromRGB(220, 215, 235),
                        TextSize = 13,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        ZIndex = 3,
                      }),
                      create2("TextLabel", {
                        Name = "ParaContent",
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 12, 0, 24),
                        Size = UDim2.new(1, -24, 0, math.max(v598, 14)),
                        Font = Enum.Font.Gotham,
                        Text = v596,
                        TextColor3 = Color3.fromRGB(155, 150, 175),
                        TextSize = 11,
                        TextWrapped = true,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Top,
                        ZIndex = 3,
                      }),
                    },
                  }, v471)

                  RegisterTranslatable(v600:FindFirstChild("ParaTitle"), v595)
                  RegisterTranslatable(v600:FindFirstChild("ParaContent"), v596)

                  return {
                    SetTitle = function(p314, text14)
                      local paraTitle = v600:FindFirstChild("ParaTitle")

                      if paraTitle then
                        paraTitle.Text = text14
                      end
                    end,
                    SetContent = function(p315, text15)
                      local paraContent = v600:FindFirstChild("ParaContent")

                      if paraContent then
                        paraContent.Text = text15
                      end
                    end,
                    Instance = v600,
                  }
                end

                function v473:addColorPicker(p316, p317, p318, p319, p320, p321)
                  local name15 = p316
                  local default6 = p317
                  local callback7 = p318
                  local condition8 = p320
                  local flag6 = p319

                  if type(name15) == "table" then
                    local v601 = name15
                    name15 = v601.Name or v601.Title or v601.Text or "Color Picker"

                    default6 = v601.Default or v601.Color or v601.Value
                      or Color3.fromRGB(160, 110, 255)

                    callback7 = v601.Callback or v601.Function or callback7
                    flag6 = v601.Flag or v601.SaveKey or v601.savekey or flag6
                    condition8 = v601.Condition or condition8
                  end

                  local color16, v602, v603, v604, v605, v606, v607, v608, v609,
                    colorPreviewChip, svBox, hueBar, rgbDisplay, f55, f56

                  if not checkCondition(condition8) then
                    return v145
                  else
                    callback7 = callback7 or function() end
                    default6 = v125.HexToColor(default6, Color3.fromRGB(160, 110, 255))
                    color16 = default6
                    local v610, v611
                    v602, v610, v611 = color16:ToHSV()
                    v603 = v610
                    v604 = v611
                    v605 = nil

                    if flag6 then
                      save:RegisterKey(flag6)

                      save:RegisterControl(flag6, {
                        Save = function() return v125.ColorToHex(color16) end,
                        Load = function(p322)
                          color16 = v125.HexToColor(p322, color16)
                          local v612
                          v602, v603, v612 = color16:ToHSV()
                          v604 = v612
                          v605(true)
                        end,
                        Reset = function()
                          color16 = default6
                          local v613, v614
                          v602, v613, v614 = color16:ToHSV()
                          v603 = v613
                          v604 = v614
                          v605(true)
                        end,
                      })

                      local get38 = save:Get(flag6, nil)

                      if get38 then
                        color16 = v125.HexToColor(get38, color16)
                        local v615, v616, v617 = color16:ToHSV()
                        v602 = v615
                        v603 = v616
                        v604 = v617
                      end
                    end

                    v606 = false
                    v607 = false
                    v608 = false

                    v609 = create2("Frame", {
                      Name = "ColorPickerFrame",
                      BackgroundColor3 = ThemeColor("Primary"),
                      BackgroundTransparency = 0.4,
                      BorderSizePixel = 0,
                      Size = UDim2.new(1, -25, 0, 32),
                      ClipsDescendants = true,
                      Children = {
                        create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
                        create2("TextLabel", {
                          Name = "CPTitle",
                          BackgroundTransparency = 1,
                          Position = UDim2.new(0, 12, 0, 0),
                          Size = UDim2.new(1, -95, 0, 32),
                          Font = Enum.Font.GothamBold,
                          Text = name15 or "Color Picker",
                          TextColor3 = Color3.fromRGB(215, 210, 230),
                          TextSize = 12,
                          TextXAlignment = Enum.TextXAlignment.Left,
                          TextTruncate = Enum.TextTruncate.AtEnd,
                          ZIndex = 3,
                        }),
                        create2("TextButton", {
                          Name = "ColorPreviewChip",
                          BackgroundColor3 = color16,
                          BorderSizePixel = 0,
                          AnchorPoint = Vector2.new(1, 0.5),
                          Position = UDim2.new(1, -8, 0, 16),
                          Size = UDim2.new(0, 72, 0, 20),
                          AutoButtonColor = false,
                          Text = "",
                          ZIndex = 4,
                          Children = {
                            create2("UICorner", { CornerRadius = UDim.new(0, 4) }),
                            create2("TextLabel", {
                              Name = "HexBadge",
                              BackgroundTransparency = 0.35,
                              BackgroundColor3 = Color3.fromRGB(10, 8, 16),
                              Size = UDim2.new(1, 0, 1, 0),
                              Font = Enum.Font.Code,
                              Text = v125.ColorToHex(color16),
                              TextColor3 = Color3.fromRGB(245, 240, 255),
                              TextSize = 9,
                              TextXAlignment = Enum.TextXAlignment.Center,
                              ZIndex = 5,
                              Children = {
                                create2("UICorner", { CornerRadius = UDim.new(0, 4) }),
                              },
                            }),
                          },
                        }),
                      },
                    }, v471)

                    RegisterTranslatable(v609:FindFirstChild("CPTitle"), name15)
                    f30(v609, name15)
                    colorPreviewChip = v609:FindFirstChild("ColorPreviewChip")

                    local hexBadge = colorPreviewChip
                      and colorPreviewChip:FindFirstChild("HexBadge")

                    local v618 = create2("Frame", {
                      Name = "EditorContainer",
                      BackgroundTransparency = 1,
                      Position = UDim2.new(0, 10, 0, 34),
                      Size = UDim2.new(1, -20, 0, 140),
                      ZIndex = 3,
                      Children = {
                        create2("Frame", {
                          Name = "SVBox",
                          BackgroundColor3 = Color3.fromHSV(v602, 1, 1),
                          BorderSizePixel = 0,
                          Position = UDim2.new(0, 0, 0, 0),
                          Size = UDim2.new(1, -32, 0, 82),
                          ClipsDescendants = true,
                          ZIndex = 4,
                          Children = {
                            create2("UICorner", { CornerRadius = UDim.new(0, 4) }),
                            create2("Frame", {
                              Name = "SatLayer",
                              BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                              BorderSizePixel = 0,
                              Size = UDim2.new(1, 0, 1, 0),
                              ZIndex = 5,
                              Children = {
                                create2("UICorner", { CornerRadius = UDim.new(0, 4) }),
                                create2("UIGradient", {
                                  Transparency = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 0),
                                    NumberSequenceKeypoint.new(1, 1),
                                  }),
                                }),
                              },
                            }),
                            create2("Frame", {
                              Name = "ValLayer",
                              BackgroundColor3 = Color3.fromRGB(0, 0, 0),
                              BorderSizePixel = 0,
                              Size = UDim2.new(1, 0, 1, 0),
                              ZIndex = 6,
                              Children = {
                                create2("UICorner", { CornerRadius = UDim.new(0, 4) }),
                                create2("UIGradient", {
                                  Rotation = 90,
                                  Transparency = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 1),
                                    NumberSequenceKeypoint.new(1, 0),
                                  }),
                                }),
                              },
                            }),
                            create2("Frame", {
                              Name = "PickerDot",
                              AnchorPoint = Vector2.new(0.5, 0.5),
                              BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                              BorderSizePixel = 0,
                              Position = UDim2.new(v603, 0, 1 - v604, 0),
                              Size = UDim2.new(0, 10, 0, 10),
                              ZIndex = 8,
                              Children = {
                                create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
                                create2("Frame", {
                                  AnchorPoint = Vector2.new(0.5, 0.5),
                                  BackgroundColor3 = Color3.fromRGB(20, 16, 28),
                                  BorderSizePixel = 0,
                                  Position = UDim2.new(0.5, 0, 0.5, 0),
                                  Size = UDim2.new(0, 6, 0, 6),
                                  ZIndex = 9,
                                  Children = {
                                    create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
                                  },
                                }),
                              },
                            }),
                          },
                        }),
                        create2("Frame", {
                          Name = "HueBar",
                          BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                          BorderSizePixel = 0,
                          AnchorPoint = Vector2.new(1, 0),
                          Position = UDim2.new(1, 0, 0, 0),
                          Size = UDim2.new(0, 22, 0, 82),
                          ClipsDescendants = true,
                          ZIndex = 4,
                          Children = {
                            create2("UICorner", { CornerRadius = UDim.new(0, 4) }),
                            create2("UIGradient", {
                              Rotation = 90,
                              Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
                                ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
                                ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
                                ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 255)),
                                ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
                                ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
                                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0)),
                              }),
                            }),
                            create2("Frame", {
                              Name = "HueCursor",
                              AnchorPoint = Vector2.new(0.5, 0.5),
                              BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                              BorderSizePixel = 0,
                              Position = UDim2.new(0.5, 0, v602, 0),
                              Size = UDim2.new(1, 0, 0, 3),
                              ZIndex = 7,
                              Children = {
                                create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
                              },
                            }),
                          },
                        }),
                        create2("Frame", {
                          Name = "SwatchesRow",
                          BackgroundTransparency = 1,
                          Position = UDim2.new(0, 0, 0, 88),
                          Size = UDim2.new(1, 0, 0, 20),
                          ZIndex = 4,
                          Children = {
                            create2("UIListLayout", {
                              FillDirection = Enum.FillDirection.Horizontal,
                              SortOrder = Enum.SortOrder.LayoutOrder,
                              Padding = UDim.new(0, 5),
                            }),
                          },
                        }),
                        create2("Frame", {
                          Name = "InfoRow",
                          BackgroundTransparency = 1,
                          Position = UDim2.new(0, 0, 0, 114),
                          Size = UDim2.new(1, 0, 0, 22),
                          ZIndex = 4,
                          Children = {
                            create2("TextLabel", {
                              Name = "RgbDisplay",
                              BackgroundTransparency = 1,
                              Position = UDim2.new(0, 2, 0, 0),
                              Size = UDim2.new(1, -65, 1, 0),
                              Font = Enum.Font.Code,
                              Text = string.format(
                                "RGB: %d, %d, %d", math.floor(color16.R * 255),
                                math.floor(color16.G * 255), math.floor(color16.B * 255)
                              ),
                              TextColor3 = Color3.fromRGB(180, 165, 215),
                              TextSize = 10,
                              TextXAlignment = Enum.TextXAlignment.Left,
                              ZIndex = 5,
                            }),
                            create2("TextButton", {
                              Name = "CopyHexBtn",
                              BackgroundColor3 = Color3.fromRGB(30, 22, 48),
                              BorderSizePixel = 0,
                              AnchorPoint = Vector2.new(1, 0.5),
                              Position = UDim2.new(1, 0, 0.5, 0),
                              Size = UDim2.new(0, 58, 0, 20),
                              Font = Enum.Font.GothamBold,
                              Text = "COPY HEX",
                              TextColor3 = Color3.fromRGB(200, 170, 255),
                              TextSize = 8,
                              AutoButtonColor = false,
                              ZIndex = 5,
                              Children = {
                                create2("UICorner", { CornerRadius = UDim.new(0, 4) }),
                              },
                            }),
                          },
                        }),
                      },
                    }, v609)

                    svBox = v618:FindFirstChild("SVBox")
                    local pickerDot = svBox and svBox:FindFirstChild("PickerDot")
                    hueBar = v618:FindFirstChild("HueBar")
                    local hueCursor = hueBar and hueBar:FindFirstChild("HueCursor")
                    local swatchesRow = v618:FindFirstChild("SwatchesRow")
                    local infoRow = v618:FindFirstChild("InfoRow")
                    rgbDisplay = infoRow and infoRow:FindFirstChild("RgbDisplay")

                    local copyHexBtn = infoRow
                    copyHexBtn = infoRow and infoRow:FindFirstChild("CopyHexBtn")

                    local v619 = {
                      Color3.fromRGB(239, 68, 68), Color3.fromRGB(249, 115, 22),
                      Color3.fromRGB(234, 179, 8), Color3.fromRGB(34, 197, 94),
                      Color3.fromRGB(6, 182, 212), Color3.fromRGB(59, 130, 246),
                      Color3.fromRGB(168, 85, 247), Color3.fromRGB(255, 255, 255),
                    }

                    function v605(p323)
                      color16 = Color3.fromHSV(v602, v603, v604)
                      local v620 = v125.ColorToHex(color16)

                      if colorPreviewChip then
                        colorPreviewChip.BackgroundColor3 = color16
                      end

                      if hexBadge then
                        hexBadge.Text = v620
                      end

                      if svBox then
                        svBox.BackgroundColor3 = Color3.fromHSV(v602, 1, 1)
                      end

                      if pickerDot then
                        pickerDot.Position = UDim2.new(v603, 0, 1 - v604, 0)
                      end

                      if hueCursor then
                        hueCursor.Position = UDim2.new(0.5, 0, v602, 0)
                      end

                      if rgbDisplay then
                        rgbDisplay.Text = string.format(
                          "RGB: %d, %d, %d", math.floor(color16.R * 255),
                          math.floor(color16.G * 255), math.floor(color16.B * 255)
                        )
                      end

                      if flag6 then
                        save:ElementSave(flag6, v620)
                      end

                      if p323 ~= false then
                        pcall(callback7, color16, v620, {
                          R = math.floor(color16.R * 255),
                          G = math.floor(color16.G * 255),
                          B = math.floor(color16.B * 255),
                        })
                      end
                    end

                    for index83, value100 in ipairs(v619) do
                      local v621 = value100

                      create2("TextButton", {
                        Name = "Preset_" .. index83,
                        BackgroundColor3 = v621,
                        BorderSizePixel = 0,
                        Size = UDim2.new(0, 18, 0, 18),
                        Text = "",
                        AutoButtonColor = false,
                        LayoutOrder = index83,
                        ZIndex = 5,
                        Children = { create2("UICorner", { CornerRadius = UDim.new(0, 3) }) },
                      }, swatchesRow).MouseButton1Click:Connect(function()
                        color16 = v621
                        local v622, v623
                        v602, v623, v622 = color16:ToHSV()
                        v603 = v623
                        v604 = v622
                        v605(true)
                      end)
                    end

                    colorPreviewChip.MouseButton1Click:Connect(function()
                      v606 = not v606

                      v4:Tween(
                        v609, { Size = UDim2.new(1, -25, 0, v606 and 184 or 32) }, 0.22,
                        Enum.EasingStyle.Cubic, Enum.EasingDirection.Out
                      )
                    end)

                    if copyHexBtn then
                      copyHexBtn.MouseButton1Click:Connect(function()
                        local v624 = v125.ColorToHex(color16)
                      end)
                    end

                    function f55(p324)
                      if not svBox then
                        return
                      else
                        local absolutePosition9 = svBox.AbsolutePosition
                        local absoluteSize5 = svBox.AbsoluteSize

                        local v625 = math.clamp((p324.Position.X - absolutePosition9.X)
                          / absoluteSize5.X, 0, 1)

                        local clamp = math.clamp
                        local y2 = p324.Position.Y
                        local y3 = absolutePosition9.Y
                        local y4 = absoluteSize5.Y
                        local v626 = clamp((y2 - y3) / y4, 0, 1)
                        v603 = v625
                        v604 = 1 - v626
                        v605(true)
                        return
                      end
                    end

                    svBox.InputBegan:Connect(function(input17)
                      if input17.UserInputType == Enum.UserInputType.MouseButton1
                        or input17.UserInputType == Enum.UserInputType.Touch then
                        v607 = true
                        f55(input17)
                      end
                    end)

                    function f56(p325)
                      if not hueBar then
                        return
                      end

                      v602 = math.clamp((p325.Position.Y - hueBar.AbsolutePosition.Y)
                        / hueBar.AbsoluteSize.Y, 0, 1)

                      v605(true)
                    end

                    hueBar.InputBegan:Connect(function(input18)
                      if input18.UserInputType == Enum.UserInputType.MouseButton1
                        or input18.UserInputType == Enum.UserInputType.Touch then
                        v608 = true
                        f56(input18)
                      end
                    end)

                    userInputService.InputChanged:Connect(function(input19)
                      if input19.UserInputType == Enum.UserInputType.MouseMovement
                        or input19.UserInputType == Enum.UserInputType.Touch then
                        if v607 then
                          f55(input19)
                        elseif v608 then
                          f56(input19)
                        end
                      end
                    end)

                    userInputService.InputEnded:Connect(function(input20)
                      if input20.UserInputType == Enum.UserInputType.MouseButton1
                        or input20.UserInputType == Enum.UserInputType.Touch then
                        v607 = false
                        v608 = false
                      end
                    end)

                    v605(false)

                    return {
                      Set = function(p326, p327)
                        color16 = v125.HexToColor(p327, Color3.fromRGB(160, 110, 255))
                        local v627, v628
                        v602, v628, v627 = color16:ToHSV()
                        v603 = v628
                        v604 = v627
                        v605(true)
                      end,
                      Get = function(p328) return color16 end,
                      GetValue = function(p329) return color16 end,
                      GetHex = function(p330) return v125.ColorToHex(color16) end,
                      Instance = v609,
                    }
                  end
                end

                v473.AddColorPicker = v473.addColorPicker
                v473.addColorPicker = v473.addColorPicker
                v473.AddButton = v473.addButton
                v473.AddToggle = v473.addToggle
                v473.AddSlider = v473.addSlider
                v473.AddDropdown = v473.addDropdown
                v473.AddMultiDropdown = v473.addMultiDropdown
                v473.addMultiDropdown = v473.addMultiDropdown
                v473.AddTextBox = v473.addTextbox
                v473.AddTextbox = v473.addTextbox
                v473.AddInput = v473.addTextbox
                v473.addInput = v473.addTextbox
                v473.AddLabel = v473.addLabel
                v473.AddKeybind = v473.addKeybind
                v473.addKeybind = v473.addKeybind
                v473.AddLine = v473.addLine
                v473.addLine = v473.addLine
                v473.AddDivider = v473.addLine
                v473.addDivider = v473.addLine
                v473.AddParagraph = v473.addParagraph
                v473.addParagraph = v473.addParagraph
                v473.AddButtonGrid = v473.addButtonGrid
                v473.InnerSection = v471
                v473.Section = v470

                return v473
              end
            end

            v469.AddMenu = v469.addMenu
            v469.Scroll = v467
            v469.Layout = v468

            return v469
          end
        end

        v466.AddSection = v466.addSection

        function v466.addSubTab(p331, p332, p333)
          local name16 = p332

          if type(name16) == "table" then
            name16 = name16.Name or name16.Title or "SubTab"
          end

          return p331:addSection(p333):addMenu(name16 or "Main", p333)
        end

        v466.AddSubTab = v466.addSubTab

        general = nil

        function f26()
          if not general then
            general = v466:addSection():addMenu("General")
          end

          return general
        end

        function v466:addButton(...)
          return f26():addButton(...)
        end

        function v466:addToggle(...)
          return f26():addToggle(...)
        end

        function v466:addSlider(...)
          return f26():addSlider(...)
        end

        function v466:addDropdown(...)
          return f26():addDropdown(...)
        end

        function v466:addMultiDropdown(...)
          return f26():addMultiDropdown(...)
        end

        function v466:addTextbox(...)
          return f26():addTextbox(...)
        end

        function v466.addInput(p334, ...)
          return f26():addTextbox(...)
        end

        function v466:addLabel(...)
          return f26():addLabel(...)
        end

        function v466:addKeybind(...)
          return f26():addKeybind(...)
        end

        function v466:addLine(...)
          return f26():addLine(...)
        end

        function v466.addDivider(p335, ...)
          return f26():addLine(...)
        end

        function v466:addParagraph(...)
          return f26():addParagraph(...)
        end

        function v466:addButtonGrid(...)
          return f26():addButtonGrid(...)
        end

        function v466:addColorPicker(...)
          return f26():addColorPicker(...)
        end

        v466.AddButton = v466.addButton
        v466.AddToggle = v466.addToggle
        v466.AddSlider = v466.addSlider
        v466.AddDropdown = v466.addDropdown
        v466.AddMultiDropdown = v466.addMultiDropdown
        v466.AddTextBox = v466.addTextbox
        v466.AddTextbox = v466.addTextbox
        v466.AddInput = v466.addTextbox
        v466.AddLabel = v466.addLabel
        v466.AddKeybind = v466.addKeybind
        v466.AddLine = v466.addLine
        v466.AddDivider = v466.addLine
        v466.AddParagraph = v466.addParagraph
        v466.AddButtonGrid = v466.addButtonGrid
        v466.AddColorPicker = v466.addColorPicker
        v466.addColorPicker = v466.addColorPicker

        return v466
      end
    end
  end

  do
    v459.addTab = v459.AddTab

    v629 = {}
    v629.TierColor = Color3.fromRGB(160, 110, 255)
    v629.TierTag = "COMMUNITY PASS"

    if v125.IsDeveloperBuild() then
      v629.TierColor = Color3.fromRGB(114, 134, 255)
      v629.TierTag = "DEV CLIENT"
    elseif v125.HasKeyAccess() then
      v629.TierColor = Color3.fromRGB(255, 215, 0)
      v629.TierTag = ""
    elseif v132 then
      v629.TierColor = Color3.fromRGB(52, 211, 153)
      v629.TierTag = "FREEMIUM"
    end

    v629.Main = v459:AddTab("Main", "info-quantum")
    v629.LeftCol = v629.Main:addSection()
    v629.RightCol = v629.Main:addSection()

    local scroll = v629.LeftCol.Scroll
    local scroll2 = v629.RightCol.Scroll

    local function f57(p336)
      if not p336 or p336 == "" then
        return "User***"
      else
        local v630 = #p336

        if v630 <= 2 then
          return string.sub(p336, 1, 1) .. "*"
        elseif v630 <= 4 then
          return string.sub(p336, 1, 1) .. string.rep("*", v630 - 2) .. string.sub(p336, -1)
        elseif v630 == 5 then
          return string.sub(p336, 1, 2) .. "*" .. string.sub(p336, 4)
        else
          local v631 = {}

          for i6 = 1, v630 do
            if i6 == 3 or i6 >= 6 and i6 < v630 then
              table.insert(v631, "*")
            else
              table.insert(v631, string.sub(p336, i6, i6))
            end
          end

          return table.concat(v631)
        end
      end
    end

    local displayName = localPlayer and localPlayer.DisplayName or "Operator"
    local name17 = localPlayer and localPlayer.Name
    local text16 = f57(displayName)
    local v632 = f57(name17 or "unknown")
    local v633 = f57((tostring(localPlayer and localPlayer.UserId or "0")))

    v629.ProfileCard = create2("Frame", {
      Name = "UserInfoCard",
      BackgroundColor3 = Color3.fromRGB(18, 14, 28),
      BackgroundTransparency = 0.2,
      BorderSizePixel = 0,
      Size = UDim2.new(1, -6, 0, 122),
      ClipsDescendants = true,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 8) }),
        create2("Frame", {
          Name = "HeaderRow",
          BackgroundTransparency = 1,
          Position = UDim2.new(0, 10, 0, 8),
          Size = UDim2.new(1, -20, 0, 18),
          ZIndex = 2,
          Children = {
            create2("TextLabel", {
              Name = "CardTitle",
              BackgroundTransparency = 1,
              Position = UDim2.new(0, 0, 0, 0),
              Size = UDim2.new(1, 0, 1, 0),
              Font = Enum.Font.GothamBold,
              Text = "USER INFO",
              TextColor3 = Color3.fromRGB(205, 190, 235),
              TextSize = 9,
              TextXAlignment = Enum.TextXAlignment.Left,
              ZIndex = 3,
            }),
          },
        }),
        create2("Frame", {
          BackgroundColor3 = Color3.fromRGB(32, 24, 46),
          BackgroundTransparency = 0.35,
          BorderSizePixel = 0,
          Position = UDim2.new(0, 10, 0, 30),
          Size = UDim2.new(1, -20, 0, 1),
          ZIndex = 2,
        }),
        create2("Frame", {
          Name = "AvatarFrame",
          BackgroundColor3 = Color3.fromRGB(26, 18, 40),
          BorderSizePixel = 0,
          Position = UDim2.new(0, 10, 0, 37),
          Size = UDim2.new(0, 42, 0, 42),
          ZIndex = 2,
          Children = {
            create2("UICorner", { CornerRadius = UDim.new(1, 0) }),
            create2("ImageLabel", {
              Name = "AvatarImg",
              BackgroundTransparency = 1,
              Size = UDim2.new(1, 0, 1, 0),
              Image = "rbxasset://textures/ui/GuiImagePlaceholder.png",
              ScaleType = Enum.ScaleType.Fit,
              ZIndex = 3,
              Children = { create2("UICorner", { CornerRadius = UDim.new(1, 0) }) },
            }),
          },
        }),
        create2("TextLabel", {
          Name = "DisplayNameLabel",
          BackgroundTransparency = 1,
          Position = UDim2.new(0, 60, 0, 37),
          Size = UDim2.new(1, -70, 0, 15),
          Font = Enum.Font.GothamBold,
          Text = text16,
          TextColor3 = Color3.fromRGB(255, 255, 255),
          TextSize = 13,
          TextTruncate = Enum.TextTruncate.AtEnd,
          TextXAlignment = Enum.TextXAlignment.Left,
          ZIndex = 2,
        }),
        create2("TextLabel", {
          Name = "UsernameLabel",
          BackgroundTransparency = 1,
          Position = UDim2.new(0, 60, 0, 52),
          Size = UDim2.new(1, -70, 0, 13),
          Font = Enum.Font.Gotham,
          Text = "@" .. v632,
          TextColor3 = Color3.fromRGB(175, 155, 215),
          TextSize = 10,
          TextTruncate = Enum.TextTruncate.AtEnd,
          TextXAlignment = Enum.TextXAlignment.Left,
          ZIndex = 2,
        }),
        create2("TextLabel", {
          Name = "UidLabel",
          BackgroundTransparency = 1,
          Position = UDim2.new(0, 60, 0, 66),
          Size = UDim2.new(1, -70, 0, 12),
          Font = Enum.Font.Gotham,
          Text = "UID: " .. v633,
          TextColor3 = Color3.fromRGB(130, 115, 160),
          TextSize = 8,
          TextTruncate = Enum.TextTruncate.AtEnd,
          TextXAlignment = Enum.TextXAlignment.Left,
          ZIndex = 2,
        }),
        create2("Frame", {
          BackgroundColor3 = Color3.fromRGB(32, 24, 46),
          BackgroundTransparency = 0.35,
          BorderSizePixel = 0,
          Position = UDim2.new(0, 10, 0, 84),
          Size = UDim2.new(1, -20, 0, 1),
          ZIndex = 2,
        }),
        create2("TextLabel", {
          Name = "DevLabel",
          BackgroundTransparency = 1,
          Position = UDim2.new(0, 10, 0, 89),
          Size = UDim2.new(1, -20, 0, 14),
          Font = Enum.Font.GothamBold,
          Text = "PersianJJS",
          TextColor3 = Color3.fromRGB(240, 230, 255),
          TextSize = 10,
          TextXAlignment = Enum.TextXAlignment.Left,
          ZIndex = 2,
        }),
        create2("TextLabel", {
          Name = "LibLabel",
          BackgroundTransparency = 1,
          Position = UDim2.new(0, 10, 0, 104),
          Size = UDim2.new(1, -20, 0, 13),
          Font = Enum.Font.Gotham,
          Text = "Library < Flazhy",
          TextColor3 = Color3.fromRGB(165, 145, 205),
          TextSize = 9,
          TextXAlignment = Enum.TextXAlignment.Left,
          ZIndex = 2,
        }),
      },
    }, scroll)

    task.defer(function()
      if localPlayer and localPlayer.UserId then
        pcall(function()
          local getUserThumbnailAsync = players:GetUserThumbnailAsync(
            localPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100
          )

          local findFirstChild2 = v629.ProfileCard:FindFirstChild("AvatarFrame", true)

          if findFirstChild2 then
            local avatarImg = findFirstChild2:FindFirstChild("AvatarImg")

            if avatarImg then
              avatarImg.Image = getUserThumbnailAsync
            end
          end
        end)
      end
    end)

    v629.DiagCard = create2("Frame", {
      Name = "LiveDiagnosticsCard",
      BackgroundColor3 = Color3.fromRGB(18, 14, 28),
      BackgroundTransparency = 0.2,
      BorderSizePixel = 0,
      Size = UDim2.new(1, -6, 0, 134),
      ClipsDescendants = true,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 8) }),
        create2("Frame", {
          Name = "HeaderRow",
          BackgroundTransparency = 1,
          Position = UDim2.new(0, 10, 0, 8),
          Size = UDim2.new(1, -20, 0, 18),
          ZIndex = 2,
          Children = {
            create2("TextLabel", {
              Name = "CardTitle",
              BackgroundTransparency = 1,
              Position = UDim2.new(0, 0, 0, 0),
              Size = UDim2.new(1, 0, 1, 0),
              Font = Enum.Font.GothamBold,
              Text = "SYSTEM TELEMETRY",
              TextColor3 = Color3.fromRGB(210, 195, 240),
              TextSize = 9,
              TextXAlignment = Enum.TextXAlignment.Left,
              ZIndex = 3,
            }),
          },
        }),
        create2("Frame", {
          BackgroundColor3 = Color3.fromRGB(32, 24, 46),
          BackgroundTransparency = 0.35,
          BorderSizePixel = 0,
          Position = UDim2.new(0, 10, 0, 28),
          Size = UDim2.new(1, -20, 0, 1),
          ZIndex = 2,
        }),
      },
    }, scroll)

    function v629.MakeDiagTile(name18, text17, text18, position3, p337)
      return create2("Frame", {
        Name = name18,
        BackgroundColor3 = Color3.fromRGB(25, 18, 38),
        BackgroundTransparency = 0.3,
        BorderSizePixel = 0,
        Position = position3,
        Size = UDim2.new(0.5, -3, 0, 46),
        ZIndex = 2,
        Children = {
          create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
          create2("TextLabel", {
            Name = "Title",
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 8, 0, 5),
            Size = UDim2.new(1, -12, 0, 12),
            Font = Enum.Font.Gotham,
            Text = text17,
            TextColor3 = Color3.fromRGB(150, 130, 185),
            TextSize = 8,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 3,
          }),
          create2("TextLabel", {
            Name = "Val",
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 8, 0, 18),
            Size = UDim2.new(1, -12, 0, 20),
            Font = Enum.Font.GothamBold,
            Text = text18,
            TextColor3 = Color3.fromRGB(240, 235, 255),
            TextSize = 13,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 3,
          }),
        },
      }, p337):FindFirstChild("Val")
    end

    v629.FpsValLabel = v629.MakeDiagTile(
      "FpsTile", "FPS", "60 FPS", UDim2.new(0, 10, 0, 34), v629.DiagCard
    )

    v629.PingValLabel = v629.MakeDiagTile(
      "PingTile", "NETWORK PING", "0 ms", UDim2.new(0.5, 3, 0, 34), v629.DiagCard
    )

    v629.UptimeValLabel = v629.MakeDiagTile(
      "UptimeTile", "UPTIME", "00:00:00", UDim2.new(0, 10, 0, 84), v629.DiagCard
    )

    v629.PlayersValLabel = v629.MakeDiagTile(
      "PlayersTile", "PLAYERS", "1 / 1", UDim2.new(0.5, 3, 0, 84), v629.DiagCard
    )

    v629.sessionStartTick = tick()

    task.spawn(function()
      while v162 and v162.Parent and v629.DiagCard and v629.DiagCard.Parent do
        local v634 = math.floor(tick() - v629.sessionStartTick)

        local v635 = string.format(
          "%02d:%02d:%02d", math.floor(v634 / 3600), math.floor(v634 % 3600 / 60), v634 % 60
        )

        if v629.FpsValLabel and v629.FpsValLabel.Parent then
          v629.FpsValLabel.Text = tostring(60) .. " FPS"
          v629.FpsValLabel.TextColor3 = Color3.fromRGB(110, 240, 160)
        end

        if v629.PingValLabel and v629.PingValLabel.Parent then
          v629.PingValLabel.Text = tostring(0) .. " ms"
          v629.PingValLabel.TextColor3 = Color3.fromRGB(110, 240, 160)
        end

        if v629.UptimeValLabel and v629.UptimeValLabel.Parent then
          v629.UptimeValLabel.Text = v635
        end

        if v629.PlayersValLabel and v629.PlayersValLabel.Parent then
          v629.PlayersValLabel.Text = string.format("%d / %d", 1, 1)
        end

        task.wait(1)
      end
    end)

    v629.FavCard = create2("Frame", {
      Name = "PinnedShortcutsCard",
      BackgroundColor3 = Color3.fromRGB(18, 14, 28),
      BackgroundTransparency = 0.2,
      BorderSizePixel = 0,
      Size = UDim2.new(1, -6, 0, 229),
      AutomaticSize = Enum.AutomaticSize.Y,
      ClipsDescendants = true,
      Children = {
        create2("UICorner", { CornerRadius = UDim.new(0, 8) }),
        create2("Frame", {
          Name = "HeaderRow",
          BackgroundTransparency = 1,
          Position = UDim2.new(0, 10, 0, 8),
          Size = UDim2.new(1, -20, 0, 18),
          ZIndex = 2,
          Children = {
            create2("TextLabel", {
              Name = "CardTitle",
              BackgroundTransparency = 1,
              Position = UDim2.new(0, 0, 0, 0),
              Size = UDim2.new(1, -110, 1, 0),
              Font = Enum.Font.GothamBold,
              Text = "PINNED SHORTCUTS",
              TextColor3 = Color3.fromRGB(255, 225, 140),
              TextSize = 9,
              TextXAlignment = Enum.TextXAlignment.Left,
              ZIndex = 3,
            }),
            create2("TextLabel", {
              Name = "CardTip",
              BackgroundTransparency = 1,
              Position = UDim2.new(1, -110, 0, 0),
              Size = UDim2.new(0, 110, 1, 0),
              Font = Enum.Font.Gotham,
              Text = "Right-Click / Double-Tap",
              TextColor3 = Color3.fromRGB(150, 130, 180),
              TextSize = 8,
              TextXAlignment = Enum.TextXAlignment.Right,
              ZIndex = 3,
            }),
          },
        }),
        create2("Frame", {
          BackgroundColor3 = Color3.fromRGB(32, 24, 46),
          BackgroundTransparency = 0.35,
          BorderSizePixel = 0,
          Position = UDim2.new(0, 10, 0, 28),
          Size = UDim2.new(1, -20, 0, 1),
          ZIndex = 2,
        }),
        create2("Frame", {
          Name = "FavHostContainer",
          BackgroundTransparency = 1,
          Position = UDim2.new(0, 8, 0, 34),
          Size = UDim2.new(1, -16, 0, 0),
          AutomaticSize = Enum.AutomaticSize.Y,
          ZIndex = 2,
          Children = {
            create2("UIListLayout", {
              SortOrder = Enum.SortOrder.LayoutOrder,
              Padding = UDim.new(0, 4),
            }),
            create2("UIPadding", { PaddingBottom = UDim.new(0, 8) }),
          },
        }),
      },
    }, scroll2)
  end

  do
    local findFirstChild3 = v629.FavCard:FindFirstChild("FavHostContainer", true)

    function v154.Refresh()
      if not findFirstChild3 or not findFirstChild3.Parent then
        return
      else
        for index84, value101 in ipairs(findFirstChild3:GetChildren()) do
          if value101:IsA("TextButton")
            or value101:IsA("Frame") and value101.Name == "EmptyState" then
            value101:Destroy()
          end
        end

        local list2 = v154.List

        if #list2 == 0 then
          create2("Frame", {
            Name = "EmptyState",
            BackgroundColor3 = Color3.fromRGB(24, 18, 36),
            BackgroundTransparency = 0.35,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 160),
            ZIndex = 3,
            Children = {
              create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
              create2("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 10, 0, 52),
                Size = UDim2.new(1, -20, 0, 18),
                Font = Enum.Font.GothamBold,
                Text = "★  No Shortcuts Pinned Yet",
                TextColor3 = Color3.fromRGB(210, 190, 240),
                TextSize = 10,
                TextXAlignment = Enum.TextXAlignment.Center,
                ZIndex = 4,
              }),
              create2("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 10, 0, 76),
                Size = UDim2.new(1, -20, 0, 32),
                Font = Enum.Font.Gotham,
                Text = [[
PC: right-click any toggle, button, or slider
Mobile: double-tap control to pin here]],
                TextColor3 = Color3.fromRGB(150, 130, 180),
                TextSize = 9,
                TextXAlignment = Enum.TextXAlignment.Center,
                ZIndex = 4,
              }),
            },
          }, findFirstChild3)

          return
        end

        for index85, value102 in ipairs(list2) do
          local v636 = v154.Entries[value102]
          local title6 = v636 and v636.title

          local match4 = title6
          match4 = title6 or value102:match("([^|]+)$") or value102

          local text19 = v636 and (v636.tabTitle or "") .. " › " .. (v636.menuTitle or "")
            or ""

          create2("TextButton", {
            BackgroundColor3 = Color3.fromRGB(26, 19, 40),
            BackgroundTransparency = 0.2,
            Size = UDim2.new(1, 0, 0, 34),
            Text = "",
            AutoButtonColor = false,
            LayoutOrder = index85,
            ZIndex = 3,
            Children = {
              create2("UICorner", { CornerRadius = UDim.new(0, 6) }),
              create2("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 10, 0, 2),
                Size = UDim2.new(1, -20, 0, 16),
                Font = Enum.Font.GothamBold,
                Text = "★  " .. match4,
                TextColor3 = Color3.fromRGB(255, 220, 140),
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                ZIndex = 4,
              }),
              create2("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 10, 0, 18),
                Size = UDim2.new(1, -20, 0, 12),
                Font = Enum.Font.Gotham,
                Text = text19,
                TextColor3 = Color3.fromRGB(160, 140, 190),
                TextSize = 9,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                ZIndex = 4,
              }),
            },
          }, findFirstChild3).MouseButton1Click:Connect(function()
            if v636 then
              v125.NavigateToSearchEntry(v636)
            end
          end)
        end

        return
      end
    end

    task.defer(function()
      if v154.Refresh then
        v154.Refresh()
      end

      task.delay(1.5, function()
        if v154.Refresh then
          v154.Refresh()
        end
      end)
    end)

    task.defer(function() pcall(v125.SyncKeyAccess) end)

    ScheduleRefreshAllLayouts()

    local function f58()
      if typeof(getgenv) == "function" then
        local v637 = getgenv()

        if v637 and v637.AutoCloseUI ~= nil then
          return v637.AutoCloseUI == true
        end
      end

      if _G and _G.AutoCloseUI ~= nil then
        return _G.AutoCloseUI == true
      end

      if p96 and p96.AutoCloseUI ~= nil then
        return p96.AutoCloseUI == true
      end

      return false
    end

    local function f59()
      local v638 = f58()
      ScheduleRefreshAllLayouts()
      v393.Visible = true
      v394.Visible = true

      if v638 then
        v412 = false
        v180.Visible = false
        v394.Size = UDim2.new(1, 0, 1, 0)
      else
        v412 = true
        v180.Visible = true

        local currentEffectiveScale2 = v125.CurrentEffectiveScale
            and v125.CurrentEffectiveScale > 0 and v125.CurrentEffectiveScale
          or v165 and v165.Scale > 0 and v165.Scale
          or 1

        local get39 = save:Get("_opt_UITransparency", 0.05)
        v165.Scale = currentEffectiveScale2 * 0.94
        v180.BackgroundTransparency = math.min(1, get39 + 0.3)

        v4:Tween(
          v165, { Scale = currentEffectiveScale2 }, 0.22, Enum.EasingStyle.Quart,
          Enum.EasingDirection.Out
        )

        v4:Tween(
          v180, { BackgroundTransparency = get39 }, 0.2, Enum.EasingStyle.Quart,
          Enum.EasingDirection.Out
        )
      end

      ScheduleRefreshAllLayouts()
    end

    f59()

    v459.IsDeveloper = v125.IsDeveloperBuild
    v459.IsPremium = v125.HasKeyAccess
    v459.ToggleUI = f8
    v459.Favorites = v154
  end

  function v459.Destroy()
    v3:DestroyGui()
  end

  function v459:Notify(p338, p339)
    return v3.Notification:Notify(p338, p339)
  end

  v459.notify = v459.Notify

  return v459
end

v3.CreateWindow = v3.CreateWindow
v3.createWindow = v3.CreateWindow
v3.DestroyGui = v3.DestroyGui
v3.destroyGui = v3.DestroyGui

return v3

]====]
  local uiChunk, uiError = loadstring(uiLibrarySource)
  if not uiChunk then error("PersianJJS UI library: " .. tostring(uiError)) end
  devNiulaiLua = uiChunk()
  materialEnemies = utilBloxFruitModulePreloadDataLua.MaterialEnemies
  quests = utilBloxFruitModulePreloadDataLua.QUESTS
  bossList = utilBloxFruitModulePreloadDataLua.BossList
  itemsToBuy = utilBloxFruitModulePreloadDataLua.ItemsToBuy
  islands = utilBloxFruitModulePreloadDataLua.Islands

  v35 = {
    ["Black Leg"] = { Npc = "Dark Step Teacher", Remote = { "BuyBlackLeg" } },
    Electro = { Npc = "Mad Scientist", Remote = { "BuyElectro" } },
    ["Fishman Karate"] = { Npc = "Water Kung-fu Teacher", Remote = { "BuyFishmanKarate" } },
    ["Dragon Claw"] = {
      Npc = "Sabi",
      Remote = {
        { "BlackbeardReward", "DragonClaw", "1" }, { "BlackbeardReward", "DragonClaw", "2" },
      },
    },
    Superhuman = { Npc = "Martial Arts Master", Remote = { "BuySuperhuman" } },
    ["Death Step"] = { Npc = "Phoeyu, the Reformed", Remote = { "BuyDeathStep" } },
    ["Sharkman Karate"] = { Npc = "Sharkman Teacher", Remote = { "BuySharkmanKarate" } },
    ["Electric Claw"] = { Npc = "Previous Hero", Remote = { "BuyElectricClaw" } },
    ["Dragon Talon"] = { Npc = "Uzoth", Remote = { "BuyDragonTalon" } },
    Godhuman = { Npc = "Ancient Monk", Remote = { "BuyGodhuman" } },
    ["Sanguine Art"] = {
      Npc = "Shafi",
      Remote = { { "BuySanguineArt", true }, { "BuySanguineArt" } },
    },
  }

  swordData = utilBloxFruitModulePreloadDataLua.SwordData

  v16 = {
    CurrentDracoStage = 1,
    DracoSequence = utilBloxFruitModulePreloadDataLua.DracoSequence
      or { "Relic1", "EndRelic1", "Relic2", "EndRelic2", "Relic3", "EndRelic3" },
    SwordList = utilBloxFruitModulePreloadDataLua.SwordList or { "Shizu", "Saishi", "Oroshi" },
    ActiveSword = nil,
    JoinTime = os.time(),
    CamLockConn = nil,
    BlueMoonState = "FIND_ISLAND",
  }

  function v33:IsReady(p9)
    if not p9 or not p9.Parent or not p9:IsDescendantOf(v4) then
      return false
    elseif p9:FindFirstChild("Ignored") then
      return false
    elseif p9.Parent == boats or p9:GetAttribute("IsBoat") or p9.Name:find("Brigade")
      or p9.Name:find("Boat") or p9.Name:find("Ship") then
      local health = p9:FindFirstChild("Health")

      if health
        and (health:IsA("ValueBase") and health.Value <= 0
          or type(health.Value) == "number" and health.Value <= 0) then
        return false
      else
        local humanoid = p9:FindFirstChildOfClass("Humanoid") or p9:FindFirstChild("Humanoid")

        if humanoid
          and (humanoid:IsA("Humanoid") and humanoid.Health <= 0
            or humanoid:IsA("ValueBase") and humanoid.Value <= 0) then
          return false
        end

        if p9:GetAttribute("Dead") == true or p9:GetAttribute("Sunk") == true then
          return false
        else
          local engine = p9:FindFirstChild("Engine") or p9.PrimaryPart
            or p9:FindFirstChildWhichIsA("BasePart")

          if not engine or engine.Position.Y < -15 then
            return false
          end

          return true
        end
      end
    elseif p9.Parent == seaBeasts then
      local health2 = p9:FindFirstChild("Health")
      return health2 and health2.Value > 0
    else
      local humanoid2 = p9:FindFirstChildOfClass("Humanoid")
      local humanoidRootPart2 = p9:FindFirstChild("HumanoidRootPart") or p9.PrimaryPart

      if humanoid2 and humanoid2.Health > 0 and humanoidRootPart2 then
        return true
      end

      return false
    end
  end

  v17 = {
    StartTime = tick(),
    StartLevel = level and level.Value or 0,
    StartBeli = beli and beli.Value or 0,
    StartFragments = fragments and fragments.Value or 0,
    LastDataLogTick = 0,
    LastErrorTick = {},
    ErrorLogs = {},
    FarmsCompleted = 0,
    ChestsCollected = 0,
    MobsKilled = 0,
    BossesKilled = 0,
    LevelGained = 0,
    BeliGained = 0,
    FragmentsGained = 0,
    ActiveFarm = "None",
  }

  v36 = nil

  v36 = {
    CleanMemory = function() end,
    ClearDebris = function()
      pcall(function()
        local v61, v62 = v4:GetChildren()

        for key2, value2 in next, v61, v62 do
          if value2:IsA("Tool")
            and (not value2.Parent or not value2.Parent:FindFirstChildOfClass("Humanoid")) then
            value2:Destroy()
          elseif value2.Name == "Debris" or value2.Name == "Effect"
            or value2.Name == "Effects" then
            value2:ClearAllChildren()
          elseif value2:IsA("BasePart")
            and (value2.Name:find("Slash") or value2.Name:find("HitEffect")
              or value2.Name:find("Particle") or value2.Name:find("Explosion")) then
            value2:Destroy()
          end
        end

        if v4:FindFirstChild("Characters") then
          local v63, v64 = v4.Characters:GetChildren()

          for key3, value3 in next, v63, v64 do
            local humanoid3 = value3:FindFirstChildOfClass("Humanoid")

            if humanoid3 and humanoid3.Health <= 0 and value3 ~= localPlayer.Character then
              value3:Destroy()
            end
          end
        end
      end)
    end,
    ClearNew = function(p10)
      if p10 then
        table.clear(p10)
        return p10
      end

      return {}
    end,
    CreateDictionary = function(p11, p12)
      local v65 = {}
      local v66 = p12 ~= nil and p12 or true

      if p11 then
        for k = 1, #p11 do
          v65[p11[k]] = v66
        end
      end

      return v65
    end,
    CreateAutoCache = function(fn)
      local v67 = {}

      setmetatable(v67, {
        __index = function(object, key4)
          if key4 == nil then
            return nil
          else
            local v68 = fn(key4)
            rawset(object, key4, v68)
            return v68
          end
        end,
      })

      return v67
    end,
    FastMode = false,
    SetFastMode = function(p13, p14)
      local v69 = p13

      if type(v69) == "table" and v69 == v36 then
        v69 = p14
      end

      if v69 == nil then
        v69 = true
      end

      v36.FastMode = v69

      spawn(function()
        pcall(function()
          local playerGui = localPlayer and localPlayer:FindFirstChild("PlayerGui")
          local main = playerGui and playerGui:FindFirstChild("Main")
          local settingsMenu = main and main:FindFirstChild("SettingsMenu")
          local content = settingsMenu and settingsMenu:FindFirstChild("Content")
          local scrollingFrame = content and content:FindFirstChild("ScrollingFrame")
          local fastMode = scrollingFrame and scrollingFrame:FindFirstChild("FastMode")

          if fastMode then
            local firstButton = v69 and fastMode:FindFirstChild("FirstButton")
              or fastMode:FindFirstChild("SecondButton")

            if firstButton and firstButton:IsA("GuiButton") then
              if firesignal then
                firesignal(firstButton.Activated)
              end
            end
          end
        end)
      end)

      return v36.FastMode
    end,
  }

  clearNew = v36.ClearNew
  v37 = nil

  v38 = {
    {
      Text = "Stop Hop",
      Callback = function()
        if v37 and v37.StopHop then
          v37.StopHop()
        end
      end,
    },
  }

  v37 = {
    Phase = 1,
    PhaseStart = tick(),
    LastHop = tick(),
    LastRejoin = tick(),
    LastFruitRoll = 0,
    _IsHopping = false,
    _CancelHop = false,
    StopHop = function()
      v37._CancelHop = true
      v37._IsHopping = false

      if v22 then
        for key5 in pairs(v22) do
          v22[key5] = false
        end
      end

      for index, value4 in ipairs({}) do
        local v70 = value4

        if v19 then
          v19[v70] = false
        end

        if v33 and v33.Toggles and v33.Toggles[v70] and v33.Toggles[v70].Update then
          pcall(function() v33.Toggles[v70].Update(false) end)
        end
      end

      if v33 and v33.SendNotify then
        v33:SendNotify("AFK Farm", "AFK farm & server hop stopped.", 3)
      end
    end,
    ServerHop = function(p15, p16)
      v37._CancelHop = false

      spawn(function()
        v37._IsHopping = true
        local v71 = p15 or v19 and tonumber(v19.HopDelay) or 0

        if v71 > 0 then
          if v33 and v33.SendNotify then
            v33:SendNotify(
              "Server Hop", string.format("Hopping server in %d seconds...", math.floor(v71)),
              math.min(math.floor(v71), 5), v38
            )
          end

          local total = 0

          while total < v71 do
            if v37._CancelHop then
              v37._IsHopping = false
              return
            end

            task.wait(0.2)
            total = total + 0.2
          end
        end

        if v37._CancelHop then
          v37._IsHopping = false
          return
        end

        local v72 = false

        for m = 1, 100 do
          local v73 = m

          if v37._CancelHop then
            break
          end

          spawn(function()
            if v72 or v37._CancelHop then
              return
            else
              local v74, v75 = pcall(function() return v5.__ServerBrowser:InvokeServer(v73) end)

              if v74 and type(v75) == "table" then
                for key6, value5 in pairs(v75) do
                  local v76 = key6

                  if not v72 and not v37._CancelHop and type(value5) == "table" and value5.Count
                    and value5.Count < 12 and v76 ~= game.JobId then
                    v72 = true

                    if v33 and v33.SendNotify then
                      v33:SendNotify(
                        "Hopping", "Server found! Teleporting...", 5, nil, "ServerHop"
                      )
                    end

                    pcall(function()
                      if not v37._CancelHop then
                        v5.__ServerBrowser:InvokeServer("teleport", v76)
                      end
                    end)
                  end
                end
              end

              return
            end
          end)
        end

        v37._IsHopping = false
      end)
    end,
    Rejoin = function()
      if v33 and v33.SendNotify then
        v33:SendNotify("Rejoin", "Rejoining current server...", 3)
      end

      pcall(function() v5.__ServerBrowser:InvokeServer("teleport", game.JobId) end)
    end,
  }

  v33.StopAfkFarm = v37.StopHop

  function f6(p17, p18)
    if v22[p17] then
      return
    else
      local v77 = os.clock()

      if p18 and v77 - (v21[p17] or 0) < p18 then
        return
      end

      pcall(function() v12:ClearError() end)

      v37._CancelHop = false
      v37._IsJoiningActive = true

      v22[p17] = true
      v21[p17] = v77

      spawn(function()
        local function f21()
          v22[p17] = false
          v37._IsJoiningActive = false
        end

        local v78, v79 = pcall(f8, {
          Url = "https://api.quantumonyx.cc" .. "/api/logs/" .. tostring(p17):lower(),
          Method = "GET",
          Headers = { ["Content-Type"] = "application/json" },
        })

        local cancelHop = not v78 or not v79 or v79.StatusCode ~= 200 or v37._CancelHop
        local v80

        if cancelHop then
          return f21()
        else
          local v81 = (v10:JSONDecode(v79.Body) or {})[tostring(p17):lower()]

          if not v81 or #v81 == 0 then
            f21()
            v37.ServerHop(0, true)
            return
          end

          v80 = nil

          for n = #v81, 1, -1 do
            local v82 = v81[n]
            local jobId = v82.jobId and f9(v82.jobId)

            if jobId and jobId ~= "" and jobId ~= game.JobId then
              if not v82.placeId or tostring(v82.placeId) == tostring(game.PlaceId) then
                v80 = jobId
                break
              end
            end
          end

          if not v80 or v37._CancelHop then
            f21()
            v37.ServerHop(0, true)
            return
          end

          pcall(function() v5.__ServerBrowser:InvokeServer("teleport", v80) end)
          f21()
          return
        end
      end)

      return
    end
  end

  v33.JoinAPI = f6

  local function f22()
    local count2 = 0
    local v83 = false
    local v84 = false

    local v85 = {
      Sea_1 = {
        Inside = Vector3.new(61170.05, -2, 1952.83),
        Outside = Vector3.new(4050.31, -1.69, -1814.12),
      },
      Sea_2 = {
        Inside = Vector3.new(920.48, 154.9, 32838.96),
        Outside = Vector3.new(-6496.9, 89.04, -116.51),
      },
      Sea_3 = {
        Inside = Vector3.new(11426, -2155, 9732),
        Outside = Vector3.new(-16224, 9, 439),
      },
    }

    local v86 = {
      Sea1 = {
        {
          { Vector3.new(4050.31, -1.69, -1814.12), Vector3.new(61163.85, 11.68, 1819.78) },
          Req = "None",
        },
        {
          { Vector3.new(61170.05, -2, 1952.83), Vector3.new(3864.69, 6.74, -1926.21) },
          Req = "None",
        },
      },
      Sea2 = {
        {
          { Vector3.new(-6496.9, 89, -116.5), Vector3.new(923.2, 127, 32852.8) },
          Req = "GhostShip",
        },
        {
          { Vector3.new(920.5, 154.9, 32838.9), Vector3.new(-6508.6, 89, -132.8) },
          Req = "None",
        },
        {
          { Vector3.new(-287, 306.1, 592.9), Vector3.new(2284.9, 15.5, 902.5) },
          Req = "Flamingo",
        },
        { { Vector3.new(2284.9, 15.5, 910.5), Vector3.new(-287, 306.1, 600.9) }, Req = "None" },
        {
          { Vector3.new(2284.9, 15.5, 910.5), Vector3.new(-287, 306.1, 600.9) },
          { Vector3.new(-6496.9, 89, -116.5), Vector3.new(923.2, 127, 32852.8) },
          Req = "GhostShip",
        },
        {
          { Vector3.new(920.5, 154.9, 32838.9), Vector3.new(-6508.6, 89, -132.8) },
          { Vector3.new(-287, 306.1, 592.9), Vector3.new(2284.9, 15.5, 902.5) },
          Req = "Flamingo",
        },
      },
      Sea3 = {
        { { Vector3.new(-5060.4, 318.5, -3193.2), Vector3.new(-12463.6, 378.3, -7566.1) } },
        { { Vector3.new(-5027, 318.5, -3206.7), Vector3.new(5650.9, 1017.3, -350.4) } },
        { { Vector3.new(-5097.1, 318.5, -3178.4), Vector3.new(-16799.1, 84.3, 291.1) } },
        { { Vector3.new(-12463.6, 378.3, -7566.1), Vector3.new(-5060.4, 318.5, -3193.2) } },
        { { Vector3.new(5650.9, 1017.3, -350.4), Vector3.new(-5027, 318.5, -3206.7) } },
        { { Vector3.new(-16799.1, 84.3, 291.1), Vector3.new(-5097.1, 318.5, -3178.4) } },
        {
          { Vector3.new(-12463.6, 378.3, -7566.1), Vector3.new(-5060.4, 318.5, -3193.2) },
          { Vector3.new(-5027, 318.5, -3206.7), Vector3.new(5650.9, 1017.3, -350.4) },
        },
        {
          { Vector3.new(-12463.6, 378.3, -7566.1), Vector3.new(-5060.4, 318.5, -3193.2) },
          { Vector3.new(-5097.1, 318.5, -3178.4), Vector3.new(-16799.1, 84.3, 291.1) },
        },
        {
          { Vector3.new(5650.9, 1017.3, -350.4), Vector3.new(-5027, 318.5, -3206.7) },
          { Vector3.new(-5060.4, 318.5, -3193.2), Vector3.new(-12463.6, 378.3, -7566.1) },
        },
        {
          { Vector3.new(5650.9, 1017.3, -350.4), Vector3.new(-5027, 318.5, -3206.7) },
          { Vector3.new(-5097.1, 318.5, -3178.4), Vector3.new(-16799.1, 84.3, 291.1) },
        },
        {
          { Vector3.new(-16799.1, 84.3, 291.1), Vector3.new(-5097.1, 318.5, -3178.4) },
          { Vector3.new(-5060.4, 318.5, -3193.2), Vector3.new(-12463.6, 378.3, -7566.1) },
        },
        {
          { Vector3.new(-16799.1, 84.3, 291.1), Vector3.new(-5097.1, 318.5, -3178.4) },
          { Vector3.new(-5027, 318.5, -3206.7), Vector3.new(5650.9, 1017.3, -350.4) },
        },
      },
    }

    local v87 = 0

    local function f23(p19)
      if not p19 then
        return
      else
        character = p19
        local waitForChild4 = p19.WaitForChild
        waitForChild = p19:WaitForChild("Humanoid", 10)
        waitForChild2 = waitForChild4(p19, "HumanoidRootPart", 10)
        return
      end
    end

    localPlayer.CharacterAdded:Connect(f23)

    if localPlayer.Character then
      f23(localPlayer.Character)
    end

    local function f24()
      return waitForChild2 and waitForChild2.Parent and waitForChild and waitForChild.Parent
        and waitForChild.Health > 0
    end

    local function f25()
      if not localPlayer.Character then
        return
      end

      for index2, value6 in ipairs(localPlayer.Character:GetDescendants()) do
        if value6:IsA("BasePart") and value6.CanCollide then
          value6.CanCollide = false
        end
      end
    end

    local partVelocuty

    local function f26()
      if not waitForChild2 or waitForChild2:FindFirstChild("PartVelocuty") then
        return
      end

      if partVelocuty then
        pcall(function() partVelocuty:Destroy() end)
      end

      partVelocuty = Instance.new("BodyVelocity")
      partVelocuty.Name = "PartVelocuty"
      partVelocuty.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
      partVelocuty.Velocity = Vector3.zero
      partVelocuty.P = 1000
      partVelocuty.Parent = waitForChild2
    end

    local function f27(p20)
      local position = typeof(p20) == "Vector3" and p20 or p20 and p20.Position

      if not position then
        return { Name = "" }
      else
        local v88, v89 = v4._WorldOrigin.Locations:GetChildren()

        for key7, value7 in next, v88, v89 do
          local x = value7:FindFirstChild("Mesh") and value7.Mesh.Scale.X
            or value7:IsA("BasePart") and value7.Size.X or 0

          if x > 0 and (position - value7.Position).Magnitude <= x then
            return value7
          end
        end

        return { Name = "" }
      end
    end

    local function f28(p21)
      local position2 = typeof(p21) == "Vector3" and p21 or p21 and p21.Position

      if not position2 then
        return false
      else
        local lower = f27(position2).Name:lower()

        return lower:find("under") or lower:find("submerged") or lower:find("sealed cavern")
          or lower:find("dimension") or position2.X > 50000 or position2.Z > 25000
          or position2.Y < -500
      end
    end

    local function f29()
      if v24 then
        return v85.Sea_1
      elseif v25 then
        return v85.Sea_2
      elseif v26 then
        return v85.Sea_3
      else
        local value8 = localPlayer:FindFirstChild("Data")
            and localPlayer.Data:FindFirstChild("Level") and localPlayer.Data.Level.Value
          or 1

        return value8 >= 1500 and v85.Sea_3 or value8 >= 700 and v85.Sea_2 or v85.Sea_1
      end
    end

    local function f30(p22)
      if typeof(p22) == "Vector3" then
        return CFrame.new(p22)
      elseif typeof(p22) == "CFrame" then
        return p22
      elseif typeof(p22) == "Instance" then
        if p22:IsA("BasePart") then
          return p22.CFrame
        end

        if p22:IsA("Model") then
          return p22.PrimaryPart and p22.PrimaryPart.CFrame or p22:GetPivot()
        end

        return
      else
        return
      end
    end

    local function f31()
      if not waitForChild2 then
        return
      else
        local v90 = tonumber(v19 and v19.PosY) or 0

        if v90 == 0 then
          return
        end

        task.wait(0.6)

        if not waitForChild2 then
          return
        end

        waitForChild2.CFrame = CFrame.new(
          waitForChild2.Position.X, waitForChild2.Position.Y + v90, waitForChild2.Position.Z
        )

        return
      end
    end

    local position3

    local function f32()
      position3 = waitForChild2 and waitForChild2.Position
      v87 = tick()

      task.delay(15, function() position3 = nil end)
      task.wait(0.8)

      position3 = waitForChild2 and waitForChild2.Position
    end

    local v91

    local function f33(p23, p24, p25)
      local position4 = p23.Position
      local position5 = waitForChild2.Position
      local magnitude2 = (position4 - position5).Magnitude
      local create

      if magnitude2 <= 8 then
        return true
      else
        f26()
        local v92 = 0
        local v93 = position5
        local v94 = os.clock()
        create = nil
        local v95 = nil
        local v96 = nil

        while true do
          if f24() and not v83 and (not p25 or p25()) then
            if v6:HasTag(localPlayer, "Teleporting")
              or waitForChild and waitForChild.PlatformStand then

              if create then
                pcall(function() create:Cancel() end)

                if v91 == create then
                  v91 = nil
                end
              end

              return false
            else
              if waitForChild and waitForChild.Sit
                and not (waitForChild.SeatPart and waitForChild.SeatPart:IsDescendantOf(v4.Boats)) then
                waitForChild.Sit = false
                waitForChild:ChangeState(Enum.HumanoidStateType.Jumping)
              end

              local position6 = waitForChild2.Position

              if (position6 - v93).Magnitude > 200 then
                position5 = position6
                v92 = 0
                magnitude2 = (position4 - position5).Magnitude

                if create then
                  pcall(function() create:Cancel() end)
                  create = nil
                  v91 = nil
                end

                v96 = nil

                if magnitude2 <= 8 then
                  waitForChild2.CFrame = p23
                  waitForChild2.AssemblyLinearVelocity = Vector3.zero
                  return true
                end
              end

              v93 = position6

              local v97 = (v19.TweenMode or v19.TweenOption) == "TweenService"
                  and "TweenService"
                or "Lerp"

              local v98 = math.clamp((tonumber(v19.TweenSpeed) or 350) * (p24 or 1), 0.1, 600)
              local v99 = os.clock()
              local v100 = v99 - v94
              v94 = v99
              local v101 = math.min(v100, 0.05)
              local magnitude3 = (position4 - position6).Magnitude

              if magnitude3 <= 6 then
                waitForChild2.CFrame = p23
                waitForChild2.AssemblyLinearVelocity = Vector3.zero

                if create then
                  pcall(function() create:Cancel() end)
                end

                return true
              elseif v97 == "TweenService" then
                if v96 ~= "TweenService" or v95 ~= v98 or not create then
                  if create then
                    pcall(function() create:Cancel() end)
                  end

                  create = v14:Create(
                    waitForChild2, TweenInfo.new(magnitude3 / v98, Enum.EasingStyle.Linear),
                    { CFrame = p23 }
                  )

                  v91 = create
                  create:Play()
                  v96 = "TweenService"
                  v95 = v98
                end
              else
                if v96 == "TweenService" and create then
                  pcall(function() create:Cancel() end)
                  create = nil
                  v91 = nil
                  position5 = position6
                  magnitude2 = (position4 - position5).Magnitude
                  v92 = 0
                end

                v96 = "Lerp"
                local v102 = magnitude2 > 0
                v92 = v92 + math.min(v98 * v101, math.min(v98 / 30, 18))
                local v103 = v102 and math.clamp(v92 / magnitude2, 0, 1) or 1

                waitForChild2.CFrame = CFrame.new(position5:Lerp(position4, v103))
                  * (p23 - position4)

                if v92 >= magnitude2 then
                  break
                end
              end

              waitForChild2.AssemblyLinearVelocity = Vector3.zero
              f25()
              task.wait()
            end
          else
            -- Experimental reconstruction: same cleanup as the other exit above.
            if create then
              pcall(function() create:Cancel() end)
              if v91 == create then v91 = nil end
            end
            return false
          end
        end

        waitForChild2.CFrame = p23
        waitForChild2.AssemblyLinearVelocity = Vector3.zero

        return true
      end
    end

    local function f34(p26, p27)
      if not f24() or not waitForChild2 then
        return
      end

      count2 = count2 + 1
      v84 = false

      if v91 then
        pcall(function() v91:Cancel() end)
        v91 = nil
      end

      f33(typeof(p26) == "Vector3" and CFrame.new(p26) or p26, p27)
    end

    local function f35(p28, p29, p30, p31)
      local v104 = tick()
      local v105

      repeat
        if p31 then
          if localPlayer.Character and localPlayer.Character:FindFirstChild("Busy") then
            localPlayer.Character.Busy.Value = false
          end

          pcall(function() v6:RemoveTag(localPlayer, "Teleporting") end)

          if waitForChild and waitForChild.Sit
            and not (waitForChild.SeatPart and waitForChild.SeatPart:IsDescendantOf(v4.Boats)) then
            waitForChild.Sit = false
          end
        else
          if v6:HasTag(localPlayer, "Teleporting")
            or waitForChild and waitForChild.PlatformStand then
            local v106 = tick()

            while f24()
              and waitForChild2
              and (v6:HasTag(localPlayer, "Teleporting")
                or waitForChild and waitForChild.PlatformStand)
              and tick() - v106 < 6 do
              if (waitForChild2.Position - p28).Magnitude < 150 then
                break
              end

              task.wait(0.1)
            end

            task.wait(0.5)
            break
          end

          if localPlayer.Character and localPlayer.Character:FindFirstChild("Busy") then
            localPlayer.Character.Busy.Value = false
          end
        end

        task.wait(0.25)
        local v107 = not f24()

        v105 = v107

        v105 = v107 or not waitForChild2 or (waitForChild2.Position - p28).Magnitude < 150
          or p29 and (waitForChild2.Position - p29).Magnitude > 500
          or tick() - v104 > (p30 or 6)
      until v105
    end

    local function f36(p32, p33, p34)
      for index3, value9 in ipairs(p32) do
        if not f24() or not waitForChild2 or v83 then
          return false
        else
          local v108 = value9[2]
          local v109 = value9[1]
          f34(CFrame.new(v109), 1)

          if not f24() or not waitForChild2 or v83 then
            return false
          end

          f35(v108, v109, p34 and 4 or 6, p34)

          if not waitForChild2 or (waitForChild2.Position - v109).Magnitude <= 500 then
            return false
          end

          f32()
          f31()
          task.wait(0.2)
        end
      end

      return true
    end

    local function f37(p35, p36, p37, p38)
      local magnitude4 = (p37 - p36).Magnitude
      local v110 = magnitude4
      local v111

      for index4, value10 in ipairs(p35) do
        local magnitude5 = (value10[1][1] - p36).Magnitude

        for i6 = 1, #value10 - 1 do
          magnitude5 = magnitude5 + (value10[i6 + 1][1] - value10[i6][2]).Magnitude
        end

        local v112 = magnitude5 + (p37 - value10[#value10][2]).Magnitude

        if v112 < v110 then
          v111 = value10
          v110 = v112
        end
      end

      return v111 and magnitude4 - v110 > (p38 or 2500) and v111 or nil
    end

    local v113, v114

    local function f38(p39)
      local v115 = not f24() or not waitForChild2
      local v116, v117, v118

      if v115 then
        return
      else
        local position7 = typeof(p39) == "Vector3" and p39 or p39.Position

        if not position7 then
          return
        end

        if position3 and (waitForChild2.Position - position3).Magnitude < 80 then
          return
        end

        if not (v24 or v25 or v26) then
          local value11 = localPlayer:FindFirstChild("Data")
              and localPlayer.Data:FindFirstChild("Level") and localPlayer.Data.Level.Value
            or 1

          if value11 >= 1500 then
            v26 = true
          elseif value11 >= 700 then
            v25 = true
          else
            v24 = true
          end
        end

        if v24 then
          local position8 = waitForChild2.Position
          local v119 = position8.X > 50000 or f27(position8).Name == "Underwater City"

          if v119 ~= (position7.X > 50000 or f27(position7).Name == "Underwater City")
            and tick() - v87 >= 15 then
            local vector = v119
            vector = v119 and Vector3.new(61170.05, -2, 1952.83)

            local vector2 = vector
            vector2 = vector or Vector3.new(4050.31, -1.69, -1814.12)

            local vector3 = v119
            vector3 = v119 and Vector3.new(3864.69, 6.74, -1926.21)

            local vector4 = vector3
            vector4 = vector3 or Vector3.new(61163.85, 11.68, 1819.78)

            f34(CFrame.new(vector2), 1)

            if not f24() or not waitForChild2 or v83 then
              return
            end

            f35(vector4, vector2, 6, false)
            f32()
            f31()
            task.wait(0.2)
          end

          if not f24() or not waitForChild2 or v83 then
            return
          else
            local v120 = f37(v86.Sea1, waitForChild2.Position, position7)

            if v120 and tick() - v87 >= 15 then
              f36(v120, nil, false)
            end

            return
          end
        elseif v25 then
          local value12 = localPlayer:FindFirstChild("Data")
              and localPlayer.Data:FindFirstChild("Level") and localPlayer.Data.Level.Value
            or 0

          if v114 == nil then
            pcall(function()
              local getUnlockables = commF:InvokeServer("GetUnlockables")
              v114 = typeof(getUnlockables) == "table" and getUnlockables.FlamingoAccess == true
            end)
          end

          local function f39()
            return waitForChild2.Position
          end

          local vector5 = Vector3.new(2284.9, 15.5, 905.5)
          local v121 = f39().Z > 25000 or f27(f39()).Name == "Cursed Ship"
          local v122 = position7.Z > 25000 or f27(position7).Name == "Cursed Ship"
          local v123 = (f39() - vector5).Magnitude <= 260
          local v124 = (position7 - vector5).Magnitude <= 260

          for index5, value13 in ipairs({
            {
              cond = v121 and not v122,
              entry = Vector3.new(920.48, 154.9, 32838.96),
              exit = Vector3.new(-6508.56, 89.04, -132.84),
            },
            {
              cond = v123 and not v124,
              entry = Vector3.new(2284.91, 15.54, 910.48),
              exit = Vector3.new(-286.99, 306.14, 600.88),
            },
            {
              cond = not v121 and v122 and value12 >= 1000,
              entry = Vector3.new(-6496.9, 89.04, -116.51),
              exit = Vector3.new(923.21, 126.98, 32852.83),
            },
            {
              cond = not v123 and v124 and v114,
              entry = Vector3.new(-286.99, 306.14, 592.88),
              exit = Vector3.new(2284.91, 15.54, 902.48),
            },
          }) do
            if value13.cond and tick() - v87 >= 15 then
              f34(CFrame.new(value13.entry), 1)

              if not f24() or not waitForChild2 or v83 then
                return
              end

              f35(value13.exit, value13.entry, 4, true)
              f32()
              f31()
              task.wait(0.2)
            end

            if not f24() or not waitForChild2 or v83 then
              return
            end
          end

          local v125 = {}

          for index6, value14 in ipairs(v86.Sea2) do
            if (value14.Req ~= "GhostShip" or value12 >= 1000)
              and (value14.Req ~= "Flamingo" or v114) then
              v125[#v125 + 1] = value14
            end
          end

          local v126 = f37(v125, waitForChild2.Position, position7)

          if v126 and tick() - v87 >= 15 then
            f36(v126, nil, true)
          end

          return
        else
          if f27(waitForChild2).Name:find("Submerged")
            and not f27(position7).Name:find("Submerged") then
            local rfSubmarineTransportation = v5:FindFirstChild("Modules")
              and v5.Modules:FindFirstChild("Net")
              and v5.Modules.Net:FindFirstChild("RF/SubmarineTransportation")

            if rfSubmarineTransportation then
              local v127 = tick()

              repeat
                if not f24() or not waitForChild2 or v83 then
                  break
                else
                  f34(CFrame.new(11426, -2155, 9732), 1)

                  pcall(function()
                    rfSubmarineTransportation:InvokeServer("InitiateTeleport", "Tiki Outpost")
                  end)

                  task.wait(0.5)
                  local v128 = not f27(waitForChild2).Name:find("Submerged")

                  v116 = v128
                  v116 = v128 or not f24() or tick() - v127 > 8
                end
              until v116

              task.wait(0.3)
            end
          end

          if not f24() or not waitForChild2 or v83 then
            return
          else
            local position9 = waitForChild2.Position
            local v129 = position9.Y > 10000 and position9.X > 20000
            local v130 = position7.Y > 10000 and position7.X > 20000

            if v129 and not v130 then
              f34(CFrame.new(28603, 14897, 103), 1)
              task.wait(0.2)
              pcall(function() commF:InvokeServer("RaceV4Progress", "TeleportBack") end)
              local v131 = tick()

              repeat
                task.wait(0.2)
                local v132 = not f24()

                v117 = v132

                v117 = v132 or not waitForChild2 or waitForChild2.Position.Y < 10000
                  or tick() - v131 > 6
              until v117

              f32()
              f31()
              task.wait(0.3)
            end

            if not f24() or not waitForChild2 or v83 then
              return
            else
              local position10 = waitForChild2.Position

              if not (position10.Y > 10000 and position10.X > 20000) then
                local vector6 = v130 and Vector3.new(3031, 2281, -7326) or position7

                if v113 == nil then
                  pcall(function()
                    local getUnlockables2 = commF:InvokeServer("GetUnlockables")

                    v113 = typeof(getUnlockables2) == "table"
                      and getUnlockables2.DefeatedIndraTrueForm == true
                  end)
                end

                if v113 ~= false then
                  local v133 = f37(v86.Sea3, position10, vector6)

                  if v133 and tick() - v87 >= 15 then
                    f36(v133, nil, true)
                  end
                end
              end

              if not f24() or not waitForChild2 or v83 then
                return
              else
                local position11 = waitForChild2.Position

                if not (position11.Y > 10000 and position11.X > 20000) and v130 then
                  f34(CFrame.new(3031, 2281, -7326), 1)
                  task.wait(0.2)

                  pcall(function()
                    if v5:FindFirstChild("MapStash")
                      and v5.MapStash:FindFirstChild("Temple of Time") then
                      v5.MapStash["Temple of Time"].Parent = v4:FindFirstChild("Map")
                    end
                  end)

                  pcall(function() commF:InvokeServer("RaceV4Progress", "Teleport") end)

                  local v134 = tick()

                  repeat
                    task.wait(0.2)
                    local v135 = not f24()

                    v118 = v135

                    v118 = v135 or not waitForChild2 or waitForChild2.Position.Y > 10000
                      or tick() - v134 > 6
                  until v118

                  f32()
                  f31()
                  task.wait(0.3)
                end

                return
              end
            end
          end
        end
      end
    end

    local function f40(p40)
      if not f24() or not waitForChild2 then
        return
      else
        local position12 = typeof(p40) == "Vector3" and p40 or p40.Position
        local v136 = f29()

        if not v136 then
          return
        else
          local v137 = f28(waitForChild2.Position)

          if v137 == f28(position12) then
            return
          else
            local inside = v137 and v136.Inside or v136.Outside
            f34(CFrame.new(inside), 1)
            task.wait(0.2)

            if waitForChild2 and (waitForChild2.Position - inside).Magnitude < 50 then
              waitForChild2.CFrame = waitForChild2.CFrame + Vector3.new(0, 10, 0)
            end

            task.wait(0.2)
            return
          end
        end
      end
    end

    local v138 = {}
    local v139

    function v138:StopTween()
      v83 = true
      count2 = count2 + 1
      v84 = false

      if v91 then
        pcall(function() v91:Cancel() end)
        v91 = nil
      end

      if v139 then
        pcall(function() v139:Disconnect() end)
        v139 = nil
      end

      if partVelocuty then
        pcall(function()
          if partVelocuty.Parent then
            partVelocuty:Destroy()
          end
        end)

        partVelocuty = nil
      end

      if waitForChild2 then
        for index7, value15 in ipairs(waitForChild2:GetChildren()) do
          local v140 = value15

          if v140:IsA("BodyVelocity") or v140:IsA("BodyPosition") or v140:IsA("BodyGyro") then
            pcall(function() v140:Destroy() end)
          end
        end

        pcall(function()
          waitForChild2.Anchored = false
          waitForChild2.AssemblyLinearVelocity = Vector3.zero
          waitForChild2.AssemblyAngularVelocity = Vector3.zero
        end)
      end
    end

    function v138:topos(p41, p42, p43, p44)
      if v84 or not f24() then
        return
      end

      if waitForChild and waitForChild.Sit
        and not (waitForChild.SeatPart and waitForChild.SeatPart:IsDescendantOf(v4.Boats)) then
        waitForChild.Sit = false
        waitForChild:ChangeState(Enum.HumanoidStateType.Jumping)
      end

      local v141 = f30(p41)

      if not v141 then
        return
      end

      v83 = false
      f38(v141)

      if not f24() then
        return
      end

      f40(v141)
      local v142

      if not f24() or v83 then
        self:StopTween()
        return
      else
        local v143 = tick()

        while f24()
          and waitForChild2
          and (v6:HasTag(localPlayer, "Teleporting")
            or waitForChild and waitForChild.PlatformStand)
          and tick() - v143 < 6 do
          task.wait(0.1)
        end

        if not f24() then
          return
        end

        count2 = count2 + 1
        v84 = true
        v142 = count2
        f25()

        spawn(function()
          local connect = v7.PreSimulation:Connect(f25)
          v139 = connect
          f33(v141, p44, function() return v142 == count2 end)
          pcall(function() connect:Disconnect() end)

          if v139 == connect then
            v139 = nil
          end

          if not v83 and p42 then
            f26()
          elseif not p43 and waitForChild2 then
            local partVelocuty2 = waitForChild2:FindFirstChild("PartVelocuty")

            if partVelocuty2 then
              partVelocuty2:Destroy()
            end

            pcall(function()
              waitForChild2.AssemblyLinearVelocity = Vector3.zero
              waitForChild2.AssemblyAngularVelocity = Vector3.zero
            end)
          end

          v84 = false
        end)

        return
      end
    end

    function GetAllBoats()
      local v144 = { "My Boat" }
      local v145, v146 = v4.Boats:GetChildren()

      for key8, value16 in next, v145, v146 do
        local owner = value16:FindFirstChild("Owner")

        if owner and tostring(owner.Value) ~= localPlayer.Name then
          v144[#v144 + 1] = value16.Name .. " [" .. tostring(owner.Value) .. "]"
        end
      end

      return v144
    end

    function IsBoatAlive(p45)
      if not p45 or not p45.Parent then
        return false
      else
        local humanoid4 = p45:FindFirstChild("Humanoid")

        if humanoid4 then
          if humanoid4:IsA("ValueBase") and tonumber(humanoid4.Value)
            and tonumber(humanoid4.Value) <= 0 then
            return false
          end

          if humanoid4:IsA("Humanoid") and humanoid4.Health <= 0 then
            return false
          end
        end

        local health3 = p45:FindFirstChild("Health")

        if health3 and health3:IsA("ValueBase") and tonumber(health3.Value)
          and tonumber(health3.Value) <= 0 then
          return false
        end

        if p45:GetAttribute("Dead") or p45:GetAttribute("Sunk") then
          return false
        end

        return p45:FindFirstChildWhichIsA("VehicleSeat", true) ~= nil
      end
    end

    function GetSelectedBoat()
      local sailTargetBoat = v19.SailTargetBoat
      local position13 = localPlayer.Character and localPlayer.Character:GetPivot().Position
      local huge2 = math.huge
      local v147, v148 = v4.Boats:GetChildren()
      local v149, v150

      for key9, value17 in next, v147, v148 do
        local owner2 = value17:FindFirstChild("Owner")

        if owner2 then
          if (not sailTargetBoat or sailTargetBoat == "My Boat")
              and tostring(owner2.Value) == localPlayer.Name
            or value17.Name .. " [" .. tostring(owner2.Value) .. "]" == sailTargetBoat then
            v150 = v150 or value17

            if IsBoatAlive(value17) and position13 then
              local magnitude6 = (value17:GetPivot().Position - position13).Magnitude

              if magnitude6 < huge2 then
                huge2 = magnitude6
                v149 = value17
              end
            elseif IsBoatAlive(value17) then
              return value17
            end
          end
        end
      end

      return v149 or v150
    end

    function v138:StopBoatTween()
      v138.StopBoatFlag = true
      v138.ActiveBoatTween = nil
    end

    function v138:toposboat(p46)
      local vehicleSeat, cframe, cframe2, magnitude7, bodyVelocity

      if v138.ActiveBoatTween then
        return
      else
        local v151 = GetSelectedBoat()
        vehicleSeat = v151 and v151:FindFirstChild("VehicleSeat")
        cframe = typeof(p46) == "Vector3" and CFrame.new(p46) or p46

        if not (v151 and vehicleSeat and waitForChild and waitForChild.Sit and cframe) then
          return
        else
          local v152 = tonumber(v19.BoatPosY) or 31
          cframe = CFrame.new(cframe.X, v152, cframe.Z)
          cframe2 = CFrame.new(vehicleSeat.CFrame.X, v152, vehicleSeat.CFrame.Z)
          magnitude7 = (cframe.Position - cframe2.Position).Magnitude

          if magnitude7 <= 25 then
            return
          end

          v138.ActiveBoatTween = true
          v138.StopBoatFlag = false

          bodyVelocity = Instance.new("BodyVelocity")
          bodyVelocity.MaxForce = Vector3.new(1000000000, 1000000000, 1000000000)
          bodyVelocity.Velocity = Vector3.zero
          bodyVelocity.P = 1000000000
          bodyVelocity.Parent = vehicleSeat

          spawn(function()
            local total2 = 0
            local v153 = tick()

            while not v138.StopBoatFlag and waitForChild.Health > 0 and waitForChild.Sit do
              local v154 = tick()
              local v155 = v154 - v153
              v153 = v154
              local v156 = math.max(tonumber(v19.SpeedBoat) or 250, 0.1)
              total2 = total2 + v156 * v155
              local v157 = math.clamp(total2 / magnitude7, 0, 1)
              local lerp = cframe2:Lerp(cframe, v157)
              local v158 = lerp.Position - vehicleSeat.CFrame.Position
              bodyVelocity.Velocity = v158.Magnitude > 0.1 and v158.Unit * v156 or Vector3.zero
              vehicleSeat.CFrame = lerp

              if v157 >= 1 or (cframe.Position - vehicleSeat.CFrame.Position).Magnitude <= 25 then
                vehicleSeat.CFrame = cframe
                break
              end

              task.wait()
            end

            bodyVelocity.Velocity = Vector3.zero
            bodyVelocity:Destroy()

            v138.ActiveBoatTween = nil
            v138.StopBoatFlag = false
          end)

          return
        end
      end
    end

    return v138
  end

  v33.TweenManager = f22()
  tweenManager = v33.TweenManager

  local function f41()
    local hits = {}

    local validTools = {
      Melee = true,
      Sword = true,
      Gun = true,
      ["Blox Fruit"] = true,
    }

    local bodyParts = {
      "Head", "UpperTorso", "Torso", "RightUpperArm", "RightLowerArm", "RightHand",
      "LeftUpperArm", "LeftLowerArm", "LeftHand",
    }

    local sub3 = tostring(localPlayer.UserId or 0):sub(2, 4)

    local overheatData = {
      Dragonstorm = {
        MaxOverheat = 3,
        Cooldown = 0,
        TotalOverheat = 0,
        Distance = 500,
        Shooting = false,
      },
    }

    local shootsPerTarget = { ["Dual Flintlock"] = 2 }

    local shootStyles = {
      ["Skull Guitar"] = "TAP",
      ["Soul Guitar"] = "TAP",
      Bazooka = "Position",
      Cannon = "Position",
      Dragonstorm = "Overheat",
    }

    local remoteFruits = { ["Blade-Blade"] = true, ["Gas-Gas"] = true }

    local v159 = {
      ValidTools = validTools,
      BodyParts = bodyParts,
      LastCombo = 0,
      ComboTime = 0,
      GunDebounce = 0,
      MaxHits = 12,
      CurrentTarget = nil,
      Hits = hits,
      GunIndices = nil,
      LastAttack = 0,
      ShootController = nil,
      UserId = sub3,
      OverheatData = overheatData,
      ShootsPerTarget = shootsPerTarget,
      ShootStyles = shootStyles,
      RemoteFruits = remoteFruits,
      NormalFruits = { ["Light-Light"] = true, ["Ice-Ice"] = true },
      CombatUtils = require(v5.Modules.CombatUtil),
      CombatController = require(v5.Controllers.CombatController),
      GunValidator = remotes:WaitForChild("Validator2"),
      RegisterAttack = net:WaitForChild("RE/RegisterAttack"),
      ShootGun = net:FindFirstChild("RE/ShootGunEvent")
        or require(v5.Modules.Net):RemoteEvent("ShootGunEvent"),
      RegisterHit = require(v5.Modules.Net):RemoteEvent("RegisterHit", true),
    }

    local function f42()
      local shootController = v159.ShootController

      if not shootController then
        pcall(function()
          shootController = getupvalue(v159.CombatController.Attack, 9)
          v159.ShootController = shootController
        end)
      end

      if not shootController then
        return 0, 0
      else
        if not v159.GunIndices then
          local v160 = nil
          local v161 = nil
          local v162 = getupvalues(shootController)
          local v163 = nil

          for i7 = 1, #v162 do
            local v164 = v162[i7]

            if v164 == 798405 then
              v161 = i7
            elseif v164 == 727595 then
              v163 = i7
            elseif v164 == 1099511627776 then
              v160 = i7
            end
          end

          if v161 and v163 and v160 then
            v159.GunIndices = { v161 - 1, v161, v161 + 1, v163, v163 + 1, v160, v160 + 1 }
          else
            v159.GunIndices = { 12, 13, 14, 15, 16, 17, 18 }
          end
        end

        local gunIndices = v159.GunIndices
        local v165 = getupvalue(shootController, gunIndices[1])
        local v166 = getupvalue(shootController, gunIndices[2])
        local v167 = getupvalue(shootController, gunIndices[3])
        local v168 = getupvalue(shootController, gunIndices[4])
        local v169 = getupvalue(shootController, gunIndices[5])
        local v170 = getupvalue(shootController, gunIndices[6])
        local v171 = getupvalue(shootController, gunIndices[7])

        if type(v165) ~= "number" or type(v166) ~= "number" or type(v167) ~= "number"
          or type(v168) ~= "number" or type(v169) ~= "number" or type(v170) ~= "number" then
          return 0, 0
        else
          local v172 = ((v167 * v166 + v165 * v168) % v169 * v169 + v165 * v166) % v170
          local v173 = math.floor(v172 / v169)
          local v174 = (v171 or 0) + 1

          setupvalue(shootController, gunIndices[1], v172 - v173 * v169)
          setupvalue(shootController, gunIndices[3], v173)
          setupvalue(shootController, gunIndices[7], v174)

          return math.floor(v172 / v170 * 16777215), v174
        end
      end
    end

    local v175 = {
      "Head", "UpperTorso", "Torso", "LowerTorso", "RightUpperArm", "RightLowerArm",
      "RightHand", "LeftUpperArm", "LeftLowerArm", "LeftHand", "Right Arm", "Left Arm",
      "RightUpperLeg", "RightLowerLeg", "RightFoot", "LeftUpperLeg", "LeftLowerLeg", "LeftFoot",
      "Right Leg", "Left Leg",
    }

    local function f43(p47)
      if not p47 then
        return nil
      else
        local head = p47:FindFirstChild("Head")

        if head and head:IsA("BasePart") then
          return head
        else
          local upperTorso = p47:FindFirstChild("UpperTorso") or p47:FindFirstChild("Torso")
            or p47:FindFirstChild("LowerTorso")

          if upperTorso and upperTorso:IsA("BasePart") then
            return upperTorso
          else
            for i8 = 1, #v175 do
              local findFirstChild = p47:FindFirstChild(v175[i8])

              if findFirstChild and findFirstChild:IsA("BasePart") then
                return findFirstChild
              end
            end

            local meshPart = p47:FindFirstChildOfClass("MeshPart")
              or p47:FindFirstChildWhichIsA("BasePart")

            if meshPart and meshPart.Name ~= "HumanoidRootPart" then
              return meshPart
            end

            return p47.PrimaryPart or p47:FindFirstChild("HumanoidRootPart")
          end
        end
      end
    end

    local function f44(p48, p49)
      local v176 = {}
      local v177 = p49 or 80
      local character3 = localPlayer.Character or character

      local humanoidRootPart3 = character3
          and (character3:FindFirstChild("HumanoidRootPart") or character3.PrimaryPart)
        or waitForChild2

      if not humanoidRootPart3 then
        return v176
      else
        local position14 = humanoidRootPart3.Position
        local maxHits = v159.MaxHits or 12
        local currentTarget = v159.CurrentTarget

        if currentTarget and currentTarget.Parent and not currentTarget:GetAttribute("IsBoat") then
          local humanoidRootPart4 = currentTarget:FindFirstChild("HumanoidRootPart")
            or currentTarget.PrimaryPart

          if humanoidRootPart4 and (humanoidRootPart4.Position - position14).Magnitude <= v177
            and v33:IsReady(currentTarget) then
            local v178 = f43(currentTarget)

            if v178 then
              table.insert(v176, { currentTarget, v178 })

              if #v176 >= maxHits then
                return v176
              end
            end
          end
        end

        if v19.attackmobs and enemies then
          local getChildren = enemies:GetChildren()

          for i9 = 1, #getChildren do
            if #v176 >= maxHits then
              break
            else
              local v179 = getChildren[i9]

              if v179 ~= currentTarget and not v179:GetAttribute("IsBoat") then
                local humanoidRootPart5 = v179:FindFirstChild("HumanoidRootPart")
                  or v179.PrimaryPart

                if humanoidRootPart5
                  and (humanoidRootPart5.Position - position14).Magnitude <= v177
                  and v33:IsReady(v179) then
                  local v180 = false

                  if not p48 and v19.MasteryFarm then
                    local humanoid5 = v179:FindFirstChildOfClass("Humanoid")

                    if humanoid5
                      and humanoid5.Health / humanoid5.MaxHealth <= (v19.HealthMob or 0) / 100 then
                      v180 = true
                    end
                  end

                  if not v180 then
                    local v181 = f43(v179)

                    if v181 then
                      table.insert(v176, { v179, v181 })
                    end
                  end
                end
              end
            end
          end
        end

        if v19.attackplayers and not localPlayer:GetAttribute("PvpDisabled")
          and v4:FindFirstChild("Characters") then
          local getChildren2 = v4.Characters:GetChildren()

          for i10 = 1, #getChildren2 do
            if #v176 >= maxHits then
              break
            else
              local v182 = getChildren2[i10]

              if v182 ~= character3 then
                local humanoidRootPart6 = v182:FindFirstChild("HumanoidRootPart")
                  or v182.PrimaryPart

                if humanoidRootPart6
                  and (humanoidRootPart6.Position - position14).Magnitude <= v177 then
                  local getPlayerFromCharacter = v3:GetPlayerFromCharacter(v182)

                  if getPlayerFromCharacter
                    and (v19.AutoKillPlayerinTrial or f10(getPlayerFromCharacter)) then
                    local v183 = f43(v182)

                    if v183 then
                      table.insert(v176, { v182, v183 })
                    end
                  end
                end
              end
            end
          end
        end

        return v176
      end
    end

    local function f45(p50, p51, p52)
      v159.Hits = {}
      local v184 = p50 or 200
      local character4 = localPlayer and localPlayer.Character or character

      local humanoidRootPart7 = character4
          and (character4:FindFirstChild("HumanoidRootPart") or character4.PrimaryPart)
        or waitForChild2

      if not humanoidRootPart7 then
        return
      else
        local position15 = humanoidRootPart7.Position

        if p51 or v19.attackmobs then
          local getChildren3 = enemies and enemies:GetChildren()

          if getChildren3 then
            for i11 = 1, #getChildren3 do
              local v185 = getChildren3[i11]

              if v185 ~= character4 and not v185:GetAttribute("IsBoat") then
                local primaryPart = v185.PrimaryPart

                local humanoidRootPart8 = primaryPart
                humanoidRootPart8 = primaryPart or v185:FindFirstChild("HumanoidRootPart")

                if humanoidRootPart8
                  and (position15 - humanoidRootPart8.Position).Magnitude <= v184
                  and v33:IsReady(v185) then
                  local getPlayerFromCharacter2 = v3:GetPlayerFromCharacter(v185)

                  if v185.Parent ~= v4.Characters
                    or getPlayerFromCharacter2 and f10(getPlayerFromCharacter2) then
                    table.insert(v159.Hits, { v185, humanoidRootPart8 })
                  end
                end
              end
            end
          end
        end

        if p51 or v19.attackplayers and not localPlayer:GetAttribute("PvpDisabled") then
          local characters = v4:FindFirstChild("Characters")

          local getChildren4 = characters
          getChildren4 = characters and v4.Characters:GetChildren()

          if getChildren4 then
            for i12 = 1, #getChildren4 do
              local v186 = getChildren4[i12]

              if v186 ~= character4 then
                local humanoidRootPart9 = v186:FindFirstChild("HumanoidRootPart")
                  or v186.PrimaryPart

                if humanoidRootPart9
                  and (position15 - humanoidRootPart9.Position).Magnitude <= v184 then
                  local getPlayerFromCharacter3 = v3:GetPlayerFromCharacter(v186)

                  if getPlayerFromCharacter3
                    and (v19.AutoKillPlayerinTrial or f10(getPlayerFromCharacter3)) then
                    table.insert(v159.Hits, { v186, humanoidRootPart9 })
                  end
                end
              end
            end
          end
        end

        if p52 then
          if seaBeasts then
            local getChildren5 = seaBeasts:GetChildren()

            for i13 = 1, #getChildren5 do
              local v187 = getChildren5[i13]
              local meshPart2 = v187:FindFirstChildOfClass("MeshPart")

              local basePart = meshPart2

              basePart = meshPart2 or v187:FindFirstChildWhichIsA("BasePart")
                or v187.PrimaryPart

              if basePart and (position15 - basePart.Position).Magnitude <= v184
                and v33:IsReady(v187) then
                table.insert(v159.Hits, { v187, basePart })
              end
            end
          end

          if enemies then
            local getChildren6 = enemies:GetChildren()

            for i14 = 1, #getChildren6 do
              local v188 = getChildren6[i14]

              if v188:GetAttribute("IsBoat") then
                local meshPart3 = v188:FindFirstChildOfClass("MeshPart")

                local basePart2 = meshPart3

                basePart2 = meshPart3 or v188:FindFirstChildWhichIsA("BasePart")
                  or v188.PrimaryPart

                if basePart2 and (position15 - basePart2.Position).Magnitude <= v184
                  and v33:IsReady(v188) then
                  table.insert(v159.Hits, { v188, basePart2 })
                end
              end
            end
          end
        end

        return
      end
    end

    local function f46()
      local huge3 = math.huge
      local character5 = localPlayer and localPlayer.Character or character

      local humanoidRootPart10 = character5
          and (character5:FindFirstChild("HumanoidRootPart") or character5.PrimaryPart)
        or waitForChild2

      local position16 = humanoidRootPart10 and humanoidRootPart10.Position
      local currentTarget2 = v159.CurrentTarget

      if currentTarget2 and typeof(currentTarget2) == "Instance"
        and currentTarget2:IsDescendantOf(workspace) then
        local basePart3 = currentTarget2:IsA("BasePart") and currentTarget2
          or currentTarget2:FindFirstChild("HumanoidRootPart")
          or currentTarget2:FindFirstChildWhichIsA("BasePart")
          or currentTarget2:IsA("Model") and currentTarget2.PrimaryPart

        if basePart3 and basePart3:IsDescendantOf(workspace) then
          local humanoid6 = currentTarget2:FindFirstChildOfClass("Humanoid")

          if not humanoid6 or humanoid6.Health > 0 then
            if not position16 or (position16 - basePart3.Position).Magnitude <= 400 then
              v159.Hits = { { currentTarget2, basePart3 } }
              return basePart3.Position, basePart3
            end
          end
        end
      end

      local hits2 = v159.Hits
      local v189, v190

      for i15 = 1, #hits2 do
        local v191 = hits2[i15]
        local v192 = type(v191) == "table" and v191[1] or v191

        local basePart4 = type(v191) == "table" and v191[2]
          or typeof(v191) == "Instance" and v191:IsA("BasePart") and v191

        if basePart4 and basePart4:IsDescendantOf(workspace) then
          local magnitude8 = position16 and (position16 - basePart4.Position).Magnitude or 0

          local isBoat = v189
            and (v192.Parent == seaBeasts
              or v189.Parent ~= seaBeasts and v192:GetAttribute("IsBoat"))

          if not v189
            or isBoat
            or magnitude8 < huge3
              and not (v189.Parent == seaBeasts or v189:GetAttribute("IsBoat")) then
            huge3 = magnitude8
            v189 = v192
            v190 = basePart4
          end
        end
      end

      if not v190 then
        return nil, nil
      end

      v159.Hits = { { v189, v190 } }
      return v190.Position, v190
    end

    local function f47(p53, p54, p55)
      local shootSoulGuitar

      if not p53 then
        return
      else
        local name = p53.Name
        local v193 = nil
        local shootType = v193 and v193.ShootType or v159.ShootStyles[name] or "Normal"
        p53:SetAttribute("LocalTotalShots", (p53:GetAttribute("LocalTotalShots") or 0) + 1)

        if v159.GunValidator then
          pcall(function()
            local v194, v195 = f42()

            if v194 and v195 and v194 ~= 0 then
              v159.GunValidator:FireServer(v194, v195)
            end
          end)
        end

        if shootType == "Custom" or name == "Skull Guitar" or name == "Soul Guitar" then
          shootSoulGuitar = v5:FindFirstChild("Events")
            and v5.Events:FindFirstChild("ShootSoulGuitar")

          if shootSoulGuitar and shootSoulGuitar:IsA("BindableFunction") then
            if not pcall(function() shootSoulGuitar:Invoke(p54) end) and v159.ShootGun then
              v159.ShootGun:FireServer(p54)
            end
          elseif p53:FindFirstChild("RemoteEvent") then
            p53.RemoteEvent:FireServer("TAP", p54)
          elseif v159.ShootGun then
            v159.ShootGun:FireServer(p54)
          end

          return
        end

        if shootType == "Projectile" or name == "Cannon" or name == "Bazooka" then
          if v159.ShootGun then
            v159.ShootGun:FireServer(p54)
          end

          return
        end

        if shootType == "HitscanBurst" or name == "Dual Flintlock" then
          if v159.ShootGun then
            local shootGun2 = v159.ShootGun
            local v196 = p55 and { p55 } or {}
            local v197 = workspace
            shootGun2:FireServer(p54, v196, math.random(math.floor(v197:GetServerTimeNow())))
          end

          return
        end

        if v159.ShootGun then
          local v198 = type(p55) == "table" and p55 or p55 and { p55 } or {}
          v159.ShootGun:FireServer(p54, v198)
        end

        return
      end
    end

    local function f48()
      local character6 = localPlayer and localPlayer.Character or character

      if not character6 then
        return
      else
        local tool = character6:FindFirstChildOfClass("Tool")

        if not tool or tool.Parent ~= character6 then
          return
        else
          tool.Enabled = true
          local name2 = tool.Name

          if name2 == "Dragonstorm" or v159.ShootStyles[name2] == "Overheat" then
            tool:SetAttribute("IsReloading_Client", false)
            tool:SetAttribute("LocalShotsLeft", 100)
            tool:SetAttribute("LocalOverheat", 0)
          end

          if v159.GunDebounce > tick() then
            if not tool.Enabled then
              v159.GunDebounce = 0
            else
              return
            end
          end

          local humanoidRootPart11 = character6:FindFirstChild("HumanoidRootPart")
            or character6.PrimaryPart or waitForChild2

          local position17 = humanoidRootPart11 and humanoidRootPart11.Position

          if not position17 then
            return
          else
            local v199 = nil
            local shootType2 = v199 and v199.ShootType or v159.ShootStyles[name2] or "Normal"
            local shootStyle = v199 and v199.ShootStyle or ""

            if name2 == "Dragonstorm" or shootStyle == "Gatling" then
              local v200 = string.find(
                tostring(v19.DragonstormMode or "Spread Damage"), "Single"
              ) ~= nil

              local v201 = math.max(400, v199 and tonumber(v199.Range)
                or v159.OverheatData[name2] and v159.OverheatData[name2].Distance or 400)

              f45(v201, true, true)
              local currentTarget3 = v159.CurrentTarget

              if currentTarget3 and typeof(currentTarget3) == "Instance"
                and currentTarget3:IsDescendantOf(workspace) then
                local basePart5 = currentTarget3:IsA("BasePart") and currentTarget3
                  or currentTarget3:FindFirstChild("HumanoidRootPart")
                  or currentTarget3:FindFirstChildWhichIsA("BasePart")
                  or currentTarget3:IsA("Model") and currentTarget3.PrimaryPart

                if basePart5 and (position17 - basePart5.Position).Magnitude <= v201 then
                  local v202 = false

                  for index8, value18 in ipairs(v159.Hits) do
                    if (type(value18) == "table" and value18[2] or value18) == basePart5 then
                      v202 = true
                      break
                    end
                  end

                  if not v202 then
                    table.insert(v159.Hits, 1, { currentTarget3, basePart5 })
                  end
                end
              end

              if #v159.Hits == 0 then
                return
              end

              v159.GunDebounce = tick() + 0.05

              if v200 then
                local position18, v203 = f46()

                if not v203 and v159.Hits[1] then
                  local v204 = v159.Hits[1]

                  v203 = type(v204) == "table" and v204[2]
                    or typeof(v204) == "Instance" and v204

                  position18 = v203 and v203.Position
                end

                if not v203 or not position18 then
                  return
                end

                tool:SetAttribute(
                  "LocalTotalShots", (tool:GetAttribute("LocalTotalShots") or 0) + 1
                )

                if v159.GunValidator then
                  pcall(function()
                    local v205, v206 = f42()

                    if v205 and v206 and v205 ~= 0 then
                      v159.GunValidator:FireServer(v205, v206)
                    end
                  end)
                end

                if v159.ShootGun then
                  v159.ShootGun:FireServer(position18, { v203 })
                end

                return
              else
                local v207 = {}
                local isDescendantOf = currentTarget3
                local v208 = {}

                if currentTarget3 then
                  isDescendantOf = typeof(currentTarget3) == "Instance"
                    and currentTarget3:IsDescendantOf(workspace)
                end

                if isDescendantOf then
                  local basePart6 = currentTarget3:IsA("BasePart") and currentTarget3
                    or currentTarget3:FindFirstChild("HumanoidRootPart")
                    or currentTarget3:FindFirstChildWhichIsA("BasePart")
                    or currentTarget3:IsA("Model") and currentTarget3.PrimaryPart

                  if basePart6 and (position17 - basePart6.Position).Magnitude <= v201 then
                    v208[basePart6] = true
                    table.insert(v207, basePart6)
                  end
                end

                for i16 = 1, #v159.Hits do
                  local v209 = v159.Hits[i16]

                  local basePart7 = type(v209) == "table" and v209[2]
                    or typeof(v209) == "Instance" and v209:IsA("BasePart") and v209

                  if basePart7 and basePart7:IsDescendantOf(workspace) and not v208[basePart7] then
                    local parent = basePart7.Parent

                    local humanoid7 = parent
                    humanoid7 = parent and basePart7.Parent:FindFirstChildOfClass("Humanoid")

                    if not humanoid7 or humanoid7.Health > 0 then
                      v208[basePart7] = true
                      table.insert(v207, basePart7)

                      if #v207 >= 8 then
                        break
                      end
                    end
                  end
                end

                if #v207 == 0 then
                  return
                end

                tool:SetAttribute(
                  "LocalTotalShots", (tool:GetAttribute("LocalTotalShots") or 0) + #v207
                )

                if v159.GunValidator then
                  pcall(function()
                    local v210, v211 = f42()

                    if v210 and v211 and v210 ~= 0 then
                      v159.GunValidator:FireServer(v210, v211)
                    end
                  end)
                end

                if v159.ShootGun then
                  for index9, value19 in ipairs(v207) do
                    v159.ShootGun:FireServer(value19.Position, { value19 })
                  end
                end

                return
              end
            elseif shootType2 == "Projectile" or name2 == "Cannon" or name2 == "Bazooka"
              or shootType2 == "Custom" or name2 == "Skull Guitar" or name2 == "Soul Guitar" then
              f45(250, true, true)
              local v212, v213 = f46()

              if not v213 then
                return
              else
                local v214 = v199 and tonumber(v199.Cooldown)
                  or shootType2 == "Projectile" and 3.5 or 1.5

                v159.GunDebounce = tick() + v214
                f47(tool, v212, v213)
                return
              end
            else
              f45(200, false, true)

              if #v159.Hits == 0 then
                return
              else
                local v215, v216 = f46()

                if not v216 then
                  return
                else
                  local v217 = v199 and tonumber(v199.Cooldown) or 0.4
                  v159.GunDebounce = tick() + v217
                  f47(tool, v215, v216)
                  return
                end
              end
            end
          end
        end
      end
    end

    local function f49(p56, p57)
      if not p57 or not p57:FindFirstChild("LeftClickRemote") then
        return
      else
        local humanoidRootPart12 = character and character:FindFirstChild("HumanoidRootPart")

        if not humanoidRootPart12 then
          return
        else
          local position19 = humanoidRootPart12.Position

          if enemies then
            local getChildren7 = enemies:GetChildren()

            for i17 = 1, #getChildren7 do
              local v218 = getChildren7[i17]

              if not v218:GetAttribute("IsBoat") then
                local primaryPart2 = v218.PrimaryPart or v218:FindFirstChild("HumanoidRootPart")

                if primaryPart2 and (primaryPart2.Position - position19).Magnitude <= 65
                  and v33:IsReady(v218) then
                  p57.LeftClickRemote:FireServer((primaryPart2.Position - position19).Unit, p56)
                end
              end
            end
          end

          if v19.attackplayers and not localPlayer:GetAttribute("PvpDisabled")
            and v4:FindFirstChild("Characters") then
            local getChildren8 = v4.Characters:GetChildren()
            local character7 = localPlayer and localPlayer.Character

            for i18 = 1, #getChildren8 do
              local v219 = getChildren8[i18]

              if v219 ~= character7 then
                local humanoidRootPart13 = v219:FindFirstChild("HumanoidRootPart")
                  or v219.PrimaryPart

                if humanoidRootPart13
                  and (humanoidRootPart13.Position - position19).Magnitude <= 65 then
                  local getPlayerFromCharacter4 = v3:GetPlayerFromCharacter(v219)

                  if getPlayerFromCharacter4
                    and (v19.AutoKillPlayerinTrial or f10(getPlayerFromCharacter4)) then
                    p57.LeftClickRemote:FireServer(
                      (humanoidRootPart13.Position - position19).Unit, p56
                    )
                  end
                end
              end
            end
          end

          if seaBeasts then
            local getChildren9 = seaBeasts:GetChildren()

            for i19 = 1, #getChildren9 do
              local v220 = getChildren9[i19]
              local meshPart4 = v220:FindFirstChildOfClass("MeshPart") or v220.PrimaryPart

              if meshPart4 and (meshPart4.Position - position19).Magnitude <= 70
                and v33:IsReady(v220) then
                p57.LeftClickRemote:FireServer(Vector3.new(0.01, -500, 0.01), 1, true)
              end
            end
          end

          return
        end
      end
    end

    return {
      Attack = function()
        local v221 = tonumber(v19.FastAttackDelay) or 0
        local v222 = v221 > 0 and v221 or 0.08
        local v223 = tick()
        local position20, tool2, toolTip, checkToolName

        if v223 - v159.LastAttack < v222 then
          return
        else
          v159.LastAttack = v223
          local character8 = localPlayer.Character or character
          tool2 = character8 and character8:FindFirstChildOfClass("Tool")
          toolTip = tool2 and tool2.ToolTip or nil

          if v19.DoubleAttack and v33.Utilities then
            local checkfruit = v33.Utilities:Checkfruit()
            checkToolName = checkfruit and v33.Utilities:CheckToolName(checkfruit)

            if checkToolName and checkToolName:FindFirstChild("LeftClickRemote") then
              pcall(function()
                checkToolName.LeftClickRemote:FireServer(Vector3.new(0.01, -500, 0.01), 1, true)
              end)
            end
          end

          if not tool2 then
            if v19.DoubleAttack and v33.Utilities then
              local checkfruit2 = v33.Utilities:Checkfruit()
              local checkToolName2 = checkfruit2 and v33.Utilities:CheckToolName(checkfruit2)

              if checkToolName2 then
                tool2 = checkToolName2
                toolTip = "Blox Fruit"
              else
                return
              end
            else
              return
            end
          end

          if not toolTip or toolTip == "" or not v159.ValidTools[toolTip] then
            pcall(function()
              local combatUtils = v159.CombatUtils
              local getWeaponData = v159.CombatUtils:GetWeaponData((combatUtils:GetWeaponName(tool2)))

              if getWeaponData and getWeaponData.WeaponType then
                toolTip = getWeaponData.WeaponType
              end
            end)

            if not toolTip or not v159.ValidTools[toolTip] then
              toolTip = "Melee"
            end
          end

          if not v159.ValidTools[toolTip] then
            return
          elseif v19.FastSettings == "Fast Attack" then
            if toolTip == "Gun" then
              if v19.AutoAttackGun ~= false then
                f48()
              end

              return
            end

            local v224 = f44(toolTip == "Blox Fruit"
              and tool2:FindFirstChild("LeftClickRemote") ~= nil, 80)

            if toolTip == "Blox Fruit" and not v159.NormalFruits[tool2.Name] then
              local lastCombo = v159.LastCombo

              if tick() - v159.ComboTime > 0.65 then
                lastCombo = 0
              end

              local v225 = lastCombo >= 5 and 1 or lastCombo + 1

              v159.LastCombo = v225
              v159.ComboTime = tick()

              if tool2:FindFirstChild("LeftClickRemote") then
                f49(v225, tool2)
              end
            elseif #v224 > 0 then
              v159.RegisterAttack:FireServer(0)
              local v226 = table.remove(v224, 1)
              local v227 = v226 and v226[2]

              if v227 and v159.RegisterHit then
                v159.RegisterHit:FireServer(v227, v224)
              end
            end

            if v19.DoubleAttack and toolTip == "Blox Fruit" and v33.Utilities then
              local checkfruit3 = v33.Utilities:Checkfruit()

              local checkToolName3 = checkfruit3
              checkToolName3 = checkfruit3 and v33.Utilities:CheckToolName(checkfruit3)

              if checkToolName3 and checkToolName3 ~= tool2
                and checkToolName3:FindFirstChild("LeftClickRemote") then
                f49(v159.LastCombo or 1, checkToolName3)
              end
            end

            return
          elseif v19.FastSettings == "Legit Attack" then
            if toolTip == "Gun" then
              if v19.AutoAttackGun ~= false then
                f48()
              end

              return
            end

            if toolTip == "Blox Fruit" and tool2:FindFirstChild("LeftClickRemote")
              and not v159.NormalFruits[tool2.Name] then
              local lastCombo2 = v159.LastCombo

              if tick() - v159.ComboTime > 0.65 then
                lastCombo2 = 0
              end

              local v228 = lastCombo2 >= 5 and 1 or lastCombo2 + 1

              v159.LastCombo = v228
              v159.ComboTime = tick()

              f49(v228, tool2)
            else
              local v229 = character

              local equippedWeapon = v229
              equippedWeapon = v229 and character:FindFirstChild("EquippedWeapon")

              if equippedWeapon then
                local getDescendants = equippedWeapon:GetDescendants()

                for i20 = 1, #getDescendants do
                  local v230 = getDescendants[i20]

                  if v230:IsA("BasePart") and v230.Size.X ~= 60 then
                    v230.Size = Vector3.new(60, 60, 60)
                    v230.CanCollide = false
                    v230.Massless = true
                  end
                end
              end

              local humanoidRootPart14 = waitForChild2
                or character and character:FindFirstChild("HumanoidRootPart")

              position20 = humanoidRootPart14 and humanoidRootPart14.Position

              local function f50(p58)
                local primaryPart3 = p58.PrimaryPart or p58:FindFirstChild("HumanoidRootPart")

                if not primaryPart3 or not position20
                  or (primaryPart3.Position - position20).Magnitude > 65 then
                  return
                else
                  local upperTorso2 = p58:FindFirstChild("UpperTorso")
                    or p58:FindFirstChild("Torso") or p58:FindFirstChild("Head") or primaryPart3

                  if upperTorso2 and upperTorso2.Size.X ~= 70 then
                    upperTorso2.Size = Vector3.new(70, 70, 70)
                    upperTorso2.Transparency = 1
                    upperTorso2.CanCollide = false
                    upperTorso2.Massless = true
                  end

                  if tool2 and tool2.Parent == character then
                    pcall(function() tool2:Activate() end)
                  end

                  v159.CombatController:Attack(tool2)
                  return
                end
              end

              if enemies then
                local getChildren10 = enemies:GetChildren()

                for i21 = 1, #getChildren10 do
                  local v231 = getChildren10[i21]

                  if v33:IsReady(v231) then
                    f50(v231)
                  end
                end
              end

              if v19.attackplayers and not localPlayer:GetAttribute("PvpDisabled")
                and v4:FindFirstChild("Characters") then
                local getChildren11 = v4.Characters:GetChildren()
                local character9 = localPlayer and localPlayer.Character

                for i22 = 1, #getChildren11 do
                  local v232 = getChildren11[i22]

                  if v232 ~= character9 then
                    local getPlayerFromCharacter5 = v3:GetPlayerFromCharacter(v232)

                    if getPlayerFromCharacter5
                      and (v19.AutoKillPlayerinTrial or f10(getPlayerFromCharacter5)) then
                      f50(v232)
                    end
                  end
                end
              end
            end

            return
          else
            return
          end
        end
      end,
      ShootGun = f48,
      CustomShoot = function(p59, p60)
        local v233 = p60
        local tool3 = character and character:FindFirstChildOfClass("Tool")

        if not tool3 then
          return
        end

        if not v233 and enemies then
          local magnitude9 = 50
          local getChildren12 = enemies:GetChildren()

          for i23 = 1, #getChildren12 do
            local v234 = getChildren12[i23]

            if not v234:GetAttribute("IsBoat") then
              local humanoidRootPart15 = v234:FindFirstChild("HumanoidRootPart")
                or v234.PrimaryPart

              if humanoidRootPart15
                and (humanoidRootPart15.Position - p59).Magnitude < magnitude9
                and v33:IsReady(v234) then
                magnitude9 = (humanoidRootPart15.Position - p59).Magnitude
                v233 = humanoidRootPart15
              end
            end
          end
        end

        f47(tool3, p59, v233)
      end,
      GetHits = f44,
      AttackManager = v159,
    }
  end

  function f10(p61)
    if not p61 or p61 == localPlayer then
      return false
    end

    return not (p61.Team and localPlayer.Team and p61.Team == localPlayer.Team
        and tostring(p61.Team) == "Marines")
      and not (p61:HasTag("Ally" .. localPlayer.Name) or localPlayer:HasTag("Ally" .. p61.Name))
  end

  v33.FastAttack = f41()
  fastAttack = v33.FastAttack
  shootGun = fastAttack.ShootGun
  customShoot = fastAttack.CustomShoot

  v33.ServerStatus = {
    GetFruitStock = function()
      local function f51(p62)
        local v235, v236 = pcall(function()
          return commF:InvokeServer("GetFruits", p62 or nil)
        end)

        local v237 = v236

        if not v235 then
          v237 = nil
        end

        local v238 = {}

        local restockIn = type(v237) == "table" and v237.RestockIn
          or (p62 and 7200 or 14400) - os.time() % (p62 and 7200 or 14400)

        if type(v237) == "table" then
          for key10, value20 in pairs(v237) do
            if type(value20) == "table" and (value20.OnSale or value20.InStock) then
              local v239 = tostring(value20.Name or "Unknown")

              v238[#v238 + 1] = string.format(
                "[*] %s — $%d", v239:gsub("%-.*", ""), value20.Price or 0
              )
            end
          end
        end

        local v240 = math.floor(restockIn / 3600)
        local v241 = math.floor(restockIn % 3600 / 60)
        local v242 = restockIn % 60

        return v240 > 0 and string.format("%dh %dm %ds", v240, v241, v242)
          or v241 > 0 and string.format("%dm %ds", v241, v242) or v242 .. "s", #v238 > 0 and table.concat(v238, "\n") or "No fruits in stock"
      end

      local v243, v244 = f51(false)
      local v245, v246 = f51(true)

      return string.format([[
Normal Dealer
%s
Restock: %s

%s

Mirage Dealer
%s
Restock: %s

%s]], "_", v243, v244, "_", v245, v246)
    end,
  }

  serverStatus = v33.ServerStatus

  v33.DataList = {
    BonesList = {
      ["Reborn Skeleton"] = true,
      ["Living Zombie"] = true,
      ["Demonic Soul"] = true,
      ["Posessed Mummy"] = true,
    },
    CakesList = {
      ["Head Baker"] = true,
      ["Baking Staff"] = true,
      ["Cake Guard"] = true,
      ["Cookie Crafter"] = true,
    },
    RaceList = {
      Fishman = CFrame.new(28224.057, 14889.427, -210.587),
      Human = CFrame.new(29237.295, 14889.427, -206.95),
      Cyborg = CFrame.new(28492.414, 14894.427, -422.11),
      Skypiea = CFrame.new(28967.408, 14918.075, 234.312),
      Ghoul = CFrame.new(28672.721, 14889.128, 454.596),
      Mink = CFrame.new(29020.66, 14889.427, -379.268),
    },
    HumanRace = { Orbitus = true, Diamond = true, Jeremy = true },
    TyrantList = {
      ["Serpent Hunter"] = true,
      ["Skull Slayer"] = true,
      ["Isle Champion"] = true,
      ["Sun-kissed Warrior"] = true,
    },
  }

  local function f52()
    local v247 = {
      ActiveTweens = {},
      SpawnCache = {},
      MobCycle = {},
      NextSpawnCooldown = {},
      OrbitAngle = 0,
      OrbitSpeed = 3,
      LastTick = tick(),
    }

    function v247:GetFarmCFrame(p63)
      if not p63 then
        return nil
      else
        local posMethod = v19.PosMethod or "Above"
        local position21 = p63.Position
        local tool4 = character and character:FindFirstChildOfClass("Tool")
        local v248 = tool4 and tool4.ToolTip == "Blox Fruit"
        local v249 = tonumber(v19.PosY) or v248 and 18 or 18
        local v250 = math.clamp(v249, 3, 30)

        if posMethod == "Orbit" then
          local v251 = tick()
          local lastTick = self.LastTick

          self.LastTick = v251
          self.OrbitAngle = self.OrbitAngle + self.OrbitSpeed * (v251 - lastTick)

          local v252 = tonumber(v19.CircleRadius) or v248 and 6 or v250

          return CFrame.new(position21 + Vector3.new(
            math.cos(self.OrbitAngle) * v252, v250, math.sin(self.OrbitAngle) * v252
          ))
        end

        return CFrame.new(position21 + Vector3.new(0, v250, 0.5))
      end
    end

    function v247:GetDistance(p64)
      if typeof(p64) == "CFrame" then
        return localPlayer:DistanceFromCharacter(p64.Position)
      end

      if typeof(p64) == "Vector3" then
        return localPlayer:DistanceFromCharacter(p64)
      end
    end

    function v247:AutoHaki()
      if not localPlayer.Character:HasTag("Buso") and beli.Value >= 25000 then
        commF:InvokeServer("BuyHaki", "Buso")
      elseif localPlayer.Character:HasTag("Buso")
        and not localPlayer.Character:FindFirstChild("HasBuso") then
        commF:InvokeServer("Buso")
      end
    end

    function v247:CheckToolName(p65)
      local backpack = localPlayer and localPlayer.Backpack

      if character then
        return character:FindFirstChild(p65) or backpack:FindFirstChild(p65)
      end
    end

    local v253 = {
      ["Rocket-Rocket"] = 1,
      Rocket = 1,
      ["Spin-Spin"] = 2,
      Spin = 2,
      ["Blade-Blade"] = 3,
      Blade = 3,
      ["Chop-Chop"] = 3,
      Chop = 3,
      ["Spring-Spring"] = 4,
      Spring = 4,
      ["Bomb-Bomb"] = 5,
      Bomb = 5,
      ["Smoke-Smoke"] = 6,
      Smoke = 6,
      ["Spike-Spike"] = 7,
      Spike = 7,
      ["Flame-Flame"] = 8,
      Flame = 8,
      ["Falcon-Falcon"] = 9,
      Falcon = 9,
      ["Ice-Ice"] = 10,
      Ice = 10,
      ["Sand-Sand"] = 11,
      Sand = 11,
      ["Dark-Dark"] = 12,
      Dark = 12,
      ["Diamond-Diamond"] = 13,
      Diamond = 13,
      ["Light-Light"] = 14,
      Light = 14,
      ["Ghost-Ghost"] = 15,
      Ghost = 15,
      ["Rubber-Rubber"] = 16,
      Rubber = 16,
      ["Barrier-Barrier"] = 17,
      Barrier = 17,
      ["Magma-Magma"] = 18,
      Magma = 18,
      ["Quake-Quake"] = 19,
      Quake = 19,
      ["Human-Human: Buddha"] = 20,
      ["Buddha-Buddha"] = 20,
      Buddha = 20,
      ["Love-Love"] = 21,
      Love = 21,
      ["Spider-Spider"] = 22,
      Spider = 22,
      ["Sound-Sound"] = 23,
      Sound = 23,
      ["Phoenix-Phoenix"] = 24,
      Phoenix = 24,
      ["Portal-Portal"] = 25,
      Portal = 25,
      ["Rumble-Rumble"] = 26,
      Rumble = 26,
      ["Pain-Pain"] = 27,
      Pain = 27,
      ["Blizzard-Blizzard"] = 28,
      Blizzard = 28,
      ["Gravity-Gravity"] = 29,
      Gravity = 29,
      ["Mammoth-Mammoth"] = 30,
      Mammoth = 30,
      ["T-Rex-T-Rex"] = 31,
      ["T-Rex"] = 31,
      ["Dough-Dough"] = 32,
      Dough = 32,
      ["Shadow-Shadow"] = 33,
      Shadow = 33,
      ["Venom-Venom"] = 34,
      Venom = 34,
      ["Control-Control"] = 35,
      Control = 35,
      ["Gas-Gas"] = 36,
      Gas = 36,
      ["Spirit-Spirit"] = 37,
      Spirit = 37,
      ["Dragon-Dragon"] = 38,
      Dragon = 38,
      ["Leopard-Leopard"] = 39,
      Leopard = 39,
      ["Yeti-Yeti"] = 40,
      Yeti = 40,
      ["Kitsune-Kitsune"] = 41,
      Kitsune = 41,
      ["Dragon (East)-Dragon (East)"] = 42,
      ["Dragon (West)-Dragon (West)"] = 43,
    }

    function v247:Checkfruit(p66)
      local backpack2 = localPlayer and localPlayer.Backpack
      local character10 = localPlayer and localPlayer.Character
      local v254 = {}

      if backpack2 then
        table.insert(v254, backpack2:GetChildren())
      end

      if character10 then
        table.insert(v254, character10:GetChildren())
      end

      for index10, value21 in ipairs(v254) do
        for key11, value22 in pairs(value21) do
          if value22:IsA("Tool") then
            if value22:FindFirstChild("EatRemote") or value22:FindFirstChild("DropRemote")
              or value22:GetAttribute("IsPhysical") or value22:GetAttribute("Fruit")
              or value22.ToolTip ~= "Blox Fruit" and string.find(value22.Name, "Fruit") then
              if p66 then
                local gsub2 = value22.Name:gsub(" Fruit$", "")
                local match = gsub2:match("^(.-)%-") or gsub2
                local match2 = gsub2:match("%-(.+)$") or gsub2
                local v255 = v253[gsub2] or v253[value22.Name] or v253[match] or v253[match2]

                if not v255 then
                  for key12, value23 in pairs(v253) do
                    if value22.Name:find(key12, 1, true) or key12:find(gsub2, 1, true) then
                      v255 = value23
                      break
                    end
                  end
                end

                if v255 and v255 >= 19 then
                  return value22.Name, value22
                end
              else
                return value22.Name, value22
              end
            end
          end
        end
      end

      return nil
    end

    function v247:EquipTool(p67)
      local backpack3 = localPlayer and localPlayer.Backpack

      if backpack3 and waitForChild and backpack3:FindFirstChild(p67) then
        waitForChild:EquipTool(backpack3[p67])
      end
    end

    function v247:EquipWeapon(p68)
      local selectWeapon = p68 or v19.SelectWeapon

      for index11, value24 in ipairs((localPlayer and localPlayer.Backpack):GetChildren()) do
        if value24 and value24:IsA("Tool") and value24.ToolTip == selectWeapon then
          self:EquipTool(value24.Name)
          return true
        end
      end
    end

    local function f53()
      local v256, v257 = pcall(function()
        return v29:RemoteFunction("GetAllItemValues"):InvokeServer()
      end)

      if not v256 or not v257 then
        return {}
      else
        local v258 = {}

        for key13, value25 in next, v257, nil do
          local v259 = tostring(value25.ItemId) .. "_" .. tostring(value25.NetworkedUID)

          v258[v259] = v258[v259]
            or { ItemId = value25.ItemId, UID = value25.NetworkedUID, Attributes = {} }

          if value25.Value ~= nil then
            v258[v259].Attributes[value25.Key] = value25.Value
          end
        end

        local v260 = {}

        for key14, value26 in next, v258, nil do
          local v261 = value26
          local v262 = nil
          local v263, v264 = pcall(function() return v30.match(v261.ItemId) end)

          if v263 and v264 and v264:isOk() then
            local unwrap = v264:unwrap()

            if unwrap and unwrap.Index and unwrap.Index.DebugLabel then
              v262 = tostring(unwrap.Index.DebugLabel)
            end
          end

          local s = v262
          s = v262 and (v262:match("^(.-)%s*%[") or v262)

          if s then
            s = s:gsub("^%-%-%s*", "")
          end

          local match3 = v262 and (v262:match("%[(.-)%]") or "") or ""

          table.insert(v260, {
            Name = s or "",
            RawName = v262 or "",
            Tag = match3,
            ItemId = v261.ItemId,
            UID = v261.UID,
            Attributes = v261.Attributes,
          })
        end

        return v260
      end
    end

    v247.GetParsedInventory = f53

    function v247:CheckInventory(p69, p70, p71)
      local v265 = f53()
      local v266 = string.lower(p70 or "")

      for index12, value27 in ipairs(v265) do
        if string.lower(value27.Name) == v266 then
          local attributes = value27.Attributes

          if p69 == "Material" then
            return attributes.Quantity or 0
          elseif p69 == "Moveset" then
            return attributes.Mastery or 0
          elseif p69 == "Mastery" then
            return (attributes.Mastery or 0) >= (p71 or 0)
          end
        end
      end

      return (p69 == "Material" or p69 == "Sword") and 0 or false
    end

    function v33:CheckInventory(p72)
      for index13, value28 in ipairs((f53())) do
        if value28.Name == p72 and value28.Attributes.IsOwned == true then
          return {
            Name = value28.Name,
            ItemId = value28.ItemId,
            UID = value28.UID,
            Quantity = value28.Attributes.Quantity,
            Mastery = value28.Attributes.Mastery,
            IsOwned = value28.Attributes.IsOwned,
            IsEquipped = value28.Attributes.IsEquipped,
            Attributes = value28.Attributes,
          }
        end
      end

      return nil
    end

    function v247:GetConnectMon(p73, p74)
      local humanoidRootPart16 = localPlayer.Character
        and localPlayer.Character:FindFirstChild("HumanoidRootPart")

      local huge4 = math.huge
      local v267 = type(p73) == "table"
      local v268 = type(p73) == "string"
      local v269

      if p74 and not humanoidRootPart16 then
        return nil
      else
        local v270 = {}

        if enemies then
          table.insert(v270, enemies)
        end

        table.insert(v270, v5)

        for key15, value29 in next, v270, nil do
          local v271 = next
          local v272, v273 = value29:GetChildren()

          for v274, v275 in v271, v272, v273 do
            local v276 = false

            if v268 then
              v276 = string.lower(v275.Name) == string.lower(p73)
            elseif v267 then
              v276 = p73[v275.Name] == true or table.find(p73, v275.Name) ~= nil

              if not v276 then
                for key16, value30 in next, p73, nil do
                  if typeof(value30) == "string"
                    and string.lower(value30) == string.lower(v275.Name) then
                    v276 = true
                    break
                  end
                end
              end
            end

            if v276 then
              local isDescendantOf2 = v275:IsDescendantOf(v4)
              local v277 = v275.Parent == v5

              local isDescendantOf3 = v277
              isDescendantOf3 = v277 or v275:IsDescendantOf(v5)

              if isDescendantOf2 and v33:IsReady(v275)
                or isDescendantOf3 and v275:FindFirstChild("HumanoidRootPart") ~= nil then
                if not p74 then
                  return v275
                end

                local humanoidRootPart17 = v275:FindFirstChild("HumanoidRootPart")

                local primaryPart4 = humanoidRootPart17
                primaryPart4 = humanoidRootPart17 or v275.PrimaryPart

                if primaryPart4 then
                  local magnitude10 = (humanoidRootPart16.Position - primaryPart4.Position).Magnitude

                  if magnitude10 < huge4 then
                    huge4 = magnitude10
                    v269 = v275
                  end
                end
              end
            end
          end
        end

        return v269
      end
    end

    function v247:CheckMon(p75)
      return self:GetConnectMon(p75) ~= nil
    end

    function v247:GetEnemies(p76)
      return self:GetConnectMon(p76, true)
    end

    v247.BringCache = {}

    local v278 = {}
    local v279 = 0
    local v280 = 0

    function v247:BringEnemies(p77)
      local v281

      if not v19.BringMonster then
        return
      else
        local humanoidRootPart18 = character and character:FindFirstChild("HumanoidRootPart")

        local humanoidRootPart19 = p77
          and (p77:FindFirstChild("HumanoidRootPart") or p77.PrimaryPart)

        if not humanoidRootPart18 or not humanoidRootPart19 then
          return
        else
          local v282 = tick()

          if v282 - v279 < 0.4 then
            return
          else
            v279 = v282
            local v283 = tonumber(v19.BringMonsterRadius) or 350
            v281 = math.clamp(v283 + 50, 100, 500)

            if v282 - v280 > 3 then
              v280 = v282
              pcall(function() sethiddenproperty(localPlayer, "SimulationRadius", v281) end)
            end

            v247.BringCache[p77.Name] = humanoidRootPart19.CFrame
            local count3 = 0

            for key17 in pairs(v278) do
              local v284 = key17
              local humanoid8 = v284.Parent and v284:FindFirstChildOfClass("Humanoid")

              if not v284.Parent or not humanoid8 or humanoid8.Health <= 0 then
                v278[v284] = nil
                pcall(function() v284:RemoveTag("QuantumBringTag") end)
              else
                count3 = count3 + 1
              end
            end

            if count3 >= 6 then
              return
            else
              local v285 = {}

              for index14, value31 in ipairs(v3:GetPlayers()) do
                if value31 ~= localPlayer then
                  local character11 = value31.Character

                  local humanoidRootPart20 = character11

                  humanoidRootPart20 = character11
                    and (character11:FindFirstChild("HumanoidRootPart")
                      or character11.PrimaryPart)

                  if humanoidRootPart20 then
                    table.insert(v285, humanoidRootPart20.Position)
                  end
                end
              end

              local enemies2 = enemies or v4:FindFirstChild("Enemies")

              if not enemies2 then
                return
              else
                local count4 = 0
                local position22 = humanoidRootPart19.Position
                local position23 = humanoidRootPart18.Position
                local getChildren13 = enemies2:GetChildren()

                for i24 = 1, #getChildren13 do
                  local v286 = getChildren13[i24]

                  if v286 ~= p77 and v286.Name == p77.Name and not v278[v286]
                    and not v286:HasTag("QuantumBringTag") and v33:IsReady(v286) then
                    local humanoidRootPart21 = v286:FindFirstChild("HumanoidRootPart")
                      or v286.PrimaryPart

                    if humanoidRootPart21 then
                      local position24 = humanoidRootPart21.Position

                      if (position24 - position22).Magnitude <= v283
                        and (position24 - position23).Magnitude <= v283 then
                        local v287 = false

                        for i25 = 1, #v285 do
                          if (position24 - v285[i25]).Magnitude <= 55 then
                            v287 = true
                            break
                          end
                        end

                        if not v287 then
                          v278[v286] = true
                          v286:AddTag("QuantumBringTag")
                          count4 = count4 + 1

                          if count4 >= 3 or count3 + count4 >= 6 then
                            break
                          end
                        end
                      end
                    end
                  end
                end

                return
              end
            end
          end
        end
      end
    end

    v6:GetInstanceAddedSignal("QuantumBringTag"):Connect(function(p78)
      spawn(function()
        local humanoidRootPart22 = p78:FindFirstChild("HumanoidRootPart") or p78.PrimaryPart
        local v288 = not humanoidRootPart22
        local humanoid9 = p78:FindFirstChildOfClass("Humanoid")
        local v289 = v288 or not humanoid9
        local bringBodyPos, v290

        if v289 then
          v278[p78] = nil
          pcall(function() p78:RemoveTag("QuantumBringTag") end)
          return
        else
          local name3 = p78.Name
          bringBodyPos = humanoidRootPart22:FindFirstChild("BringBodyPos")

          if not bringBodyPos then
            bringBodyPos = Instance.new("BodyPosition")
            bringBodyPos.Name = "BringBodyPos"
            bringBodyPos.MaxForce = Vector3.new(1000000, 1000000, 1000000)
            bringBodyPos.P = 8000
            bringBodyPos.D = 600
            bringBodyPos.Position = humanoidRootPart22.Position
            bringBodyPos.Parent = humanoidRootPart22
          end

          v290 = {}

          for index15, value32 in ipairs(p78:GetChildren()) do
            if value32:IsA("BasePart") then
              value32.CanCollide = false
              table.insert(v290, value32)
            end
          end

          local v291 = tick() + 25
          local v292 = 0
          local v293 = 0

          while v19.BringMonster and p78.Parent and humanoidRootPart22.Parent
            and humanoid9.Health > 0 and p78:HasTag("QuantumBringTag") and tick() < v291 do
            local v294 = tick()
            local character12 = localPlayer.Character

            local humanoidRootPart23 = character12
            humanoidRootPart23 = character12 and character12:FindFirstChild("HumanoidRootPart")

            local bringCache = v247.BringCache and v247.BringCache[name3]
            local v295 = tonumber(v19.BringMonsterRadius) or 350

            if humanoidRootPart23 and bringCache then
              local position25 = typeof(bringCache) == "CFrame" and bringCache.Position
                or bringCache

              if (humanoidRootPart23.Position - humanoidRootPart22.Position).Magnitude
                <= v295 + 50 then
                v292 = 0

                if v294 - v293 > 1 then
                  v293 = v294

                  for i26 = 1, #v290 do
                    local v296 = v290[i26]

                    if v296.Parent and v296.CanCollide then
                      v296.CanCollide = false
                    end
                  end
                end

                if (bringBodyPos.Position - position25).Magnitude > 0.5 then
                  bringBodyPos.Position = position25
                end
              else
                v292 = v292 + 1
              end
            else
              v292 = v292 + 1
            end

            if v292 > 15 then
              break
            end

            task.wait(0.1)
          end

          v278[p78] = nil

          pcall(function()
            if bringBodyPos and bringBodyPos.Parent then
              bringBodyPos:Destroy()
            end

            if p78:HasTag("QuantumBringTag") then
              p78:RemoveTag("QuantumBringTag")
            end

            for i27 = 1, #v290 do
              local v297 = v290[i27]

              if v297.Parent then
                v297.CanCollide = true
              end
            end
          end)

          return
        end
      end)
    end)

    function v247:MobsNextSpawn(p79)
      if v247.NextSpawnCooldown[p79] then
        return task.wait()
      else
        v247.NextSpawnCooldown[p79] = true
        task.wait(1)

        if not v247.SpawnCache[p79] then
          local v298, v299 = v5:FindFirstChild("FortBuilderReplicatedSpawnPositionsFolder"):GetChildren()

          for key18, value33 in next, v298, v299 do
            if value33:IsA("BasePart") then
              local spawnCache = v247.SpawnCache
              local name4 = value33.Name
              spawnCache[name4] = v247.SpawnCache[value33.Name] or {}
              table.insert(v247.SpawnCache[value33.Name], value33.CFrame)
            end
          end
        end

        local v300 = v247.SpawnCache[p79]

        if not v300 or #v300 == 0 then
          v247.NextSpawnCooldown[p79] = nil
          return
        end

        v247.MobCycle[p79] = (v247.MobCycle[p79] or 0) % #v300 + 1

        tweenManager:topos(CFrame.new(v300[v247.MobCycle[p79]].Position
          + Vector3.new(0, math.max(tonumber(v19.PosY) or 15, 1), 0)))

        task.delay(1, function() v247.NextSpawnCooldown[p79] = nil end)
        return self:GetEnemies({ p79 })
      end
    end

    function v247:StartQuest(p80, p81, p82)
      if v19.BypassGetQuest then
        commF:InvokeServer("StartQuest", p80, p81)
        task.wait(0.3)
        return
      else
        local character13 = localPlayer.Character

        if character13 and character13:FindFirstChild("HumanoidRootPart")
          and self:GetDistance(p82) <= 25 then
          commF:InvokeServer("StartQuest", p80, p81)
          task.wait(0.5)
        else
          tweenManager:topos(p82)
        end

        return
      end
    end

    function v247:ServerHop(p83)
      v37.ServerHop(p83)
    end

    function v247.Rejoin(p84)
      v37.Rejoin()
    end

    function v247:GetLowestFruit(p85)
      local v301 = require(v5.Modules.Net)

      local v302, v303 = pcall(function()
        return v301:RemoteFunction("GetAllItemValues"):InvokeServer()
      end)

      if not v302 or not v303 or type(v303) ~= "table" then
        return nil
      else
        local v304 = {}

        for index16, value34 in ipairs(v303) do
          if value34.Key == "IsOwned" and value34.Value == true then
            v304[value34.ItemId] = true
          end
        end

        local v305 = nil
        local huge5 = math.huge

        for key19 in pairs(v304) do
          local v306 = key19
          local v307, v308 = pcall(function() return v30.match(v306) end)

          if v307 and v308 and v308.isOk and v308:isOk() then
            local unwrap2 = v308:unwrap()

            if unwrap2 and unwrap2.Index and unwrap2.Index.IdType == "PhysicalMoveset" then
              local v309 = tostring(unwrap2.Index.DebugLabel or unwrap2.Index.Name or "")
              local s2 = v309:match("^(.-)%s*%[") or v309
              local v310 = tostring(unwrap2.Index.StorageKey or s2)
              local match4 = s2:match("^(.-)%-") or s2
              local match5 = s2:match("%-(.+)$") or s2
              local v311 = v253[s2] or v253[v310] or v253[match4] or v253[match5]

              if not v311 then
                for key20, value35 in pairs(v253) do
                  if s2:find(key20, 1, true) or key20:find(s2, 1, true)
                    or v310:find(key20, 1, true) then
                    v311 = value35
                    break
                  end
                end
              end

              if v311 then
                if (p85 and v311 >= 19 or not p85 and v311 <= 18) and v311 < huge5 then
                  huge5 = v311

                  v305 = {
                    Name = s2,
                    RawName = s2,
                    StorageKey = v310,
                    ItemId = v306,
                    Rank = v311,
                  }
                end
              end
            end
          end
        end

        return v305
      end
    end

    function v247:ClickButton(p86)
      if not p86 then
        return
      end

      if firesignal then
        pcall(firesignal, p86.MouseButton1Click)
        pcall(firesignal, p86.Activated)
        pcall(firesignal, p86.MouseButton1Down)
        pcall(firesignal, p86.MouseButton1Up)
      end

      pcall(function()
        local v312 = p86.AbsolutePosition + p86.AbsoluteSize / 2 + guiService:GetGuiInset()
        virtualInputManager:SendMouseButtonEvent(v312.X, v312.Y, 0, true, game, 1)
        task.wait(0.05)
        virtualInputManager:SendMouseButtonEvent(v312.X, v312.Y, 0, false, game, 1)
      end)
    end

    return v247
  end

  v33.Utilities = f52()
  utilities = v33.Utilities

  function f11(p87)
    if not p87 then
      return ""
    else
      local v313 = string.gsub(string.gsub(string.gsub(string.gsub(
        string.lower(tostring(p87)), "%-", " "
      ), "^the%s+", ""), "men$", "man"), "ies$", "y")

      if string.sub(v313, -1) == "s" and string.sub(v313, -2) ~= "ss" then
        v313 = string.sub(v313, 1, -2)
      end

      return string.match(v313, "^%s*(.-)%s*$") or ""
    end
  end

  function f12(p88, p89)
    if not p88 or not p89 then
      return false
    else
      local v314 = f11(p88)
      local v315 = v314 == ""
      local v316 = f11(p89)

      if v315 or v316 == "" then
        return false
      elseif v314 == v316 then
        return true
      else
        return string.find(v314, v316, 1, true) ~= nil
          or string.find(v316, v314, 1, true) ~= nil
      end
    end
  end

  function HasActiveQuest()
    if v27 and v27.Data and v27.Data.QuestData then
      return true
    else
      local playerGui2 = localPlayer and localPlayer:FindFirstChild("PlayerGui")

      if not playerGui2 then
        return false
      else
        local main2 = playerGui2:FindFirstChild("Main")

        if main2 then
          local quest = main2:FindFirstChild("Quest")

          if quest and quest.Visible then
            return true
          end
        end

        local trackedQuestFrame = playerGui2:FindFirstChild("TrackedQuestFrame")

        if trackedQuestFrame and trackedQuestFrame.Enabled then
          local frame = trackedQuestFrame:FindFirstChild("Frame")

          if frame and frame.Visible then
            local description = frame:FindFirstChild("description")

            if description and description.Text and description.Text ~= "" then
              return true
            else
              local header = frame:FindFirstChild("header")
              local textLabel = header and header:FindFirstChild("textLabel")

              if textLabel and textLabel.Text and textLabel.Text ~= "" then
                return true
              end

              return false
            end
          else
            return false
          end
        else
          return false
        end
      end
    end
  end

  function f13(p90)
    if not p90 or p90 == "" then
      return nil
    else
      local v317 = string.match(string.gsub(string.gsub(string.gsub(
        string.gsub(p90, "%s*%b()", ""), "^.-:%s*", ""
      ), "^[Dd]efeat%s*", ""), "^%d+%s*", ""), "^%s*(.-)%s*$")

      if v317 and v317 ~= "" then
        return v317:gsub("^%l", string.upper)
      end

      return nil
    end
  end

  function GetActiveQuest()
    if v27 and v27.Data and v27.Data.QuestData then
      local questData = v27.Data.QuestData

      if questData.Task then
        local v318 = next(questData.Task, nil)

        if v318 then
          return tostring(v318)
        end
      end

      if questData.Name then
        return tostring(questData.Name)
      end
    end

    local playerGui3 = localPlayer and localPlayer:FindFirstChild("PlayerGui")

    if not playerGui3 then
      return nil
    else
      local main3 = playerGui3:FindFirstChild("Main")

      if main3 then
        local quest2 = main3:FindFirstChild("Quest")

        if quest2 and quest2.Visible then
          local container2 = quest2:FindFirstChild("Container")

          local questTitle = container2
          questTitle = container2 and container2:FindFirstChild("QuestTitle")

          local title = questTitle
          title = questTitle and questTitle:FindFirstChild("Title")

          if title and title.Text then
            local v319 = f13(title.Text)

            if v319 then
              return v319
            end
          end
        end
      end

      local trackedQuestFrame2 = playerGui3:FindFirstChild("TrackedQuestFrame")

      if trackedQuestFrame2 and trackedQuestFrame2.Enabled then
        local frame2 = trackedQuestFrame2:FindFirstChild("Frame")

        if frame2 and frame2.Visible then
          local description2 = frame2:FindFirstChild("description")

          if description2 and description2.Text and description2.Text ~= "" then
            local v320 = f13(description2.Text)

            if v320 then
              return v320
            end
          end

          local header2 = frame2:FindFirstChild("header")

          local textLabel2 = header2
          textLabel2 = header2 and header2:FindFirstChild("textLabel")

          if textLabel2 and textLabel2.Text and textLabel2.Text ~= "" then
            local v321 = f13(textLabel2.Text)

            if v321 then
              return v321
            end

            return nil
          end

          return nil
        end

        return nil
      end

      return nil
    end
  end

  function VerifyQuest(p91)
    if not p91 then
      return false
    elseif not HasActiveQuest() then
      return false
    else
      local v322 = GetActiveQuest()

      if not v322 then
        return false
      elseif type(p91) == "table" then
        for index17, value36 in ipairs(p91) do
          if f12(value36, v322) then
            return true
          end
        end

        return false
      elseif f12(p91, v322) then
        return true
      else
        local playerGui4 = localPlayer and localPlayer:FindFirstChild("PlayerGui")

        local main4 = playerGui4
        main4 = playerGui4 and playerGui4:FindFirstChild("Main")

        local quest3 = main4
        quest3 = main4 and main4:FindFirstChild("Quest")

        if quest3 and quest3.Visible then
          local container3 = quest3:FindFirstChild("Container")

          local questTitle2 = container3
          questTitle2 = container3 and container3:FindFirstChild("QuestTitle")

          local title2 = questTitle2
          title2 = questTitle2 and questTitle2:FindFirstChild("Title")

          if title2 and title2.Text
            and string.find(string.lower(title2.Text), string.lower(tostring(p91)), 1, true) then
            return true
          end
        end

        local trackedQuestFrame3 = playerGui4
        trackedQuestFrame3 = playerGui4 and playerGui4:FindFirstChild("TrackedQuestFrame")

        if trackedQuestFrame3 and trackedQuestFrame3.Enabled then
          local frame3 = trackedQuestFrame3:FindFirstChild("Frame")

          if frame3 and frame3.Visible then
            local header3 = frame3:FindFirstChild("header")

            local textLabel3 = header3
            textLabel3 = header3 and header3:FindFirstChild("textLabel")

            if textLabel3
              and textLabel3.Text
              and string.find(
                string.lower(textLabel3.Text), string.lower(tostring(p91)), 1, true
              ) then
              return true
            else
              local description3 = frame3:FindFirstChild("description")

              if description3 and description3.Text and string.find(
                string.lower(description3.Text), string.lower(tostring(p91)), 1, true
              ) then
                return true
              end

              return false
            end
          else
            return false
          end
        else
          return false
        end
      end
    end
  end

  function CheckQuest()
    local value37 = level.Value

    if v24 and value37 >= 1 and value37 <= 9 then
      local v323 = tostring(localPlayer.Team)

      if v323 == "Marines" then
        return { "Trainee", "MarineQuest", 1, value37 }
      elseif v323 == "Pirates" then
        return { "Bandit", "BanditQuest1", 1, value37 }
      end
    end

    local sea1 = v24 and quests.Sea_1 or v25 and quests.Sea_2 or v26 and quests.Sea_3

    if sea1 then
      for index18, value38 in ipairs(sea1) do
        if value37 >= value38[1] and value37 <= value38[2] then
          if type(value38[6]) == "table" then
            for i28 = #value38 - 1, 6, -1 do
              local v324 = value38[i28]

              if utilities:CheckMon(v324[1]) and value37 >= v324[2] then
                return { v324[1], v324[3], v324[4], value37 }
              end
            end
          elseif value38[6] and utilities:CheckMon(value38[6]) and value37 >= value38[7] then
            return { value38[6], value38[4], value38[5] + 1, value37 }
          end

          return { value38[3], value38[4], value38[5], value37 }
        end
      end
    end

    return { "", "", 0, value37 }
  end

  function CheckBoss(p92)
    local sea3 = v26 and bossList.Sea_3 or v25 and bossList.Sea_2 or v24 and bossList.Sea_1

    if not sea3 then
      return nil
    end

    for key21, value39 in next, sea3, nil do
      if value39[2] == p92 then
        return value39
      end
    end

    return nil
  end

  function v33:SendNotify(p93, p94, p95, p96, p97)
  end

  function NPCPos(p98, p99)
    local value40 = level and level.Value or 1

    local function f54(p100, p101)
      if typeof(p100) == "Instance" then
        if p100:IsA("BasePart") then
          return p100.CFrame
        elseif p100:IsA("Model") then
          return p100:GetPivot()
        end
      elseif typeof(p100) == "CFrame" then
        return p100
      elseif typeof(p100) == "Vector3" then
        return CFrame.new(p100)
      end

      if p101 and type(p101) == "table" then
        if p101.CFrame and typeof(p101.CFrame) == "CFrame" then
          return p101.CFrame
        end

        if p101.Position and typeof(p101.Position) == "Vector3" then
          return CFrame.new(p101.Position)
        end

        if p101.Position and typeof(p101.Position) == "CFrame" then
          return p101.Position
        end

        return nil
      end

      return nil
    end

    if v27 and v27.Data and v27.Data.NPCList then
      pcall(function()
        if v27.ChangeQuest and p99 then
          v27.ChangeQuest(p99)
        end
      end)

      if p99 then
        for key22, value41 in next, v27.Data.NPCList, nil do
          if value41 and value41.InternalQuestName
            and string.lower(value41.InternalQuestName) == string.lower(p99) then
            local v325 = f54(key22, value41)

            if v325 then
              return v325
            end
          end
        end
      end

      for key23, value42 in next, v27.Data.NPCList, nil do
        if value42 and value42.Levels and table.find(value42.Levels, value40) then
          local v326 = f54(key23, value42)

          if v326 then
            return v326
          end
        end
      end

      local lower2 = p99 and p99:gsub("Quest.*", ""):gsub("%d+", ""):lower() or ""
      local lower3 = p98 and p98:match("^(%a+)") and p98:match("^(%a+)"):lower() or ""

      for key24, value43 in next, v27.Data.NPCList, nil do
        if value43 and type(value43) == "table" then
          local lower4 = tostring(value43.NPCName or ""):lower()
          local lower5 = tostring(value43.InternalQuestName or ""):lower()

          if lower2 ~= "" and (lower4:find(lower2, 1, true) or lower5:find(lower2, 1, true))
            or lower3 ~= "" and #lower3 >= 4 and lower4:find(lower3, 1, true) then
            local v327 = f54(key24, value43)

            if v327 then
              return v327
            end
          end
        end
      end

      local lastClosestNPC = v27.Data.LastClosestNPC

      if lastClosestNPC then
        for key25, value44 in next, v27.Data.NPCList, nil do
          if value44 and value44.NPCName == lastClosestNPC then
            local v328 = f54(key25, value44)

            if v328 then
              return v328
            end
          end
        end
      end
    end

    local f55

    function f55(p102)
      if not p102 then
        return nil
      else
        local lower6 = p99 and p99:gsub("Quest.*", ""):gsub("%d+", ""):lower() or ""
        local lower7 = p98 and p98:match("^(%a+)") and p98:match("^(%a+)"):lower() or ""
        local v329, v330 = p102:GetChildren()

        for key26, value45 in next, v329, v330 do
          local lower8 = value45.Name:lower()
          local v331 = false

          if lower6 ~= "" and lower8:find(lower6, 1, true)
            and (lower8:find("quest") or lower8:find("giver")) then
            v331 = true
          elseif lower7 ~= "" and #lower7 >= 4 and lower8:find(lower7, 1, true) then
            v331 = true
          elseif lower8:find("quest") and p99 and lower8:find(p99:lower():gsub("quest.*", "")) then
            v331 = true
          end

          if v331 then
            local humanoidRootPart24 = value45:FindFirstChild("HumanoidRootPart")
              or value45.PrimaryPart

            if humanoidRootPart24 then
              return humanoidRootPart24.CFrame
            end

            return value45:GetPivot()
          end
        end

        return nil
      end
    end

    local v332 = f55(v4:FindFirstChild("NPCs")) or f55(v5:FindFirstChild("NPCs"))

    if v332 then
      return v332
    end

    if p98 then
      if not utilities.SpawnCache or not utilities.SpawnCache[p98] then
        local fortBuilderReplicatedSpawnPositionsFolder = v5:FindFirstChild("FortBuilderReplicatedSpawnPositionsFolder")

        if fortBuilderReplicatedSpawnPositionsFolder then
          local v333 = next
          local v334, v335 = fortBuilderReplicatedSpawnPositionsFolder:GetChildren()

          for v336, v337 in v333, v334, v335 do
            if v337:IsA("BasePart") then
              utilities.SpawnCache = utilities.SpawnCache or {}
              local spawnCache2 = utilities.SpawnCache
              local name5 = v337.Name
              spawnCache2[name5] = utilities.SpawnCache[v337.Name] or {}
              table.insert(utilities.SpawnCache[v337.Name], v337.CFrame)
            end
          end
        end
      end

      local spawnCache3 = utilities.SpawnCache and utilities.SpawnCache[p98]

      if spawnCache3 and #spawnCache3 > 0 then
        return spawnCache3[1]
      end
    end

    if p98 then
      local getEnemies = utilities:GetEnemies(p98)

      local humanoidRootPart25 = getEnemies

      humanoidRootPart25 = getEnemies
        and (getEnemies:FindFirstChild("HumanoidRootPart") or getEnemies.PrimaryPart)

      if humanoidRootPart25 then
        return humanoidRootPart25.CFrame
      end

      return nil
    end

    return nil
  end

  function GetQuest()
    local v338 = CheckQuest()

    if not v338 or not v338[2] or v338[2] == "" then
      return
    else
      local v339 = v338[1]
      local v340 = v338[2]
      local v341 = v338[3]

      if HasActiveQuest() then
        if VerifyQuest(v339) then
          return
        end

        pcall(function() commF:InvokeServer("AbandonQuest") end)
        task.wait(0.2)
      end

      if v19.BypassGetQuest then
        commF:InvokeServer("StartQuest", v340, v341)

        if v19.QuestDebounce then
          tick()
        end

        task.wait(0.3)

        if v19.AutoSetSpawnPoint then
          commF:InvokeServer("SetSpawnPoint")
        end

        return
      else
        local v342 = NPCPos(v339, v340)

        if not v342 then
          return
        end

        if utilities:GetDistance(v342) <= 25 then
          commF:InvokeServer("StartQuest", v340, v341)

          if v19.QuestDebounce then
            tick()
          end

          task.wait(0.3)
        elseif localPlayer.Character
          and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
          local position26 = localPlayer.Character.HumanoidRootPart.Position
          local position27 = typeof(v342) == "CFrame" and v342.Position

          local position28 = position27
          position28 = position27 or typeof(v342) == "Vector3" and v342 or v342.Position

          local zero = (position28 - position26).Magnitude > 5
              and (position28 - position26).Unit * 5
            or Vector3.zero

          tweenManager:topos(CFrame.new(position28 - zero))
        else
          tweenManager:topos(v342)
        end

        if v19.AutoSetSpawnPoint then
          commF:InvokeServer("SetSpawnPoint")
        end

        return
      end
    end
  end

  function f14(p103)
    if not (p103 and p103.Parent) then
      return nil
    else
      local proximity = p103:FindFirstChild("Proximity")

      if proximity then
        if proximity:IsA("BasePart") then
          return proximity.Position
        elseif proximity:IsA("Attachment") then
          return proximity.WorldPosition
        elseif proximity:IsA("Model") then
          return proximity:GetPivot().Position
        end
      end

      if p103:IsA("BasePart") then
        return p103.Position
      end

      if p103:IsA("Model") then
        return p103:GetPivot().Position
      end

      return nil
    end
  end

  function v33:IsHalloweenEventRunning()
    if workspace:GetAttribute("HalloweenEventActive") == true
      or workspace:GetAttribute("HalloweenActive") == true
      or workspace:GetAttribute("HalloweenEvent") == true
      or workspace:GetAttribute("DapperJackActive") == true
      or workspace:GetAttribute("HalloweenJackMoon") ~= nil then
      return true
    elseif replicatedStorage:GetAttribute("HalloweenEventActive") == true
      or replicatedStorage:GetAttribute("HalloweenActive") == true then
      return true
    elseif lighting:GetAttribute("HalloweenEventActive") == true
      or lighting:GetAttribute("HalloweenJackMoon") ~= nil then
      return true
    else
      local enemies3 = workspace:FindFirstChild("Enemies")

      if enemies3 then
        for index19, value46 in ipairs(enemies3:GetChildren()) do
          if (value46.Name == "Unbound Werewolf" or value46.Name == "Jack o' Lantern"
              or value46.Name == "Dapper Jack" or value46.Name == "Hellfire Gas")
            and value46:FindFirstChild("Humanoid")
            and value46.Humanoid.Health > 0 then
            return true
          end
        end
      end

      if workspace:FindFirstChild("GhostChase") or workspace:FindFirstChild("DapperJackGateway") then
        return true
      end

      return false
    end
  end

  v39 = {}
  v40 = 0

  function v33:GetHalloweenDoors()
    local getServerTimeNow = workspace:GetServerTimeNow()
    v33.SkippedDoors = v33.SkippedDoors or {}
    local v343 = os.clock()
    local v344, v345, f56

    if #v39 == 0 or v343 - v40 > 8 then
      v40 = v343
      v344 = {}
      v345 = {}

      function f56(p104)
        if not (p104 and p104.Parent and not v345[p104]) then
          return false
        else
          local name6 = p104.Name

          if name6 == "HalloweenDoor" or name6 == "Halloween_Door" or name6 == "EventDoor" then
            return true
          end

          if p104:GetAttribute("CooldownUntil") ~= nil or p104:GetAttribute("DoorOpen") ~= nil
            or p104:GetAttribute("DoorShut") ~= nil or p104:GetAttribute("DoorBusy") ~= nil then
            return true
          else
            local proximity2 = p104:FindFirstChild("Proximity")

            if proximity2
              and (name6:find("Door")
                or proximity2:FindFirstChildWhichIsA("ProximityPrompt", true)) then
              return true
            end

            return false
          end
        end
      end

      local function f57(p105)
        if p105 and not v345[p105] and f56(p105) then
          v345[p105] = true
          table.insert(v344, p105)
        end
      end

      for index20, value47 in ipairs({
        "Halloween Event", "HalloweenDoor", "Halloween Doors", "Halloween", "HalloweenDoors",
      }) do
        for index21, value48 in ipairs(collectionService:GetTagged(value47)) do
          if f56(value48) then
            f57(value48)
          elseif value48 and value48:IsA("Instance") then
            for index22, value49 in ipairs(value48:GetDescendants()) do
              if f56(value49) then
                f57(value49)
              end
            end
          end
        end
      end

      local map3 = workspace:FindFirstChild("Map")

      if map3 then
        for index23, value50 in ipairs(map3:GetDescendants()) do
          if f56(value50) then
            f57(value50)
          end
        end
      end

      if #v344 == 0 then
        for index24, value51 in ipairs(workspace:GetChildren()) do
          if value51.Name:find("Halloween") or value51.Name:find("Hotel")
            or value51.Name:find("Town") or value51.Name:find("Haunted")
            or value51.Name == "Turtle" then
            for index25, value52 in ipairs(value51:GetDescendants()) do
              if f56(value52) then
                f57(value52)
              end
            end
          end
        end
      end

      if #v344 > 0 then
        v39 = v344
      end
    end

    local v346 = {}
    local v347 = {}
    local v348 = {}

    for index26, value53 in ipairs(v39) do
      if value53 and value53.Parent then
        table.insert(v346, value53)
        local v349 = value53:GetAttribute("DoorOpen") == true

        if v349 then
          table.insert(v348, value53)
        end

        local cooldownUntil = value53:GetAttribute("CooldownUntil")
        local v350 = typeof(cooldownUntil) == "number" and getServerTimeNow < cooldownUntil
        local v351 = v33.SkippedDoors[value53]
        local v352 = typeof(v351) == "number" and getServerTimeNow < v351

        local v353 = value53:GetAttribute("DoorBusy") == true
          or value53:GetAttribute("Busy") == true or value53:GetAttribute("Interacting") == true
          or value53:GetAttribute("InUse") == true

        if not v349 and not v350 and not v352 and not v353 then
          table.insert(v347, value53)
        end
      end
    end

    local position29 = localPlayer.Character
      and localPlayer.Character:FindFirstChild("HumanoidRootPart")
      and localPlayer.Character.HumanoidRootPart.Position

    if position29 and #v347 > 1 then
      table.sort(v347, function(p106, p107)
        local position30 = f14(p106) or p106:GetPivot().Position
        local position31 = f14(p107) or p107:GetPivot().Position
        return (position30 - position29).Magnitude < (position31 - position29).Magnitude
      end)
    end

    if position29 and #v348 > 1 then
      table.sort(v348, function(p108, p109)
        local position32 = f14(p108) or p108:GetPivot().Position
        local position33 = f14(p109) or p109:GetPivot().Position
        return (position32 - position29).Magnitude < (position33 - position29).Magnitude
      end)
    end

    return v347, v346, v348
  end

  function v33:GetPumpkins()
    local v354 = {}
    local pumpkinHunt = workspace:FindFirstChild("PumpkinHunt")

    if not pumpkinHunt then
      return v354
    end

    local position34 = localPlayer.Character
      and localPlayer.Character:FindFirstChild("HumanoidRootPart")
      and localPlayer.Character.HumanoidRootPart.Position

    for index27, value54 in ipairs(pumpkinHunt:GetChildren()) do
      if value54 and value54.Parent then
        local pumpkinPatch = value54.Name == "PumpkinPatch" or value54.Name:find("PumpkinPatch")
          or value54.Name:find("Cursed") or value54:GetAttribute("Cursed") == true

        if pumpkinPatch
          or not pumpkinPatch and (value54.Name == "Pumpkin" or value54.Name:find("Pumpkin")) then
          local pumpkinState = value54:GetAttribute("PumpkinState")

          if pumpkinState == nil or pumpkinState == "Idle" or pumpkinState == "Hit" then
            v354[#v354 + 1] = value54
          end
        end
      end
    end

    if position34 and #v354 > 1 then
      table.sort(v354, function(p110, p111)
        return (p110:GetPivot().Position - position34).Magnitude
          < (p111:GetPivot().Position - position34).Magnitude
      end)
    end

    return v354
  end

  function f2()
    if not localPlayer.Character then
      return "None"
    else
      local tool5 = localPlayer.Character:FindFirstChildOfClass("Tool")

      if tool5 then
        return tool5.Name .. " (" .. (tool5.ToolTip ~= "" and tool5.ToolTip or "Weapon") .. ")"
      end

      return "None"
    end
  end

  function f3()
    if not v19.AutoSkills then
      return
    elseif not waitForChild then
      return
    else
      local selectSkills = v19.SelectSkills

      for key27, value55 in next, type(selectSkills) == "table" and selectSkills or { selectSkills }, nil do
        local v355 = v41[value55]

        if v355 then
          local character14 = localPlayer.Character

          local tool6 = character14
          tool6 = character14 and character14:FindFirstChildWhichIsA("Tool")

          if not tool6 or tool6.ToolTip ~= v355.tooltip then
            local v356 = next
            local v357, v358 = localPlayer.Backpack:GetChildren()

            for v359, v360 in v356, v357, v358 do
              if v360:IsA("Tool") and v360.ToolTip == v355.tooltip then
                waitForChild:EquipTool(v360)
                task.wait(0.5)
                break
              end
            end
          end

          local v361 = (v19[v355.delay] or 300) / 1000
          local v362 = v19[v355.keys]

          for key28, value56 in next, type(v362) == "table" and v362 or { v362 }, nil do
            local v363 = typeof(value56) == "EnumItem" and value56 or Enum.KeyCode[value56]

            if v363 then
              local v364 = (v19["HoldTime_"
                    .. (typeof(value56) == "EnumItem" and value56.Name or tostring(value56))]
                  or 0)
                / 1000

              v9:SendKeyEvent(true, v363, false, game)

              if v364 > 0 then
                task.wait(v364)
              else
                task.wait()
              end

              v9:SendKeyEvent(false, v363, false, game)
              task.wait(v361)
            end
          end
        end
      end

      return
    end
  end

  function f4(p112)
    local v365 = math.floor(p112 % 60)
    local v366 = math.floor(p112 / 60 % 60)
    return string.format("%02d:%02d:%02d", math.floor(p112 / 3600), v366, v365)
  end

  v41 = {
    ["Blox Fruit"] = {
      tooltip = "Blox Fruit",
      keys = "BloxFruitKeys",
      delay = "BloxFruitDelay",
    },
    Melee = { tooltip = "Melee", keys = "MeleeKeys", delay = "MeleeDelay" },
    Sword = { tooltip = "Sword", keys = "SwordKeys", delay = "SwordDelay" },
    Gun = { tooltip = "Gun", keys = "GunKeys", delay = "GunDelay" },
  }

  function checkv3boss()
    return utilities:CheckMon("Diamond") or utilities:CheckMon("Orbitus")
      or utilities:CheckMon("Jeremy")
  end

  function EquipSword(p113)
    if not localPlayer.Character:FindFirstChild(p113) then
      commF:InvokeServer("LoadItem", p113)
    end
  end

  function PostWebhook(p114, p115)
    if not p114 or p114 == "" or typeof(p114) ~= "string" or not p114:find("http") then
      return
    end

    spawn(function()
      pcall(function()
        f8({
          Url = p114,
          Method = "POST",
          Headers = { ["Content-Type"] = "application/json" },
          Body = typeof(p115) == "table" and v10:JSONEncode(p115) or tostring(p115),
        })
      end)
    end)
  end

  function WeeboLogs(p116, p117)
    local v367 = p117 or {}
    local v368 = ">>> **User:** " .. localPlayer.Name .. "\n**Event:** " .. p116

    if v367.Position then
      v368 = v368 .. "\n**Distance:** "
        .. math.floor(localPlayer:DistanceFromCharacter(v367.Position)) .. "m"
    end

    if v367.Extra then
      v368 = v368 .. "\n" .. v367.Extra
    end

    local v369 = { { name = "Event Details", value = v368, inline = true } }

    if v367.Field2 then
      table.insert(v369, {
        name = v367.Field2.name or "Info",
        value = [[
```
]] .. tostring(v367.Field2.value) .. "\n```",
        inline = false,
      })
    end

    local webhookPingId = v19 and v19.WebhookPingId and v19.WebhookPingId ~= ""
    local content2

    if webhookPingId then
      if v19.WebhookPingOnEvents
        and (p116:find("Mirage") or p116:find("Kitsune") or p116:find("Prehistoric")) then
        content2 = "<@" .. v19.WebhookPingId .. ">"
      else
        if v19.WebhookPingOnMythical
          and (tostring(v367.Extra):find("Dragon") or tostring(v367.Extra):find("Kitsune")
            or tostring(v367.Extra):find("Leopard") or tostring(v367.Extra):find("T-Rex")
            or tostring(v367.Extra):find("Mammoth") or tostring(v367.Extra):find("Dough")) then
          content2 = "<@" .. v19.WebhookPingId .. ">"
        end
      end
    end

    return {
      content = content2,
      embeds = {
        {
          type = "rich",
          color = 8202738,
          fields = v369,
          thumbnail = {
            url = "https://cdn.discordapp.com/attachments/1262751352791236620/1505931000948068513/Screenshot_2026-04-18_235959.png?ex=6a0c6b09&is=6a0b1989&hm=f43a97cbb0b52c83e79ef0247dac0e986d46d7455506a50e106993d36c1dea4b&",
          },
          timestamp = DateTime.now():ToIsoDate(),
        },
      },
    }
  end

  function f7(p118)
    local v370, v371, v372 = string.match(tostring(p118), "^([^%d]*%d)(%d*)(.-)$")

    if not v370 then
      return tostring(p118)
    end

    return v370 .. v371:reverse():gsub("(%d%d%d)", "%1,"):reverse() .. v372
  end

  function f5()
    local v373 = {}

    for key29, value57 in next, {
      { "AutoFarmLevel", "Level Farm" }, { "AutoBone", "Bone Farm" },
      { "AutoCakePrince", "Cake Prince" }, { "AutoDoughKing", "Dough King" },
      { "AutoTaskEliteHunter", "Elite Hunter" }, { "AutoChest", "Chest Farm" },
      { "AutoMaterial", "Material Farm" }, { "AutoRaid", "Raid / Dungeon" },
      { "AutoTrialDracoTP", "Draco Trial" }, { "AutoSeaEvents", "Sea Events" },
      { "AutoFish", "Fish Farm" }, { "AutoTTK", "True Triple Katana" },
      { "AutoSoulReaper", "Soul Reaper" }, { "AutoFactoryRaid", "Factory Raid" },
      { "AutoFarmPirateRaid", "Pirate Raid" }, { "AutoKaitun", "PersianJJS Kaitun" },
    }, nil do
      if v19[value57[1]] then
        table.insert(v373, "[ON] " .. value57[2])
      end
    end

    if #v373 == 0 then
      return "None (Idle)"
    end

    return table.concat(v373, "\n")
  end

  function v20:SendDataLog(p119, p120)
    local dataLogWebhookUrl = v19.DataLogWebhookUrl and v19.DataLogWebhookUrl ~= ""
        and v19.DataLogWebhookUrl
      or v19.Webhook

    local v374 = not dataLogWebhookUrl or dataLogWebhookUrl == ""
      or typeof(dataLogWebhookUrl) ~= "string" or not dataLogWebhookUrl:find("http")

    local v375, v376, v377, v378, v379

    if v374 then
      return
    else
      local value58 = level and level.Value or 0
      local value59 = beli and beli.Value or 0
      local value60 = fragments and fragments.Value or 0
      local v380 = math.max(0, value58 - v17.StartLevel)
      local v381 = math.max(0, value59 - v17.StartBeli)
      local v382 = math.max(0, value60 - v17.StartFragments)

      local v383 = v24 and "Sea 1 (Old World)" or v25 and "Sea 2 (Dressrosa)"
        or v26 and "Sea 3 (Zou)" or "Unknown Sea"

      local value61 = localPlayer:FindFirstChild("leaderstats")
          and localPlayer.leaderstats:FindFirstChild("Bounty/Honor")
          and localPlayer.leaderstats["Bounty/Honor"].Value
        or "N/A"

      local activeFunction = v33.ActiveFunction
      local v384 = f4(tick() - v17.StartTime)
      local v385 = math.floor(v4:GetRealPhysicsFPS())
      v375 = 0

      pcall(function()
        local getValueString = v11.Network.ServerStatsItem["Data Ping"]:GetValueString()
        v375 = math.floor(tonumber(getValueString:match("%d+")) or 0)
      end)

      local v386 = {
        {
          name = "Player Profile",
          value = "**User:** " .. localPlayer.Name .. " (`" .. localPlayer.UserId .. [[
`)
**Sea:** ]] .. v383 .. "\n**Bounty/Honor:** " .. f7(value61),
          inline = true,
        },
        {
          name = "Statistics",
          value = "**Level:** " .. f7(value58) .. " *(+" .. f7(v380) .. [[
)*
**Beli:** $]] .. f7(value59) .. " *(+$" .. f7(v381) .. [[
)*
**Fragments:** Frags: ]] .. f7(value60) .. " *(+" .. f7(v382) .. ")*",
          inline = true,
        },
        {
          name = "Equipment & Status",
          value = "**Active Farm:** `" .. (activeFunction or "Idle") .. [[
`
**Equipped:** ]] .. f2() .. "\n**Elapsed Time:** " .. v384 .. "\n**Performance:** " .. v385 .. " FPS | " .. v375 .. " ms",
          inline = false,
        },
      }

      if v19.SendWebhookInventory ~= false then
        v376 = {}
        v377 = {}
        v378 = {}
        v379 = {}

        pcall(function()
          for index28, value62 in ipairs(utilities and utilities.GetParsedInventory
              and utilities:GetParsedInventory()
            or {}) do
            local attributes2 = value62.Attributes

            if attributes2.IsOwned == true or attributes2.Quantity and attributes2.Quantity > 0 then
              local tag = value62.Tag or ""
              local name7 = value62.Name or ""
              local quantity = attributes2.Quantity or 1

              if tag:find("PhysicalMoveset") or tag:find("Fruit") then
                local match6 = name7:match("^(.-)%-") or name7
                table.insert(v376, match6 .. (quantity > 1 and " (x" .. quantity .. ")" or ""))
              elseif tag:find("Sword") then
                table.insert(v377, name7)
              elseif tag:find("Accessory") then
                table.insert(v378, name7)
              elseif tag:find("Material") then
                table.insert(v379, name7 .. " (" .. quantity .. ")")
              end
            end
          end
        end)

        table.sort(v376)
        table.sort(v377)
        table.sort(v379)

        local v387 = #v376 > 0 and table.concat(v376, ", ") or "None"

        if #v387 > 900 then
          v387 = v387:sub(1, 897) .. "..."
        end

        table.insert(v386, {
          name = "Fruit Storage (" .. #v376 .. " Fruits)",
          value = [[
```
]] .. v387 .. "\n```",
          inline = false,
        })

        local v388 = #v377 > 0 and table.concat(v377, ", ") or "None"

        if #v388 > 900 then
          v388 = v388:sub(1, 897) .. "..."
        end

        table.insert(v386, {
          name = "Owned Swords (" .. #v377 .. ")",
          value = [[
```
]] .. v388 .. "\n```",
          inline = false,
        })

        if #v379 > 0 then
          local v389 = table.concat(v379, ", ")

          if #v389 > 900 then
            v389 = v389:sub(1, 897) .. "..."
          end

          table.insert(v386, {
            name = "Materials (" .. #v379 .. ")",
            value = [[
```
]] .. v389 .. "\n```",
            inline = false,
          })
        end
      end

      if v19.SendWebhookFarmsAll then
        table.insert(v386, {
          name = "Farms All Status",
          value = [[
```
]] .. f5() .. "\n```",
          inline = false,
        })
      end

      if p120 then
        table.insert(v386, { name = "Log Details", value = p120, inline = false })
      end

      local x2 = os.date("%X")
      local dateTime = DateTime.now()

      PostWebhook(dataLogWebhookUrl, {
        embeds = {
          {
            title = p119 or "PersianJJS - Blox Fruit Data Log",
            type = "rich",
            color = 3066993,
            fields = v386,
            thumbnail = {
              url = "https://www.roblox.com/headshot-thumbnail/image?userId="
                .. localPlayer.UserId .. "&width=420&height=420&format=png",
            },
            footer = { text = "PersianJJS | " .. x2 },
            timestamp = dateTime:ToIsoDate(),
          },
        },
      })

      v17.LastDataLogTick = tick()
      return
    end
  end

  function v20.LogError(p121, p122, p123, p124)
  end

  function f15(p125)
    for index29, value63 in ipairs(p125) do
      value63.Humanoid:ChangeState(Enum.HumanoidStateType.Dead)
    end
  end

  function RemoveEffects()
    return function()
      local container4 = v5.Effect.Container
      local v390 = require(v5.Util.CameraShaker)
      local v391 = require(container4:FindFirstChild("Death"))
      local v392 = require(container4:FindFirstChild("Respawn"))
      local v393 = require(container4:FindFirstChild("LevelUp"))

      hookfunction(v391, function() end)
      hookfunction(v393, function() end)
      hookfunction(v392, function() end)

      v390:Stop()
    end
  end

  function round(p126)
    return math.floor(p126 + 0.5)
  end

  function GetHeadshotImage(p127)
    return string.format(
      "https://www.roblox.com/headshot-thumbnail/image?userId=%d&width=420&height=420&format=png",
      p127
    )
  end

  v33._ActiveESPs = v33._ActiveESPs or {}

  function f16()
    local character15 = localPlayer.Character
    local parent2 = character15 and character15.Parent
    local humanoidRootPart26

    if parent2 then
      humanoidRootPart26 = character15:FindFirstChild("HumanoidRootPart")
        or character15:FindFirstChild("Head") or character15.PrimaryPart

      if humanoidRootPart26 and humanoidRootPart26.Parent then
        local v394, v395 = pcall(function() return humanoidRootPart26.Position end)

        if v394 and v395 then
          return v395
        end

        return nil
      end

      return nil
    end

    return nil
  end

  function f17(p128)
    if not p128 or not p128.Parent then
      return 0
    else
      local v396 = f16()

      if not v396 then
        return 0
      else
        local v397, v398 = pcall(function() return p128.Position end)

        if not v397 or not v398 then
          return 0
        end

        return math.floor((v396 - v398).Magnitude)
      end
    end
  end

  function ClearESP(p129)
    for key30, value64 in next, v33._ActiveESPs, nil do
      local v399 = value64

      if not p129 or v399.Category == p129 then
        if v399.Folder and v399.Folder.Parent then
          pcall(function() v399.Folder:Destroy() end)
        end

        v33._ActiveESPs[key30] = nil
      end
    end
  end

  function AddESP(p130, p131, p132, p133, p134, p135)
    local esPquantumONYX = not p130 or p130:FindFirstChild("ESPquantumONYX")

    local espBillboard, iconContainer, instance, infoContainer, nameLabel, healthBar, fill,
      instance2, healthText, energyBar, fill2, instance3, energyText, v400, v401, v402

    if esPquantumONYX then
      return
    else
      local esPquantumONYX2 = Instance.new("Folder", p130)
      esPquantumONYX2.Name = "ESPquantumONYX"

      v33._ActiveESPs[p130] = { Folder = esPquantumONYX2, Category = p135 or "General" }
      local v403 = math.clamp(p130.Size.Y / 2 + 2.2, 2.6, 40)

      if p135 == "Player" then
        v403 = 2.4
      end

      espBillboard = Instance.new("BillboardGui", esPquantumONYX2)
      espBillboard.Name = "ESP_Billboard"
      espBillboard.Adornee = p130
      espBillboard.Size = UDim2.new(0, 260, 0, p134 and 42 or 26)
      espBillboard.StudsOffset = Vector3.new(0, v403, 0)
      espBillboard.AlwaysOnTop = true
      espBillboard.LightInfluence = 0
      espBillboard.MaxDistance = 100000
      espBillboard.ClipsDescendants = false

      iconContainer = Instance.new("Frame", espBillboard)
      iconContainer.Name = "IconContainer"
      iconContainer.Size = UDim2.new(0, 28, 0, 28)
      iconContainer.Position = UDim2.new(0, 0, 0.5, -14)
      iconContainer.BackgroundTransparency = 0.25
      iconContainer.BackgroundColor3 = Color3.fromRGB(15, 15, 20)

      Instance.new("UICorner", iconContainer).CornerRadius = UDim.new(1, 0)

      local instance4 = Instance.new("UIStroke", iconContainer)
      instance4.Color = p131 or Color3.fromRGB(255, 255, 255)
      instance4.Thickness = 1.2

      instance = Instance.new("ImageLabel", iconContainer)
      instance.BackgroundTransparency = 1
      instance.Size = UDim2.new(1, 0, 1, 0)
      instance.Image = "rbxassetid://0"

      Instance.new("UICorner", instance).CornerRadius = UDim.new(1, 0)

      infoContainer = Instance.new("Frame", espBillboard)
      infoContainer.Name = "InfoContainer"
      infoContainer.BackgroundTransparency = 1
      infoContainer.Position = UDim2.new(0, 0, 0, 0)
      infoContainer.Size = UDim2.new(1, 0, 1, 0)
      infoContainer.ClipsDescendants = false

      nameLabel = Instance.new("TextLabel", infoContainer)
      nameLabel.Name = "NameLabel"
      nameLabel.BackgroundTransparency = 1
      nameLabel.TextSize = 12
      nameLabel.Font = Enum.Font.GothamBold
      nameLabel.TextStrokeTransparency = 0.2
      nameLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
      nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
      nameLabel.RichText = true

      healthBar = nil
      fill = nil
      instance2 = nil
      healthText = nil
      energyBar = nil
      fill2 = nil
      instance3 = nil
      energyText = nil

      if p134 then
        nameLabel.Size = UDim2.new(1, 0, 0, 16)
        nameLabel.Position = UDim2.new(0, 0, 0, 1)
        nameLabel.TextYAlignment = Enum.TextYAlignment.Center
        nameLabel.TextXAlignment = Enum.TextXAlignment.Left

        local barsContainer = Instance.new("Frame", infoContainer)
        barsContainer.Name = "BarsContainer"
        barsContainer.BackgroundTransparency = 1
        barsContainer.Size = UDim2.new(0, 160, 0, 13)
        barsContainer.Position = UDim2.new(0, 0, 0, 19)
        barsContainer.ClipsDescendants = false

        healthBar = Instance.new("Frame", barsContainer)
        healthBar.Name = "HealthBar"
        healthBar.Size = UDim2.new(0, 76, 0, 13)
        healthBar.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
        healthBar.BackgroundTransparency = 0.3
        healthBar.BorderSizePixel = 0
        healthBar.ClipsDescendants = true

        Instance.new("UICorner", healthBar).CornerRadius = UDim.new(0, 3)

        instance2 = Instance.new("UIStroke", healthBar)
        instance2.Color = Color3.fromRGB(50, 255, 100)
        instance2.Thickness = 0.8
        instance2.Transparency = 0.4

        fill = Instance.new("Frame", healthBar)
        fill.Name = "Fill"
        fill.Size = UDim2.new(1, 0, 1, 0)
        fill.BackgroundColor3 = Color3.fromRGB(50, 255, 100)
        fill.BackgroundTransparency = 0.35
        fill.BorderSizePixel = 0

        Instance.new("UICorner", fill).CornerRadius = UDim.new(0, 3)

        healthText = Instance.new("TextLabel", healthBar)
        healthText.Name = "HealthText"
        healthText.BackgroundTransparency = 1
        healthText.Size = UDim2.new(1, 0, 1, 0)
        healthText.TextSize = 9
        healthText.Font = Enum.Font.GothamBold
        healthText.TextStrokeTransparency = 0.15
        healthText.TextColor3 = Color3.fromRGB(255, 255, 255)
        healthText.RichText = true

        energyBar = Instance.new("Frame", barsContainer)
        energyBar.Name = "EnergyBar"
        energyBar.Size = UDim2.new(0, 76, 0, 13)
        energyBar.Position = UDim2.new(0, 80, 0, 0)
        energyBar.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
        energyBar.BackgroundTransparency = 0.3
        energyBar.BorderSizePixel = 0
        energyBar.ClipsDescendants = true

        Instance.new("UICorner", energyBar).CornerRadius = UDim.new(0, 3)

        instance3 = Instance.new("UIStroke", energyBar)
        instance3.Color = Color3.fromRGB(70, 180, 255)
        instance3.Thickness = 0.8
        instance3.Transparency = 0.4

        fill2 = Instance.new("Frame", energyBar)
        fill2.Name = "Fill"
        fill2.Size = UDim2.new(1, 0, 1, 0)
        fill2.BackgroundColor3 = Color3.fromRGB(70, 180, 255)
        fill2.BackgroundTransparency = 0.35
        fill2.BorderSizePixel = 0

        Instance.new("UICorner", fill2).CornerRadius = UDim.new(0, 3)

        energyText = Instance.new("TextLabel", energyBar)
        energyText.Name = "EnergyText"
        energyText.BackgroundTransparency = 1
        energyText.Size = UDim2.new(1, 0, 1, 0)
        energyText.TextSize = 9
        energyText.Font = Enum.Font.GothamBold
        energyText.TextStrokeTransparency = 0.15
        energyText.TextColor3 = Color3.fromRGB(255, 255, 255)
        energyText.RichText = true
      else
        nameLabel.Size = UDim2.new(1, 0, 1, 0)
        nameLabel.Position = UDim2.new(0, 0, 0, 0)
        nameLabel.TextYAlignment = Enum.TextYAlignment.Center
        nameLabel.TextXAlignment = Enum.TextXAlignment.Center
      end

      v400 = ""
      v401 = ""
      v402 = 0.1

      spawn(function()
        while task.wait(v402) do
          if not espBillboard or not espBillboard.Parent or not p130 or not p130.Parent then
            v33._ActiveESPs[p130] = nil
            break
          end

          if p132 then
            local v404, v405 = pcall(p132)

            if v404 and v405 and v405 ~= v400 then
              v400 = v405
              nameLabel.Text = v405
            end
          end

          if p133 then
            local v406, v407 = pcall(p133)

            if v406 and v407 and v407 ~= v401 then
              v401 = v407

              if v407 ~= "" and v407 ~= "rbxassetid://0" then
                instance.Image = v407
                iconContainer.Visible = true

                infoContainer.Position = UDim2.new(0, 34, 0, 0)
                infoContainer.Size = UDim2.new(1, -34, 1, 0)

                nameLabel.TextXAlignment = Enum.TextXAlignment.Left
              else
                iconContainer.Visible = false

                infoContainer.Position = UDim2.new(0, 0, 0, 0)
                infoContainer.Size = UDim2.new(1, 0, 1, 0)

                if not p134 then
                  nameLabel.TextXAlignment = Enum.TextXAlignment.Center
                end
              end
            end
          elseif iconContainer.Visible then
            iconContainer.Visible = false

            infoContainer.Position = UDim2.new(0, 0, 0, 0)
            infoContainer.Size = UDim2.new(1, 0, 1, 0)

            if not p134 then
              nameLabel.TextXAlignment = Enum.TextXAlignment.Center
            end
          end

          if p134 and healthBar then
            local v408, v409, v410, v411, v412, v413, v414 = pcall(p134)

            if v408 and v409 then
              healthBar.Visible = true
              fill.Size = UDim2.new(math.clamp(v409, 0, 1), 0, 1, 0)

              if v410 then
                fill.BackgroundColor3 = v410
                instance2.Color = v410
              end

              healthText.Text = v411 or ""
            elseif v408 then
              healthBar.Visible = false
            end

            if v408 and v412 and energyBar then
              energyBar.Visible = true
              fill2.Size = UDim2.new(math.clamp(v412, 0, 1), 0, 1, 0)

              if v413 then
                fill2.BackgroundColor3 = v413
                instance3.Color = v413
              end

              energyText.Text = v414 or ""
            elseif v408 and energyBar then
              energyBar.Visible = false
            end
          end
        end
      end)

      return
    end
  end

  function PlayerESP()
    if not v19.ESPPlayer then
      return
    end

    for index30, value65 in ipairs(v3:GetPlayers()) do
      local v415 = value65

      if v415 ~= localPlayer and v415.Character and v415.Character.Parent then
        local head2 = v415.Character:FindFirstChild("Head")
          or v415.Character:FindFirstChild("HumanoidRootPart")

        local humanoid10 = v415.Character:FindFirstChildOfClass("Humanoid")

        if head2 and humanoid10 and humanoid10.Health > 0
          and not head2:FindFirstChild("ESPquantumONYX") then
          local v416 = localPlayer.Team ~= nil and v415.Team ~= nil
            and v415.Team == localPlayer.Team

          AddESP(head2, v416 and Color3.fromRGB(0, 255, 140) or Color3.fromRGB(255, 60, 60), function()
            if not head2 or not head2.Parent then
              return ""
            else
              local v417 = f17(head2)
              local data2 = v415:FindFirstChild("Data")

              local level2 = data2 and data2:FindFirstChild("Level")
                  and tostring(data2.Level.Value)
                or "?"

              return string.format(
                "<b>%s</b> <font color='rgb(255,215,0)'>[Lv. %s]</font> • <font color='rgb(210,210,210)'>%dm</font>",
                v415.DisplayName or v415.Name, level2, v417
              )
            end
          end, function() return GetHeadshotImage(v415.UserId) end, function()
            local character16 = v415.Character

            if not (character16 and character16.Parent) then
              return nil
            else
              local humanoid11 = character16:FindFirstChildOfClass("Humanoid")

              if not humanoid11 or humanoid11.Health <= 0 then
                return nil
              else
                local v418 = math.floor(humanoid11.Health)
                local v419 = math.max(math.floor(humanoid11.MaxHealth), 1)
                local v420 = math.clamp(v418 / v419, 0, 1)

                local color2 = v416 and Color3.fromRGB(0, 255, 140)
                  or Color3.fromRGB(50, 255, 100)

                local v421 = string.format("%d/%d HP", v418, v419)
                local v422 = 100
                local v423 = 100
                local energy = character16:FindFirstChild("Energy")

                if energy and energy.Value ~= nil then
                  v422 = math.floor(tonumber(energy.Value) or 0)
                  v423 = math.max(tonumber(energy.MaxValue) or 100, 1)
                else
                  local data3 = v415:FindFirstChild("Data")

                  if data3 and data3:FindFirstChild("Stats")
                    and data3.Stats:FindFirstChild("Melee")
                    and data3.Stats.Melee:FindFirstChild("Level") then
                    v423 = 100 + (tonumber(data3.Stats.Melee.Level.Value) or 1) * 5
                    v422 = v423
                  end
                end

                return v420, color2, v421, math.clamp(v422 / v423, 0, 1), Color3.fromRGB(70, 180, 255), (string.format("%d/%d EN", v422, v423))
              end
            end
          end, "Player")
        end
      end
    end
  end

  local function f58(p136)
    p136.CharacterAdded:Connect(function(character17) task.wait(0.4) end)
  end

  for index31, value66 in ipairs(v3:GetPlayers()) do
    f58(value66)
  end

  v3.PlayerAdded:Connect(f58)

  function IslandESP()
    if not v19.ESPIsland then
      return
    else
      local locations = worldOrigin and worldOrigin:FindFirstChild("Locations")

      if not locations then
        return
      end

      for index32, value67 in ipairs(locations:GetChildren()) do
        local v424 = value67

        if v424:IsA("BasePart") and v424.Name ~= "Sea"
          and not v424:FindFirstChild("ESPquantumONYX") then
          AddESP(v424, Color3.fromRGB(100, 200, 255), function()
            return string.format([[
<b><font color='rgb(100,200,255)'>%s</font></b>
<font color='rgb(200,200,200)'>%d studs</font>]], v424.Name, (f17(v424)))
          end, nil, nil, "Island")
        end
      end

      return
    end
  end

  function FruitESP()
    if not v19.DevilFruitESP then
      return
    end

    for index33, value68 in ipairs(v4:GetChildren()) do
      if value68:IsA("Model") and string.find(value68.Name, "Fruit")
        and value68.Name ~= "Fruit1" then
        local handle = value68:FindFirstChild("Handle") or value68.PrimaryPart
          or value68:FindFirstChildWhichIsA("BasePart")

        if handle and not handle:FindFirstChild("ESPquantumONYX") then
          local name8 = value68.Name == "Fruit" and "Spawned Fruit" or value68.Name

          AddESP(handle, Color3.fromRGB(255, 170, 0), function()
            return string.format([[
Fruit: <b><font color='rgb(255,170,0)'>%s</font></b>
<font color='rgb(220,220,220)'>%d studs away</font>]], name8, (f17(handle)))
          end, nil, nil, "Fruit")
        end
      end
    end
  end

  function ChestESP()
    if not v19.ESPChest then
      return
    else
      local chestModels = v4:FindFirstChild("ChestModels")

      if not chestModels then
        return
      end

      for index34, value69 in ipairs(chestModels:GetChildren()) do
        local rootPart = value69:FindFirstChild("RootPart") or value69.PrimaryPart

        if rootPart and not rootPart:FindFirstChild("ESPquantumONYX") then
          local lower9 = value69.Name:lower()
          local color3 = Color3.fromRGB(255, 255, 255)
          local v425 = "rbxassetid://0"
          local v426 = "Chest"

          if lower9:find("silver") then
            color3 = Color3.fromRGB(210, 210, 220)
            v425 = "rbxassetid://97335861533611"
            v426 = "Silver Chest"
          elseif lower9:find("gold") then
            color3 = Color3.fromRGB(255, 215, 0)
            v425 = "rbxassetid://103232045481498"
            v426 = "Gold Chest"
          elseif lower9:find("diamond") then
            color3 = Color3.fromRGB(0, 230, 255)
            v425 = "rbxassetid://103232045481498"
            v426 = "Diamond Chest"
          end

          AddESP(rootPart, color3, function()
            return string.format([[
<b><font color='rgb(%d,%d,%d)'>%s</font></b>
<font color='rgb(200,200,200)'>%d studs</font>]], color3.R * 255, color3.G * 255, color3.B * 255, v426, (f17(rootPart)))
          end, function() return v425 end, nil, "Chest")
        end
      end

      return
    end
  end

  v42 = {
    ["Yellow Star Berry"] = Color3.fromRGB(255, 220, 50),
    ["Red Cherry Berry"] = Color3.fromRGB(255, 65, 65),
    ["Purple Jelly Berry"] = Color3.fromRGB(190, 80, 255),
    ["Pink Pig Berry"] = Color3.fromRGB(255, 130, 180),
    ["Blue Icicle Berry"] = Color3.fromRGB(80, 210, 255),
    ["Green Toad Berry"] = Color3.fromRGB(65, 235, 95),
    ["Orange Berry"] = Color3.fromRGB(255, 145, 35),
    ["White Cloud Berry"] = Color3.fromRGB(240, 240, 255),
  }

  color = Color3.fromRGB(255, 105, 180)
  quantumBerryAnchors = v4:FindFirstChild("Quantum_Berry_Anchors")

  if not quantumBerryAnchors then
    quantumBerryAnchors = Instance.new("Folder")
    quantumBerryAnchors.Name = "Quantum_Berry_Anchors"
    quantumBerryAnchors.Parent = v4
  end

  v43 = {}

  function BerryESP()
    if not v19.ESP_Berries then
      ClearESP("Berry")
      return
    else
      local v427 = {}

      for index35, value70 in ipairs(v6:GetTagged("BerryBush")) do
        local parent3 = value70.Parent

        if parent3 then
          local cframe3 = parent3:GetAttribute("CFrame")
            or parent3:IsA("Model") and parent3:GetPivot()

          for key31, value71 in pairs(value70:GetAttributes()) do
            local v428 = value71

            if type(v428) == "string" and #v428 > 0 and key31:sub(1, 12) == "_BerryCFrame" then
              local toWorldSpace = cframe3
              local getAttribute = parent3:GetAttribute(key31)

              if cframe3 then
                toWorldSpace = getAttribute and cframe3:ToWorldSpace(getAttribute)
              end

              if toWorldSpace then
                local v429 = parent3.Name .. "_" .. key31
                v427[v429] = true
                local part = v43[v429]

                if not part or not part.Parent then
                  part = Instance.new("Part")
                  part.Name = "BerryAnchor_" .. v428
                  part.Size = Vector3.new(1.2, 1.2, 1.2)
                  part.Transparency = 1
                  part.CanCollide = false
                  part.Anchored = true
                  part.CFrame = toWorldSpace
                  part.Parent = quantumBerryAnchors

                  v43[v429] = part
                else
                  part.CFrame = toWorldSpace
                end

                if part and not part:FindFirstChild("ESPquantumONYX") then
                  local v430 = v42[v428] or color

                  AddESP(part, v430, function()
                    return string.format([[
Berry: <b><font color='rgb(%d,%d,%d)'>%s</font></b>
<font color='rgb(220,220,220)'>%d studs</font>]], v430.R * 255, v430.G * 255, v430.B * 255, v428, (f17(part)))
                  end, nil, nil, "Berry")
                end
              end
            end
          end
        end
      end

      for key32, value72 in pairs(v43) do
        local v431 = value72

        if not v427[key32] then
          if v431 and v431.Parent then
            pcall(function() v431:Destroy() end)
          end

          v43[key32] = nil
        end
      end

      return
    end
  end

  function RealFruitESP()
    if not v19.ESP_RealFruits then
      return
    end

    for index36, value73 in ipairs({ "PineappleSpawner", "AppleSpawner", "BananaSpawner" }) do
      local findFirstChild2 = v4:FindFirstChild(value73)

      if findFirstChild2 and not findFirstChild2:FindFirstChild("ESPquantumONYX") then
        local gsub3 = value73:gsub("Spawner", "")

        AddESP(findFirstChild2, Color3.fromRGB(50, 205, 50), function()
          return string.format([[
Natural Fruit: <b><font color='rgb(50,205,50)'>%s</font></b>
<font color='rgb(220,220,220)'>%d studs</font>]], gsub3, (f17(findFirstChild2)))
        end, nil, nil, "RealFruit")
      end
    end

    for index37, value74 in ipairs(v4:GetChildren()) do
      local v432 = value74

      if v432:IsA("Tool")
        and (v432.Name == "Pineapple" or v432.Name == "Apple" or v432.Name == "Banana") then
        local handle2 = v432:FindFirstChild("Handle") or v432:IsA("BasePart") and v432

        if handle2 and handle2:IsA("BasePart") and not handle2:FindFirstChild("ESPquantumONYX") then
          AddESP(handle2, Color3.fromRGB(50, 205, 50), function()
            return string.format([[
Natural Fruit: <b><font color='rgb(50,205,50)'>%s</font></b>
<font color='rgb(220,220,220)'>%d studs</font>]], v432.Name, (f17(handle2)))
          end, nil, nil, "RealFruit")
        end
      end
    end
  end

  function MyBoatESP()
    if not v19.ESPMyBoat then
      ClearESP("MyBoat")
      return
    else
      local boats2 = v4:FindFirstChild("Boats")

      if not boats2 then
        return
      end

      for index38, value75 in ipairs(boats2:GetChildren()) do
        local v433 = value75
        local owner3 = v433:FindFirstChild("Owner")
        local name9 = ""

        if owner3 then
          if typeof(owner3.Value) == "Instance" then
            name9 = owner3.Value.Name
          else
            name9 = tostring(owner3.Value or "")
          end
        end

        if name9 == localPlayer.Name or owner3 and owner3.Value == localPlayer then
          local primaryPart5 = v433.PrimaryPart or v433:FindFirstChildWhichIsA("VehicleSeat")
            or v433:FindFirstChildWhichIsA("BasePart")

          if primaryPart5 and not primaryPart5:FindFirstChild("ESPquantumONYX") then
            AddESP(primaryPart5, Color3.fromRGB(0, 255, 180), function()
              local v434 = f17(primaryPart5)
              local health4 = v433:FindFirstChild("Health")
              local v435 = health4 and string.format(" [%d HP]", health4.Value) or ""

              return string.format([[
My Boat (%s)%s
%d studs away]], v433.Name, v435, v434)
            end, nil, nil, "MyBoat")
          end
        end
      end

      return
    end
  end

  function f18(p137, p138)
    local v436, getPivot

    if not p137 then
      return
    else
      v436 = p138 or 450
      getPivot = p137:GetPivot()

      if getPivot.Position.Y < v436 - 10 then
        pcall(function()
          p137:PivotTo(CFrame.new(getPivot.Position.X, v436, getPivot.Position.Z))
        end)
      end

      local findFirstChildWhichIsA = p137:FindFirstChildWhichIsA("VehicleSeat", true)
        or p137:FindFirstChild("VehicleSeat", true) or p137:FindFirstChildWhichIsA("Seat", true)
        or p137.PrimaryPart

      if findFirstChildWhichIsA and findFirstChildWhichIsA:IsA("BasePart") then
        local boatProtectBP = findFirstChildWhichIsA:FindFirstChild("BoatProtectBP")

        if not boatProtectBP then
          local boatProtectBP2 = Instance.new("BodyPosition")
          boatProtectBP2.Name = "BoatProtectBP"
          boatProtectBP2.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
          boatProtectBP2.P = 100000
          boatProtectBP2.D = 1000
          boatProtectBP2.Position = Vector3.new(getPivot.Position.X, v436, getPivot.Position.Z)
          boatProtectBP2.Parent = findFirstChildWhichIsA
        else
          boatProtectBP.Position = Vector3.new(getPivot.Position.X, v436, getPivot.Position.Z)
        end

        local boatProtectBV = findFirstChildWhichIsA:FindFirstChild("BoatProtectBV")

        if not boatProtectBV then
          local boatProtectBV2 = Instance.new("BodyVelocity")
          boatProtectBV2.Name = "BoatProtectBV"
          boatProtectBV2.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
          boatProtectBV2.Velocity = Vector3.zero
          boatProtectBV2.P = 100000
          boatProtectBV2.Parent = findFirstChildWhichIsA
        else
          boatProtectBV.Velocity = Vector3.zero
        end
      end

      return
    end
  end

  function HalloweenCursedSnowmanESP()
    if not (v19.ESPHalloween and v19.ESP_CursedSnowman) then
      ClearESP("CursedSnowman")
      return
    else
      local v437 = {}

      local function f59(p139, p140, p141, p142)
        if not (p139 and not p139:FindFirstChild("ESPquantumONYX")) then
          return
        end

        AddESP(p139, p141, function()
          local character18 = localPlayer.Character

          local humanoidRootPart27 = character18
            and (character18:FindFirstChild("HumanoidRootPart")
              or character18:FindFirstChild("Head") or character18.PrimaryPart)

          local position35 = humanoidRootPart27 and humanoidRootPart27.Position

          local v438 = position35 and p139.Parent
              and math.floor((position35 - p139.Position).Magnitude)
            or 0

          local v439 = ""

          if p142 and p142.Health > 0 then
            v439 = string.format(
              "\n<font color='rgb(255,100,100)'>[%d/%d HP]</font>", math.floor(p142.Health),
              math.max(math.floor(p142.MaxHealth), 1)
            )
          end

          return string.format([[
<b><font color='rgb(%d,%d,%d)'>%s</font></b>%s
<font color='rgb(220,220,220)'>%d studs</font>]], math.floor(p141.R * 255), math.floor(p141.G * 255), math.floor(p141.B * 255), p140, v439, v438)
        end, nil, nil, "CursedSnowman")
      end

      if enemies then
        for index39, value76 in ipairs(enemies:GetChildren()) do
          if value76 and value76.Parent and not v437[value76]
            and value76.Name == "Pumpkin Snowman" then
            local findFirstChild3 = value76.FindFirstChild
            v437[value76] = true

            f59(findFirstChild3(value76, "HumanoidRootPart") or value76.PrimaryPart
              or value76:FindFirstChildWhichIsA("BasePart"), "Pumpkin Snowman", Color3.fromRGB(120, 220, 255), value76:FindFirstChildOfClass("Humanoid"))
          end
        end
      end

      local pumpkinHunt2 = workspace:FindFirstChild("PumpkinHunt")

      if pumpkinHunt2 then
        for index40, value77 in ipairs(pumpkinHunt2:GetChildren()) do
          if value77 and value77.Parent and not v437[value77]
            and (value77.Name == "PumpkinPatch" or value77.Name:find("PumpkinPatch")) then
            local pumpkinState2 = value77:GetAttribute("PumpkinState")

            if pumpkinState2 == nil or pumpkinState2 == "Idle" or pumpkinState2 == "Hit" then
              v437[value77] = true

              f59(value77.PrimaryPart or value77:FindFirstChild("RootPart")
                or value77:FindFirstChild("Hitbox")
                or value77:FindFirstChildWhichIsA("BasePart"), "Cursed Seed", Color3.fromRGB(180, 80, 255), nil)
            end
          end
        end
      end

      return
    end
  end

  function HalloweenPumpkinsESP()
    if not (v19.ESPHalloween and v19.ESP_Pumpkins) then
      ClearESP("HalloweenPumpkin")
      return
    else
      local pumpkinHunt3 = workspace:FindFirstChild("PumpkinHunt")

      if not pumpkinHunt3 then
        return
      end

      for index41, value78 in ipairs(pumpkinHunt3:GetChildren()) do
        if value78 and value78.Parent then
          local v440 = value78.Name == "PumpkinPatch"

          local pumpkinPatch2 = v440
          pumpkinPatch2 = v440 or value78.Name:find("PumpkinPatch")

          if value78.Name == "Pumpkin" or value78.Name:find("Pumpkin") or pumpkinPatch2 then
            local pumpkinState3 = value78:GetAttribute("PumpkinState")

            if pumpkinState3 == nil or pumpkinState3 == "Idle" or pumpkinState3 == "Hit" then
              local primaryPart6 = value78.PrimaryPart or value78:FindFirstChild("RootPart")
                or value78:FindFirstChild("Hitbox") or value78:FindFirstChild("Handle")
                or value78:FindFirstChildWhichIsA("BasePart")

              if primaryPart6 and not primaryPart6:FindFirstChild("ESPquantumONYX") then
                local v441 = pumpkinPatch2 and "Cursed Seed" or "Pumpkin"

                local color4 = pumpkinPatch2 and Color3.fromRGB(180, 80, 255)
                  or Color3.fromRGB(255, 140, 0)

                AddESP(primaryPart6, color4, function()
                  local character19 = localPlayer.Character

                  local humanoidRootPart28 = character19
                    and (character19:FindFirstChild("HumanoidRootPart")
                      or character19:FindFirstChild("Head") or character19.PrimaryPart)

                  local position36 = humanoidRootPart28 and humanoidRootPart28.Position

                  local v442 = position36 and primaryPart6.Parent
                      and math.floor((position36 - primaryPart6.Position).Magnitude)
                    or 0

                  return string.format([[
<b><font color='rgb(%d,%d,%d)'>%s</font></b>
<font color='rgb(220,220,220)'>%d studs</font>]], math.floor(color4.R * 255), math.floor(color4.G * 255), math.floor(color4.B * 255), v441, v442)
                end, nil, nil, "HalloweenPumpkin")
              end
            end
          end
        end
      end

      return
    end
  end

  function HalloweenBossPortalESP()
    local espHalloweenBossesPortal = v19.ESPHalloween and v19.ESP_HalloweenBossesPortal
    local v443, v444, findFirstChildWhichIsA2

    if not espHalloweenBossesPortal then
      ClearESP("HalloweenBossPortal")
      return
    else
      v443 = {}
      v444 = {}

      local function f60(p143)
        if not (p143 and p143.Parent and not v444[p143]) then
          return
        else
          local name10 = p143.Name

          if name10 == "Dapper Jack" or name10:find("Dapper Jack")
            or name10 == "Jack o' Lantern" or name10:find("Jack o")
            or name10 == "Unbound Werewolf" or name10:find("Werewolf")
            or name10 == "Hellfire Gas" or name10:find("Hellfire Gas") then
            v444[p143] = true
            table.insert(v443, p143)
          end

          return
        end
      end

      local enemies4 = workspace:FindFirstChild("Enemies")

      if enemies4 then
        for index42, value79 in ipairs(enemies4:GetChildren()) do
          f60(value79)
        end
      end

      local seaBeasts2 = workspace:FindFirstChild("SeaBeasts")

      if seaBeasts2 then
        for index43, value80 in ipairs(seaBeasts2:GetChildren()) do
          f60(value80)
        end
      end

      for index44, value81 in ipairs(v443) do
        local name11 = value81.Name
        local findFirstChild4 = value81.FindFirstChild
        local humanoid12 = value81:FindFirstChildOfClass("Humanoid")

        local primaryPart7 = findFirstChild4(value81, "HumanoidRootPart") or value81.PrimaryPart
          or value81:FindFirstChildWhichIsA("BasePart")

        if primaryPart7 and not primaryPart7:FindFirstChild("ESPquantumONYX") then
          local color5 = name11:find("Jack") and Color3.fromRGB(255, 50, 50)
            or name11:find("Werewolf") and Color3.fromRGB(160, 90, 230)
            or Color3.fromRGB(255, 80, 80)

          AddESP(primaryPart7, color5, function()
            local character20 = localPlayer.Character

            local humanoidRootPart29 = character20
              and (character20:FindFirstChild("HumanoidRootPart")
                or character20:FindFirstChild("Head") or character20.PrimaryPart)

            local position37 = humanoidRootPart29 and humanoidRootPart29.Position

            local v445 = position37 and primaryPart7.Parent
                and math.floor((position37 - primaryPart7.Position).Magnitude)
              or 0

            local v446 = humanoid12 and humanoid12.Health > 0 and math.floor(humanoid12.Health)
              or 0

            local v447 = humanoid12 and humanoid12.MaxHealth > 0
                and math.max(math.floor(humanoid12.MaxHealth), 1)
              or 1

            local v448 = v446 > 0 and string.format(
              "\n<font color='rgb(255,80,80)'>[%d/%d HP]</font>", v446, v447
            ) or ""

            return string.format([[
<b><font color='rgb(%d,%d,%d)'>[Boss] %s</font></b>%s
<font color='rgb(220,220,220)'>%d studs</font>]], math.floor(color5.R * 255), math.floor(color5.G * 255), math.floor(color5.B * 255), name11, v448, v445)
          end, nil, nil, "HalloweenBossPortal")
        end
      end

      local dapperJackGateway = workspace:FindFirstChild("DapperJackGateway")
        or workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("DapperJackGateway")

      if dapperJackGateway then
        findFirstChildWhichIsA2 = dapperJackGateway:FindFirstChildWhichIsA("BasePart", true)

        local findFirstChildWhichIsA3 = dapperJackGateway:FindFirstChildWhichIsA(
          "ProximityPrompt", true
        )

        if findFirstChildWhichIsA3 and findFirstChildWhichIsA3.Parent
          and findFirstChildWhichIsA3.Parent:IsA("BasePart") then
          findFirstChildWhichIsA2 = findFirstChildWhichIsA3.Parent
        end

        if findFirstChildWhichIsA2
          and not findFirstChildWhichIsA2:FindFirstChild("ESPquantumONYX") then
          AddESP(findFirstChildWhichIsA2, Color3.fromRGB(190, 60, 255), function()
            local character21 = localPlayer.Character

            local humanoidRootPart30 = character21
              and (character21:FindFirstChild("HumanoidRootPart")
                or character21:FindFirstChild("Head") or character21.PrimaryPart)

            local position38 = humanoidRootPart30 and humanoidRootPart30.Position

            local v449 = position38 and findFirstChildWhichIsA2.Parent
                and math.floor((position38 - findFirstChildWhichIsA2.Position).Magnitude)
              or 0

            local v450 = workspace

            return string.format([[
<b><font color='rgb(190,60,255)'>Dapper Jack Portal</font></b> %s
<font color='rgb(220,220,220)'>%d studs</font>]], v450:GetAttribute("DapperJackActive") == true
                and "<font color='rgb(80,255,100)'>[Active]</font>"
              or "<font color='rgb(200,200,200)'>[Gateway]</font>", v449)
          end, nil, nil, "HalloweenBossPortal")
        end
      end

      if v33.GetHalloweenDoors then
        v33:GetHalloweenDoors()
      end

      for index45, value82 in ipairs({}) do
        if value82 and value82.Parent then
          if value82.Name:find("Jack") or value82:GetAttribute("BossDoor") == true
            or value82:GetAttribute("ArenaDoor") == true then
            local proximity3 = value82:FindFirstChild("Proximity") or value82.PrimaryPart
              or value82:FindFirstChildWhichIsA("BasePart")

            if proximity3 and not proximity3:FindFirstChild("ESPquantumONYX") then
              AddESP(proximity3, Color3.fromRGB(220, 80, 255), function()
                local character22 = localPlayer.Character

                local humanoidRootPart31 = character22
                  and (character22:FindFirstChild("HumanoidRootPart")
                    or character22:FindFirstChild("Head") or character22.PrimaryPart)

                local position39 = humanoidRootPart31 and humanoidRootPart31.Position

                local v451 = position39 and proximity3.Parent
                    and math.floor((position39 - proximity3.Position).Magnitude)
                  or 0

                return string.format([[
<b><font color='rgb(220,80,255)'>Boss Door</font></b>
<font color='rgb(220,220,220)'>%d studs</font>]], v451)
              end, nil, nil, "HalloweenBossPortal")
            end
          end
        end
      end

      return
    end
  end

  function HalloweenESP()
    if not v19.ESPHalloween then
      ClearESP("CursedSnowman")
      ClearESP("HalloweenPumpkin")
      ClearESP("HalloweenBossPortal")

      return
    end

    if v19.ESP_CursedSnowman then
    else
      ClearESP("CursedSnowman")
    end

    if v19.ESP_Pumpkins then
    else
      ClearESP("HalloweenPumpkin")
    end

    if v19.ESP_HalloweenBossesPortal then
    else
      ClearESP("HalloweenBossPortal")
    end
  end

  function f19(p144)
    if not (p144 and p144.Character and p144.Character:FindFirstChild("HumanoidRootPart")
      and p144.Character:FindFirstChild("Humanoid")) then
      return false
    else
      local character23 = p144.Character
      local humanoidRootPart32 = p144.Character.HumanoidRootPart

      if character23:FindFirstChild("ForceField") ~= nil then
        return true
      end

      for index46, value83 in ipairs(v4:GetChildren()) do
        if value83:IsA("BasePart") and value83.Name:find("SafeZone") then
          if (humanoidRootPart32.Position - value83.Position).Magnitude
            < value83.Size.Magnitude / 2 + 10 then
            return true
          end
        end
      end

      return false
    end
  end

  local cframe4 = CFrame.new(28224.057, 14889.427, -210.587)
  local cframe5 = CFrame.new(29237.295, 14889.427, -206.95)
  local cframe6 = CFrame.new(28492, 14901, -426)
  local cframe7 = CFrame.new(28967.408, 14918.075, 234.312)
  local cframe8 = CFrame.new(28672.721, 14889.128, 454.596)
  local cframe9 = CFrame.new(29020.66, 14889.427, -379.268)

  local function f61()
    local v452 = { CurrentQuest = nil, GetPvPTarget = GetPvPTarget }

    function v452:GetNearest(p145)
      local huge6 = p145 or math.huge
      local character24 = localPlayer.Character

      local humanoidRootPart33 = character24
        and (character24:FindFirstChild("HumanoidRootPart") or character24.PrimaryPart)

      local v453

      if not humanoidRootPart33 then
        return nil
      else
        local position40 = humanoidRootPart33.Position

        for index47, value84 in ipairs(enemies:GetChildren()) do
          local humanoidRootPart34 = value84:FindFirstChild("HumanoidRootPart")
            or value84.PrimaryPart

          local humanoid13 = value84:FindFirstChildOfClass("Humanoid")

          if humanoidRootPart34 and humanoid13 and humanoid13.Health > 0 then
            local magnitude11 = (position40 - humanoidRootPart34.Position).Magnitude

            if magnitude11 <= (v19.checknearestdist or 500) and magnitude11 < huge6 then
              v453 = value84
              huge6 = magnitude11
            end
          end
        end

        return v453
      end
    end

    function v452:GetNearestPlayer()
      local huge7 = math.huge
      local character25 = localPlayer.Character

      local humanoidRootPart35 = character25
        and (character25:FindFirstChild("HumanoidRootPart") or character25.PrimaryPart)

      local v454

      if not humanoidRootPart35 then
        return nil
      else
        local position41 = humanoidRootPart35.Position

        for index48, value85 in ipairs(v3:GetPlayers()) do
          if value85 ~= localPlayer and f10(value85) and value85.Character
            and value85.Character.Parent then
            local humanoid14 = value85.Character:FindFirstChildOfClass("Humanoid")

            local humanoidRootPart36 = value85.Character:FindFirstChild("HumanoidRootPart")
              or value85.Character.PrimaryPart

            if humanoid14 and humanoid14.Health > 0 and humanoidRootPart36 and not f19(value85) then
              local magnitude12 = (humanoidRootPart36.Position - position41).Magnitude

              if magnitude12 < huge7 then
                v454 = value85
                huge7 = magnitude12
              end
            end
          end
        end

        return v454
      end
    end

    function v452:PlatesBartilo()
      local bartiloPlates = map.Dressrosa.BartiloPlates
      local sandYellow = BrickColor.new("Sand yellow")

      for i29 = 1, 8 do
        if bartiloPlates["Plate" .. i29].BrickColor == sandYellow then
          return "Plate" .. i29
        end
      end
    end

    local v455 = {}

    v452.VisitedChests = {}
    v452.CurrentChest = nil
    v452.ChestTargetTime = 0
    v452.ChestNearTime = 0

    local visitedChests = v452.VisitedChests

    local function f62()
      local chestFilterType = v19.ChestFilterType

      if not chestFilterType then
        return true
      end

      if type(chestFilterType) == "string"
        and (chestFilterType == "All" or chestFilterType == "") then
        return true
      elseif type(chestFilterType) == "table" then
        local v456 = { Diamond = false, Gold = false, Silver = false }

        for key33, value86 in pairs(chestFilterType) do
          if value86 == "Diamond" then
            v456.Diamond = true
          end

          if value86 == "Gold" then
            v456.Gold = true
          end

          if value86 == "Silver" then
            v456.Silver = true
          end
        end

        if v456.Diamond and v456.Gold and v456.Silver then
          return true
        end

        return false
      else
        return false
      end
    end

    function v452.BlacklistChest(p146, p147)
      if not p146 then
        return
      end

      v455[p146] = tick() + (p147 or 60)
    end

    local function f63(p148)
      if not p148 or not p148:IsA("Instance") then
        return
      end

      p148:GetAttributeChangedSignal("IsDisabled"):Connect(function()
        if not p148:GetAttribute("IsDisabled") then
          v455[p148] = nil
        end
      end)
    end

    for index49, value87 in ipairs(v6:GetTagged("_ChestTagged")) do
      f63(value87)
    end

    v6:GetInstanceAddedSignal("_ChestTagged"):Connect(f63)

    local function f64(p149)
      if not p149 then
        return nil
      elseif p149:IsA("BasePart") then
        return p149.CFrame
      else
        if p149:IsA("Model") then
          return p149.PrimaryPart and p149.PrimaryPart.CFrame or p149:GetPivot()
        end

        return nil
      end
    end

    local function f65(p150)
      local v457 = f64(p150)
      return v457 and v457.Position or nil
    end

    local function f66(p151)
      if not p151 or not p151.Parent then
        return false
      end

      if not v6:HasTag(p151, "_ChestTagged") then
        return false
      end

      if not p151:IsA("BasePart") and not p151:IsA("Model") then
        return false
      end

      if v455[p151] and tick() < v455[p151] then
        return false
      end

      if p151:GetAttribute("IsDisabled") == true or p151:GetAttribute("Collected") == true then
        return false
      end

      if not (p151:IsA("BasePart") and p151 or p151.PrimaryPart
        or p151:FindFirstChildWhichIsA("BasePart")) then
        return false
      end

      if not p151:FindFirstChildWhichIsA("TouchTransmitter", true) then
        return false
      end

      return true
    end

    local function f67(p152)
      local name12 = p152.Name

      if name12 == "Chest3" or name12 == "DiamondChest" or name12:lower():find("diamond") then
        return "Diamond"
      end

      if name12 == "Chest2" or name12 == "GoldChest" or name12:lower():find("gold") then
        return "Gold"
      end

      if name12 == "Chest1" or name12 == "SilverChest" or name12:lower():find("silver")
        or name12:lower():find("bronze") or name12:lower():find("wood")
        or name12:lower():find("normal") then
        return "Silver"
      elseif p152.Parent then
        local lower10 = p152.Parent.Name:lower()

        if lower10:find("diamond") then
          return "Diamond"
        elseif lower10:find("gold") then
          return "Gold"
        else
          if lower10:find("silver") or lower10:find("bronze") or lower10:find("wood")
            or lower10:find("normal") then
            return "Silver"
          end

          return "Silver"
        end
      else
        return "Silver"
      end
    end

    local function f68(p153)
      local v458 = f67(p153)

      if v458 == "Diamond" then
        return 3
      elseif v458 == "Gold" then
        return 2
      else
        if v458 == "Silver" then
          return 1
        end

        return 0
      end
    end

    local function f69(p154)
      local chestFilterType2 = v19.ChestFilterType

      if not chestFilterType2 or chestFilterType2 == "All" then
        return true
      else
        local v459 = f67(p154)

        if type(chestFilterType2) == "table" then
          if #chestFilterType2 == 0 then
            return true
          end

          for key34, value88 in pairs(chestFilterType2) do
            if value88 == v459 or type(value88) == "string" and value88:find(v459) then
              return true
            end
          end

          if chestFilterType2[v459] == true then
            return true
          end

          return false
        elseif type(chestFilterType2) == "string" then
          if chestFilterType2 == "Diamond" or chestFilterType2 == "Diamond Only" then
            return v459 == "Diamond"
          end

          if chestFilterType2 == "Gold" or chestFilterType2 == "Gold Only" then
            return v459 == "Gold"
          end

          if chestFilterType2 == "Silver" or chestFilterType2 == "Silver Only"
            or chestFilterType2 == "Normal" or chestFilterType2 == "Normal Only" then
            return v459 == "Silver"
          elseif chestFilterType2 == "Diamond & Gold" then
            return v459 == "Diamond" or v459 == "Gold"
          else
            if chestFilterType2 == "Gold & Silver" then
              return v459 == "Gold" or v459 == "Silver"
            end

            return true
          end
        else
          return true
        end
      end
    end

    function v452:DetectChest()
      local humanoidRootPart37 = localPlayer.Character
        and (localPlayer.Character:FindFirstChild("HumanoidRootPart")
          or localPlayer.Character.PrimaryPart)

      if not humanoidRootPart37 then
        return nil
      else
        local v460 = f62()
        local v461 = nil
        local v462 = -1
        local v463 = false
        local huge8 = math.huge
        local chestTagged = v6:GetTagged("_ChestTagged")

        if v460 then
          for key35, value89 in pairs(visitedChests) do
            if not key35 or not key35.Parent or not v6:HasTag(key35, "_ChestTagged") then
              visitedChests[key35] = nil
            end
          end

          local count5 = 0
          local count6 = 0

          for index50, value90 in ipairs(chestTagged) do
            if f66(value90) and f69(value90) then
              count5 = count5 + 1

              if not visitedChests[value90] then
                count6 = count6 + 1
              end
            end
          end

          if count5 > 0 and count6 == 0 then
            table.clear(visitedChests)
          end

          for index51, value91 in ipairs(chestTagged) do
            if f66(value91) and f69(value91) and not visitedChests[value91] then
              local v464 = f65(value91)

              if v464 then
                local magnitude13 = (humanoidRootPart37.Position - v464).Magnitude
                local isDescendantOf4 = value91:IsDescendantOf(workspace)
                local v465 = false

                if isDescendantOf4 and not v463 then
                  v465 = true
                elseif isDescendantOf4 == v463 and magnitude13 < huge8 then
                  v465 = true
                end

                if v465 then
                  v463 = isDescendantOf4
                  v461 = value91
                  huge8 = magnitude13
                end
              end
            end
          end
        else
          for index52, value92 in ipairs(chestTagged) do
            if f66(value92) and f69(value92) then
              local v466 = f65(value92)

              if v466 then
                local magnitude14 = (humanoidRootPart37.Position - v466).Magnitude
                local v467 = f68(value92)
                local isDescendantOf5 = value92:IsDescendantOf(workspace)
                local v468 = false

                if v467 > v462 then
                  v468 = true
                elseif v467 == v462 then
                  if isDescendantOf5 and not v463 then
                    v468 = true
                  elseif isDescendantOf5 == v463 and magnitude14 < huge8 then
                    v468 = true
                  end
                end

                if v468 then
                  v463 = isDescendantOf5
                  v462 = v467
                  v461 = value92
                  huge8 = magnitude14
                end
              end
            end
          end
        end

        return v461
      end
    end

    function v452:GetRaidIslands()
      local locations2 = worldOrigin:WaitForChild("Locations")

      for i30 = 5, 1, -1 do
        local v469 = "Island " .. i30

        for index53, value93 in ipairs(locations2:GetChildren()) do
          if value93.Name == v469 and value93:IsA("Part")
            and (localPlayer.Character.PrimaryPart.Position - value93.Position).Magnitude < 3500 then
            return value93
          end
        end
      end
    end

    function v452:GetCurrentRaidIslandIndex()
      local getRaidIslands = self:GetRaidIslands()

      if getRaidIslands and getRaidIslands.Name:match("Island (%d+)") then
        return tonumber(getRaidIslands.Name:match("Island (%d+)"))
      end

      return nil
    end

    function v452:GetDungeonProps(p155)
      if not p155 then
        return nil
      elseif not p155:FindFirstChild("Props") then
        return nil
      else
        local v470, v471 = p155.Props:GetChildren()

        for key36, value94 in next, v470, v471 do
          if value94:GetAttribute("KitsuneMarkActive") == true
            or value94:GetAttribute("Speed") == 5 then
            return value94
          end
        end

        return nil
      end
    end

    function v452:Checkelites()
      for key37, value95 in pairs({ "Urban", "Deandre", "Diablo" }) do
        if utilities:CheckMon(value95) then
          return value95
        end
      end

      for key38, value96 in pairs({ "Urban", "Deandre", "Diablo" }) do
        if VerifyQuest(value96) then
          return value96
        end
      end

      return nil
    end

    function v452:DetectPirateRaid()
      local vector7 = Vector3.new(-5542, 314, -2971)

      for index54, value97 in ipairs(v4.Enemies:GetChildren()) do
        local humanoidRootPart38 = value97:FindFirstChild("HumanoidRootPart")
          or value97.PrimaryPart

        local v472 = humanoidRootPart38
        local humanoid15 = value97:FindFirstChildOfClass("Humanoid")

        if humanoidRootPart38 then
          local v473 = humanoid15

          if humanoid15 then
            local v474 = humanoid15.Health > 0
            local v475 = v474

            if v474 then
              local v476 = (humanoidRootPart38.Position - vector7).Magnitude <= 1200
              local v477 = v476

              if v476 then
                local name13 = value97.Name

                v477 = not string.find(name13:lower(), "indra")
                  and not string.find(value97.Name, "Boss") and value97.Name ~= "Blank Buddy"
              end

              v475 = v477
            end

            v473 = v475
          end

          v472 = v473
        end

        if v472 then
          return value97
        end
      end

      return nil
    end

    function v452.PreventHappen(p156)
      if utilities:Checkfruit() or utilities:CheckToolName("Microchip")
        or utilities:CheckToolName("Special Microchip")
        or utilities:CheckToolName("Fist of Darkness")
        or utilities:CheckToolName("God's Chalice")
        or localPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
        or localPlayer:GetAttribute("IslandRaiding") then
        return true
      end

      return false
    end

    function v452:GetDungeonIslands()
      local dungeon = map:FindFirstChild("Dungeon")

      if not dungeon then
        return nil
      else
        local huge9 = math.huge
        local v478 = nil
        local v479 = 0

        for i31 = 1, 100 do
          local findFirstChild5 = dungeon:FindFirstChild(tostring(i31))

          if findFirstChild5 then
            local magnitude15 = (waitForChild2.Position - findFirstChild5:GetPivot().Position).Magnitude
            local getExtentsSize = findFirstChild5:GetExtentsSize()

            if magnitude15
                < math.max(getExtentsSize.X, getExtentsSize.Y, getExtentsSize.Z) / 2 + 100
              and magnitude15 < huge9 then
              v479 = i31
              v478 = findFirstChild5
              huge9 = magnitude15
            end
          end
        end

        if not v478 then
          return nil
        elseif not dungeon:FindFirstChild(tostring(v479 + 1)) then
          return nil
        else
          if v478:FindFirstChild("ExitTeleporter")
            and v478.ExitTeleporter:FindFirstChild("Root") then
            return v478.ExitTeleporter.Root
          end

          return nil
        end
      end
    end

    function v452.HazePosition(p157)
      local questHaze = localPlayer:FindFirstChild("QuestHaze")

      if not questHaze then
        return nil
      else
        local position42 = nil
        local huge10 = math.huge

        for index55, value98 in ipairs(questHaze:GetChildren()) do
          if value98.Value > 0 then
            for key39, value99 in pairs(enemies:GetChildren()) do
              if value99:IsA("Model") and string.find(value99.Name, value98.Name)
                and value99:FindFirstChild("HumanoidRootPart")
                and value99:FindFirstChild("HazeESP") then
                local distanceFromCharacter = localPlayer:DistanceFromCharacter(value99.HumanoidRootPart.Position)

                if distanceFromCharacter < huge10 then
                  position42 = value99.HumanoidRootPart.Position
                  huge10 = distanceFromCharacter
                end
              end
            end

            if not position42 then
              local v480 = nil

              for key40, value100 in pairs(worldOrigin.EnemySpawns:GetChildren()) do
                if string.find(value100.Name, value98.Name)
                  and not value100:FindFirstChild("Ignored") then
                  local distanceFromCharacter2 = localPlayer:DistanceFromCharacter(value100.Position)

                  if distanceFromCharacter2 < huge10 then
                    huge10 = distanceFromCharacter2
                    position42 = value100.Position
                    v480 = value100
                  end
                end
              end

              if v480 and huge10 <= 100 then
                Instance.new("IntValue", v480).Name = "Ignored"
              elseif not v480 then
                for key41, value101 in pairs(worldOrigin.EnemySpawns:GetChildren()) do
                  if string.find(value101.Name, value98.Name)
                    and value101:FindFirstChild("Ignored") then
                    value101.Ignored:Destroy()
                  end
                end
              end
            end
          end
        end

        return position42
      end
    end

    function v452.HazeMobs(p158)
      local questHaze2 = localPlayer:FindFirstChild("QuestHaze")

      if not questHaze2 then
        return nil
      else
        local v481 = nil
        local huge11 = math.huge

        for index56, value102 in ipairs(questHaze2:GetChildren()) do
          if value102.Value > 0 then
            for key42, value103 in pairs(enemies:GetChildren()) do
              if value103:IsA("Model") and string.find(value103.Name, value102.Name)
                and value103:FindFirstChild("HumanoidRootPart")
                and value103:FindFirstChild("Humanoid") and value103.Humanoid.Health > 0
                and value103:FindFirstChild("HazeESP") and v33:IsReady(value103) then
                local distanceFromCharacter3 = localPlayer:DistanceFromCharacter(value103.HumanoidRootPart.Position)

                if distanceFromCharacter3 < huge11 then
                  v481 = value103
                  huge11 = distanceFromCharacter3
                end
              end
            end
          end
        end

        return v481
      end
    end

    function v452:GetPathButton()
      local v482, v483 = map["Boat Castle"].Summoner:FindFirstChild("Circle"):GetChildren()

      for key43, value104 in next, v482, v483 do
        if value104 and value104.Name == "Part" and value104:FindFirstChild("Part")
          and value104.Part.BrickColor ~= BrickColor.new("Lime green") then
          return value104.Part
        end
      end
    end

    function v452:GetPathFruit()
      local v484, v485 = v4:GetChildren()

      for key44, value105 in next, v484, v485 do
        if value105:IsA("Tool") or value105:IsA("Model") and string.find(value105.Name, "Fruit") then
          return value105
        end
      end
    end

    function v452:CheckQuestStatus()
      local invokeServer

      pcall(function()
        invokeServer = net:WaitForChild("RF/DragonHunter"):InvokeServer({ Context = "Check" })
      end)

      local v486 = false
      local v487, v488, v489

      if invokeServer and invokeServer.Text then
        local v490 = tostring(invokeServer.Text)

        if v490:find("Destroy") or v490:find("Tree") then
          v486 = true
          v488 = 2
          v487 = tonumber(v490:match("%d+")) or 10
          v489 = "Tree"
        elseif v490:find("Defeat") or v490:find("Enforcer") or v490:find("Assailant")
          or v490:find("Venomous") then
          v488 = 1
          v486 = true
          v487 = tonumber(v490:match("%d+")) or 0

          for index57, value106 in ipairs({ "Hydra Enforcer", "Venomous Assailant" }) do
            if v490:find(value106) or v490:find(value106:gsub(" ", "")) then
              v489 = value106
              break
            end
          end

          if not v489 then
            if v490:find("Venomous") or v490:find("Assailant") then
              v489 = "Venomous Assailant"
            else
              v489 = "Hydra Enforcer"
            end
          end
        end
      end

      return v486, v489, v487, v488
    end

    function v452:TaskDone()
      local notifications = localPlayer.PlayerGui:FindFirstChild("Notifications")

      if notifications then
        for index58, value107 in ipairs(notifications:GetChildren()) do
          for index59, value108 in ipairs(value107:GetChildren()) do
            if value108:IsA("TextLabel")
              and (string.find(value108.Text, "Task completed!")
                or string.find(value108.Text, "Head back to the Dojo")) then
              return true
            end
          end
        end

        return false
      end

      return false
    end

    function v452:DodgeSeabeast()
      for index60, value109 in ipairs(worldOrigin:GetChildren()) do
        if value109:IsA("Part") then
          if value109.BrickColor == BrickColor.new("Toothpaste")
            or value109.BrickColor == BrickColor.new("Institutional white")
            or value109.Name:find("LightBullet") then
            return true
          end
        end
      end

      return false
    end

    function v452:TerrorDodge()
      for index61, value110 in ipairs(worldOrigin:GetChildren()) do
        local lower11 = value110.Name:lower()

        if lower11:find("sharkslam") or lower11:find("spin") or lower11:find("chargemodel") then
          return true
        end
      end

      return false
    end

    local v491 = {
      ["Sea Beast"] = "SeaBeast",
      ["Terror Shark"] = "Terrorshark",
      Shark = "Shark",
      Piranha = "Piranha",
      ["Fish Crew Member"] = "Fish Crew Member",
      ["Pirate Brigade"] = "PirateBrigade",
      ["Pirate Grand Brigade"] = "PirateGrandBrigade",
      ["Ghost Ship"] = "FishBoat",
    }

    local v492 = {}

    function v452:GetSeaEventTargets()
      local seaEventTargets = v19.SeaEventTargets
      local v493 = clearNew(v492)

      if not seaEventTargets then
        return v493
      end

      if type(seaEventTargets) == "table" then
        for key45, value111 in pairs(seaEventTargets) do
          if value111 == true then
            local v494 = v491[key45] or key45
            table.insert(v493, v494)
          elseif type(key45) == "number" and type(value111) == "string" then
            local v495 = v491[value111] or value111
            table.insert(v493, v495)
          end
        end
      elseif type(seaEventTargets) == "string" then
        local v496 = v491[seaEventTargets] or seaEventTargets
        table.insert(v493, v496)
      end

      return v493
    end

    function v452:TyrantEyes()
      local islandModel = map:FindFirstChild("TikiOutpost")
        and map.TikiOutpost:FindFirstChild("IslandModel")

      if not islandModel then
        return 0
      else
        local e = islandModel:FindFirstChild("IslandChunks")
          and islandModel.IslandChunks:FindFirstChild("E")

        local count7 = 0

        for index62, value112 in ipairs({
          islandModel:FindFirstChild("Eye1"), islandModel:FindFirstChild("Eye2"),
          e:FindFirstChild("Eye3"), e:FindFirstChild("Eye4"),
        }) do
          if value112 and value112.Transparency == 0 then
            count7 = count7 + 1
          end
        end

        return count7
      end
    end

    function v452:CheckSeaLevel()
      local v497 = {
        "Level 1", "Level 2", "Level 3", "Level 4", "Level 5", "Level 6", "Infinite",
      }

      local v498 = {
        ["Level 1"] = CFrame.new(-21998.375, 30.0006, -682.309),
        ["Level 2"] = CFrame.new(-26779.5215, 30.0005, -822.858),
        ["Level 3"] = CFrame.new(-31171.957, 30.0001, -2256.9377),
        ["Level 4"] = CFrame.new(-34054.6875, 30.2187, -2560.1201),
        ["Level 5"] = CFrame.new(-38887.5547, 30.0004, -2162.9902),
        ["Level 6"] = CFrame.new(-44541.7617, 30.0003, -1244.8584),
        Infinite = CFrame.new(-10000000, 31, 37016.25),
      }

      local seaLevelSelected = v19.SeaLevelSelected

      if typeof(seaLevelSelected) == "number" then
        seaLevelSelected = v497[seaLevelSelected] or "Level 6"
      end

      return v498[seaLevelSelected] or v498["Level 6"] or v498["Level 1"]
    end

    function v452:CheckBerries()
      local v499, v500 = v6:GetTagged("BerryBush")

      for key46, value113 in next, v499, v500 do
        for key47, value114 in pairs(value113:GetAttributes()) do
          if key47:sub(1, 12) == "_BerryCFrame" and type(value114) == "string" and #value114 > 0 then
            return true
          end
        end

        for index63, value115 in ipairs(value113:GetChildren()) do
          if value115:IsA("Model") or value115:IsA("BasePart") then
            return true
          end
        end
      end

      return false
    end

    return v452
  end

  v44 = {
    Fishman = cframe4,
    Human = cframe5,
    Cyborg = cframe6,
    Skypiea = cframe7,
    Ghoul = cframe8,
    Mink = cframe9,
  }

  v33.GameData = f61()

  local function f70()
    local v501 = {}

    function v501:Attack(p159, p160)
      if not p159 then
        return
      elseif not character then
        return
      else
        local humanoid16 = p159:FindFirstChildOfClass("Humanoid")
        local humanoidRootPart39 = p159:FindFirstChild("HumanoidRootPart") or p159.PrimaryPart

        if not humanoidRootPart39 then
          return
        end

        if p159:IsDescendantOf(v4) and humanoid16 and humanoid16.Health <= 0 then
          return
        end

        tweenManager:topos(utilities:GetFarmCFrame(humanoidRootPart39), true)

        if p159:IsDescendantOf(v4) then
          if v19.MasteryFarm then
            if humanoid16 and humanoid16.Health / humanoid16.MaxHealth > v19.HealthMob / 100 then
              AimbotMob = nil
              utilities:EquipWeapon()
            else
              AimbotMob = humanoidRootPart39
              f3()
              AimbotMob = nil
            end
          else
            AimbotMob = nil

            if v19.AutoMasterySwords then
              utilities:EquipWeapon("Sword")
            else
              utilities:EquipWeapon()
            end
          end

          utilities:AutoHaki()

          if p160 ~= false and v19.BringMonster then
            utilities:BringEnemies(p159)
          end
        end

        return
      end
    end

    function GetNearestBoatDealerCF()
      local position43 = localPlayer.Character and localPlayer.Character:GetPivot().Position
        or Vector3.zero

      local huge12 = math.huge
      local npCs = v4:FindFirstChild("NPCs")
      local cframe10

      if npCs then
        for index64, value116 in ipairs(npCs:GetChildren()) do
          if value116.Name:find("Boat Dealer") or value116.Name:find("Luxury Boat") then
            local getPivot2 = value116:GetPivot()
            local magnitude16 = (getPivot2.Position - position43).Magnitude

            if magnitude16 < huge12 then
              huge12 = magnitude16
              cframe10 = getPivot2
            end
          end
        end
      end

      local v502

      if not cframe10 or huge12 > 15000 then
        if v26 then
          v502 = {
            Vector3.new(-16927.451, 9.086, 433.864), Vector3.new(-5400, 15, -2900),
            Vector3.new(-6078, 15, -2207), Vector3.new(-13274, 15, -7814),
            Vector3.new(5200, 15, 1000), Vector3.new(2284, 15, 905),
          }
        elseif v25 then
          v502 = {
            Vector3.new(-5330, 5, -714), Vector3.new(-25, 15, 874),
            Vector3.new(-2200, 15, -3000), Vector3.new(600, 15, -5300),
            Vector3.new(-3000, 15, -10000),
          }
        else
          v502 = {
            Vector3.new(94, 5, 1374), Vector3.new(-2800, 5, 2100), Vector3.new(-1400, 15, 300),
            Vector3.new(-1100, 15, 3900), Vector3.new(1060, 16, 1428),
            Vector3.new(-650, 15, 1500), Vector3.new(1100, 15, -1200),
            Vector3.new(-4800, 15, 4200), Vector3.new(4800, 15, 700),
            Vector3.new(5100, 15, 4100),
          }
        end

        for index65, value117 in ipairs(v502) do
          local magnitude17 = (value117 - position43).Magnitude

          if magnitude17 < huge12 then
            huge12 = magnitude17
            cframe10 = CFrame.new(value117)
          end
        end
      end

      return cframe10 or v26 and CFrame.new(-16927.451, 9.086, 433.864)
        or v25 and CFrame.new(-5330, 5, -714) or CFrame.new(94, 5, 1374)
    end

    function NormalizeBoatName(p161)
      local boatSelected = p161 or v19.BoatSelected

      if typeof(boatSelected) == "number" and Data and Data.BoatsList then
        boatSelected = Data.BoatsList[boatSelected]
      end

      if typeof(boatSelected) ~= "string" or boatSelected == "" then
        boatSelected = v26 and "Beast Hunter" or "PirateBrigade"
      end

      local team = localPlayer and localPlayer.Team and tostring(localPlayer.Team) or "Pirates"

      if string.find(team, "Marine") ~= nil then
        if boatSelected == "PirateSloop" or boatSelected == "Sloop" then
          return "MarineSloop"
        end

        if boatSelected == "PirateBrigade" or boatSelected == "Brigade" then
          return "MarineBrigade"
        end

        if boatSelected == "PirateGrandBrigade" or boatSelected == "Grand Brigade" then
          return "MarineGrandBrigade"
        end

        return boatSelected
      end

      if boatSelected == "MarineSloop" or boatSelected == "Sloop" then
        return "PirateSloop"
      end

      if boatSelected == "MarineBrigade" or boatSelected == "Brigade" then
        return "PirateBrigade"
      end

      if boatSelected == "MarineGrandBrigade" or boatSelected == "Grand Brigade" then
        return "PirateGrandBrigade"
      end

      return boatSelected
    end

    v33.NormalizeBoatName = NormalizeBoatName

    function BuyBoatSafe(p162, p163)
      local v503 = NormalizeBoatName(p162)
      local v504 = not p163
      local v505 = GetNearestBoatDealerCF()

      if v504 and utilities and utilities:GetDistance(v505) > 25 then
        tweenManager:topos(v505)
        return false
      end

      commF:InvokeServer("BuyBoat", v503)
      return true
    end

    function v501:AutoBoatSail(p164)
      local character26 = localPlayer.Character
      local humanoid17 = character26 and character26:FindFirstChildOfClass("Humanoid")

      local humanoidRootPart40 = character26
        and (character26:FindFirstChild("HumanoidRootPart") or character26.PrimaryPart)

      if not character26 or not humanoid17 or humanoid17.Health <= 0 or not humanoidRootPart40 then
        tweenManager:StopBoatTween()
        return
      else
        local v506 = GetSelectedBoat()
        local v507 = false

        if not v506 or not IsBoatAlive(v506) then
          v507 = true
        elseif (humanoidRootPart40.Position - v506:GetPivot().Position).Magnitude > 3000 then
          v507 = true
        end

        if v507 then
          tweenManager:StopBoatTween()
          local tikiOutpost = worldOrigin.Locations:FindFirstChild("Tiki Outpost")
          local position44 = tikiOutpost and tikiOutpost.Position

          local vector8 = position44
          vector8 = position44 or Vector3.new(-16641.5, 213.3, 435.4)

          if (humanoidRootPart40.Position - vector8).Magnitude > 3000 then
            if character26:FindFirstChild("Head") then
              character26.Head:Destroy()
            else
              humanoid17.Health = 0
            end

            return
          else
            local v508 = GetNearestBoatDealerCF()

            if (humanoidRootPart40.Position - v508.Position).Magnitude <= 25 then
              BuyBoatSafe(v19.BoatSelected)
            else
              tweenManager:topos(v508)
            end

            return
          end
        else
          local findFirstChildWhichIsA4 = v506:FindFirstChildWhichIsA("VehicleSeat", true)
            or v506:FindFirstChild("VehicleSeat", true)
            or v506:FindFirstChildWhichIsA("Seat", true)

          if v19.AutoRepairBoat and v501:AutoRepairBoat(v506) then
            tweenManager:StopBoatTween()
            return
          elseif not humanoid17.Sit then
            tweenManager:StopBoatTween()

            if findFirstChildWhichIsA4 and findFirstChildWhichIsA4:IsA("BasePart") then
              tweenManager:topos(findFirstChildWhichIsA4.CFrame * CFrame.new(0, 1.5, 0))
              task.wait(0.3)
            end

            return
          else
            tweenManager:toposboat(p164 or gameData:CheckSeaLevel())
            return
          end
        end
      end
    end

    function v501:AutoRepairBoat(p165)
      local character27 = localPlayer.Character
      local humanoid18 = character27 and character27:FindFirstChildOfClass("Humanoid")

      if not (character27 and humanoid18 and humanoid18.Health > 0) then
        return false
      else
        local playerGui5 = localPlayer:FindFirstChild("PlayerGui")
        local main5 = playerGui5 and playerGui5:FindFirstChild("Main")
        local bottomHUDList = main5 and main5:FindFirstChild("BottomHUDList")
        local shipHealthBar = bottomHUDList and bottomHUDList:FindFirstChild("ShipHealthBar")

        if not (shipHealthBar and shipHealthBar.Visible) then
          return false
        else
          local textLabel4 = shipHealthBar:FindFirstChild("TextLabel")

          if not (textLabel4 and textLabel4.Text) then
            return false
          else
            local v509 = string.split(string.gsub(textLabel4.Text, "Ship ", ""), "/")
            local v510 = tonumber(v509[1])
            local v511 = tonumber(v509[2])

            if not (v510 and v511 and v510 < v511) then
              return false
            else
              local v512 = p165 or GetSelectedBoat()

              if not v512 then
                return false
              else
                local primaryPart8 = v512.PrimaryPart or v512:FindFirstChild("VehicleSeat")
                  or v512:FindFirstChildWhichIsA("BasePart")

                if not primaryPart8 then
                  return false
                end

                if localPlayer:DistanceFromCharacter(primaryPart8.Position) < 20 then
                  if not humanoid18.Sit then
                    local repairHammer = character27:FindFirstChild("_RepairHammer")

                    if repairHammer then
                      local m1UP = repairHammer:FindFirstChild("M1UP")

                      if m1UP then
                        m1UP:Destroy()
                      elseif not repairHammer:GetAttribute("Repairing") then
                        local m1Down = repairHammer:FindFirstChild("M1Down")

                        if m1Down then
                          m1Down:FireServer("Default")
                          task.wait(0.5)
                        end
                      end
                    else
                      local repairHammer2 = utilities:CheckToolName("_RepairHammer")

                      if repairHammer2 and repairHammer2.Parent == localPlayer.Backpack then
                        humanoid18:EquipTool(repairHammer2)
                        task.wait(0.2)
                      else
                        local subclassNetwork = remotes:FindFirstChild("SubclassNetwork")

                        local useSubclass = subclassNetwork

                        useSubclass = subclassNetwork
                          and subclassNetwork:FindFirstChild("UseSubclass")

                        if useSubclass then
                          useSubclass:InvokeServer({ Action = "RequestHammer" })
                          task.wait(3)
                        end
                      end
                    end
                  else
                    humanoid18.Sit = false
                    tweenManager:topos(primaryPart8.CFrame * CFrame.new(0, 15, 0))
                  end
                else
                  tweenManager:topos(primaryPart8.CFrame * CFrame.new(0, 15, 0))
                end

                return true
              end
            end
          end
        end
      end
    end

    function v501:AttackTree()
      local eagleBossArena = map:FindFirstChild("TikiOutpost")
        and map.TikiOutpost:FindFirstChild("IslandModel")
        and map.TikiOutpost.IslandModel:FindFirstChild("IslandChunks")
        and map.TikiOutpost.IslandModel.IslandChunks:FindFirstChild("D")
        and map.TikiOutpost.IslandModel.IslandChunks.D:FindFirstChild("EagleBossArena")

      if not eagleBossArena then
        return
      end

      for index66, value118 in ipairs(eagleBossArena:GetChildren()) do
        if value118.Name == "Tree" and value118:IsA("Model")
          and value118:FindFirstChild("Group") then
          local v513 = value118.Group:GetChildren()[1]

          if v513 then
            local position45 = v513.CFrame.Position
            tweenManager:topos(v513.CFrame * CFrame.new(0, 15, 0))

            if localPlayer:DistanceFromCharacter(position45) <= 75 then
              if v19.ShootGunTyrant then
                local selectGunTyrant = v19.SelectGunTyrant or "Skull Guitar"

                if not localPlayer.Character:FindFirstChild(selectGunTyrant) then
                  local findFirstChild6 = localPlayer.Backpack:FindFirstChild(selectGunTyrant)

                  local skullGuitar = findFirstChild6

                  skullGuitar = findFirstChild6
                    or localPlayer.Backpack:FindFirstChild("Skull Guitar")

                  if skullGuitar and localPlayer.Character:FindFirstChild("Humanoid") then
                    localPlayer.Character.Humanoid:EquipTool(skullGuitar)
                  else
                    commF:InvokeServer("LoadItem", selectGunTyrant)
                  end

                  task.wait(0.2)
                end

                utilities:EquipWeapon("Gun")
                task.wait(0.15)
                customShoot(position45)
              else
                Aimbot = position45
                f3()
                Aimbot = nil
              end

              break
            end
          end
        end
      end
    end

    function v501:AttackTarget(p166)
      if not p166 or not p166.Parent then
        return
      else
        local net2 = v5:FindFirstChild("Modules") and v5.Modules:FindFirstChild("Net")

        if not self._RegisterAttack then
          self._RegisterAttack = net2 and net2:FindFirstChild("RE/RegisterAttack")
        end

        if not self._RegisterHit then
          self._RegisterHit = net2 and net2:FindFirstChild("RE/RegisterHit")
        end

        local basePart8 = p166:IsA("BasePart") and p166 or p166.PrimaryPart
          or p166:FindFirstChild("RootPart") or p166:FindFirstChild("Hitbox")
          or p166:FindFirstChild("Handle") or p166:FindFirstChildWhichIsA("BasePart", true)

        if not basePart8 then
          return
        end

        if fastAttack and fastAttack.CurrentTarget then
          fastAttack.CurrentTarget(p166)
        end

        if fastAttack and fastAttack.Attack then
          fastAttack.Attack()
        end

        if self._RegisterAttack then
          pcall(function() self._RegisterAttack:FireServer(0) end)
        end

        if self._RegisterHit then
          pcall(function()
            self._RegisterHit:FireServer(basePart8, { { nil, basePart8 } })
            self._RegisterHit:FireServer(basePart8)
          end)
        end

        return
      end
    end

    return v501
  end

  gameData = v33.GameData
  v33.SubFunction = f70()
  subFunction = v33.SubFunction

  v33.Functions = v33.Functions or {}
  v33.Loops = v33.Loops or {}
  v33.FunctionList = v33.FunctionList or {}
  v33.ActiveFunction = v33.ActiveFunction or nil
  v33.FunctionDisplayNames = v33.FunctionDisplayNames or {}

  v45 = {
    "AutoFactoryRaid", "AutoFarmPirateRaid", "AutoSoulReaper", "AutoTaskEliteHunter",
    "AutoTrickOrTreat", "AutoCollectPumpkin", "Tweenfruit", "AutoBerrySafe",
  }

  function v33.IsMultiFunction(p167)
    for index67, value119 in ipairs(v45) do
      if value119 == p167 then
        return true
      end
    end

    return false
  end

  bossMap = utilBloxFruitModulePreloadDataLua.BossMap or {}
  bossHopNames = utilBloxFruitModulePreloadDataLua.BossHopNames or {}

  function v33.LoadLibrary()
    local window = devNiulaiLua:CreateWindow({
      Title = "PersianJJS",
      Subtitle = "Blox Fruit",
      Version = "v.Freemium",
      Key = true,
      Theme = "Purple",
      Credits = {
        { Name = "Vin ", Role = "ServerOwner" }, { Name = "Flazhy ", Role = "MainDeveloper" },
        { Name = "Kiel ", Role = "WebDesigner" }, { Name = "CudalPH ", Role = "Tester" },
        { Name = "Pierce ", Role = "Support" },
      },
      SaveFile = "BloxFruits",
    })

    local v514 = {
      Home = window:AddTab("Home", "home-quantum"),
      Sub = window:AddTab("Sub Farm", "swords-quantum"),
      Sevent = window:AddTab("Sea Event", "ship-quantum"),
      Player = window:AddTab("Player", "user-quantum"),
      Dragon = window:AddTab("Dragon Update", "visual-quantum"),
      Raid = window:AddTab("Dungeon", "raid-quantum"),
      Trial = window:AddTab("Trials", "rabbit-quantum"),
      Travel = window:AddTab("Travel", "map-quantum"),
      Shop = window:AddTab("Tiktok Shop", "cart-quantum"),
      Misc = window:AddTab("Misc", "misc-quantum"),
      Web = window:AddTab("Webhook", "cat-quantum"),
    }

    local v515 = {}

    function v515:CreateToggle(p168, p169, p170, p171, p172)
      local v516 = p172
      v516 = v516 or {}

      if v516.global then
        v19[p170] = p171
      end

      v33.Toggles = v33.Toggles or {}
      local v517 = v516.save ~= false and p170 or nil

      local f71

      function f71(p173, p174)
        local v518 = p173 and p173[p170]

        if not v518 then
          return
        end

        if p174 and v518.Start then
          v518.Start()
        elseif not p174 and v518.Stop then
          v518.Stop()
        elseif not p174 then
          v518.Running = false
        end
      end

      local addToggle = p168:addToggle(p169, p171, function(p175)
        v19[p170] = p175

        f71(v33.Functions, p175)
        f71(v33.Loops, p175)

        if not p175 and v33.ActiveFunction == p170 then
          v33.ActiveFunction = nil
        end

        if type(v516.callback) == "function" then
          v516.callback(p175)
        end
      end, v516.locked, v516.description, v517, v516.condition, v516.subtoggles or v516.SubToggles)

      if p170 then
        v33.Toggles[p170] = addToggle
      end

      return addToggle
    end

    function v515:CreateDropdown(p176, p177, p178, p179, p180, p181, p182)
      local v519 = p181
      v519 = v519 or {}

      if v519.global then
        v19[p178] = p179
      end

      local v520 = v519.save ~= false and p178 or nil

      return p176:addDropdown(p177, p179, p180, function(p183)
        if v519.global then
          v19[p178] = p183
        end

        v19[p178] = p183

        if type(v519.callback) == "function" then
          v519.callback(p183)
        end
      end, v519.locked, p182, v520)
    end

    function v515:CreateSlider(p184, p185, p186, p187, p188, p189, p190)
      local v521 = p190
      v521 = v521 or {}

      if v521.global then
        v19[p186] = p189
      end

      local v522 = v521.save ~= false and p186 or nil

      return p184:addSlider(p185, p187, p188, p189, function(p191)
        if v521.global then
          v19[p186] = p191
        end

        v19[p186] = p191

        if type(v521.callback) == "function" then
          v521.callback(p191)
        end
      end, v521.locked, v521.step, v522)
    end

    function v515:CreateTextbox(p192, p193, p194, p195)
      local v523 = p195
      v523 = v523 or {}

      if v523.global then
        v19[p194] = v523.default or ""
      end

      local v524 = v523.save ~= false and p194 or nil

      return p192:addTextbox(p193, function(p196)
        if v523.global then
          v19[p194] = p196
        end

        v19[p194] = p196

        if type(v523.callback) == "function" then
          v523.callback(p196)
        end
      end, v523.confirmText, v524)
    end

    local v525 = v24 and "Sea_1" or v25 and "Sea_2" or v26 and "Sea_3"

    local v526 = {}

    v526.Materials = utilBloxFruitModulePreloadDataLua.Materials and v525
        and utilBloxFruitModulePreloadDataLua.Materials[v525]
      or {}

    v526.BossNames = utilBloxFruitModulePreloadDataLua.BossNames and v525
        and utilBloxFruitModulePreloadDataLua.BossNames[v525]
      or {}

    v526.BoatsList = utilBloxFruitModulePreloadDataLua.BoatsList or {}
    v526.ZoneList = utilBloxFruitModulePreloadDataLua.ZoneList or {}
    v526.SeaEventTargets = utilBloxFruitModulePreloadDataLua.SeaEventTargets or {}
    v526.RodsList = utilBloxFruitModulePreloadDataLua.RodsList or {}
    v526.BaitsList = utilBloxFruitModulePreloadDataLua.BaitsList or {}

    local v527 = {}

    pcall(function()
      local v528 = require(v5.Raids)

      for key48, value120 in pairs(v528.raids) do
        table.insert(v527, value120)
      end

      for key49, value121 in pairs(v528.advancedRaids) do
        table.insert(v527, value121)
      end
    end)

    v526.Raids_Chip = v527
    v526.DungeonCards = utilBloxFruitModulePreloadDataLua.DungeonCards or {}
    v526.TrainMethods = utilBloxFruitModulePreloadDataLua.TrainMethods or {}

    local v529 = v24 and "Sea 1" or v25 and "Sea 2" or v26 and "Sea 3" or nil
    v526.ActiveIslands = v529 and islands and islands[v529] or {}
    local v530 = {}

    for key50, value122 in next, v526.ActiveIslands, nil do
      table.insert(v530, key50)
    end

    v526.IslandsList = v530
    local v531 = {}
    local ignoreNPC = utilBloxFruitModulePreloadDataLua.IgnoreNPC or { "Quest", "Boat", "Home" }
    local v532 = next
    local v533, v534 = v5.NPCs:GetChildren()

    for v535, v536 in v532, v533, v534 do
      local v537 = false
      local lower12 = v536.Name:lower()

      for key51, value123 in next, ignoreNPC, nil do
        if lower12:find(value123:lower(), 1, true) then
          v537 = true
          break
        end
      end

      if not v537 then
        table.insert(v531, v536.Name)
      end
    end

    v526.NPCList = v531
    v526.LegendarySwordNames = utilBloxFruitModulePreloadDataLua.LegendarySwordNames or {}
    v526.BossHopNames = utilBloxFruitModulePreloadDataLua.BossHopNames or bossHopNames or {}

    local v538 = {}

    for key52 in pairs(v35 or {}) do
      table.insert(v538, key52)
    end

    table.sort(v538)
    v526.MeleeNames = v538

    local function f72(p197)
      local v539 = {}

      for key53, value124 in pairs(p197 or {}) do
        table.insert(v539, key53)
      end

      return v539
    end

    v526.AbilityNames = f72(itemsToBuy and itemsToBuy.Ability)
    v526.GunNames = f72(itemsToBuy and itemsToBuy.Gun)
    v526.AccessoryNames = f72(itemsToBuy and itemsToBuy.Accessory)
    v526.DealerFruitList = utilBloxFruitModulePreloadDataLua.DealerFruitList or {}
    v526.ScrollList = utilBloxFruitModulePreloadDataLua.ScrollList or {}

    v526.ChestTiers = utilBloxFruitModulePreloadDataLua.ChestTiers
      or { "Diamond", "Gold", "Silver" }

    local v540 = {}

    function v540.OnAutoLoadScript()
      if v19.AutoLoadScriptonLoad then
        local v541 = string.format(
          " task.wait(1) getgenv().Team = \"%s\" loadstring(game:HttpGet(\"https://raw.githubusercontent.com/flazhy/QuantumOnyx/refs/heads/main/QuantumOnyx.lua\"))() ",
          v19.TeamSelectLoad or "Pirates"
        )

        if not pcall(function() syn.queue_on_teleport(v541) end) then
          pcall(function() queue_on_teleport(v541) end)
        end
      end
    end

    local function f73()
      if not v26 then
        return "None | 0"
      else
        local v542 = 0

        local v543, v544 = pcall(function()
          return commF:InvokeServer("EliteHunter", "Progress")
        end)

        if v543 and tonumber(v544) then
          v542 = tonumber(v544)
        end

        local checkelites = gameData.Checkelites and gameData:Checkelites()

        return string.format(
          "%s | %s", checkelites and tostring(checkelites) or "None", tostring(v542)
        )
      end
    end

    function v540.ToggleDamageCounter(p198)
      pcall(function() v5.Assets.GUI.DamageCounter.Enabled = not p198 end)
    end

    function v540.ToggleNotifications(p199)
    end

    local v545

    function v540.ToggleWalkInWater(p200)
      v19.Water = p200

      if p200 then
        if v545 then
          task.cancel(v545)
          v545 = nil
        end

        v545 = spawn(function()
          local map4 = v4:FindFirstChild("Map") or v4:WaitForChild("Map", 5)

          local waterBasePlane = map4
            and (map4:FindFirstChild("WaterBase-Plane")
              or map4:WaitForChild("WaterBase-Plane", 5))

          while v19.Water do
            if waterBasePlane then
              waterBasePlane.Size = Vector3.new(1000, 113, 1000)
            end

            task.wait(0.5)
          end

          if waterBasePlane then
            waterBasePlane.Size = Vector3.new(1000, 80, 1000)
          end
        end)
      end
    end

    local v546 = {
      "red_game43", "rip_indra", "Axiore", "Polkster", "wenlocktoad", "Daigrock",
      "toilamvidamme", "oofficialnoobie", "Uzoth", "Azarth", "arlthmetic", "Death_King",
      "Lunoven", "TheGreateAced", "rip_fud", "drip_mama", "layandikit12", "Hingoi",
    }

    local v547

    function v540.ToggleHopAdmin(p201)
      v19.HopWhenAdmin = p201

      if p201 then
        if v547 then
          task.cancel(v547)
          v547 = nil
        end

        v547 = spawn(function()
          while v19.HopWhenAdmin do
            task.wait(1.5)

            for index68, value125 in ipairs(v3:GetPlayers()) do
              if table.find(v546, value125.Name) then
                if v33 and v33.SendNotify then
                  v33:SendNotify(
                    "Server Hop", "Admin detected (" .. value125.Name .. ")! Hopping...", 5
                  )
                end

                utilities:ServerHop(0)
                break
              end
            end
          end
        end)
      end
    end

    local v548

    function v540.ToggleAntiAFK(p202)
      v19.AntiAFK = p202

      if p202 then
        if v548 then
          task.cancel(v548)
          v548 = nil
        end

        v548 = spawn(function()
          while v19.AntiAFK do
            if v13 then
              pcall(function()
                v13:CaptureController()
                v13:ClickButton1(Vector2.new(0, 0))
              end)
            end

            task.wait(300)
          end
        end)
      end
    end

    local function f74(p203, p204)
      local moonPhase = v8:GetAttribute("MoonPhase") or 1
      local v549 = p204 >= 18 or p204 <= 5.5

      if v8:GetAttribute("IsBlueMoon") == true then
        return "Kitsune Shrine Active"
      elseif v549 then
        local v550 = p204 <= 5.5 and 5.5 - p204 or 24 - p204 + 5.5
        local v551 = math.max(0, math.floor(v550 * 60))
        return string.format("Night Ends in %dm %02ds", math.floor(v551 / 60), v551 % 60)
      else
        local v552 = math.max(0, math.floor((18 - p204) * 60))

        if moonPhase == 5 or p203 and p203:find("Full Moon") then
          return string.format("Rises in %dm %02ds", math.floor(v552 / 60), v552 % 60)
        end

        return string.format("Next Night in %dm %02ds", math.floor(v552 / 60), v552 % 60)
      end
    end

    function v540.RemoveEffects()
      if RemoveEffects then
        RemoveEffects()()
      end
    end

    local function f75()
      if v26 then
        local v553, v554 = pcall(function() return commF:InvokeServer("InfoLeviathan", "1") end)

        if not v553 or not v554 or v554 == -1 then
          return "I don't know anything yet."
        end

        return ({
          [1] = "I haven't heard a thing, mate. It's quiet as a ghost ship out there.",
          [2] = "Some citizens claim they heard something strange, I doubt it though..",
          [3] = "I heard it's been a bit chilly outside. That's a bit strange..",
          [4] = "It's just downright freezing out! What's with these ominous clouds? Something's happening..",
          [5] = "The Leviathan is out there! Go find it before it causes more destruction.",
        })[v554] or "Unknown"
      end

      return "Not Sea 3"
    end

    function v540.BribeLeviathan()
      commF:InvokeServer("InfoLeviathan", "2")
    end

    function v540.GetAllBoats()
      local v555 = { "My Boat" }

      if v4:FindFirstChild("Boats") then
        for index69, value126 in ipairs(v4.Boats:GetChildren()) do
          if value126.Name ~= "Boat" and not table.find(v555, value126.Name) then
            table.insert(v555, value126.Name)
          end
        end
      end

      return v555
    end

    function v540.BuyNewBoat()
      commF:InvokeServer("BuyBoat", NormalizeBoatName and NormalizeBoatName(v19.BoatSelected))
    end

    function v540.OpenFishIndex()
      pcall(function()
        localPlayer:WaitForChild("PlayerGui"):SetAttribute("FishIndexVisible", true)
      end)
    end

    local function f76()
      if v26 then
        if not localPlayer.Character
          or not localPlayer.Character:FindFirstChild("RaceTransformed") then
          if v26 then
            local v556, v557 = pcall(function()
              return v4.HydraIslandClient.RemoteFunction:InvokeServer("Interacted")
            end)

            if v556 and v557 and (v557 == 1 or v557 == 2 or v557 == 3 or v557 == 4) then
              return "Ready For Trial"
            end

            return "Not Ready"
          end

          return "Not Ready"
        else
          local v558, v559, v560, v561 = pcall(function()
            return commF:InvokeServer("UpgradeRace", "Check", 2)
          end)

          if not v558 then
            return "Unknown"
          end

          return ({
            [0] = "Ready For Trial",
            [1] = "Need More Training",
            [2] = "Can Buy Gear With " .. v561 .. " Fragments",
            [3] = "Need More Training",
            [4] = "Can Buy Gear With " .. v561 .. " Fragments",
            [5] = "Race Complete",
            [6] = (v560 or 2) - 2 .. "/3 Upgrades Done",
            [7] = "Can Buy Gear With " .. v561 .. " Fragments",
            [8] = 10 - (v560 or 10) .. " Training Sessions Left",
          })[v559]
        end
      else
        return
      end
    end

    local function f77()
      if not localPlayer.Character
        or not localPlayer.Character:FindFirstChild("RaceTransformed") then
        return "Not Ready"
      else
        local v562, v563, v564, v565 = pcall(function()
          return commF:InvokeServer("UpgradeRace", "Check")
        end)

        if not v562 then
          return "Unknown"
        end

        return ({
          [0] = "Ready For Trial",
          [1] = "Need More Training",
          [2] = "Can Buy Gear With " .. (v565 or "?") .. " Fragments",
          [3] = "Need More Training",
          [4] = "Can Buy Gear With " .. (v565 or "?") .. " Fragments",
          [5] = "Race Complete",
          [6] = (v564 or 2) - 2 .. "/3 Upgrades Done",
          [7] = "Can Buy Gear With " .. (v565 or "?") .. " Fragments",
          [8] = 10 - (v564 or 10) .. " Training Sessions Left",
        })[v563] or "Unknown"
      end
    end

    function v540.GetStatsInfo()
      if not localPlayer:FindFirstChild("Data") or not data then
        return "Loading..."
      else
        local points = data.Points
        local stats2 = data.Stats

        if not stats2 or not points then
          return "No Stats"
        else
          local v566 = { "Points Available: " .. tostring(points.Value) }

          for index70, value127 in ipairs({ "Melee", "Defense", "Sword", "Gun", "Demon Fruit" }) do
            local value128 = stats2:FindFirstChild(value127)
                and stats2[value127]:FindFirstChild("Level") and stats2[value127].Level.Value
              or 0

            table.insert(v566, value127 .. ": " .. value128)
          end

          return table.concat(v566, "\n")
        end
      end
    end

    local function f78()
      local v567, v568 = pcall(function()
        return commF:InvokeServer("LegendarySwordDealer", "1")
      end)

      return v567 and v568 or "Unknown"
    end

    local v569

    function v540.AutoStats()
      local function f79(p205)
        if not data or not data.Points then
          return
        else
          local value129 = data.Points.Value

          if value129 >= 1 and v19.PointsSlider and v19.PointsSlider > 0 then
            commF:InvokeServer("AddPoint", p205, (math.clamp(v19.PointsSlider, 1, value129)))
          end

          return
        end
      end

      if v569 then
        task.cancel(v569)
        v569 = nil
      end

      v569 = spawn(function()
        while v19.AutoStats do
          task.wait(0.3)

          if v19.Melee then
            f79("Melee")
          end

          if v19.Defense then
            f79("Defense")
          end

          if v19.Sword then
            f79("Sword")
          end

          if v19.Gun then
            f79("Gun")
          end

          if v19.DemonFruit then
            f79("Demon Fruit")
          end
        end
      end)
    end

    function v540.GetPlayerList()
      local v570 = { "Nearest" }

      for index71, value130 in ipairs(v3:GetChildren()) do
        if value130.Name ~= localPlayer.Name then
          table.insert(v570, value130.Name)
        end
      end

      return v570
    end

    local connect2 = nil

    function v540.OnCamLockToggle(p206)
      v19.CamLock = p206

      if connect2 then
        connect2:Disconnect()
        connect2 = nil
      end

      if p206 then
        connect2 = v7.RenderStepped:Connect(function()
          if not v19.CamLock then
            if connect2 then
              connect2:Disconnect()
              connect2 = nil
            end

            return
          end

          pcall(function()
            local getNearestPlayer = (v19.SelectPlayer == "Nearest" or not v19.SelectPlayer)
                and gameData:GetNearestPlayer()
              or v3:FindFirstChild(v19.SelectPlayer)

            local character28 = getNearestPlayer and getNearestPlayer.Character
            local humanoid19 = character28 and character28:FindFirstChildOfClass("Humanoid")

            local head3 = character28
              and (character28:FindFirstChild("Head")
                or character28:FindFirstChild("HumanoidRootPart") or character28.PrimaryPart)

            if head3 and humanoid19 and humanoid19.Health > 0 then
              local currentCamera = v4.CurrentCamera or v4.Camera

              if currentCamera then
                currentCamera.CFrame = CFrame.new(currentCamera.CFrame.Position, head3.Position)
              end
            end
          end)
        end)
      end
    end

    function v540.OnSpectateToggle(spectatePlayer)
      v19.SpectatePlayer = spectatePlayer
    end

    local function f80()
      local v571, v572 = pcall(function()
        return commF:InvokeServer("CakePrinceSpawner", true)
      end)

      local v573 = v571 and type(v572) == "string" and tonumber(string.match(v572, "%d+"))
        or nil

      if v573 then
        return v573
      end

      if utilities:CheckMon("Cake Prince") then
        return "Cake Prince"
      end

      if utilities:CheckMon("Dough King") then
        return "Dough King"
      end

      return "None"
    end

    function v540.OnTPPlayerToggle(p207)
      v19.TeleporttoPlayer = p207

      if not p207 then
        tweenManager:StopTween()
      end
    end

    function v540.GetPlayerHunterQuest()
      if v26 then
        pcall(function() commF:InvokeServer("PlayerHunter") end)
      end
    end

    local f81

    local function f82()
      local moonPhase2 = v8:GetAttribute("MoonPhase")
      local v574 = tostring(f81())
      local clockTime = v8.ClockTime
      local v575 = clockTime >= 18 or clockTime <= 5.5

      if v8:GetAttribute("IsBlueMoon") == true then
        return "Blue Moon (Active)"
      end

      if moonPhase2 == 5 or v574:find("9709149431") then
        return v575 and "Full Moon (Active)" or "Full Moon (Tonight)"
      elseif moonPhase2 == 4 then
        return "Phase 4 (Next Night Full Moon)"
      else
        if moonPhase2 then
          return string.format("Phase %d (%d nights left)", moonPhase2, (5 - moonPhase2) % 8)
        end

        return "Phase 1"
      end
    end

    function f81()
      local fantasySky = v8:FindFirstChild("FantasySky") or v8:FindFirstChild("Sky")
      return fantasySky and fantasySky.MoonTextureId or ""
    end

    local function f83(p208)
      local v576 = math.floor(p208 / 3600)
      local v577 = math.floor(p208 % 3600 / 60)
      local v578 = math.floor(p208 % 60)

      return v576 > 0 and string.format("%dh %02dm %02ds", v576, v577, v578)
        or string.format("%dm %02ds", v577, v578)
    end

    local f84

    local function f85()
      return f84("Mirage Island")
    end

    local v579 = 0
    local v580 = nil

    local function f86()
      if not v24 then
        return "None"
      end

      if tick() - v579 >= 3 then
        v579 = tick()

        local v581, v582 = pcall(function()
          local requestNextRaidHint = v29 and v29:RemoteFunction("RequestNextRaidHint")

          if requestNextRaidHint then
            return requestNextRaidHint:InvokeServer()
          end
        end)

        if v581 and type(v582) == "table" and v582.Boss then
          v580 = v582
          v580._fetchTick = tick()
        else
          v580 = nil
        end
      end

      if not v580 then
        return "None"
      else
        local boss = v580.Boss or "Boss"
        local island = v580.Island or "Unknown Island"
        local state = v580.State

        if state == "Armed" or state == "Triggered" then
          return string.format("[Spawned] %s (%s)", tostring(boss), tostring(island))
        elseif state == "Arming" then
          return string.format("[Arming] %s (%s)", tostring(boss), tostring(island))
        elseif state == "Deferred" then
          return string.format("[Deferred] %s (%s)", tostring(boss), tostring(island))
        else
          local fetchTick = v580._fetchTick and tick() - v580._fetchTick or 0
          local v583 = math.max(0, math.floor((tonumber(v580.Seconds) or 0) - fetchTick))

          if v583 > 0 then
            local v584 = math.floor(v583 / 60)
            local v585 = math.floor(v583 % 60)

            return string.format(
              "%s (%s) in %dm %02ds", tostring(boss), tostring(island), v584, v585
            )
          end

          return string.format("%s (%s) [Stirring Soon]", tostring(boss), tostring(island))
        end
      end
    end

    function f84(p209)
      local locations3 = worldOrigin and worldOrigin:FindFirstChild("Locations")
      return locations3 and locations3:FindFirstChild(p209) and "[Spawned]" or "[None]"
    end

    local function f87()
      return f84("Frozen Dimension")
    end

    local function f88()
      return f84("Kitsune Island")
    end

    local function f89()
      return f84("Prehistoric Island")
    end

    local f90

    local function f91()
      if enemies then
        local v586, v587 = enemies:GetChildren()

        for key54, value131 in next, v586, v587 do
          local humanoid20 = value131:FindFirstChildOfClass("Humanoid")

          if humanoid20 and humanoid20.Health > 0 then
            if value131.Name:find("indra") then
              return "[Used - rip_indra Active!]"
            end

            if value131.Name:find("Dough King") then
              return "[Used - Dough King Active!]"
            end

            if value131.Name:find("Darkbeard") then
              return "[Used - Darkbeard Active!]"
            end
          end
        end
      end

      local v588, v589 = v3:GetPlayers()

      for key55, value132 in next, v588, v589 do
        local character29 = value132.Character
        local backpack4 = value132:FindFirstChild("Backpack")

        if character29 and character29:FindFirstChild("God's Chalice")
          or backpack4 and backpack4:FindFirstChild("God's Chalice") then
          return "[Spawned - Held by " .. (value132.DisplayName or value132.Name) .. "]"
        elseif character29 and character29:FindFirstChild("Sweet Chalice")
          or backpack4 and backpack4:FindFirstChild("Sweet Chalice") then
          return "[Sweet Chalice - Held by " .. (value132.DisplayName or value132.Name) .. "]"
        elseif character29 and character29:FindFirstChild("Fist of Darkness")
          or backpack4 and backpack4:FindFirstChild("Fist of Darkness") then
          return "[Fist of Darkness - Held by " .. (value132.DisplayName or value132.Name)
            .. "]"
        end
      end

      local v590 = f90()

      if v590 then
        local v591 = os.time() - v590

        if v591 < 14400 then
          local v592 = 14400 - v591

          return string.format(
            "Not Spawned (Wait %dh %02dm %02ds)", math.floor(v592 / 3600),
            math.floor(v592 % 3600 / 60), (math.floor(v592 % 60))
          )
        else
          local v593 = 14400 - v591 % 14400

          return string.format(
            "Available in Chests (Next: %dh %02dm)", math.floor(v593 / 3600),
            (math.floor(v593 % 3600 / 60))
          )
        end
      else
        return "Unknown"
      end
    end

    function f90()
      local locations4 = worldOrigin and worldOrigin:FindFirstChild("Locations")

      if not locations4 then
        return nil
      else
        local v594 = nil

        for index72, value133 in ipairs(locations4:GetChildren()) do
          local timeIn = value133:GetAttribute("TimeIn")

          if timeIn and timeIn > 1700000000 then
            if v594 == nil or timeIn < v594 then
              v594 = timeIn
            end
          end
        end

        return v594
      end
    end

    local function f92()
      local v595 = f90()

      if v595 then
        return f83(os.time() - v595)
      end

      return "Unknown"
    end

    local function f93()
      local function f94(p210)
        local v596, v597 = pcall(p210)
        return v596 and v597 or "Error"
      end

      local v598 = {}
      local v599 = f94(f92)

      table.insert(v598, "Server Uptime: " .. v599)

      table.insert(
        v598, "Time in Server: " .. f94(function() return f83(os.time() - JoinTime) end)
      )

      table.insert(v598, "Next Fruit Spawn: " .. f94(function()
        local distributedGameTime = v4.DistributedGameTime
        local v600 = os.date("!*t").wday == 1 or os.date("!*t").wday == 7
        local v601 = v600 and 2700 or 3600
        local v602 = v601 - distributedGameTime % v601
        local v603 = math.floor(v602 / 60)
        local v604 = math.floor(v602 % 60)
        local v605 = {}
        local v606, v607 = v4:GetChildren()

        for key56, value134 in next, v606, v607 do
          if value134:IsA("Model") and value134.Name:find("Fruit") and value134:FindFirstChild("Handle") then
            table.insert(v605, value134.Name == "Fruit" and "Spawned Fruit" or value134.Name)
          end
        end

        if #v605 > 0 then
          return string.format("Spawned Now! (%s)", table.concat(v605, ", "))
        end

        return string.format(
          "%02dm %02ds (%s)", v603, v604, v600 and "Weekend Boost" or "Weekday"
        )
      end))

      if v26 then
        table.insert(v598, "God's Chalice: " .. f94(f91))
      elseif v25 then
        table.insert(v598, "Fist of Darkness: " .. f94(f91))
      end

      if v26 then
        table.insert(v598, "Elite Hunter: " .. f94(f73))
      end

      if v24 then
        table.insert(v598, "Next Secret Boss: " .. f94(f86))
      end

      table.insert(v598, "Moon: " .. f94(function()
        local v608 = f82()
        local v609 = f74(v608, v8.ClockTime)
        return v608 .. (v609 and " | " .. v609 or "")
      end))

      table.insert(v598, "Sword: " .. f94(f78))
      table.insert(v598, "Cake Stats: " .. f94(function() return tostring(f80()) end))
      table.insert(v598, "Ancient One: " .. f94(f77))

      table.insert(
        v598, "Ancient One (Draco): " .. f94(function() return tostring(f76() or "N/A") end)
      )

      table.insert(v598, "Bribe: " .. f94(f75))
      table.insert(v598, "Mirage: " .. f94(f85))
      table.insert(v598, "Kitsune: " .. f94(f88))
      table.insert(v598, "Frozen Dimension: " .. f94(f87))
      table.insert(v598, "Prehistoric: " .. f94(f89))

      return table.concat(v598, "\n")
    end

    v540.StatusServer = f93
    v33._StatusServer = f93

    local function f95()
      local v610, v611, v612, v613, v614, v615 = pcall(function()
        return commF:InvokeServer("Bones", "Check")
      end)

      local v616, v617

      if v610 then
        if type(v611) == "table" then
          local v618 = tonumber(v611[3] or v611.PurchasesLeft or v611.left)
          local v619 = tonumber
          local v620 = v611[4]
          v617 = v618
          v616 = v619(v620 or v611.WaitMinutes or v611.wait)
        else
          v617 = tonumber(v613)
          v616 = tonumber(v614)
        end
      end

      if not v610 or not v617 then
        return "Error"
      end

      if v617 <= 0 then
        return "No purchases left — wait " .. tostring(v616 or "?") .. " min"
      end

      return v617 .. " purchase(s) left"
    end

    local function f96()
      local v621, v622 = pcall(function()
        local gachaNetworkRF = v29 and v29:RemoteFunction("GachaNetworkRF")

        if gachaNetworkRF then
          return gachaNetworkRF:InvokeServer({
            Context = "Check",
            BoxName = "ZiolesGacha",
            SpokeNPC = "Blox Fruit Gacha",
          })
        end
      end)

      if v621 and type(v622) == "table" then
        if v622.RequirementsMet == true then
          local value135 = v622.Price and v622.Price.Value or 0
          return "Ready ($" .. (f7 and f7(value135) or tostring(value135)) .. ")"
        end

        if v622.Level and v622.Level.RequirementMet == false then
          return "Need level 50"
        end

        if v622.Price and v622.Price.RequirementMet == false then
          return "Need $"
            .. (f7 and f7(v622.Price.Value or 0) or tostring(v622.Price.Value or 0))
        end

        if v622.Cooldown then
          local errorMessage = v622.Cooldown.ErrorMessage or v622.ErrorMessage

          if errorMessage and errorMessage ~= "" then
            local dD = tostring(errorMessage):match("%d+:%d+")

            if dD then
              return dD
            end

            return tostring(errorMessage):gsub("[%%%[%]]", "")
          elseif v622.Cooldown.TimeEnds then
            local v623 = math.max(0, math.floor(v622.Cooldown.TimeEnds - os.time()))
            return string.format("%02d:%02d", math.floor(v623 / 60), v623 % 60)
          end
        end

        if v622.ErrorMessage and v622.ErrorMessage ~= "" then
          local dD2 = tostring(v622.ErrorMessage):match("%d+:%d+")

          if dD2 then
            return dD2
          end

          return tostring(v622.ErrorMessage):gsub("[%%%[%]]", "")
        end
      end

      local v624, v625, v626, v627 = pcall(function()
        return commF:InvokeServer("Cousin", "Check", "DLCBoxData")
      end)

      if v624 and tonumber(v626) and tonumber(v626) < 50 then
        return "Need level 50"
      else
        local v628, v629 = pcall(function()
          return commF:InvokeServer("Cousin", "CheckTime", "DLCBoxData")
        end)

        if v628 and v629 == true then
          return "Ready ($" .. math.floor(tonumber(v627 or 0)) .. ")"
        end

        if v628 and type(v629) == "string" then
          return v629
        end

        return "Unknown"
      end
    end

    local function f97()
      local v630 = tonumber
      local invokeServer2 = commF:InvokeServer("KenTalk", "Status")

      local value136 = v630(invokeServer2 and string.match(tostring(invokeServer2), "%d+"))
        or localPlayer:FindFirstChild("VisionRadius") and localPlayer.VisionRadius.Value or 0

      local kenMaxDodges = localPlayer:GetAttribute("KenMaxDodges") or 0
      local kenDodgesLeft = localPlayer:GetAttribute("KenDodgesLeft") or 0

      local v631 = value136 >= 5000 and "Max" or value136 >= 4500 and "7"
        or value136 >= 3000 and "6" or value136 >= 1800 and "5" or value136 >= 900 and "4"
        or value136 >= 300 and "3" or value136 >= 50 and "2" or "1"

      local v632 = kenMaxDodges > 0 and kenMaxDodges or value136 >= 4500 and 8
        or value136 >= 3000 and 7 or value136 >= 1800 and 6 or value136 >= 900 and 5
        or value136 >= 300 and 4 or value136 >= 50 and 3 or 2

      return string.format(
        "%d/5000 (Lvl %s • %d/%d Dodges)", math.floor(value136), tostring(v631),
        kenDodgesLeft, v632
      )
    end

    function v540.PlayerStatus()
      return table.concat({
        "Next Roll: " .. f96() .. "\n", "Bone Roll: " .. f95() .. "\n",
        "Observation: " .. f97() .. "\n",
        "Simulation Data: " .. tostring(localPlayer:GetAttribute("SimulationData") or "N/A"),
      }, "\n")
    end

    function v540.GetFruitStock()
      return serverStatus and serverStatus.GetFruitStock() or "No fruit stock data"
    end

    function v540.TPDojoTrainer()
      tweenManager:topos(CFrame.new(5867, 1208, 870))
    end

    function v540.TPDragonHunter()
      tweenManager:topos(CFrame.new(5864, 1209, 808))
    end

    function v540.TPDragonWizard()
      tweenManager:topos(CFrame.new(5775, 1209, 806))
    end

    function v540.ToggleUpgradeDragonTalon(p211)
      v19.AutoUpgradeDragonTalon = p211

      if not p211 then
        return tweenManager:StopTween()
      end

      spawn(function()
        while v19.AutoUpgradeDragonTalon and task.wait(0.5) do
          local cframe11 = CFrame.new(
            5661.89014, 1211.31909, 864.836731, 0.811413169, -1.36805838e-8, -0.584473014,
            4.75227395e-8, 1, 4.25682458e-8, 0.584473014, -6.23161966e-8, 0.811413169
          )

          tweenManager:topos(cframe11)

          if localPlayer.Character
            and localPlayer.Character:FindFirstChild("HumanoidRootPart")
            and (cframe11.Position - localPlayer.Character.HumanoidRootPart.Position).Magnitude
              <= 5 then
            v5.Modules.Net["RF/InteractDragonQuest"]:InvokeServer({
              NPC = "Uzoth",
              Command = "Upgrade",
            })
          end
        end
      end)
    end

    function v540.CraftPrehistoricItem(p212)
      net:WaitForChild("RF/Craft"):InvokeServer("Craft", p212, 1, {})
    end

    function v540.ChangeDracoRace()
      if localPlayer:DistanceFromCharacter(Vector3.new(5773, 1210, 807)) <= 5 then
        net("RF/InteractDragonQuest"):InvokeServer({
          NPC = "Dragon Wizard",
          Command = "DragonRace",
        })
      else
        tweenManager:topos(CFrame.new(5773, 1210, 807))
      end
    end

    function v540.UnlockDungeonDifficulty()
      pcall(function()
        v5.DungeonShared.DataRemote:InvokeServer("TryUnlockDifficulty", "Simulation", "Hard")
      end)

      pcall(function()
        v5.DungeonShared.DataRemote:InvokeServer(
          "TryUnlockDifficulty", "Simulation", "Challenge"
        )
      end)

      pcall(function() net["RF/DungeonNPCNetworkFunction"]:InvokeServer("UnlockDifficulty") end)
      pcall(function() net["RF/DungeonNPCNetworkFunction"]:InvokeServer("UnlockNext") end)

      v33:SendNotify("Dungeon", "Attempted to unlock difficulty", 4)
    end

    function v540.TPDungeonHub()
      net["RF/DungeonNPCNetworkFunction"]:InvokeServer("TeleportToDungeonHub", false)
    end

    function v540.TPDungeonBack()
      net["RF/DungeonNPCNetworkFunction"]:InvokeServer("TeleportBack")
    end

    function v540.OpenNormalFruitShop()
      require(v5.Controllers.UI.FruitShop):Open()
    end

    function v540.OpenAdvFruitShop()
      require(v5.Controllers.UI.FruitShop):Open("AdvancedFruitDealer")
    end

    function v540.GetFruitSpawnStatus()
      local count8 = 0
      local huge13 = math.huge

      if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
        and localPlayer.Character.HumanoidRootPart.Position then
        local v633, v634 = v4:GetChildren()

        for key57, value137 in next, v633, v634 do
          if value137:IsA("Model") and string.find(value137.Name, "Fruit") then
            local handle3 = value137:FindFirstChild("Handle")

            if handle3 and handle3:IsA("BasePart") then
              count8 = count8 + 1
              local distanceFromCharacter4 = localPlayer:DistanceFromCharacter(handle3.Position)

              if distanceFromCharacter4 < huge13 then
                huge13 = distanceFromCharacter4
              end
            end
          end
        end

        return count8 > 0 and string.format([[
Fruits Found: %d
Position: %.2f Studs Away]], count8, huge13) or "No fruits detected nearby."
      end

      return "Scanning for fruit..."
    end

    function v540.TPAdvFruitDealer()
      if map:FindFirstChild("MysticIsland") then
        local v635 = getnilinstances()
        local v636, v637 = v5.NPCs:GetChildren()

        for key58, value138 in next, v636, v637 do
          table.insert(v635, value138)
        end

        for key59, value139 in pairs(v635) do
          if value139.Name == "Advanced Fruit Dealer" then
            tweenManager:topos(value139.PrimaryPart.CFrame)
          end
        end
      end
    end

    local function f98()
      local v638 = {}

      local v639, v640 = pcall(function()
        return v29:RemoteFunction("GetAllItemValues"):InvokeServer()
      end)

      if v639 and v640 then
        for key60, value140 in next, v640, nil do
          if value140.Key == "AccessoryType" and value140.Value == "Trinket"
            or value140.Key == "Type" and value140.Value == "Trinket" then
            if value140.NetworkedUID then
              table.insert(v638, value140.NetworkedUID)
            end
          end
        end
      end

      return v638
    end

    function v540.BuyTrinket()
      v33:SendNotify("Trinkets", pcall(function() return v5.Remotes.AccessoryInteract:InvokeServer("d") end)
          and "Purchased Trinket!"
        or "Failed to purchase trinket.", 4)
    end

    function v540.FuseTrinkets()
      local v641 = f98()

      if #v641 >= 3 then
        v33:SendNotify("Trinkets", pcall(function()
          return v5.Remotes.AccessoryInteract:InvokeServer("a", v641[1], v641[2], v641[3])
        end) and "Fused 3 Trinkets successfully!" or "Failed to fuse trinkets.", 4)
      else
        v33:SendNotify(
          "Trinkets", "Need at least 3 trinkets (Found: " .. tostring(#v641) .. ")", 4
        )
      end
    end

    function v540.RefineTrinket()
      local v642 = f98()

      if #v642 >= 1 then
        v33:SendNotify("Trinket Refiner", pcall(function()
          return v5.Remotes.AccessoryInteract:InvokeServer("c", v642[1])
        end) and "Refined trinket!" or "Failed to refine trinket.", 4)
      else
        v33:SendNotify("Trinket Refiner", "No trinket available to refine.", 4)
      end
    end

    function v540.OpenTrinketMergeGUI()
      pcall(function()
        localPlayer:WaitForChild("PlayerGui"):WaitForChild("AccessoryMerge").Open:Fire(false)
      end)
    end

    function v540.OpenTrinketRefineGUI()
      pcall(function()
        localPlayer:WaitForChild("PlayerGui"):WaitForChild("AccessoryMerge").Open:Fire(true)
      end)
    end

    function v540.OpenTrinketScrapGUI()
      pcall(function()
        localPlayer:WaitForChild("PlayerGui"):WaitForChild("AccessoryTrasher").Open:Fire()
      end)
    end

    function v540.InitTempleOfTime()
      pcall(function()
        local mapStash = v5:FindFirstChild("MapStash")
        mapStash:FindFirstChild("Temple of Time").Parent = v4:FindFirstChild("Map")
      end)
    end

    function v540.TPRaceDoor()
      if data and data.Race and v44[data.Race.Value] then
        tweenManager:topos(v44[data.Race.Value])
      end
    end

    function v540.ResetCharHead()
      if localPlayer.Character and localPlayer.Character:FindFirstChild("Head") then
        localPlayer.Character.Head:Destroy()
      end
    end

    local v643 = {
      GreatTree = CFrame.new(2948, 2282, -7214),
      TempleOfTime = CFrame.new(28286, 14895, 103),
      AncientOne = CFrame.new(28982, 14888, -120),
      LeverPull = CFrame.new(28575, 14937, 72),
      SafeZone = CFrame.new(28273, 14897, 157),
      PvpZone = CFrame.new(28767, 14967, -164),
      Clock = CFrame.new(29552, 15069, -86),
    }

    function v540.TPTrialArea(p213)
      if v643[p213] then
        tweenManager:topos(v643[p213])
      end
    end

    function v540.TeleportJobID(p214)
      local gsub4 = tostring(p214):gsub("`", ""):gsub("lua", "")
      v5.__ServerBrowser:InvokeServer("teleport", (gsub4:gsub("%s+", "")))
    end

    function v540.TeleportQuantumPremium(p215)
      local gsub5 = tostring(p215):gsub("`", ""):gsub("lua", ""):gsub("QuantumOnyx%-", ""):gsub(
        "%s+", ""
      )

      if f9 then
        gsub5 = f9(gsub5)
      end

      v5.__ServerBrowser:InvokeServer("teleport", gsub5)
    end

    function v540.RejoinServer()
      v5.__ServerBrowser:InvokeServer("teleport", v5.__ServerBrowser:InvokeServer("getjob"))
    end

    function v540.ServerHop()
      utilities:ServerHop()
    end

    v540.JoinAPI = f6

    function v540.JoinRaidBossServer()
      local selectBosstoHop = v19.SelectBosstoHop

      if type(selectBosstoHop) == "number" or not selectBosstoHop or selectBosstoHop == "" then
        selectBosstoHop = bossHopNames[selectBosstoHop] or bossHopNames[1]
          or "rip_indra True Form"
      end

      local v644 = bossMap[selectBosstoHop] or selectBosstoHop or "Ripindra"

      if f6 then
        f6(tostring(v644))
      end
    end

    function v540.BuyItem(p216, p217)
      local v645 = itemsToBuy and itemsToBuy[p217] and itemsToBuy[p217][p216]

      if not v645 then
        return
      end

      if p217 == "Frags" or p217 == "Ability" or p217 == "Accessory" then
        commF:InvokeServer(unpack(v645))
      elseif p217 == "Sword" then
        task.wait(0.1)
        commF:InvokeServer(p216 == "Pole v.2" and v645 or "BuyItem", v645)
      elseif p217 == "Gun" then
        task.wait(0.5)

        if p216 == "Kabucha" then
          commF:InvokeServer(v645[1], v645[2], v645[3])
          commF:InvokeServer(v645[1], v645[2], "2")
        else
          commF:InvokeServer(unpack(v645))
        end
      end
    end

    function v540.BuySelectedFruit()
      local selectFruitDealerFruit = v19.SelectFruitDealerFruit

      if not selectFruitDealerFruit or selectFruitDealerFruit == "" then
        v33:SendNotify("Fruit Dealer", "Please select a fruit first.", 4)
        return
      else
        local v646, v647 = pcall(function() return commF:InvokeServer("GetFruits") end)

        if v646 and typeof(v647) == "table" then
          for key61, value141 in next, v647, nil do
            local v648 = value141

            if v648
              and (v648.Name == selectFruitDealerFruit
                or v648.Name:match("^(.-)%-") == selectFruitDealerFruit:match("^(.-)%-")) then
              if v648.OnSale then
                pcall(function()
                  return commF:InvokeServer("PurchaseRawFruit", v648.Name, false)
                end)
              else
                v33:SendNotify("Fruit Dealer", v648.Name .. " is currently out of stock!", 4)
              end

              return
            end
          end
        end

        v33:SendNotify("Fruit Dealer", "Could not check fruit stock.", 4)
        return
      end
    end

    function v540.BuyCyborgRace()
      commF:InvokeServer("CyborgTrainer", "Buy")
    end

    function v540.BuyGhoulRace()
      commF:InvokeServer("Ectoplasm", "BuyCheck", 4)
      commF:InvokeServer("Ectoplasm", "Change", 4)
    end

    local v649 = {
      ["Common Scroll"] = "CommonScroll",
      ["Rare Scroll"] = "RareScroll",
      ["Legendary Scroll"] = "LegendaryScroll",
      ["Mythical Scroll"] = "MythicalScroll",
    }

    function v540.CraftScroll()
      local selectScrollType = v19.SelectScrollType or "Common Scroll"
      local v650 = v649[selectScrollType] or "CommonScroll"
      local v651 = tonumber(v19.ScrollCraftAmount) or 1

      v33:SendNotify("Scroll Craft", pcall(function()
        return v29:RemoteFunction("Craft"):InvokeServer(v650, v651)
      end) and "Crafted " .. tostring(v651) .. "x " .. selectScrollType .. "!" or "Failed to craft scroll (check materials)", 5)
    end

    function v540.OpenTitleNames()
      pcall(function()
        localPlayer:WaitForChild("PlayerGui"):WaitForChild("TitlesMenu").Open:Fire()
      end)
    end

    function v540.OpenAwakenings()
      pcall(function() localPlayer.PlayerGui.Main.AwakeningToggler.Visible = true end)
    end

    function v540.OpenHakiColors()
      pcall(function() localPlayer.PlayerGui.Main.Colors.Visible = true end)
    end

    function v540.SetWalkSpeed(walkSpeed)
      v19.WalkSpeed = walkSpeed

      if v19.WalkSpeed and localPlayer.Character
        and localPlayer.Character:FindFirstChild("Humanoid") then
        localPlayer.Character.Humanoid:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
          localPlayer.Character.Humanoid.WalkSpeed = v19.WalkSpeed
        end)

        localPlayer.Character.Humanoid.WalkSpeed = v19.WalkSpeed
      end
    end

    function v540.SetJumpPower(jumpPower)
      v19.JumpPower = jumpPower

      if v19.JumpPower and localPlayer.Character
        and localPlayer.Character:FindFirstChild("Humanoid") then
        localPlayer.Character.Humanoid.JumpPower = v19.JumpPower
      end
    end

    local function f99(p218)
      for key62, value142 in pairs(v4:GetDescendants()) do
        if value142:IsA("BasePart") and not value142.Parent:FindFirstChild("Humanoid")
          and not value142.Parent.Parent:FindFirstChild("Humanoid") then
          value142.LocalTransparencyModifier = p218 and 0.7 or 0
        end
      end
    end

    function v540.ToggleXray(p219)
      f99(p219)
    end

    local cameraMaxZoomDistance = localPlayer.CameraMaxZoomDistance

    function v540.ToggleInfiniteZoom(p220)
      localPlayer.CameraMaxZoomDistance = p220 and math.huge or cameraMaxZoomDistance
    end

    function v540.ToggleWhiteScreen(p221)
      v19.White_Screen = p221
      v7:Set3dRenderingEnabled(not p221)
    end

    function v540.ToggleBlackScreen(p222)
      v19.BlackScreen = p222

      pcall(function()
        if localPlayer.PlayerGui.Main:FindFirstChild("Blackscreen") then
          local blackscreen = localPlayer.PlayerGui.Main.Blackscreen

          blackscreen.Size = p222 and UDim2.new(1000, 0, 1000, 1000)
            or UDim2.new(1, 0, 1000, 1000)
        end
      end)
    end

    function v540.RedeemAllCodes()
      spawn(function()
        local v652 = {}
        local v653 = {}

        local function f100(p223)
          if type(p223) == "string" then
            local gsub6 = p223:gsub("%s+", ""):gsub("\"", ""):gsub("'", ""):gsub("&#39;", "")

            if gsub6 ~= "" and #gsub6 >= 3 and #gsub6 <= 40 and not v653[gsub6] then
              v653[gsub6] = true
              table.insert(v652, gsub6)
            end
          end
        end

        for index73, value143 in ipairs({
          "SECRET_ADMIN", "ADMIN", "SUB2GAMERROBOT_EXP1", "SUB2GAMERROBOT_RESET1", "fudd10",
          "fudd10_v2", "BYAKUYAx10", "STAT_REFUND", "UPD17_TESTER", "ResetStatsSorry",
          "kittgaming", "chandler", "StrawHatMaine", "Enyu_is_Pro", "Magicbus", "JCWK",
          "Starcode_JCWK", "SUB2OFFICIALNOOBIE", "Sub2NoobMaster123", "TheGreatAce", "Axiore",
          "Starcode_Axiore", "TantaiGaming", "Starcode_TantaiGaming", "Sub2Fer999",
          "Starcode_Fer999", "SUB2TOKIOCODES", "SUBGOD", "StrawHat", "BLXFRUIT", "DRAGONBALL",
        }) do
          f100(value143)
        end

        local redeem = v5:FindFirstChild("Remotes") and v5.Remotes:FindFirstChild("Redeem")

        if redeem then
          for index74, value144 in ipairs(v652) do
            local v654 = value144
            local v655, v656 = pcall(function() return redeem:InvokeServer(v654) end)

            if v655 and v656 then
              local v657 = tostring(v656)

              if not (v656 == true) then
                if not (v656 == "SUCCESS") then
                  v657:lower():find("success")
                end
              end
            end

            task.wait(0.08)
          end
        end
      end)
    end

    function v540.ForceFPSBoost()
      local terrain = v4:FindFirstChildOfClass("Terrain")

      if terrain then
        terrain.WaterWaveSize = 0
        terrain.WaterWaveSpeed = 0
        terrain.WaterReflectance = 0
        terrain.WaterTransparency = 0
      end

      v8.GlobalShadows = false
      v8.FogEnd = 9000000000

      settings().Rendering.QualityLevel = 1

      for key63, value145 in pairs(game:GetDescendants()) do
        if value145:IsA("Part") or value145:IsA("UnionOperation") or value145:IsA("MeshPart")
          or value145:IsA("CornerWedgePart") or value145:IsA("TrussPart") then
          value145.Material = "Plastic"
          value145.Reflectance = 0
        elseif value145:IsA("Decal") then
          value145.Transparency = 1
        elseif value145:IsA("ParticleEmitter") or value145:IsA("Trail") then
          value145.Lifetime = NumberRange.new(0)
        elseif value145:IsA("Explosion") then
          value145.BlastPressure = 1
          value145.BlastRadius = 1
        end
      end

      for key64, value146 in pairs(v8:GetDescendants()) do
        if value146:IsA("BlurEffect") or value146:IsA("SunRaysEffect")
          or value146:IsA("ColorCorrectionEffect") or value146:IsA("BloomEffect")
          or value146:IsA("DepthOfFieldEffect") then
          value146.Enabled = false
        end
      end

      local v658, v659 = v4:GetChildren()

      for key65, value147 in next, v658, v659 do
        local v660 = value147

        if v660:IsA("ForceField") or v660:IsA("Sparkles") or v660:IsA("Smoke")
          or v660:IsA("Fire") then
          pcall(function() v660:Destroy() end)
        end
      end
    end

    function v540.OpenDevConsole()
      pcall(function() starterGui:SetCore("DevConsoleVisible", true) end)
    end

    function v540.CleanMemory()
      if v36.CleanMemory then
        v36.CleanMemory()
      end

      v33:SendNotify("Memory Cleaner", "Garbage collection completed & memory trimmed!", 4)
    end

    function v540.OnFastModeToggle(p224)
      spawn(function()
        if v36.SetFastMode then
          v36.SetFastMode(p224)
        end
      end)
    end

    function v540.SendTestWebhook()
      if v19.Webhook and v19.Webhook ~= "" then
        if PostWebhook and WeeboLogs then
          PostWebhook(v19.Webhook, WeeboLogs("Test Notification", {
            Extra = "**Status:** Webhook connection is active & working properly!",
            Field2 = { name = "User", value = localPlayer.Name },
          }))
        end

        v33:SendNotify("Webhook", "Test webhook dispatched!", 4)
      else
        v33:SendNotify("Webhook", "Please enter a valid Webhook URL first.", 4)
      end
    end

    function v540.SendDataLogNow()
      if v20.SendDataLog then
        v20:SendDataLog(
          "PersianJJS - Manual Data Log Request", "Triggered manually via UI button."
        )
      end

      v33:SendNotify("Data Log", "Data Log webhook sent successfully!", 5)
    end

    spawn(function()
      while task.wait(3) do
        if v19.AutoFastMode and not v36.FastMode then
          v36.SetFastMode(true)
        end
      end
    end)

    local addSection = v514.Home:addSection()
    local halloweenEvent = addSection:addMenu("Halloween Event")

    v515:CreateToggle(halloweenEvent, "Auto Trick or Treat", "AutoTrickOrTreat", false, {
      global = true,
      stop = true,
    })

    v515:CreateToggle(halloweenEvent, "Auto Hunt Pumpkin", "AutoCollectPumpkin", false, {
      global = true,
      stop = true,
    })

    v515:CreateToggle(halloweenEvent, "Auto Spooky Gacha", "AutoRollSpookyGacha", false, {
      global = true,
      save = true,
    })

    v515:CreateToggle(halloweenEvent, "ESP Halloween", "ESPHalloween", false, {
      global = true,
      save = true,
      subtoggles = {
        {
          Title = "ESP Pumpkin Snowman",
          SaveKey = "ESP_CursedSnowman",
          Default = false,
          Callback = function(value148)
            v19.ESP_CursedSnowman = value148

            if not value148 then
              if ClearESP then
                ClearESP("CursedSnowman")
              end
            elseif v19.ESPHalloween and HalloweenCursedSnowmanESP then
              HalloweenCursedSnowmanESP()
            end
          end,
        },
        {
          Title = "ESP Pumpkins",
          SaveKey = "ESP_Pumpkins",
          Default = false,
          Callback = function(value149)
            v19.ESP_Pumpkins = value149

            if not value149 then
              if ClearESP then
                ClearESP("HalloweenPumpkin")
              end
            elseif v19.ESPHalloween and HalloweenPumpkinsESP then
              HalloweenPumpkinsESP()
            end
          end,
        },
        {
          Title = "ESP Bosses in Doors & Door Portal",
          SaveKey = "ESP_HalloweenBossesPortal",
          Default = false,
          Callback = function(value150)
            v19.ESP_HalloweenBossesPortal = value150

            if not value150 then
              if ClearESP then
                ClearESP("HalloweenBossPortal")
              end
            elseif v19.ESPHalloween and HalloweenBossPortalESP then
              HalloweenBossPortalESP()
            end
          end,
        },
      },
      callback = function(p225)
        v19.ESPHalloween = p225

        if not p225 then
          if ClearESP then
            ClearESP("CursedSnowman")
            ClearESP("HalloweenPumpkin")
            ClearESP("HalloweenBossPortal")
          end
        else
          if v19.ESP_CursedSnowman == nil then
            v19.ESP_CursedSnowman = true
          end

          if v19.ESP_Pumpkins == nil then
            v19.ESP_Pumpkins = true
          end

          if v19.ESP_HalloweenBossesPortal == nil then
            v19.ESP_HalloweenBossesPortal = true
          end

          if HalloweenESP then
            HalloweenESP()
          end
        end
      end,
    })

    local secretQuests = addSection:addMenu("Secret Quests")

    v515:CreateToggle(
      secretQuests, "Auto Complete Secret Quests", "AutoCompleteSecretQuests", false,
      { global = true, stop = true }
    )

    v33.SecretTrackerLabel = secretQuests:addLabel(
      "Secret Quests Tracker", "Checking progress..."
    )

    v33.SecretTrackerDropdown = v515:CreateDropdown(
      secretQuests, "Finished Secret Quests", "FinishedSecretQuestsTracker", "None", { "None" },
      { global = false, save = false }
    )

    secretQuests:addButton("Refresh Secret Quests Tracker", function()
      if v33 and v33.UpdateSecretTracker then
        v33.UpdateSecretTracker()
      end
    end)

    local mainFarm = addSection:addMenu("Main Farm")

    v515:CreateDropdown(
      mainFarm, "Weapon", "SelectWeapon", "Melee", { "Melee", "Sword", "Blox Fruit", "Gun" },
      { global = true }
    )

    v515:CreateDropdown(
      mainFarm, "Farm Method", "FarmMode", "Quest", { "Quest", "No Quest", "Nearest" },
      { global = true }
    )

    v515:CreateSlider(mainFarm, "Nearest (Distance)", "checknearestdist", 1000, 5000, 1500, {
      global = true,
    })

    v515:CreateToggle(mainFarm, "Auto Farm", "AutoFarm", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateToggle(mainFarm, "Take Quest", "AcceptQuests", false, {
      global = true,
      save = true,
      description = "Accept Quest for Bones/Cakes",
    })

    v515:CreateToggle(mainFarm, "Auto Bones", "AutoFarmBones", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateToggle(mainFarm, "Enable Mastery", "MasteryFarm", false, {
      global = true,
      save = true,
    })

    v515:CreateSlider(mainFarm, "Health Mob%", "HealthMob", 15, 100, 25, { global = true })

    v515:CreateToggle(mainFarm, "Auto Random Surprise", "Auto_Random_Surprise", false, {
      global = true,
      save = true,
    })

    v515:CreateToggle(mainFarm, "Auto Pray", "AutoPray", false, { global = true })
    v515:CreateToggle(mainFarm, "Auto Try Luck", "AutoTryLuck", false, { global = true })

    v515:CreateToggle(mainFarm, "Auto Katakuri", "AutoFarmPrince", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateToggle(mainFarm, "Ignore Katakuri", "IgnoreCakePrince", false, { global = true })

    v515:CreateToggle(mainFarm, "Auto Dough King", "AutoDoughKing", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateToggle(mainFarm, "Ignore Farm Dough King Item", "IgnoreDoughChaliceFarm", false, {
      global = true,
      save = true,
      description = "this function will make the Auto Dough King only focus on boss and will not try to get chalice",
    })

    v515:CreateDropdown(
      mainFarm, "Select Material", "SelectMaterial",
      v526.Materials and v526.Materials[1] or "Leather + Scrap Metal", v526.Materials or {},
      { global = true }
    )

    v515:CreateToggle(mainFarm, "Auto Farm Material", "AutoMaterial", false, {
      global = true,
      stop = true,
    })

    local bossFarm = addSection:addMenu("Boss Farm")

    v515:CreateDropdown(bossFarm, "Select Boss", "SelectBoss", 1, v526.BossNames or {}, {
      global = true,
    })

    v515:CreateToggle(bossFarm, "Auto Farm Boss", "AutoFarmBoss", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateToggle(bossFarm, "Auto Kill All Bosses", "AutoKillAllBosses", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateToggle(bossFarm, "Get Boss Quest", "GetBossQuest", false, {
      global = true,
      save = true,
      description = "Automatically takes the boss quest before attacking",
    })

    local tyrantFarm = addSection:addMenu("Tyrant Farm")

    v515:CreateToggle(tyrantFarm, "Auto Summon Kill Tyrant Of The Skies", "AutoTyrantOfTheSkies", false, {
      global = true,
      save = true,
      stop = true,
      description = "turn on auto skill or gun shooting for destroying vases",
    })

    v515:CreateToggle(tyrantFarm, "Use Skull Guitar for Vases", "ShootGunTyrant", true, {
      global = true,
      save = true,
      description = "Uses Skull Guitar custom shoot to destroy Tyrant vases",
    })

    local chestFarm = addSection:addMenu("Chest Farm")

    v515:CreateToggle(chestFarm, "Start Farming Chest", "AutoChest", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateDropdown(chestFarm, "Chest Type", "ChestFilterType", { "Diamond", "Gold", "Silver" }, { "Diamond", "Gold", "Silver" }, {
      global = true,
      save = true,
      description = "Select which chest tiers to collect",
    }, true)

    v515:CreateToggle(chestFarm, "Stop If Items", "StopChest", false, {
      global = true,
      save = true,
    })

    v515:CreateToggle(chestFarm, "Auto Hop Server On Chests", "AutoHopChest", false, {
      global = true,
      save = true,
    })

    v515:CreateSlider(chestFarm, "Chest Hop Target Count", "ChestHopCount", 1, 50, 10, {
      global = true,
      save = true,
    })

    v515:CreateToggle(chestFarm, "Stop Hop If Chalice / Fist", "StopHopChestIfChalice", true, {
      global = true,
      save = true,
    })

    local addSection2 = v514.Home:addSection()
    local farmSettings = addSection2:addMenu("Farm Settings")

    v515:CreateDropdown(
      farmSettings, "Tween Option", "TweenMode", "Lerp", { "TweenService", "Lerp" },
      { global = true, save = true }
    )

    v515:CreateSlider(farmSettings, "Tweening Speed", "TweenSpeed", 10, 200, 200, {
      global = true,
      save = true,
    })

    v515:CreateSlider(farmSettings, "Farm Distance", "PosY", 0, 30, 18, { global = true })

    v515:CreateSlider(farmSettings, "Bring Radius", "BringMonsterRadius", 150, 400, 350, {
      global = true,
    })

    v515:CreateDropdown(farmSettings, "Pos Method", "PosMethod", "Above", { "Above", "Orbit" }, {
      global = true,
    })

    v515:CreateToggle(farmSettings, "Start Bring", "BringMonster", true, {
      global = true,
      save = true,
    })

    v515:CreateDropdown(
      farmSettings, "Attack Method", "FastSettings", "Fast Attack",
      { "Fast Attack", "Legit Attack" }, { global = true }
    )

    v515:CreateSlider(farmSettings, "Fast Attack Delay", "FastAttackDelay", 0, 1, 0, {
      global = true,
      step = 0.01,
    })

    v515:CreateToggle(farmSettings, "Fast Attack", "AutoAttack", true, {
      global = true,
      save = true,
    })

    v515:CreateToggle(farmSettings, "PersianJJS Attack", "QuantumAttack", false, { global = true })

    v515:CreateToggle(farmSettings, "Auto Attack Gun", "AutoAttackGun", true, {
      global = true,
      save = true,
    })

    v515:CreateDropdown(farmSettings, "Dragonstorm Mode", "DragonstormMode", "Spread Damage", { "Spread Damage", "Single Damage" }, {
      global = true,
      save = true,
      description = "Choose between Spread Damage or Single Damage for Dragonstorm gun",
    })

    v515:CreateSlider(farmSettings, "Gun Shoot Amount", "ShootAmount", 1, 10, 1, {
      global = true,
      save = true,
      description = "Number of shots to fire per attack cycle",
    })

    v515:CreateToggle(
      farmSettings, "Remove Fast Attack Animation", "RemoveAnimationFast", true,
      { global = true, save = true }
    )

    v515:CreateToggle(farmSettings, "attack mobs", "attackmobs", true, {
      global = true,
      save = true,
    })

    v515:CreateToggle(farmSettings, "attack players", "attackplayers", true, {
      global = true,
      save = true,
    })

    v515:CreateToggle(
      farmSettings, "Auto Activate Observation Haki", "AutoActivateObservationHaki", false,
      { global = true, save = true }
    )

    v515:CreateToggle(farmSettings, "Auto Set Spawn Point", "AutoSetSpawnPoint", false, {
      global = true,
      save = true,
    })

    v515:CreateToggle(farmSettings, "Debounce Quests", "QuestDebounce", false, { global = true })

    v515:CreateToggle(farmSettings, "Bypass Get Quest", "BypassGetQuest", false, {
      global = true,
      save = true,
      description = "Gets the quest without teleporting to the quest NPC",
    })

    v515:CreateDropdown(
      farmSettings, "Select Team", "TeamSelectLoad", 1, { "Pirates", "Marines" },
      { global = true }
    )

    v515:CreateToggle(farmSettings, "Auto Load Script on Load", "AutoLoadScriptonLoad", false, {
      global = true,
      save = true,
      description = "Works on higher unc executors",
      callback = v540.OnAutoLoadScript,
    })

    v515:CreateToggle(farmSettings, "Disable Damage Counter", "DisableDamageCounter", false, {
      callback = v540.ToggleDamageCounter,
    })

    v515:CreateToggle(farmSettings, "Disable Notifications", "DisableNotifications", false, {
      callback = v540.ToggleNotifications,
    })

    v515:CreateToggle(farmSettings, "Walk in Water", "Water", true, {
      callback = v540.ToggleWalkInWater,
    })

    v515:CreateToggle(farmSettings, "Auto Hop When Admin Joined", "HopWhenAdmin", true, {
      callback = v540.ToggleHopAdmin,
    })

    v515:CreateToggle(farmSettings, "Anti Afk", "AntiAFK", true, {
      callback = v540.ToggleAntiAFK,
    })

    if v540.RemoveEffects then
      farmSettings:addButton("Remove Effects", v540.RemoveEffects)
    end

    local farmSettings2 = addSection2:addMenu("Farm Settings")

    v515:CreateDropdown(
      farmSettings2, "Select Skills", "SelectSkills", "Blox Fruit",
      { "Blox Fruit", "Melee", "Sword", "Gun" }, { global = true }, true
    )

    v515:CreateDropdown(
      farmSettings2, "Blox Fruit Skills", "BloxFruitKeys", "Z", { "Z", "X", "C", "V", "F" },
      { global = true }, true
    )

    v515:CreateDropdown(
      farmSettings2, "Melee Skills", "MeleeKeys", "Z", { "Z", "X", "C" }, { global = true },
      true
    )

    v515:CreateDropdown(
      farmSettings2, "Sword Skills", "SwordKeys", "Z", { "Z", "X" }, { global = true }, true
    )

    v515:CreateDropdown(
      farmSettings2, "Gun Skills", "GunKeys", "Z", { "Z", "X" }, { global = true }, true
    )

    v515:CreateToggle(farmSettings2, "Auto Use Skills", "AutoSkills", false, {
      global = true,
      save = true,
    })

    local skillsSettings = addSection2:addMenu("Skills Settings")

    v515:CreateSlider(skillsSettings, "Z Hold Time (ms)", "HoldTime_Z", 0, 5, 0, {
      global = true,
      save = true,
      step = 0.1,
    })

    v515:CreateSlider(skillsSettings, "X Hold Time (ms)", "HoldTime_X", 0, 5, 0, {
      global = true,
      save = true,
      step = 0.1,
    })

    v515:CreateSlider(skillsSettings, "C Hold Time (ms)", "HoldTime_C", 0, 5, 0, {
      global = true,
      save = true,
      step = 0.1,
    })

    v515:CreateSlider(skillsSettings, "V Hold Time (ms)", "HoldTime_V", 0, 5, 0, {
      global = true,
      save = true,
      step = 0.1,
    })

    v515:CreateSlider(skillsSettings, "F Hold Time (ms)", "HoldTime_F", 0, 5, 0, {
      global = true,
      save = true,
      step = 0.1,
    })

    v515:CreateSlider(skillsSettings, "Blox Fruit Skill Delay (ms)", "BloxFruitDelay", 0, 5, 0, {
      global = true,
      save = true,
      step = 0.1,
    })

    v515:CreateSlider(skillsSettings, "Melee Skill Delay (ms)", "MeleeDelay", 0, 5, 0, {
      global = true,
      save = true,
      step = 0.1,
    })

    v515:CreateSlider(skillsSettings, "Sword Skill Delay (ms)", "SwordDelay", 0, 5, 0, {
      global = true,
      save = true,
      step = 0.1,
    })

    v515:CreateSlider(skillsSettings, "Gun Skill Delay (ms)", "GunDelay", 0, 5, 0, {
      global = true,
      save = true,
      step = 0.1,
    })

    local addSection3 = v514.Sub:addSection()
    local worldFarm = addSection3:addMenu("World Farm")

    v515:CreateToggle(worldFarm, "Auto Second Sea Quest", "AutoSecondSea", false, {
      global = true,
      stop = true,
    })

    v515:CreateToggle(worldFarm, "Auto Third Sea Quest", "AutoThirdSea", false, {
      global = true,
      stop = true,
    })

    local questFarm = addSection3:addMenu("Quest Farm")

    v515:CreateToggle(questFarm, "Complete Saber Quest", "AutoUnlockSaber", false, {
      global = true,
      stop = true,
    })

    v515:CreateToggle(questFarm, "Complete Bartilo Quest", "AutoBartiloQuest", false, {
      global = true,
      stop = true,
    })

    v515:CreateToggle(questFarm, "Complete Citizen Quest", "CompleteCitizenQuest", false, {
      global = true,
      stop = true,
    })

    v515:CreateToggle(questFarm, "Complete Rainbow Haki Quest", "GetRainbowHaki", false, {
      global = true,
      stop = true,
    })

    local itemsFarm = addSection3:addMenu("Items Farm")

    v515:CreateToggle(itemsFarm, "Auto Get Yama (Fully)", "AutoYama", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateToggle(itemsFarm, "Auto Get Tushita (Fully)", "AutoTushita", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateToggle(itemsFarm, "Auto Get Rengoku (Fully)", "AutoRengoku", false, {
      global = true,
      stop = true,
    })

    v515:CreateToggle(itemsFarm, "Auto Get TTK (Fully)", "AutoTTK", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateToggle(
      addSection3:addMenu("Sword Mastery"), "Auto Mastery Swords (Fully)", "AutoMasterySwords",
      false, { global = true, save = true }
    )

    local fightStyleObtainment = addSection3:addMenu("Fight Style Obtainment")

    v515:CreateToggle(fightStyleObtainment, "Auto Death Step", "AutoDeathStep", false, {
      global = true,
      stop = true,
    })

    v515:CreateToggle(
      fightStyleObtainment, "Auto Sharkman Karate", "AutoSharkmanKarate", false,
      { global = true, stop = true }
    )

    v515:CreateToggle(fightStyleObtainment, "Auto Electric Claw", "AutoElectricClaw", false, {
      global = true,
      stop = true,
    })

    v515:CreateToggle(fightStyleObtainment, "Auto Dragon Talon", "AutoDragonTalon", false, {
      global = true,
      stop = true,
    })

    local addSection4 = v514.Sub:addSection()
    local timelyFarm = addSection4:addMenu("Timely Farm")

    v515:CreateToggle(timelyFarm, "Auto Elite Hunter", "AutoTaskEliteHunter", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateToggle(timelyFarm, "Auto Factory Raid", "AutoFactoryRaid", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateToggle(timelyFarm, "Auto Pirate Raid", "AutoFarmPirateRaid", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateToggle(timelyFarm, "Auto Soul Reaper", "AutoSoulReaper", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateToggle(timelyFarm, "Auto Darkbeard", "AutoDarkbeard", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateToggle(timelyFarm, "Auto Greybeard", "AutoGreybeard", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateToggle(timelyFarm, "Auto Cursed Captain", "AutoCursedCaptain", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateToggle(timelyFarm, "Auto Open Colors Plate", "AutoOpenColorsTask", false, {
      global = true,
      save = false,
      stop = true,
    })

    v515:CreateToggle(timelyFarm, "Auto True Form Rip Indra", "AutoRipIndra", false, {
      global = true,
      save = true,
      stop = true,
    })

    local otherFarm = addSection4:addMenu("Other Farm")

    v515:CreateToggle(otherFarm, "Start Farm Observation", "AutoFarmObservation", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateToggle(otherFarm, "Auto Get Observation V2", "AutoKenV2", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateToggle(otherFarm, "Farm Observation Hopping", "StartObsHop", false, {
      global = true,
      save = true,
    })

    v515:CreateToggle(otherFarm, "Auto Dummy Training", "DummyTraining", false, {
      global = true,
      save = true,
      stop = true,
    })

    local addSection5 = v514.Sevent:addSection()
    local mirageEvent = addSection5:addMenu("Mirage Event")

    v515:CreateToggle(mirageEvent, "Auto Find Mirage Island", "AutoFindMirageIsland", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateToggle(mirageEvent, "Teleport to Mirage", "AutoTeleportMirage", false, {
      global = true,
      save = true,
      stop = true,
    })

    local kitsuneEvent = addSection5:addMenu("Kitsune Event")

    v515:CreateToggle(kitsuneEvent, "Auto Find Kitsune Island", "AutoFindKitsuneIsland", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateToggle(kitsuneEvent, "Teleport to Shrine", "AutoTeleportKitsune", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateToggle(kitsuneEvent, "Auto Collect Azure Embers", "CollectAzure", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateSlider(kitsuneEvent, "Set Azure Ember", "SetAzureEmber", 1, 25, 1, {
      global = true,
    })

    v515:CreateToggle(kitsuneEvent, "Auto Trade Azure Ember", "TradeAzureEmber", false, {
      global = true,
      save = true,
    })

    addSection5:addMenu("Leviathan Hunt"):addButton(
      "Bribe", v540.BribeLeviathan or function() end
    )

    local addSection6 = v514.Sevent:addSection()
    local seaFarm = addSection6:addMenu("Sea Farm")

    v515:CreateDropdown(
      seaFarm, "Select Boat", "BoatSelected", "PirateBrigade", v526.BoatsList or {},
      { global = true, save = true }
    )

    v515:CreateDropdown(seaFarm, "Select Zone", "SeaLevelSelected", 6, v526.ZoneList or {}, {
      global = true,
    })

    v515:CreateSlider(seaFarm, "Boat Speed", "SpeedBoat", 10, 350, 275, { global = true })

    v515:CreateDropdown(
      seaFarm, "Sea Event Targets", "SeaEventTargets", 1, v526.SeaEventTargets or {},
      { global = true }, true
    )

    local getAllBoats = v540.GetAllBoats and v540.GetAllBoats() or { "My Boat" }

    local dropdown = v515:CreateDropdown(
      seaFarm, "Select Owned Boat", "SailTargetBoat", "My Boat", getAllBoats, { global = true }
    )

    seaFarm:addButton("Refresh Boats", function()
      if v540.GetAllBoats then
        getAllBoats = v540.GetAllBoats()
        dropdown:Refresh(getAllBoats)
      end
    end)

    v515:CreateToggle(seaFarm, "ESP My Boat", "ESPMyBoat", false, {
      global = true,
      callback = function(p226)
        v19.ESPMyBoat = p226

        if not p226 then
          if ClearESP then
            ClearESP("MyBoat")
          end
        elseif MyBoatESP then
          MyBoatESP()
        end
      end,
    })

    v515:CreateToggle(seaFarm, "Auto Drive", "AutoSail", false, { global = true, stop = true })

    seaFarm:addButton("Buy New Boat", v540.BuyNewBoat or function() end)

    v515:CreateToggle(seaFarm, "Auto Farm Sea Events", "AutoFarmSeaEvents", false, {
      global = true,
      description = "don't turn off Auto Drive when farming sea events, it's connected",
    })

    v515:CreateToggle(seaFarm, "Auto Repair Boat", "AutoRepairBoat", false, {
      global = true,
      save = true,
    })

    v515:CreateToggle(seaFarm, "Protect Boat (Float in Combat)", "ProtectBoat", true, {
      global = true,
      save = true,
      description = "Floats your boat high in the air when fighting sea events to prevent damage",
    })

    v515:CreateToggle(seaFarm, "Auto Buy New Boat When dies", "AutoBuyNewBoatWhendies", false, {
      global = true,
    })

    v515:CreateToggle(
      seaFarm, "Auto Reset Charater if boat destroyed", "ResetPlayerdestroyboat", true,
      { global = true }
    )

    v515:CreateToggle(seaFarm, "Auto Dodge Terror Shark", "DodgeTerror", true, {
      global = true,
      save = true,
    })

    v515:CreateToggle(seaFarm, "Auto Dodge Seabeast", "DodgefSeabeast", true, {
      global = true,
      save = true,
    })

    v515:CreateToggle(
      seaFarm, "Use M1 DragonStorm for Seabeast/ships", "UseDragonSforSeabeasts", false,
      { global = true }
    )

    v515:CreateSlider(seaFarm, "Manual Speed", "ManualBoatSpeed", 20, 350, 220, {
      global = true,
      save = true,
    })

    v515:CreateToggle(seaFarm, "Manual Increase Boat Speed", "ManualIncreaseBoatSpeed", false, {
      global = true,
      save = true,
    })

    local fishing = addSection6:addMenu("Fishing")

    v515:CreateDropdown(fishing, "Fishing Rods", "SelectedRod", 1, v526.RodsList or {}, {
      global = true,
    })

    v515:CreateDropdown(fishing, "Baits", "SelectedBait", 1, v526.BaitsList or {}, {
      global = true,
    })

    fishing:addButton("Open Fish Index", v540.OpenFishIndex or function() end)

    v515:CreateToggle(fishing, "Auto Fishing", "Auto_Fishing", false, { global = true })
    v515:CreateToggle(fishing, "Auto Catch Chest", "AutoGetChest", false, { global = true })
    v515:CreateToggle(fishing, "Auto Craft Bait", "AutoCraftBait", false, { global = true })

    v515:CreateToggle(fishing, "Auto Get / Complete Angler Quest", "AutoGetAnglerQuest", false, {
      global = true,
      save = true,
    })

    v515:CreateToggle(fishing, "Auto Sell Fish", "AutoSellFish", false, { global = true })
    v515:CreateToggle(fishing, "Auto Use Rod Skill", "AutoUseRodSkill", false, { global = true })

    v515:CreateToggle(
      addSection6:addMenu("FishSlap Minigame"), "Auto Fish Slap", "AutoSlap", false,
      { global = true }
    )

    local playerStats = v514.Player:addSection():addMenu("Player Stats")
    local addLabel = playerStats:addLabel("Player Status", "Scanning for Information...")

    spawn(function()
      while task.wait(0.5) do
        if v540.GetStatsInfo then
          addLabel:RefreshDesc(v540.GetStatsInfo())
        end
      end
    end)

    v515:CreateSlider(playerStats, "Select Points", "PointsSlider", 0, 1000, 10, {
      global = true,
    })

    v515:CreateToggle(playerStats, "Melee", "Melee", false, { global = true })
    v515:CreateToggle(playerStats, "Defense", "Defense", false, { global = true })
    v515:CreateToggle(playerStats, "Sword", "Sword", false, { global = true })
    v515:CreateToggle(playerStats, "Gun", "Gun", false, { global = true })
    v515:CreateToggle(playerStats, "Devil Fruit", "DemonFruit", false, { global = true })

    v515:CreateToggle(playerStats, "Start Adding Stats", "AutoStats", false, {
      global = true,
      callback = function(p227)
        if p227 and v540.AutoStats then
          v540.AutoStats()
        end
      end,
    })

    task.wait(0.02)
    local addSection7 = v514.Player:addSection()
    local espMenu = addSection7:addMenu("ESP Menu")

    for key66, value151 in next, {
      { "Players ESP", "ESPPlayer", "Player", PlayerESP },
      { "Islands ESP", "ESPIsland", "Island", IslandESP },
      { "Fruits ESP", "DevilFruitESP", "Fruit", FruitESP },
      { "Chests ESP", "ESPChest", "Chest", ChestESP },
      { "Berries ESP", "ESP_Berries", "Berry", BerryESP },
      { "Natural Fruits ESP (Pineapple, etc.)", "ESP_RealFruits", "RealFruit", RealFruitESP },
    }, nil do
      local v661 = value151

      v515:CreateToggle(espMenu, v661[1], v661[2], false, {
        callback = function(p228)
          v19[v661[2]] = p228

          if not p228 then
            if ClearESP then
              ClearESP(v661[3])
            end
          elseif v661[4] then
            v661[4]()
          end
        end,
      })
    end

    local pvpMenu = addSection7:addMenu("PVP Menu")

    local function f101()
      return v540.GetPlayerList and v540.GetPlayerList() or { "Nearest" }
    end

    local dropdown2 = v515:CreateDropdown(pvpMenu, "Select Player", "SelectPlayer", 1, f101(), {
      global = true,
    })

    pvpMenu:addButton("Refresh Player List", function()
      if dropdown2 and dropdown2.Refresh then
        dropdown2:Refresh(f101())
      end
    end)

    v515:CreateToggle(pvpMenu, "Cam Lock", "CamLock", false, {
      global = true,
      callback = v540.OnCamLockToggle,
    })

    v515:CreateToggle(pvpMenu, "Spectate Player", "SpectatePlayer", false, {
      global = true,
      callback = v540.OnSpectateToggle,
    })

    v515:CreateToggle(pvpMenu, "Teleport to Player", "TeleporttoPlayer", false, {
      global = true,
      stop = true,
      callback = v540.OnTPPlayerToggle,
    })

    v515:CreateToggle(pvpMenu, "Enable Aimbot ", "EnableAimbot", false, { global = true })

    pvpMenu:addButton("Get Player Quest", v540.GetPlayerHunterQuest or function() end)
    local serverMenu = addSection7:addMenu("Server Menu")
    local addLabel2 = serverMenu:addLabel("Server Status", "Loading...")
    v33._ServerInfo = addLabel2

    serverMenu:addButton("Refresh Server Info", function()
      pcall(function()
        if v540.StatusServer then
          addLabel2:RefreshDesc(v540.StatusServer())
        end
      end)
    end)

    local addLabel3 = serverMenu:addLabel("Player Status", "Loading...")

    serverMenu:addButton("Refresh Player Info", function()
      if v540.PlayerStatus then
        addLabel3:RefreshDesc(v540.PlayerStatus())
      end
    end)

    local addLabel4 = serverMenu:addLabel("Fruit Stock", "Loading fruit stock...")

    serverMenu:addButton("Refresh Fruit Stock", function()
      if v540.GetFruitStock then
        addLabel4:RefreshDesc(v540.GetFruitStock())
      end
    end)

    spawn(function()
      task.wait(0.5)

      pcall(function()
        if v540.StatusServer and addLabel2 then
          addLabel2:RefreshDesc(v540.StatusServer())
        end
      end)
    end)

    local addSection8 = v514.Dragon:addSection()
    local berryFarm = addSection8:addMenu("Berry Farm")

    v515:CreateToggle(berryFarm, "Auto Collect Berries", "AutoBerrySafe", false, {
      global = true,
      stop = true,
    })

    v515:CreateToggle(berryFarm, "Hop If No Berries", "HopIfNoBerries", false, {
      global = true,
      save = true,
    })

    local beltObtainment = addSection8:addMenu("Belt Obtainment")
    beltObtainment:addButton("Teleport to Dojo Trainer", v540.TPDojoTrainer or function() end)

    v515:CreateToggle(beltObtainment, "Auto White Belt", "AutoWhiteBelt", false, {
      global = true,
      stop = true,
    })

    v515:CreateToggle(beltObtainment, "Auto Purple Belt", "AutoPurpleBelt", false, {
      global = true,
      stop = true,
    })

    local addSection9 = v514.Dragon:addSection()
    local prehistoricEvent = addSection9:addMenu("Prehistoric Event")

    v33._FindPrehistoricIsland = v515:CreateToggle(
      prehistoricEvent, "Auto Find Prehistoric Island", "AutoFindPrehistoricIsland", false,
      { global = true, save = true, stop = true }
    )

    v515:CreateToggle(
      prehistoricEvent, "Teleport to Prehistoric Island", "AutoTeleportPrehistoric", false,
      { global = true, save = true, stop = true }
    )

    v515:CreateToggle(
      prehistoricEvent, "Auto Complete Volcanic Event", "AutoVolcanicEvent", false,
      { global = true, stop = true }
    )

    v515:CreateToggle(prehistoricEvent, "Use Skull Guitar for Volcano", "ShootGunVolcano", true, {
      global = true,
      save = true,
      description = "Uses Skull Guitar custom shoot to patch the volcano",
    })

    v515:CreateToggle(prehistoricEvent, "Auto Collect Bones", "AutoCollectBones", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateToggle(prehistoricEvent, "Auto Collect Dragon Eggs", "AutoCollectEgg", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateToggle(prehistoricEvent, "Auto Farm Blaze Ember", "AutoQuestBlaze", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateDropdown(
      prehistoricEvent, "Select Gun", "SelectGunBlaze", 1, { "Skull Guitar", "Bazooka" },
      { global = true }
    )

    v515:CreateToggle(prehistoricEvent, "Use Shoot Gun for tree quest", "ShootGunBlaze", false, {
      global = true,
      save = true,
    })

    prehistoricEvent:addButton(
      "Teleport to Dragon Hunter", v540.TPDragonHunter or function() end
    )

    prehistoricEvent:addButton(
      "Teleport to Dragon Wizard", v540.TPDragonWizard or function() end
    )

    v515:CreateToggle(
      prehistoricEvent, "Auto Upgrade Dragon Talon", "AutoUpgradeDragonTalon", false,
      { callback = v540.ToggleUpgradeDragonTalon }
    )

    prehistoricEvent:addButton("Craft Volcanic Magnet", function()
      v540.CraftPrehistoricItem("Volcanic Magnet")
    end)

    prehistoricEvent:addButton("Craft Dragonheart", function()
      v540.CraftPrehistoricItem("Dragonheart")
    end)

    prehistoricEvent:addButton("Craft Dragonstorm", function()
      v540.CraftPrehistoricItem("Dragonstorm")
    end)

    prehistoricEvent:addButton("Craft Dino Hood", function()
      v540.CraftPrehistoricItem("DinoHood")
    end)

    prehistoricEvent:addButton("Craft T-Rex Skull", function()
      v540.CraftPrehistoricItem("TRexSkull")
    end)

    local dracoRace = addSection9:addMenu("Draco Race")

    v33._AutoTrialDracoToggle = v515:CreateToggle(
      dracoRace, "Teleport to Draco Trial", "AutoTrialDracoTP", false,
      { global = true, stop = true }
    )

    dracoRace:addButton("Change to Draco Race", v540.ChangeDracoRace or function() end)

    v515:CreateToggle(dracoRace, "Auto Draco Race V2 ", "AutoCollectFireFlowers", false, {
      global = true,
      stop = true,
    })

    local addSection10 = v514.Raid:addSection()
    local raidMenu = addSection10:addMenu("Raid Menu")

    v515:CreateDropdown(raidMenu, "Raid Chip", "SelectRaid", 1, v526.Raids_Chip or {}, {
      global = true,
    })

    v515:CreateToggle(raidMenu, "Auto Buy Chip", "AutoBuyChip", false, {
      global = true,
      save = true,
    })

    v33._AutoRaidToggle = v515:CreateToggle(
      raidMenu, "Auto Complete Raid", "AutoRaidFull", false, { global = true, stop = true }
    )

    v515:CreateToggle(raidMenu, "Auto Unstore Below 1m Fruit", "AutoUnstoreBelowFruit", false, {
      global = true,
      save = true,
      description = "this will ignore fruit skins",
    })

    v515:CreateToggle(raidMenu, "Auto Awaken", "AutoAwaken", false, {
      global = true,
      save = true,
    })

    v515:CreateSlider(raidMenu, "Frags Cap", "FragsCap", 1000, 1000000, 1000, { global = true })

    v515:CreateToggle(
      raidMenu, "Auto stop raid when fragments reach cap", "Autostopraid", false,
      { global = true, save = true }
    )

    local dungeonMenu = addSection10:addMenu("Dungeon Menu")

    v515:CreateToggle(dungeonMenu, "Auto Unlock Difficulties", "AutoUnlockDifficulties", false, {
      global = true,
      save = true,
      description = "Automatically unlocks Hard and Challenge difficulties using Simulation Data",
    })

    v515:CreateToggle(dungeonMenu, "Auto Complete Dungeon", "AutoDungeonFull", false, {
      global = true,
      stop = true,
    })

    v515:CreateToggle(
      dungeonMenu, "Auto Destroy Shrines and Vents", "AutoDungeonShrine", false,
      { global = true, stop = true }
    )

    v515:CreateDropdown(
      dungeonMenu, "Select Cards", "CardsSelection", 1, v526.DungeonCards or {},
      { global = true }, true
    )

    v515:CreateToggle(dungeonMenu, "Auto Select Cards", "AutoCardsDungeon", false, {
      global = true,
    })

    dungeonMenu:addButton(
      "Unlock Next Difficulty", v540.UnlockDungeonDifficulty or function() end
    )

    dungeonMenu:addButton("Teleport to Dungeon Map", v540.TPDungeonHub or function() end)
    dungeonMenu:addButton("Return to Previous Sea", v540.TPDungeonBack or function() end)

    v515:CreateToggle(
      addSection10:addMenu("Law Menu"), "Start Law Raid Farm", "AutoLawRaid", false,
      { global = true, stop = true, save = true }
    )

    task.wait(0.02)
    local addSection11 = v514.Raid:addSection()

    local fruitMenu = addSection11:addMenu("Fruit Menu")
    fruitMenu:addButton("Open Normal Shop", v540.OpenNormalFruitShop or function() end)
    fruitMenu:addButton("Open Advanced Shop", v540.OpenAdvFruitShop or function() end)

    v515:CreateToggle(fruitMenu, "Auto Roll Fruit", "Random_Auto", false, {
      global = true,
      save = true,
    })

    v515:CreateToggle(fruitMenu, "Auto Store Fruit", "AutoStoreFruit", false, {
      global = true,
      save = true,
    })

    local addLabel5 = fruitMenu:addLabel("Fruit Spawn Status", "Scanning for fruit...")

    spawn(function()
      while task.wait(1.5) do
        if v540.GetFruitSpawnStatus then
          addLabel5:RefreshDesc(v540.GetFruitSpawnStatus())
        end
      end
    end)

    v515:CreateToggle(fruitMenu, "Teleport to Fruit", "Tweenfruit", false, {
      global = true,
      save = true,
      stop = true,
    })

    v515:CreateToggle(fruitMenu, "Hop If No Fruit In Server", "HopIfNoFruit", false, {
      global = true,
      save = true,
    })

    v515:CreateToggle(fruitMenu, "Fruit Notification", "FruitCheck", false, {
      global = true,
      save = true,
    })

    fruitMenu:addButton(
      "Teleport To Advanced Fruit Dealer", v540.TPAdvFruitDealer or function() end
    )

    local trinketsRefiner = addSection11:addMenu("Trinkets & Refiner")
    trinketsRefiner:addButton("Buy Trinket", v540.BuyTrinket or function() end)

    v515:CreateToggle(trinketsRefiner, "Auto Buy Trinkets", "AutoBuyTrinkets", false, {
      global = true,
      save = true,
      description = "Automatically buys trinkets when fragments/currency available",
    })

    trinketsRefiner:addButton("Fuse / Merge 3 Trinkets", v540.FuseTrinkets or function() end)

    v515:CreateToggle(trinketsRefiner, "Auto Fuse / Merge Trinkets", "AutoFuseTrinkets", false, {
      global = true,
      save = true,
      description = "Automatically merges 3 matching trinkets to upgrade grade",
    })

    trinketsRefiner:addButton("Reforge / Refine Trinket", v540.RefineTrinket or function() end)

    v515:CreateToggle(trinketsRefiner, "Auto Refine Trinket", "AutoRefineTrinkets", false, {
      global = true,
      save = true,
      description = "Automatically rerolls/refines trinket stats",
    })

    trinketsRefiner:addButton(
      "Open Trinket Merge GUI", v540.OpenTrinketMergeGUI or function() end
    )

    trinketsRefiner:addButton(
      "Open Trinket Refiner GUI", v540.OpenTrinketRefineGUI or function() end
    )

    trinketsRefiner:addButton(
      "Open Trinket Scrap / Trash GUI", v540.OpenTrinketScrapGUI or function() end
    )

    v515:CreateToggle(trinketsRefiner, "Auto Scrap Junk Trinkets", "AutoScrapTrinkets", false, {
      global = true,
      save = true,
      description = "Automatically scraps surplus trinkets for simulation data",
    })

    local addSection12 = v514.Trial:addSection()
    local trials = addSection12:addMenu("Trials")

    if v540.InitTempleOfTime then
      v540.InitTempleOfTime()
    end

    trials:addButton("Go to Race Door", v540.TPRaceDoor or function() end)

    local v662 = {
      "Last Resort", "Agility", "Water Body", "Heavenly Blood", "Heightened Senses",
      "Energy Core", "Primordial Reign",
    }

    local function f102()
      local v663 = {}

      for index75, value152 in ipairs(players:GetPlayers()) do
        if value152 ~= localPlayer and value152:FindFirstChild("Data")
          and value152.Data:FindFirstChild("Race") then
          v663[value152.Name] = value152.Data.Race.Value
        end
      end

      return v663
    end

    local function f103()
      local count9 = 0

      local templeOfTime = map and map:FindFirstChild("Temple of Time")
        or v4:FindFirstChild("Map") and v4.Map:FindFirstChild("Temple of Time")

      if not templeOfTime then
        if v540 and v540.InitTempleOfTime then
          v540.InitTempleOfTime()
        end

        templeOfTime = map and map:FindFirstChild("Temple of Time")
          or v4:FindFirstChild("Map") and v4.Map:FindFirstChild("Temple of Time")
      end

      if not templeOfTime then
        return false
      else
        local getChildren14 = v4.Characters:GetChildren()

        for key67, value153 in pairs(f102()) do
          local findFirstChild7 = templeOfTime:FindFirstChild(value153 .. "Corridor")

          if findFirstChild7 then
            local union = findFirstChild7:FindFirstChild("Door")
              and findFirstChild7.Door:FindFirstChild("Door")
              and findFirstChild7.Door.Door:FindFirstChild("RightDoor")
              and (findFirstChild7.Door.Door.RightDoor:FindFirstChild("Union")
                or findFirstChild7.Door.Door.RightDoor:FindFirstChildWhichIsA("BasePart"))

            if not union and findFirstChild7:FindFirstChild("Door") then
              union = findFirstChild7.Door:FindFirstChildWhichIsA("BasePart", true)
            end

            if union then
              for index76, value154 in ipairs(getChildren14) do
                if value154.Name == key67 then
                  local humanoidRootPart41 = value154:FindFirstChild("HumanoidRootPart")
                  local v664 = false

                  if humanoidRootPart41 then
                    for index77, value155 in ipairs(v662) do
                      if humanoidRootPart41:FindFirstChild(value155)
                        or value154:FindFirstChild(value155) then
                        v664 = true
                        break
                      end
                    end
                  end

                  if v664 and (humanoidRootPart41.Position - union.Position).Magnitude <= 50 then
                    count9 = count9 + 1
                  end

                  break
                end
              end
            end
          end
        end

        return count9 >= 2
      end
    end

    v515:CreateToggle(trials, "Auto (Activate) Race", "AutoActiveRacenear", false, {
      global = true,
      description = "instantly activates the race the moment 2+ accounts are ready there",
    })

    spawn(function()
      local v665 = 0

      while task.wait() do
        pcall(function()
          if v19.AutoActiveRacenear and tick() - v665 > 1 and f103() then
            v665 = tick()
            v5.Remotes.CommE:FireServer("ActivateAbility")
          end
        end)
      end
    end)

    v515:CreateToggle(trials, "Auto Complete Trials", "AutoFinishTrial", false, {
      global = true,
      stop = true,
    })

    v515:CreateToggle(trials, "Kill Players after Trial", "AutoKillPlayerinTrial", false, {
      global = true,
      stop = true,
    })

    trials:addButton("Reset Character", v540.ResetCharHead or function() end)

    v515:CreateToggle(trials, "Auto Choose Gear", "AutoChooseGear", false, {
      global = true,
      stop = true,
      description = "Automatically selects and places your gear in the Ancient Clock upon winning the trial",
    })

    v515:CreateDropdown(
      trials, "Train Method", "TrainMethod", "Bones", v526.TrainMethods or { "Bones", "Cakes" },
      { global = true }
    )

    v515:CreateToggle(trials, "Start Auto Train", "AutoTrainGear", false, {
      global = true,
      stop = true,
    })

    v515:CreateToggle(trials, "Teleport To Blue Gear", "TweenMGear", false, { global = true })

    local area = addSection12:addMenu("Area")
    area:addButton("Teleport to Top of Great Tree", function() v540.TPTrialArea("GreatTree") end)
    area:addButton("Teleport to Temple of Time", function() v540.TPTrialArea("TempleOfTime") end)
    area:addButton("Teleport to Ancient One", function() v540.TPTrialArea("AncientOne") end)
    area:addButton("Teleport to Lever Pull", function() v540.TPTrialArea("LeverPull") end)
    area:addButton("Teleport to Safe Zone", function() v540.TPTrialArea("SafeZone") end)
    area:addButton("Teleport back to Pvp Zone", function() v540.TPTrialArea("PvpZone") end)
    area:addButton("Teleport to Clock", function() v540.TPTrialArea("Clock") end)

    local addSection13 = v514.Trial:addSection()
    local miscTrial = addSection13:addMenu("Misc Trial")

    v515:CreateToggle(miscTrial, "Auto Upgrade Gear", "BuyGear", false, { global = true })

    v515:CreateToggle(miscTrial, "Auto Activate V3", "AutoAgility", false, {
      global = true,
      save = true,
    })

    v515:CreateToggle(miscTrial, "Auto Activate V4", "AutoActiveRaceV4", false, {
      global = true,
      save = true,
    })

    v515:CreateToggle(miscTrial, "Auto Look Moon", "AutoLookMoon", false, { global = true })

    local upgrades = addSection13:addMenu("Upgrades")

    v515:CreateToggle(upgrades, "Auto Race Evolve V2", "AutoStartRaceV2", false, {
      global = true,
      stop = true,
    })

    v515:CreateToggle(upgrades, "Auto Race Evolve V3", "AutoStartRaceV3", false, {
      global = true,
      stop = true,
    })

    local raceObtainment = addSection13:addMenu("Race Obtainment")

    v515:CreateToggle(raceObtainment, "Auto Get Ghoul Race [Fully]", "AutoGetGhoulRace", false, {
      global = true,
      stop = true,
    })

    v515:CreateToggle(
      raceObtainment, "Auto Get Cyborg Race [Fully]", "AutoGetCyborgRace", false,
      { global = true, stop = true }
    )

    local addSection14 = v514.Travel:addSection()

    local worldTravel = addSection14:addMenu("World Travel")
    worldTravel:addButton("Teleport to World 1", function() commF:InvokeServer("TravelMain") end)

    worldTravel:addButton("Teleport to World 2", function()
      commF:InvokeServer("TravelDressrosa")
    end)

    worldTravel:addButton("Teleport to World 3", function() commF:InvokeServer("TravelZou") end)

    local islandTravel = addSection14:addMenu("Island Travel")
    v33._ActiveIslands = v526.ActiveIslands or {}

    v515:CreateDropdown(
      islandTravel, "Select Island", "TeleportIslandSelect", "walang kayo sorry",
      v526.IslandsList or {}, { global = true }
    )

    v33._TravelToggle = v515:CreateToggle(
      islandTravel, "Start Traveling", "TeleportToIsland", false, { global = true, stop = true }
    )

    local npcTravel = addSection14:addMenu("NPC Travel")

    v515:CreateDropdown(npcTravel, "Select Npc", "NpcTween", 1, v526.NPCList or {}, {
      global = true,
    })

    v515:CreateToggle(npcTravel, "Start Traveling", "TPtoNPC", false, {
      global = true,
      stop = true,
    })

    local addSection15 = v514.Travel:addSection()
    local serverTravel = addSection15:addMenu("Server Travel")

    v515:CreateTextbox(serverTravel, "JobID [" .. game.PlaceId .. "]", "JobID", {
      save = false,
      callback = v540.TeleportJobID,
    })

    v515:CreateTextbox(
      serverTravel, "PersianJJS Premium [" .. game.PlaceId .. "]", "QuantumPremium",
      { save = false, callback = v540.TeleportQuantumPremium }
    )

    serverTravel:addButton("Copy Current Job ID", function()
      setclipboard(tostring(game.JobId))
    end)

    local miscTravel = addSection15:addMenu("Misc Travel")
    miscTravel:addButton("Rejoin Server", v540.RejoinServer or function() end)
    miscTravel:addButton("Server Hop, Random Server", v540.ServerHop or function() end)

    local quantumJoiner = addSection15:addMenu("PersianJJS Joiner")
    quantumJoiner:addButton("Join Full Moon Server", function() v540.JoinAPI("FullMoon") end)

    quantumJoiner:addButton("Join Near Full Moon Server", function()
      v540.JoinAPI("NearFullMoon")
    end)

    quantumJoiner:addButton("Join Mirage Island Server", function() v540.JoinAPI("mirage") end)
    quantumJoiner:addButton("Join Elite Hunter Server", function() v540.JoinAPI("elites") end)
    quantumJoiner:addButton("Join Kitsune Island Server", function() v540.JoinAPI("kitsune") end)

    quantumJoiner:addButton("Join Prehistoric Island Server", function()
      v540.JoinAPI("prehistoric")
    end)

    quantumJoiner:addButton("Join Factory Raid Server", function() v540.JoinAPI("factory") end)
    quantumJoiner:addButton("Join 4 Hours Server", function() v540.JoinAPI("fourhours") end)
    quantumJoiner:addButton("Join Castle Raid Server", function() v540.JoinAPI("pirate") end)

    v515:CreateDropdown(
      quantumJoiner, "Select Legendary Sword", "SelectLegendarySword", 1,
      v526.LegendarySwordNames or { "Shizu", "Oroshi", "Saishi" }, { global = true }
    )

    quantumJoiner:addButton("Join Legendary Sword Server", function()
      v540.JoinAPI("legendarysword")
    end)

    quantumJoiner:addButton("Join Fruit Server", function() v540.JoinAPI("fruit") end)

    v515:CreateDropdown(
      quantumJoiner, "Select Boss", "SelectBosstoHop", 1, v526.BossHopNames or {},
      { global = true }
    )

    quantumJoiner:addButton("Join Raid Boss Server", v540.JoinRaidBossServer or function() end)
    local addSection16 = v514.Shop:addSection()
    local selectionShop = addSection16:addMenu("Selection Shop")

    v515:CreateDropdown(selectionShop, "Select Melee", "SelectMelee", 1, v526.MeleeNames or {}, {
      global = true,
    })

    v515:CreateToggle(selectionShop, "Auto Buy Melee", "AutoBuyMelee", false, {
      global = true,
      stop = true,
    })

    v515:CreateDropdown(
      selectionShop, "Abilities", "BuyAbility", "Geppo", v526.AbilityNames or {},
      { global = true }
    )

    selectionShop:addButton("Buy Ability", function()
      if v19.BuyAbility and v540.BuyItem then
        v540.BuyItem(v19.BuyAbility, "Ability")
      end
    end)

    v515:CreateDropdown(
      selectionShop, "Gun list", "GunSelect", "Slingshot", v526.GunNames or {},
      { global = true }
    )

    selectionShop:addButton("Buy Gun", function()
      if v19.GunSelect and v540.BuyItem then
        v540.BuyItem(v19.GunSelect, "Gun")
      end
    end)

    v515:CreateDropdown(
      selectionShop, "Accessories", "BuyAccessories", 1, v526.AccessoryNames or {},
      { global = true }
    )

    selectionShop:addButton("Buy Accessory", function()
      if v19.BuyAccessories and v540.BuyItem then
        v540.BuyItem(v19.BuyAccessories, "Accessory")
      end
    end)

    local itemShop = addSection16:addMenu("Item Shop")

    v515:CreateToggle(itemShop, "Buy Haki Color", "AutoBuyEnchancementColor", false, {
      global = true,
      save = true,
    })

    v515:CreateToggle(itemShop, "Buy Legendary Sword", "BuyLegendSword", false, {
      global = true,
      save = true,
    })

    v515:CreateToggle(itemShop, "Buy True Triple Katana", "BuyTTK", false, {
      global = true,
      save = true,
    })

    local addSection17 = v514.Shop:addSection()
    local normalFruitDealer = addSection17:addMenu("Normal Fruit Dealer")

    v515:CreateDropdown(
      normalFruitDealer, "Select Fruit to Buy", "SelectFruitDealerFruit", "Buddha-Buddha",
      v526.DealerFruitList or {}, { global = true, save = true }
    )

    v515:CreateToggle(
      normalFruitDealer, "Auto Buy Fruit (Normal Dealer)", "AutoBuyFruitDealer", false,
      { global = true, save = true }
    )

    normalFruitDealer:addButton("Buy Selected Fruit", v540.BuySelectedFruit or function() end)

    local raceShop = addSection17:addMenu("Race Shop")
    raceShop:addButton("Cyborg Race", v540.BuyCyborgRace or function() end)
    raceShop:addButton("Ghoul Race", v540.BuyGhoulRace or function() end)

    local fragmentShop = addSection17:addMenu("Fragment Shop")

    fragmentShop:addButton("Reroll Race", function()
      if v540.BuyItem then
        v540.BuyItem("Race Rerol", "Frags")
      end
    end)

    fragmentShop:addButton("Reset Player Stats", function()
      if v540.BuyItem then
        v540.BuyItem("Reset Stats", "Frags")
      end
    end)

    local scrollCraftingTrade = addSection17:addMenu("Scroll Crafting & Trade")

    v515:CreateDropdown(
      scrollCraftingTrade, "Select Scroll", "SelectScrollType", "Common Scroll",
      { "Common Scroll", "Rare Scroll", "Legendary Scroll", "Mythical Scroll" },
      { global = true, save = true }
    )

    v515:CreateSlider(scrollCraftingTrade, "Craft Amount", "ScrollCraftAmount", 1, 10, 1, {
      global = true,
    })

    scrollCraftingTrade:addButton("Craft Selected Scroll", v540.CraftScroll or function() end)

    v515:CreateToggle(scrollCraftingTrade, "Auto Craft Selected Scroll", "AutoCraftScrolls", false, {
      global = true,
      save = true,
      description = "Automatically crafts scrolls when you have sufficient materials",
    })

    local addSection18 = v514.Misc:addSection()

    local teamSelection = addSection18:addMenu("Team Selection")

    teamSelection:addButton("Join Marines Team", function()
      commF:InvokeServer("SetTeam", "Marines")
    end)

    teamSelection:addButton("Join Pirates Team", function()
      commF:InvokeServer("SetTeam", "Pirates")
    end)

    local menuOpenings = addSection18:addMenu("Menu Openings")
    menuOpenings:addButton("Open Title Names", v540.OpenTitleNames or function() end)
    menuOpenings:addButton("Open Awakenings", v540.OpenAwakenings or function() end)

    local playersClients = v514.Misc:addSection():addMenu("Players Clients")

    v515:CreateToggle(
      playersClients, "Remove Observation Effect", "RemoveObservationEffect", false,
      { global = true, save = true }
    )

    v515:CreateSlider(playersClients, "Walk Speed", "WalkSpeed", 50, 500, 50, {
      callback = v540.SetWalkSpeed,
    })

    v515:CreateSlider(playersClients, "Jump Power", "JumpPower", 50, 500, 50, {
      callback = v540.SetJumpPower,
    })

    v515:CreateToggle(playersClients, "X-ray Vision", "XrayVision", false, {
      callback = v540.ToggleXray,
    })

    v515:CreateToggle(playersClients, "Infinite Zoom", "InfiniteZoom", false, {
      callback = v540.ToggleInfiniteZoom,
    })

    v515:CreateToggle(playersClients, "White Screen", "White_Screen", false, {
      callback = v540.ToggleWhiteScreen,
    })

    v515:CreateToggle(playersClients, "Black Screen", "BlackScreen", false, {
      callback = v540.ToggleBlackScreen,
    })

    playersClients:addButton("Redeem all Codes", v540.RedeemAllCodes or function() end)

    v515:CreateToggle(playersClients, "Remove Fog", "NoFog", false, {
      global = true,
      save = true,
    })

    playersClients:addButton("Force FPS BOOST", v540.ForceFPSBoost or function() end)
    playersClients:addButton("Developer Console", v540.OpenDevConsole or function() end)
    playersClients:addButton("Clean Memory / Free RAM (GC)", v540.CleanMemory or function() end)

    v515:CreateToggle(playersClients, "Auto Memory Cleaner (60s)", "AutoCleanMemory", true, {
      global = true,
      save = true,
    })

    v515:CreateToggle(playersClients, "Auto Turn On Fast Mode", "AutoFastMode", false, {
      global = true,
      save = true,
      description = "Automatically enables the game's built-in Fast Mode setting to maximize FPS",
      callback = v540.OnFastModeToggle,
    })

    local addSection19 = v514.Web:addSection()
    local generalWebhook = addSection19:addMenu("General Webhook")

    v515:CreateTextbox(generalWebhook, "Main Webhook Url", "Webhook", {
      save = true,
      global = true,
    })

    v515:CreateToggle(generalWebhook, "Enable Send Webhook", "AutoWebhook", false, {
      global = true,
      save = true,
    })

    generalWebhook:addButton("Send Test Webhook", v540.SendTestWebhook or function() end)
    local worldFruitEvents = addSection19:addMenu("World & Fruit Events")

    v515:CreateToggle(
      worldFruitEvents, "Send Webhook Prehistoric", "SendWebhookPrehistoric", false,
      { global = true, save = true }
    )

    v515:CreateToggle(worldFruitEvents, "Send Webhook Kitsune", "SendWebhookKitsune", false, {
      global = true,
      save = true,
    })

    v515:CreateToggle(worldFruitEvents, "Send Webhook Mirage", "SendWebhookMirage", false, {
      global = true,
      save = true,
    })

    v515:CreateToggle(
      worldFruitEvents, "Send Webhook Rolled Fruit", "SendWebhookRolledFruit", false,
      { global = true, save = true }
    )

    v515:CreateToggle(
      worldFruitEvents, "Send Webhook Store Fruit", "SendWebhookStoreFruit", false,
      { global = true, save = true }
    )

    local addSection20 = v514.Web:addSection()
    local dataLogFarmTracker = addSection20:addMenu("Data Log & Farm Tracker")

    v515:CreateToggle(
      dataLogFarmTracker, "Enable Data Log Webhook", "SendWebhookDataLog", false,
      { global = true, save = true }
    )

    v515:CreateTextbox(
      dataLogFarmTracker, "DataLog Webhook URL (Optional)", "DataLogWebhookUrl",
      { save = true, global = true }
    )

    v515:CreateSlider(
      dataLogFarmTracker, "Data Log Interval (Minutes)", "DataLogInterval", 1, 60, 5,
      { global = true, save = true }
    )

    v515:CreateToggle(dataLogFarmTracker, "Send on Level Up", "SendWebhookLevelUp", false, {
      global = true,
      save = true,
    })

    v515:CreateToggle(
      dataLogFarmTracker, "Include Inventory in Data Log", "SendWebhookInventory", true,
      { global = true, save = true }
    )

    v515:CreateToggle(
      dataLogFarmTracker, "Include Farms All Summary", "SendWebhookFarmsAll", true,
      { global = true, save = true }
    )

    dataLogFarmTracker:addButton("Send Data Log Now", v540.SendDataLogNow or function() end)
    local webhookPingSettings = addSection20:addMenu("Webhook Ping & Settings")

    v515:CreateTextbox(webhookPingSettings, "Discord User ID (For Ping)", "WebhookPingId", {
      save = true,
      global = true,
    })

    v515:CreateToggle(
      webhookPingSettings, "Ping on Mirage / Kitsune", "WebhookPingOnEvents", false,
      { global = true, save = true }
    )

    v515:CreateToggle(
      webhookPingSettings, "Ping on Mythical Fruit", "WebhookPingOnMythical", false,
      { global = true, save = true }
    )
  end

  function v33.LoadLoops()
    v33.Loops = v33.Loops or {}
    local v666 = {}

    local function f104(p229, p230, p231, p232)
      if not p229 or type(p231) ~= "function" then
        return
      end

      if v666[p229] then
        v666[p229].Active = false

        if v666[p229].Thread then
          task.cancel(v666[p229].Thread)
          v666[p229].Thread = nil
        end
      end

      local v667 = {
        Name = p229,
        Interval = p230 or 0,
        Func = p231,
        NoCheck = p232 or false,
        Running = false,
        Active = true,
        Stop = function()
          if v19 then
            v19[p229] = false
          end

          if v33.Loops[p229] then
            v33.Loops[p229].Running = false
          end
        end,
      }

      v33.Loops[p229] = v667
      v666[p229] = v667

      v667.Thread = spawn(function()
        local v668 = p230 and p230 > 0 and p230 or 0.03

        while v667.Active do
          if v667.NoCheck or v19 and v19[p229] then
            v667.Running = true
            pcall(p231)
            v667.Running = false
            task.wait(v668)
          else
            task.wait(0.5)
          end
        end
      end)
    end

    f104("ESPPlayer", 0.5, PlayerESP)
    f104("ESPIsland", 2, IslandESP)
    f104("DevilFruitESP", 1, FruitESP)
    f104("ESPChest", 1.5, ChestESP)
    f104("ESP_Berries", 1.5, BerryESP)
    f104("ESP_RealFruits", 1.5, RealFruitESP)
    f104("ESPMyBoat", 1.5, MyBoatESP)
    f104("ESPHalloween", 1.5, HalloweenESP)
    f104("ESP_CursedSnowman", 1.5, HalloweenCursedSnowmanESP)
    f104("ESP_Pumpkins", 1.5, HalloweenPumpkinsESP)
    f104("ESP_HalloweenBossesPortal", 1.5, HalloweenBossPortalESP)

    f104("AutoFastMode", 3, function()
      if not v36.FastMode then
        v36.SetFastMode(true)
      end
    end)

    local v669 = nil

    f104("QuantumAttack", 0.5, function()
      if v19.QuantumAttack then
        if not v669 then
          v669 = hookfunction(task.delay, function(p233, p234, ...)
            if p233 > 0.1 then
              return v669(0, p234, ...)
            end

            return v669(p233, p234, ...)
          end)

          require(v5.Util.CameraShaker):Stop()
        end
      elseif v669 then
        hookfunction(task.delay, v669)
        v669 = nil
      end
    end, true)

    tick()
    tick()
    tick()
    tick()
    tick()

    local v670 = false
    local value156 = level and level.Value or 0

    f104("AutoDataLogWebhook", 5, function()
      if level and level.Value then
        if level.Value > value156 then
          local v671 = level.Value - value156
          value156 = level.Value

          if v19.SendWebhookLevelUp and (v19.AutoWebhook or v19.SendWebhookDataLog) then
            v20:SendDataLog("Level Up Detected!", "**New Level Reached:** " .. f7(level.Value) .. " *(+" .. v671
              .. ")*")
          end
        elseif level.Value < value156 then
          value156 = level.Value
        end
      end

      if v19.SendWebhookDataLog
        and (v19.AutoWebhook or v19.DataLogWebhookUrl and v19.DataLogWebhookUrl ~= "") then
        local v672 = tonumber(v19.DataLogInterval)
        local v673 = math.max(60, (v672 or 5) * 60)

        if tick() - v17.LastDataLogTick >= v673 then
          v20:SendDataLog("PersianJJS - Periodic Farm Data Log")
        end
      end
    end, true)

    f104("AutoMemoryCleaner", 60, function()
      if v19.AutoCleanMemory ~= false then
        v36.CleanMemory()
      end
    end, true)

    f104("AutoDebrisLagCleaner", 15, function()
      if v19.AutoClearDebris ~= false then
        v36.ClearDebris()
      end

      if v19.AutoAggressiveGC ~= false then
        v36.CleanMemory()
      end
    end, true)

    f104("RemoveObservationEffect", 0.2, function()
      if not v19.RemoveObservationEffect then
        return
      end

      pcall(function()
        if localPlayer:GetAttribute("KenActive") then
          local v674, v675 = v8:GetChildren()

          for key68, value157 in next, v674, v675 do
            if value157:IsA("BlurEffect") and value157.Name == "Blur" then
              value157.Enabled = false
            elseif value157:IsA("ColorCorrectionEffect")
              and value157.Name == "ColorCorrection" then
              value157.Enabled = false
            end
          end

          local currentCamera2 = workspace.CurrentCamera

          if currentCamera2 then
            local v676, v677 = currentCamera2:GetChildren()

            for key69, value158 in next, v676, v677 do
              if value158:IsA("BasePart") and value158.Name:lower():find("ken") then
                value158.Transparency = 1
              end
            end
          end
        end
      end)
    end, true)

    f104("AutoWebhook", 1, function()
      if v19.SendWebhookPrehistoric or v19.SendWebhookKitsune or v19.SendWebhookMirage then
        for key70, value159 in next, {
          ["Prehistoric Island"] = v19.SendWebhookPrehistoric,
          ["Kitsune Island"] = v19.SendWebhookKitsune,
          ["Mirage Island"] = v19.SendWebhookMirage,
        }, nil do
          if value159 then
            local findFirstChild8 = worldOrigin.Locations:FindFirstChild(key70)

            if findFirstChild8 and not v23[key70] then
              v23[key70] = true

              PostWebhook(
                v19.Webhook,
                WeeboLogs(key70, { Position = findFirstChild8:GetPivot().Position })
              )
            elseif not findFirstChild8 then
              v23[key70] = false
            end
          end
        end
      end

      if not v670 then
        v670 = true

        commE.OnClientEvent:Connect(function(p235, p236, p237)
          if p235 == "ItemChanged" and p237 == "stored" and p236 and p236.Name then
            if v19.SendWebhookStoreFruit then
              local v678 = {}

              for key71, value160 in pairs((commF:InvokeServer("getInventory"))) do
                if value160.Type == "Blox Fruit" then
                  table.insert(v678, value160.Name)
                end
              end

              PostWebhook(v19.Webhook, WeeboLogs("Stored Fruit", {
                Extra = "**Fruit:** " .. p236.Name,
                Field2 = {
                  name = "Inventory",
                  value = #v678 > 0 and table.concat(v678, ", ") or "Empty",
                },
              }))
            end
          end
        end)

        replicatedStorage.Modules.Net["RE/SpinGacha"].OnClientEvent:Connect(function(p238)
          if p238 and p238.Winners and p238.Winners[1] then
            if v19.SendWebhookRolledFruit then
              local v679 = p238.Winners[1]

              if v679.ItemType == "Fruit" and v679.DisplayName then
                PostWebhook(v19.Webhook, WeeboLogs("Rolled Fruit", {
                  Extra = "**Fruit:** " .. v679.DisplayName,
                }))
              end
            end
          end
        end)
      end
    end)

    local v680 = 0

    f104("AutoServerRefresh", 3, function()
      if tick() - v680 < 3 then
        return
      end

      v680 = tick()

      if v33._ServerInfo and type(v33._ServerInfo.RefreshDesc) == "function"
        and type(v33._StatusServer) == "function" then
        pcall(function()
          local v681 = v33._StatusServer()

          if v681 then
            v33._ServerInfo:RefreshDesc(v681)
          end
        end)
      end
    end, true)

    f104("TradeAzureEmber", 0.5, function()
      if utilities:CheckInventory("Material", "Azure Ember") >= v19.SetAzureEmber then
        net:FindFirstChild("RF/KitsuneStatuePray"):InvokeServer()
        commF:InvokeServer("KitsuneStatuePray")
      end
    end)

    f104("AutoGetAnglerQuest", 2, function()
      local rfJobsRemoteFunction = net:FindFirstChild("RF/JobsRemoteFunction")

      if rfJobsRemoteFunction then
        pcall(function()
          rfJobsRemoteFunction:InvokeServer("FishingNPC", "Angler", "CheckQuest")

          local invokeServer3 = rfJobsRemoteFunction:InvokeServer(
            "FishingNPC", "Angler", "Speak"
          )

          if invokeServer3 and (invokeServer3.canAccept or not invokeServer3.IsInQuest) then
            rfJobsRemoteFunction:InvokeServer("FishingNPC", "Angler", "AskQuest")
          end
        end)
      end
    end)

    f104("AutoUseRodSkill", 0.5, function()
      net:WaitForChild("RF/JobToolAbilities"):InvokeServer("Z", true)
    end)

    f104("FruitCheck", 1, function()
      local v682, v683 = v4:GetChildren()

      for key72, value161 in next, v682, v683 do
        if value161:IsA("Model") and string.find(value161.Name, "Fruit")
          and not string.find(value161.Name, "Fruit1") then
          local name14 = value161.Name

          if name14 == "Fruit" then
            name14 = "Spawned Unknown Fruit"
          end

          v33:SendNotify("Blox Fruit Spawned", "" .. name14 .. " has spawned in the map!", 15)
        end
      end
    end)

    f104("AutoAwaken", 0.5, function()
      commF:InvokeServer("Awakener", "Check")
      commF:InvokeServer("Awakener", "Awaken")
    end)

    local v684 = 0

    f104("AutoBuyFruitDealer", 5, function()
      if not v19.AutoBuyFruitDealer or not v19.SelectFruitDealerFruit then
        return
      elseif tick() - v684 < 10 then
        return
      else
        local selectFruitDealerFruit2 = v19.SelectFruitDealerFruit

        if not selectFruitDealerFruit2 or selectFruitDealerFruit2 == "" then
          return
        else
          local v685, v686 = pcall(function() return commF:InvokeServer("GetFruits") end)

          if v685 and typeof(v686) == "table" then
            for key73, value162 in next, v686, nil do
              local v687 = value162

              if v687
                and (v687.Name == selectFruitDealerFruit2
                  or v687.Name:match("^(.-)%-") == selectFruitDealerFruit2:match("^(.-)%-")) then
                if v687.OnSale == true then
                  local value163 = beli and beli.Value or 0
                  local v688 = tonumber(v687.Price) or 0

                  if value163 >= v688 then
                    v684 = tick()

                    if pcall(function()
                      return commF:InvokeServer("PurchaseRawFruit", v687.Name, false)
                    end) then
                      v33:SendNotify(
                        "Fruit Dealer",
                        "Auto-bought " .. v687.Name .. " for $" .. f7(v688) .. "!", 6
                      )

                      if v19.SendWebhookStoreFruit or v19.AutoWebhook then
                        local dataLogWebhookUrl2 = v19.DataLogWebhookUrl
                            and v19.DataLogWebhookUrl ~= "" and v19.DataLogWebhookUrl
                          or v19.Webhook

                        if dataLogWebhookUrl2 and dataLogWebhookUrl2 ~= "" then
                          PostWebhook(dataLogWebhookUrl2, WeeboLogs("Fruit Dealer Purchase", {
                            Extra = "**Auto Purchased Fruit:** " .. v687.Name .. " ($"
                              .. f7(v688) .. ")",
                            Field2 = {
                              name = "Beli Remaining",
                              value = "$" .. f7((beli and beli.Value or 0) - v688),
                            },
                          }))
                        end
                      end
                    end
                  end
                end

                break
              end
            end
          end

          return
        end
      end
    end, true)

    local v689 = 0

    f104("AutoCraftScrolls", 5, function()
      if not v19.AutoCraftScrolls then
        return
      end

      if tick() - v689 < 5 then
        return
      end

      v689 = tick()
      v30060 = tonumber(v19.ScrollCraftAmount)
    end, true)

    f104("AutoActivateObservationHaki", 0.5, function()
      remotes.CommE:FireServer("Ken", true)
    end)

    f104("AutoSellFish", 0.5, function()
      net:WaitForChild("RF/JobsRemoteFunction"):InvokeServer("FishingNPC", "SellFish")
    end)

    f104("AutoAgility", 0.5, function() v5.Remotes.CommE:FireServer("ActivateAbility") end)

    f104("AutoActiveRaceV4", 0.5, function()
      if localPlayer.Character and localPlayer.Character:FindFirstChild("RaceEnergy")
        and localPlayer.Character:FindFirstChild("RaceTransformed") then
        if localPlayer.Character.RaceEnergy.Value >= 1
          and not localPlayer.Character.RaceTransformed.Value then
          localPlayer.Backpack.Awakening.RemoteFunction:InvokeServer({ [1] = true })
        end
      end
    end)

    f104("AutoLookMoon", 0.2, function()
      v4.CurrentCamera.CFrame = CFrame.lookAt(v4.CurrentCamera.CFrame.p, v4.CurrentCamera.CFrame.p
        + v8:GetMoonDirection() * 100)
    end)

    f104("ManualIncreaseBoatSpeed", 0.2, function()
      if localPlayer.Character and localPlayer.Character:FindFirstChild("Humanoid")
        and localPlayer.Character.Humanoid.Sit then
        local seatPart = localPlayer.Character.Humanoid.SeatPart

        if seatPart and seatPart:IsA("VehicleSeat") then
          seatPart.MaxSpeed = tonumber(v19.ManualBoatSpeed) or 150
          seatPart.Torque = 0.2
          seatPart.TurnSpeed = 5
        else
          local v690, v691 = boats:GetChildren()

          for key74, value164 in next, v690, v691 do
            local vehicleSeat2 = value164:FindFirstChildWhichIsA("VehicleSeat")

            local vehicleSeat3 = vehicleSeat2
            vehicleSeat3 = vehicleSeat2 or value164:FindFirstChild("VehicleSeat")

            if vehicleSeat3 then
              vehicleSeat3.MaxSpeed = tonumber(v19.ManualBoatSpeed) or 150
              vehicleSeat3.Torque = 0.2
              vehicleSeat3.TurnSpeed = 5
            end
          end
        end
      end
    end)

    f104("BuyGear", 0.5, function() commF:InvokeServer("UpgradeRace", "Buy") end)

    f104("AutoBuyEnchancementColor", 0.5, function()
      commF:InvokeServer("ColorsDealer", "1")
      commF:InvokeServer("ColorsDealer", "2")
    end)

    f104("BuyTTK", 0.5, function() commF:InvokeServer("MysteriousMan", "2") end)

    f104("BuyLegendSword", 0.5, function()
      commF:InvokeServer("LegendarySwordDealer", "1")
      commF:InvokeServer("LegendarySwordDealer", "2")
    end)

    f104("Random_Auto", 2, function()
      local gachaNetworkRF2 = v29:RemoteFunction("GachaNetworkRF")

      local invokeServer4 = gachaNetworkRF2:InvokeServer({
        Context = "Check",
        BoxName = "ZiolesGacha",
      })

      if invokeServer4 and invokeServer4.RequirementsMet then
        gachaNetworkRF2:InvokeServer({ Context = "Purchase", BoxName = "ZiolesGacha" })

        if v33 and v33.SendNotify then
          v33:SendNotify("Random Fruit", "Successfully purchased!", 5)
        end

        task.wait(0.5)
        pcall(function() require(v5.Controllers.UI.Spinner).Close() end)
      end
    end)

    local v692 = {}

    f104("AutoStoreFruit", 1, function()
      local characters2 = v4.Characters

      for index78, value165 in ipairs({
        localPlayer.Backpack, localPlayer.Character,
        characters2:FindFirstChild(localPlayer.Name),
      }) do
        if value165 then
          for index79, value166 in ipairs(value165:GetChildren()) do
            if value166:IsA("Tool") and string.find(value166.Name, "Fruit") then
              local originalName = value166:GetAttribute("OriginalName")

              local match7 = originalName
              match7 = originalName or value166.Name:match("^(.-)%-") or value166.Name

              if tick() - (v692[match7] or 0) > 45 then
                local invokeServer5 = commF:InvokeServer("StoreFruit", match7, value166)
                task.wait(0.3)

                if not value166:IsDescendantOf(game) or value166.Parent == nil
                  or invokeServer5 == true then
                  v692[match7] = nil

                  if v19.SendWebhookStoreFruit then
                    local webhook = v19.Webhook

                    if webhook and webhook ~= "" then
                      local v693 = {}

                      pcall(function()
                        local invokeServer6 = v29:RemoteFunction("GetAllItemValues"):InvokeServer()

                        if invokeServer6 and typeof(invokeServer6) == "table" then
                          for key75, value167 in next, invokeServer6, nil do
                            local v694 = value167

                            if v694.Key == "IsOwned" and v694.Value == true then
                              local v695, v696 = pcall(function()
                                return v30.match(v694.ItemId)
                              end)

                              if v695 and v696 and v696.isOk and v696:isOk() then
                                local unwrap3 = v696:unwrap()

                                if unwrap3 and unwrap3.Index and unwrap3.Index.DebugLabel then
                                  local v697 = tostring(unwrap3.Index.DebugLabel)

                                  if v697:find("PhysicalMoveset") or v697:find("Fruit") then
                                    local s3 = v697:match("^(.-)%s*%[") or v697
                                    local match8 = s3:match("^(.-)%-") or s3
                                    table.insert(v693, match8)
                                  end
                                end
                              end
                            end
                          end
                        end
                      end)

                      PostWebhook(webhook, WeeboLogs("Stored Fruit", {
                        Extra = "**Stored Fruit:** " .. match7,
                        Field2 = {
                          name = "Storage Count",
                          value = tostring(#v693) .. " Fruits Stored",
                        },
                      }))
                    end
                  end
                else
                  v692[match7] = tick()
                end
              end
            end
          end
        end
      end
    end)

    f104("Auto_Random_Surprise", 2, function()
      if utilities:CheckInventory("Material", "Bones") >= 50 then
        commF:InvokeServer("Bones", "Buy", 1, 1)
        task.wait(1.5)
      end
    end)

    f104("AutoRollSpookyGacha", 2, function()
      local v698 = false

      pcall(function()
        local gachaNetworkRF3 = v29 and v29:RemoteFunction("GachaNetworkRF")

        if gachaNetworkRF3 then
          for index80, value168 in ipairs({
            "Halloween26Gacha", "HalloweenGacha26", "HalloweenGacha25",
          }) do
            local invokeServer7 = gachaNetworkRF3:InvokeServer({
              Context = "Check",
              BoxName = value168,
            })

            if invokeServer7 and invokeServer7.RequirementsMet then
              gachaNetworkRF3:InvokeServer({ Context = "Purchase", BoxName = value168 })
              v698 = true

              if v33 and v33.SendNotify then
                v33:SendNotify("Spooky Gacha", "Rolled Spooky Gacha (" .. value168 .. ")!", 5)
              end

              task.wait(0.5)
              pcall(function() require(v5.Controllers.UI.Spinner).Close() end)
              break
            end
          end
        end
      end)

      if not v698 then
        pcall(function()
          for index81, value169 in ipairs({ "HalloweenGacha26", "HalloweenGacha25" }) do
            if commF:InvokeServer("Cousin", value169) ~= nil then
              pcall(function() require(v5.Controllers.UI.Spinner).Close() end)
              break
            end
          end
        end)
      end
    end)

    f104("AutoPray", 1, function() commF:InvokeServer("gravestoneEvent", 1) end)
    f104("AutoTryLuck", 1, function() commF:InvokeServer("gravestoneEvent", 2) end)

    f104("AutoAttack", 0, function()
      if v19.AutoAttack ~= false and fastAttack and fastAttack.Attack then
        fastAttack.Attack()
      end
    end, true)

    f104("NoFog", 2.5, function()
      if v19.NoFog then
        v8.FogEnd = math.huge

        if v8:FindFirstChild("FantasySky") then
          v8.FantasySky:Destroy()
        elseif v8:FindFirstChild("Sky") then
          v8.Sky:Destroy()
        elseif v8:FindFirstChild("SeaTerrorCC") then
          v8.SeaTerrorCC:Destroy()
        end

        local lightingLayers = v8:FindFirstChild("LightingLayers")

        if lightingLayers then
          for index82, value170 in ipairs(lightingLayers:GetChildren()) do
            if value170:IsA("Atmosphere") or value170:IsA("Sky") then
              value170:Destroy()
            end
          end
        end
      end
    end)

    f104("AutoCardsDungeon", 0.3, function()
      local cardsSelection = v19.CardsSelection

      if not cardsSelection then
        return
      end

      if type(cardsSelection) == "string" then
        cardsSelection = { cardsSelection }
      end

      if #cardsSelection == 0 then
        return
      end

      for index83, value171 in ipairs(localPlayer.PlayerGui:GetDescendants()) do
        if value171:IsA("TextLabel") and value171.Name == "DisplayName" and value171.Text then
          local text = value171.Text
          local v699 = string.lower(text:gsub("<[^>]+>", ""))

          for index84, value172 in ipairs(cardsSelection) do
            if string.find(v699, string.lower(value172)) then
              local parent4 = value171.Parent

              if parent4 and parent4.Activated then
                firesignal(parent4.Activated)
                return true
              end
            end
          end
        end
      end
    end)
  end

  function v33.LoadFunctions()
    v33.Functions = v33.Functions or {}
    v33.FunctionList = v33.FunctionList or {}
    v33.ActiveFunction = v33.ActiveFunction or nil

    local functions = v33.Functions
    local functionList = v33.FunctionList
    local v700 = {}

    local v701 = {
      "AutoFactoryRaid", "AutoFarmPirateRaid", "AutoSoulReaper", "AutoTaskEliteHunter",
      "AutoTrickOrTreat", "AutoCollectPumpkin", "Tweenfruit", "AutoBerrySafe",
    }

    function v33.IsMultiFunction(p239)
      for index85, value173 in ipairs(v701) do
        if value173 == p239 then
          return true
        end
      end

      return false
    end

    local v702

    local function f105()
      if v19.AutoFarmPirateRaid and v26 then
        if gameData:DetectPirateRaid() then
          v702 = tick()
          v33.ActiveFunction = "AutoFarmPirateRaid"
          return true
        end

        if v702 and tick() - v702 < 8 then
          v33.ActiveFunction = "AutoFarmPirateRaid"
          return true
        end
      end

      if v19.AutoFactoryRaid and utilities:CheckMon("Core") and v25 then
        v33.ActiveFunction = "AutoFactoryRaid"
        return true
      end

      if v19.AutoSoulReaper and v26 then
        if utilities:CheckMon("Soul Reaper") or utilities:CheckToolName("Hallow Essence") then
          v33.ActiveFunction = "AutoSoulReaper"
          return true
        end
      end

      if v19.AutoTaskEliteHunter and v26 then
        if gameData:Checkelites() then
          v33.ActiveFunction = "AutoTaskEliteHunter"
          return true
        end
      end

      if v19.AutoTrickOrTreat and v33:IsHalloweenEventRunning() then
        local dapperJackGateway2 = workspace:FindFirstChild("DapperJackGateway")
          or workspace.GetAttribute and workspace:GetAttribute("DapperJackActive") == true

        local ghostChase = workspace:FindFirstChild("GhostChase")
        local v703 = nil
        local enemies5 = workspace:FindFirstChild("Enemies")

        if enemies5 then
          for index86, value174 in ipairs(enemies5:GetChildren()) do
            if (value174.Name == "Hellfire Gas" or value174.Name == "Unbound Werewolf"
                or value174.Name == "Jack o' Lantern" or value174.Name == "Dapper Jack")
              and value174:FindFirstChild("Humanoid")
              and value174.Humanoid.Health > 0 then
              v703 = value174
              break
            end
          end
        end

        if dapperJackGateway2 or ghostChase or v703
          or #(v33.GetHalloweenDoors and v33:GetHalloweenDoors() or {}) > 0 then
          v33.ActiveFunction = "AutoTrickOrTreat"
          return true
        end
      end

      if v19.Tweenfruit then
        if gameData:GetPathFruit() or v19.HopIfNoFruit then
          v33.ActiveFunction = "Tweenfruit"
          return true
        end
      end

      if v19.AutoCollectPumpkin then
        local jackOLantern = utilities:GetEnemies("Jack o' Lantern")
          or utilities:GetEnemies("Pumpkin Snowman")

        local getPumpkins = v33.GetPumpkins and v33:GetPumpkins() or {}
        local autoFarm = v19.AutoFarm or v19.AutoFarmLevel

        if jackOLantern or #getPumpkins > 0 or not autoFarm then
          if jackOLantern or #getPumpkins > 0 then
            v33.ActiveFunction = "AutoCollectPumpkin"
            return true
          end
        end
      end

      if v19.AutoBerrySafe then
        if gameData:CheckBerries() or v19.HopIfNoBerries then
          v33.ActiveFunction = "AutoBerrySafe"
          return true
        end
      end

      v33.ActiveFunction = nil
      return false
    end

    local function f106(p240, p241, p242, p243)
      if not p240 or type(p241) ~= "function" or not p242 then
        return
      else
        if v700[p240] then
          if functions[p240] then
            functions[p240]._StopFlag = true
          end

          task.cancel(v700[p240])
          v700[p240] = nil
        end

        functions[p240] = {
          Enable = p242,
          Running = false,
          Func = p241,
          NoLock = p243 or false,
          _StopFlag = false,
          Stop = function()
            if v19 then
              v19[p240] = false
            end

            functions[p240].Running = false

            if v33.ActiveFunction == p240 then
              v33.ActiveFunction = nil
            end

            tweenManager:StopTween()
          end,
          Call = function()
            local activeFunction2 = v33.ActiveFunction
            v33.ActiveFunction = nil
            pcall(p241)
            v33.ActiveFunction = activeFunction2
          end,
        }

        local v704 = false

        for index87, value175 in ipairs(functionList) do
          if value175.Name == p240 then
            value175.Func = p241
            v704 = true
            break
          end
        end

        if not v704 then
          table.insert(functionList, { Name = p240, Func = p241 })
        end

        v700[p240] = task.spawn(function()
          local v705 = functions[p240]

          while v705 and not v705._StopFlag do
            if v19 and v19[p240] then
              if v705.NoLock then
                v705.Running = true
                pcall(p241)
                task.wait(0.25)
              elseif v33.IsMultiFunction(p240) then
                if f105() and v33.ActiveFunction == p240 then
                  v705.Running = true
                  pcall(p241)
                  task.wait(0.25)
                else
                  if v705.Running then
                    v705.Running = false
                  end

                  task.wait(0.25)
                end
              elseif f105() then
                if v705.Running then
                  v705.Running = false
                end

                task.wait(0.25)
              elseif v33.ActiveFunction == nil or v33.ActiveFunction == p240 then
                v33.ActiveFunction = p240
                v705.Running = true
                pcall(p241)
                task.wait(0.25)
                v33.ActiveFunction = nil
              else
                if v705.Running then
                  v705.Running = false
                end

                task.wait(0.25)
              end
            else
              if v33.ActiveFunction == p240 then
                v33.ActiveFunction = nil
              end

              if v705.Running then
                v705.Running = false
              end

              task.wait(0.5)
            end
          end

          if v33.ActiveFunction == p240 then
            v33.ActiveFunction = nil
          end
        end)

        if v19 and v19[p240] then
          functions[p240].Running = true
        end

        return
      end
    end

    f106("AutoTaskEliteHunter", function()
      local checkelites2 = gameData:Checkelites()

      if checkelites2 then
        if not VerifyQuest(checkelites2) then
          commF:InvokeServer("AbandonQuest")
          task.wait(0.1)
          commF:InvokeServer("EliteHunter")
          return
        else
          local getEnemies2 = utilities:GetEnemies(checkelites2)

          if getEnemies2 then
            return subFunction:Attack(getEnemies2)
          end

          return
        end
      else
        return
      end
    end, v26)

    f106("AutoFarmBones", function()
      if v19.AcceptQuests and not VerifyQuest("Demonic Soul") then
        return utilities:StartQuest("HauntedQuest2", 1, CFrame.new(-9517, 172, 6078))
      else
        local getEnemies3 = utilities:GetEnemies(v33.DataList.BonesList)

        if getEnemies3 then
          return subFunction:Attack(getEnemies3, true)
        end

        utilities:MobsNextSpawn("Reborn Skeleton")
        return
      end
    end, v26)

    f106("AutoFarmBoss", function()
      local v706 = CheckBoss(v19.SelectBoss)

      if not v706 then
        return task.wait(1)
      end

      v19.SelectBoss = v706[2]

      if v19.GetBossQuest and not VerifyQuest(v706[2]) and utilities:CheckMon(v706[2])
        and level.Value >= (v706[1] or 0) then
        return utilities:StartQuest(v706[3], v706[4], v706[5])
      else
        local getEnemies4 = utilities:GetEnemies(v706[2])

        if getEnemies4 then
          subFunction:Attack(getEnemies4)
        else
          utilities:MobsNextSpawn(v706[2])
        end

        return
      end
    end, true)

    f106("AutoKillAllBosses", function()
      local sea32 = v26 and bossList.Sea_3 or v25 and bossList.Sea_2 or v24 and bossList.Sea_1

      if not sea32 or #sea32 == 0 then
        return task.wait(1)
      end

      for key76, value176 in next, sea32, nil do
        local v707 = value176[2]

        if level.Value >= (value176[1] or 0) and utilities:CheckMon(v707) then
          local getEnemies5 = utilities:GetEnemies(v707)

          if getEnemies5 and v33:IsReady(getEnemies5) then
            if v19.GetBossQuest and not VerifyQuest(v707) then
              if localPlayer.PlayerGui.Main:FindFirstChild("Quest")
                and localPlayer.PlayerGui.Main.Quest.Visible then
                pcall(function() commF:InvokeServer("AbandonQuest") end)
                task.wait(0.2)
              end

              return utilities:StartQuest(value176[3], value176[4], value176[5])
            end

            return subFunction:Attack(getEnemies5)
          end
        end
      end

      for key77, value177 in next, sea32, nil do
        local v708 = value177[2]

        if level.Value >= (value177[1] or 0) then
          if value177[5] then
            return utilities:MobsNextSpawn(v708)
          end
        end
      end
    end, true)

    f106("TeleportToIsland", function()
      for key78, value178 in next, v33._ActiveIslands, nil do
        if key78 == v19.TeleportIslandSelect then
          if (character.HumanoidRootPart.Position
              - Vector3.new(value178.X, value178.Y, value178.Z)).Magnitude
            <= 10 then
            v33._TravelToggle.Update(false)
          else
            tweenManager:topos(value178)
          end
        end
      end
    end, true)

    f106("TPtoNPC", function()
      local v709 = DetectNpc(v19.NpcTween)

      if v709 then
        tweenManager:topos(v709:GetPivot())
      end
    end, true)

    f106("TeleporttoPlayer", function()
      local getNearestPlayer2 = (v19.SelectPlayer == "Nearest" or not v19.SelectPlayer)
          and gameData:GetNearestPlayer()
        or v3:FindFirstChild(v19.SelectPlayer)

      if getNearestPlayer2 and getNearestPlayer2 ~= localPlayer and getNearestPlayer2.Character then
        local humanoidRootPart42 = getNearestPlayer2.Character:FindFirstChild("HumanoidRootPart")
          or getNearestPlayer2.Character.PrimaryPart

        local humanoid21 = getNearestPlayer2.Character:FindFirstChildOfClass("Humanoid")

        if humanoidRootPart42 and humanoid21 and humanoid21.Health > 0 then
          tweenManager:topos(humanoidRootPart42.CFrame)
        end
      end
    end, true)

    f106("AutoFarm", function()
      local v710 = CheckQuest()

      if not v710 or not v710[1] or v710[1] == "" then
        return
      else
        local v711 = v710[1]
        local v712 = v710[2]
        local getEnemies6 = utilities:GetEnemies(v711)
        local getNearest = gameData:GetNearest()
        local farmMode = v19.FarmMode or "Quest"

        if v26 and v712 and v712:lower():find("submerged") and farmMode ~= "Nearest" then
          if (localPlayer.Character.HumanoidRootPart.Position.Y or 0) > -500 then
            if localPlayer:DistanceFromCharacter(Vector3.new(-16269.1016, 29.5177539, 1372.3204))
              > 15 then
              tweenManager:topos(CFrame.new(-16269.1016, 29.5177539, 1372.3204))
              task.wait(0.5)

              for i32 = 1, 2 do
                net:WaitForChild("RF/SubmarineWorkerSpeak"):InvokeServer("TravelToSubmergedIsland")
              end

              return
            end
          end
        end

        if farmMode == "Quest" then
          if not VerifyQuest(v711) then
            return GetQuest()
          elseif getEnemies6 then
            return subFunction:Attack(getEnemies6, true)
          else
            return utilities:MobsNextSpawn(v711)
          end
        elseif farmMode == "No Quest" then
          if getEnemies6 then
            return subFunction:Attack(getEnemies6, true)
          end

          return utilities:MobsNextSpawn(v711)
        elseif farmMode == "Nearest" then
          if getNearest then
            return subFunction:Attack(getNearest, true)
          end

          return
        else
          return
        end
      end
    end, true)

    local v713 = 0
    local v714 = ""

    f106("AutoFarmPrince", function()
      if not v19.IgnoreCakePrince and utilities:CheckMon("Cake Prince") then
        local cakePrince = utilities:GetEnemies("Cake Prince")

        if cakePrince then
          if localPlayer:GetAttribute("CurrentLocation") ~= "Dimensional Shift" then
            tweenManager:topos(CFrame.new(-2168, 84, -12397))
            task.wait(1)
            return
          end

          return subFunction:Attack(cakePrince)
        end
      end

      local v715 = tick()

      if v715 - v713 > 4 then
        v713 = v715
        local v716, v717 = pcall(function() return commF:InvokeServer("CakePrinceSpawner") end)

        if v716 and type(v717) == "string" then
          v714 = v717
        end
      end

      if string.find(v714, "open the portal now") then
        commF:InvokeServer("CakePrinceSpawner")
        task.wait(1)
        return
      end

      if v19.AcceptQuests and not VerifyQuest("Cookie Crafter") then
        return utilities:StartQuest("CakeQuest1", 1, CFrame.new(-2021, 38, -12029))
      else
        local getEnemies7 = utilities:GetEnemies(v33.DataList.CakesList)

        if getEnemies7 then
          return subFunction:Attack(getEnemies7, true)
        end

        tweenManager:topos(CFrame.new(-2304, 228, -12240))
        return
      end
    end, v26)

    f106("AutoTeleportMirage", function()
      if v19.AutoTeleportMirage then
        for key79, value179 in pairs(v4._WorldOrigin.Locations:GetChildren()) do
          if value179.Name == "Mirage Island" then
            tweenManager:topos(value179.CFrame * CFrame.new(0, 333, 0), true)
          end
        end
      end
    end, v26)

    f106("AutoTeleportPrehistoric", function()
      if v19.AutoTeleportPrehistoric then
        for key80, value180 in pairs(v4._WorldOrigin.Locations:GetChildren()) do
          if value180.Name == "Prehistoric Island" then
            tweenManager:topos(value180.CFrame * CFrame.new(0, 333, 0), true)
          end
        end
      end
    end, v26)

    f106("AutoTeleportKitsune", function()
      if v19.AutoTeleportKitsune then
        for key81, value181 in pairs(v4._WorldOrigin.Locations:GetChildren()) do
          if value181.Name == "Kitsune Island" then
            tweenManager:topos(value181.CFrame * CFrame.new(0, 300, 0), true)
          end
        end
      end
    end, v26)

    f106("AutoDoughKing", function()
      if utilities:CheckMon("Dough King") then
        local doughKing = utilities:GetEnemies("Dough King")

        if doughKing then
          if localPlayer:GetAttribute("CurrentLocation") ~= "Dimensional Shift" then
            tweenManager:topos(CFrame.new(-2168, 84, -12397))
            task.wait(1)
            return
          end

          return subFunction:Attack(doughKing)
        end

        return
      elseif not v19.IgnoreDoughChaliceFarm then
        if not utilities:CheckToolName("Sweet Chalice") then
          if commF:InvokeServer("SweetChaliceNpc") == "Where are the items?" then
            if utilities:CheckInventory("Material", "Conjured Cocoa") < 10 then
              local getEnemies8 = utilities:GetEnemies({
                "Chocolate Bar Battler", "Cocoa Warrior",
              })

              if getEnemies8 then
                subFunction:Attack(getEnemies8, true)
              else
                utilities:MobsNextSpawn("Chocolate Bar Battler")
              end
            elseif not utilities:CheckToolName("God's Chalice") then
              local checkelites3 = gameData:Checkelites()

              if checkelites3 then
                if not VerifyQuest(checkelites3) then
                  commF:InvokeServer("AbandonQuest")
                  task.wait(0.1)
                  commF:InvokeServer("EliteHunter")
                else
                  local getEnemies9 = utilities:GetEnemies(checkelites3)

                  if getEnemies9 then
                    subFunction:Attack(getEnemies9)
                  end
                end
              else
                functions.AutoChest.Call()
              end
            end
          end

          return
        else
          local v718 = tick()

          if v718 - v713 > 4 then
            v713 = v718

            local v719, v720 = pcall(function()
              return commF:InvokeServer("CakePrinceSpawner")
            end)

            if v719 and type(v720) == "string" then
              v714 = v720
            end
          end

          if string.find(v714, "open the portal now") then
            commF:InvokeServer("CakePrinceSpawner")
            task.wait(1)
            return
          else
            local getEnemies10 = utilities:GetEnemies(v33.DataList.CakesList)

            if getEnemies10 then
              return subFunction:Attack(getEnemies10, true)
            end

            utilities:MobsNextSpawn("Head Baker")
            return
          end
        end
      else
        return
      end
    end, v26)

    f106("AutoTyrantOfTheSkies", function()
      local tyrantOfTheSkies = utilities:GetEnemies("Tyrant of the Skies")
      local getEnemies11 = utilities:GetEnemies(v33.DataList.TyrantList)

      if utilities:CheckMon("Tyrant of the Skies") then
        return subFunction:Attack(tyrantOfTheSkies)
      elseif gameData:TyrantEyes() >= 4 then
        subFunction:AttackTree()
        return
      elseif getEnemies11 then
        return subFunction:Attack(getEnemies11, true)
      else
        tweenManager:topos(CFrame.new(-16257, 22, 1062))
        return
      end
    end, v26)

    f106("AutoMaterial", function()
      local selectMaterial = v19.SelectMaterial
      local v721

      if v24 then
        v721 = materialEnemies.Sea_1[selectMaterial]
      elseif v25 then
        v721 = materialEnemies.Sea_2[selectMaterial]
      elseif v26 then
        v721 = materialEnemies.Sea_3[selectMaterial]
      end

      if v721 and #v721 > 0 then
        local getEnemies12 = utilities:GetEnemies(v721)

        if getEnemies12 then
          return subFunction:Attack(getEnemies12, true)
        end

        return utilities:MobsNextSpawn(v721[1])
      end
    end, true)

    f106("AutoSecondSea", function()
      if not (v24 and level.Value >= 700) then
        return nil
      elseif commF:InvokeServer("DressrosaQuestProgress").KilledIceBoss then
        commF:InvokeServer("TravelDressrosa")
        return
      elseif map.Ice.Door.CanCollide then
        if not utilities:CheckToolName("Key") then
          if localPlayer:DistanceFromCharacter(Vector3.new(4852, 6, 719)) < 5 then
            commF:InvokeServer("DressrosaQuestProgress", "Detective")
          else
            tweenManager:topos(CFrame.new(4852, 6, 719))
          end
        else
          utilities:EquipTool("Key")

          if utilities:CheckToolName("Key") then
            tweenManager:topos(map.Ice.Door.CFrame)
          end
        end

        return
      else
        local iceAdmiral = utilities:GetEnemies("Ice Admiral")

        if iceAdmiral then
          return subFunction:Attack(iceAdmiral)
        end

        return
      end
    end, v24)

    local cframe12 = CFrame.new(-339.798, 331.861, 643.832)

    f106("AutoThirdSea", function()
      if level.Value >= 1500 then
        if commF:InvokeServer("BartiloQuestProgress", "Bartilo") == 3 then
          local v722 = commF:InvokeServer("TalkTrevor", "1") ~= 0
          local getUnlockables3 = commF:InvokeServer("GetUnlockables")

          if v722 and (getUnlockables3 == nil or getUnlockables3.FlamingoAccess == nil) then
            local v723, v724 = utilities:Checkfruit(true)
            local v725 = v724

            if not v723 then
              local getLowestFruit = utilities:GetLowestFruit(true)

              if getLowestFruit then
                commF:InvokeServer(
                  "LoadFruit", getLowestFruit.StorageKey or getLowestFruit.Name
                )

                task.wait(0.5)
                v6117, v725 = utilities:Checkfruit(true)
              else
                v33:SendNotify(
                  "Auto Third Sea", "Need a 1M+ fruit in storage or inventory for Trevor!", 5
                )

                return
              end
            end

            local character30 = localPlayer.Character

            local humanoidRootPart43 = character30

            humanoidRootPart43 = character30
              and localPlayer.Character:FindFirstChild("HumanoidRootPart")

            if not humanoidRootPart43 then
              return
            else
              local trevor = DetectNpc("Trevor")
                or v4:FindFirstChild("NPCs") and v4.NPCs:FindFirstChild("Trevor")

              local humanoidRootPart44 = trevor

              humanoidRootPart44 = trevor
                and (trevor:FindFirstChild("HumanoidRootPart") or trevor.PrimaryPart)

              local cframe13 = humanoidRootPart44 and humanoidRootPart44.CFrame or cframe12

              if (humanoidRootPart43.Position - cframe13.Position).Magnitude > 8 then
                tweenManager:topos(cframe13)
                return
              end

              if v725 and v725.Parent == localPlayer.Backpack and localPlayer.Character
                and localPlayer.Character:FindFirstChildOfClass("Humanoid") then
                localPlayer.Character.Humanoid:EquipTool(v725)
                task.wait(0.3)
              end

              if commF:InvokeServer("TalkTrevor", "1") ~= 1 then
                commF:InvokeServer("TalkTrevor", "1")
                task.wait(0.2)
                commF:InvokeServer("TalkTrevor", "2")
                task.wait(0.2)
                commF:InvokeServer("TalkTrevor", "3")
              end

              return
            end
          elseif not commF:InvokeServer("ZQuestProgress", "Check") then
            if utilities:CheckMon("Don Swan") then
              local donSwan = utilities:GetEnemies("Don Swan")

              if donSwan then
                return subFunction:Attack(donSwan)
              end

              utilities:MobsNextSpawn("Don Swan")
            end

            return
          elseif commF:InvokeServer("ZQuestProgress", "Check") == 0 then
            local part2 = v4:FindFirstChild("Map") and v4.Map:FindFirstChild("IndraIsland")
              and v4.Map.IndraIsland:FindFirstChild("Part")

            local position46 = part2 and part2.Position

            local vector9 = position46
            vector9 = position46 or Vector3.new(-1926.788, 12.168, 1739.809)

            local character31 = localPlayer.Character

            local humanoidRootPart45 = character31

            humanoidRootPart45 = character31
              and localPlayer.Character:FindFirstChild("HumanoidRootPart")

            if humanoidRootPart45 and (humanoidRootPart45.Position - vector9).Magnitude > 1000 then
              local cframe14 = CFrame.new(
                -1926.78772, 12.1678171, 1739.80884, 0.956294656, 0, -0.292404652, 0, 1, 0,
                0.292404652, 0, 0.956294656
              )

              tweenManager:topos(cframe14)

              if (humanoidRootPart45.Position - cframe14.Position).Magnitude <= 8 then
                commF:InvokeServer("ZQuestProgress", "Begin")
              end

              return
            else
              local ripIndra = utilities:GetEnemies("rip_indra")

              if ripIndra then
                return subFunction:Attack(ripIndra)
              end

              return
            end
          elseif commF:InvokeServer("TalkTrevor", "1") == 0
            and commF:InvokeServer("ZQuestProgress", "Check") == 1
            and commF:InvokeServer("ZQuestProgress", "Zou") == 0 then
            commF:InvokeServer("TravelZou")
          end
        else
          return
        end
      else
        return
      end
    end, v25)

    f106("AutoTushita", function()
      if utilities:CheckInventory("Moveset", "Tushita") then
        return
      else
        local tushitaProgress = commF:InvokeServer("TushitaProgress")

        if typeof(tushitaProgress) ~= "table" then
          tushitaProgress = { Torches = { false, false, false, false, false } }
        end

        if tushitaProgress.OpenedDoor then
          local longma = utilities:GetEnemies("Longma")

          if longma then
            return subFunction:Attack(longma)
          end

          tweenManager:topos(CFrame.new(-10237, 339, 8758))
          return
        end

        if utilities:CheckMon("rip_indra True Form") or utilities:CheckToolName("Holy Torch") then
          if not utilities:CheckToolName("Holy Torch") then
            return tweenManager:topos(CFrame.new(5713, 19, 255))
          else
            utilities:EquipTool("Holy Torch")
            local torches = tushitaProgress.Torches or {}

            for i33 = 1, #torches do
              if not torches[i33] then
                commF:InvokeServer("TushitaProgress", "Torch", i33)
              end
            end

            return true
          end
        elseif utilities:CheckToolName("God's Chalice") then
          utilities:EquipTool("God's Chalice")
          return tweenManager:topos(CFrame.new(-5561, 314, -2663))
        else
          local checkelites4 = gameData:Checkelites()

          if checkelites4 then
            if not VerifyQuest(checkelites4) then
              commF:InvokeServer("AbandonQuest")
              task.wait(0.1)
              commF:InvokeServer("EliteHunter")
              return
            else
              local getEnemies13 = utilities:GetEnemies(checkelites4)

              if getEnemies13 then
                return subFunction:Attack(getEnemies13)
              end

              return
            end
          else
            functions.AutoChest.Call()
            return
          end
        end
      end
    end, v26)

    f106("AutoYama", function()
      if utilities:CheckInventory("Moveset", "Yama") then
        return nil
      elseif (tonumber(commF:InvokeServer("EliteHunter", "Progress")) or 0) < 30 then
        local checkelites5 = gameData:Checkelites()

        if checkelites5 then
          if not VerifyQuest(checkelites5) then
            commF:InvokeServer("AbandonQuest")
            task.wait(0.1)
            commF:InvokeServer("EliteHunter")
            return
          else
            local getEnemies14 = utilities:GetEnemies(checkelites5)

            if getEnemies14 then
              return subFunction:Attack(getEnemies14)
            end

            return
          end
        else
          f6("elites", 1)
          return
        end
      else
        local sealedKatana = map:FindFirstChild("Waterfall")
          and map.Waterfall:FindFirstChild("SealedKatana")

        local hitbox = sealedKatana and sealedKatana:FindFirstChild("Hitbox")

        if hitbox then
          if localPlayer:DistanceFromCharacter(hitbox.Position) > 10 then
            tweenManager:topos(hitbox.CFrame * CFrame.new(0, 3, 0))
          else
            local clickDetector = hitbox:FindFirstChildOfClass("ClickDetector")
              or hitbox:FindFirstChildWhichIsA("ClickDetector", true)

            if clickDetector then
              fireclickdetector(clickDetector)
            end
          end
        else
          tweenManager:topos(CFrame.new(5289, 1005, 393))
        end

        return
      end
    end, v26)

    f106("AutoRengoku", function()
      if utilities:CheckMon("Awakened Ice Admiral") then
        local getEnemies15 = utilities:GetEnemies({ "Awakened Ice Admiral" })

        if getEnemies15 then
          return subFunction:Attack(getEnemies15)
        end
      end

      if utilities:CheckToolName("Hidden Key") then
        if localPlayer:DistanceFromCharacter(CFrame.new(6571, 299, -6968).Position) > 2 then
          tweenManager:topos(CFrame.new(6571, 299, -6968))
        else
          utilities:EquipTool("Hidden Key")
        end

        return
      elseif utilities:CheckToolName("Library Key") then
        if localPlayer:DistanceFromCharacter(CFrame.new(6373, 293, -6839).Position) > 2 then
          tweenManager:topos(CFrame.new(6571, 299, -6968))
        else
          utilities:EquipTool("Library Key")
        end

        return
      else
        local getEnemies16 = utilities:GetEnemies({ "Arctic Warrior", "Snow Lurker" })

        if getEnemies16 then
          return subFunction:Attack(getEnemies16, true)
        end

        utilities:MobsNextSpawn("Arctic Warrior")
        return
      end
    end, v25)

    local v726 = 0
    local v727 = 0

    local function f107(p244)
      local v728 = not p244 or not p244:IsA("BasePart")
      local tool7

      if v728 then
        return
      else
        local character32 = localPlayer.Character

        if not character32 then
          return
        end

        tool7 = character32:FindFirstChildOfClass("Tool")

        if not tool7 then
          if utilities and utilities.EquipWeapon then
            utilities:EquipWeapon()
          end

          tool7 = character32:FindFirstChildOfClass("Tool")
        end

        if tool7 then
          pcall(function() tool7:Activate() end)
        end

        pcall(function()
          local v729 = require(v5.Modules.Net)
          local registerAttack = v729:RemoteEvent("RegisterAttack")

          if registerAttack then
            registerAttack:FireServer(0.3)
          end

          local remoteEvent = v729:RemoteEvent("RegisterHit", true)

          if remoteEvent then
            remoteEvent:FireServer(p244, { { nil, p244 } })
            remoteEvent:FireServer(p244)
          end
        end)

        return
      end
    end

    local data4

    local function f108()
      local v730 = tick()

      if not data4 or v730 - v726 > 2 then
        v726 = v730

        pcall(function()
          local invokeServer8 = require(v5.Modules.Net):RemoteFunction("RequestBonusMomentReplication"):InvokeServer({
            Type = "GetMomentProgress",
          })

          if invokeServer8 and invokeServer8.Data then
            data4 = invokeServer8.Data

            if v33 and v33.UpdateSecretTracker then
              v33.UpdateSecretTracker(data4)
            end
          end
        end)
      end

      return data4 or {}
    end

    local v731 = {
      { Name = "Windmill Maintenance", Address = "Sea1/Pirate Village/Windmill Maintenance" },
      { Name = "Archaeologist's Tablet", Address = "Sea1/Desert/Archaeologist's Tablet" },
      { Name = "Rescue Hasan", Address = "Sea1/Desert/Rescue Hasan" },
      { Name = "Prickly Harvest", Address = "Sea1/Desert/Prickly Harvest" },
      { Name = "Breaking the Ice", Address = "Sea1/Frozen Village/Breaking the Ice" },
      { Name = "Evil Slimes", Address = "Sea1/Magma Village/Evil Slimes" },
      { Name = "Zipline Repair", Address = "Sea1/Jungle/Zipline Repair" },
      { Name = "Don Megalo", Address = "Sea1/Prison/Don Megalo" },
      { Name = "Escape from Alcatraz", Address = "Sea1/Prison/Escape from Alcatraz" },
      { Name = "Fishman Karate", Address = "Sea1/Underwater City/Fishman Karate" },
      { Name = "Fountain Pipe Repair", Address = "Sea1/Fountain/Fountain Pipe Repair" },
      { Name = "King's Apprentice", Address = "Sea1/Colosseum/King's Apprentice" },
    }

    function v33.UpdateSecretTracker(p245)
      local v732 = p245 or f108()
      local v733 = {}
      local count10 = 0

      for index88, value182 in ipairs(v731) do
        if v732[value182.Address] == true then
          count10 = count10 + 1
          table.insert(v733, value182.Name)
        end
      end

      local v734 = math.floor(count10 / #v731 * 100)

      if v33 and v33.SecretTrackerLabel then
        pcall(function()
          v33.SecretTrackerLabel:RefreshTitle(string.format(
            "Secret Quests: %d/%d (%d%%)", count10, #v731, v734
          ))

          if count10 == #v731 then
            v33.SecretTrackerLabel:RefreshDesc("All Completed!")
          else
            v33.SecretTrackerLabel:RefreshDesc(string.format(
              "Completed: %d | Remaining: %d", count10, #v731 - count10
            ))
          end
        end)
      end

      if v33 and v33.SecretTrackerDropdown then
        pcall(function()
          if #v733 == 0 then
            v33.SecretTrackerDropdown:Refresh({ "None Completed Yet" })
          else
            v33.SecretTrackerDropdown:Refresh(v733)
          end
        end)
      end

      return count10, v733
    end

    spawn(function()
      task.wait(3)

      if v33 and v33.UpdateSecretTracker then
        v33.UpdateSecretTracker()
      end
    end)

    f106("AutoCompleteSecretQuests", function()
      local kingSApprentice, bonusMomentsRemoteFunction, cframe15, position47, grapplingHook,
        bonusMomentsRemoteFunction2

      if not v24 then
        return
      else
        local v735 = f108()

        if not v735["Sea1/Pirate Village/Windmill Maintenance"] then
          local humanoidRootPart46 = localPlayer.Character
            and (localPlayer.Character:FindFirstChild("HumanoidRootPart")
              or localPlayer.Character.PrimaryPart)

          if not humanoidRootPart46 then
            return
          end

          local bonusMomentsRemoteEvent = v5.Remotes:FindFirstChild("BonusMomentsRemoteEvent")

          if bonusMomentsRemoteEvent then
            bonusMomentsRemoteEvent:FireServer("Windmill Maintenance", "Init")
          end

          local findFirstChild9 = v4.Map:FindFirstChild("Pirate")
            and v4.Map.Pirate:FindFirstChild("WindmillRig", true)

          if findFirstChild9 then
            local findFirstChild10 = findFirstChild9:FindFirstChild("Windmill_rig", true)
              or findFirstChild9

            local v736 = nil
            local huge14 = math.huge

            for index89, value183 in ipairs(findFirstChild10:GetChildren()) do
              if value183:IsA("MeshPart") and value183.Name:find("Rope%d")
                and value183.Transparency < 1 then
                local magnitude18 = (humanoidRootPart46.Position - value183.Position).Magnitude

                if magnitude18 < huge14 then
                  huge14 = magnitude18
                  v736 = value183
                end
              end
            end

            if v736 then
              utilities:EquipWeapon("Sword")
              tweenManager:topos(v736.CFrame * CFrame.new(0, 0, 2), true)
              f107(v736)
            else
              tweenManager:topos(CFrame.new(-1249, 115, 4044), true)
            end
          else
            tweenManager:topos(CFrame.new(-1249, 115, 4044), true)
          end

          return
        elseif not v735["Sea1/Desert/Archaeologist's Tablet"] then
          local findFirstChild11 = v4:FindFirstChild("Archaeologist's Tablet", true)
          local v737 = nil

          if findFirstChild11 then
            local pillars = findFirstChild11:FindFirstChild("Pillars")

            if pillars then
              for index90, value184 in ipairs(pillars:GetChildren()) do
                if value184:IsA("Model") then
                  if (value184:GetAttribute("NumHits") or 0) < 3 then
                    v737 = value184
                    break
                  end
                end
              end
            end
          end

          if v737 then
            local findFirstChild12 = v737:FindFirstChild("SandLayer"
                .. tostring((v737:GetAttribute("NumHits") or 0) + 1))
              or v737:FindFirstChild("SandLayer1")
              or v737:FindFirstChildWhichIsA("BasePart")

            if findFirstChild12 then
              tweenManager:topos(findFirstChild12.CFrame * CFrame.new(0, 2, 3))
              f107(findFirstChild12)
            end
          else
            tweenManager:topos(CFrame.new(1270, 24, 4648))
            local bonusMomentsRemoteFunction3 = v5.Remotes:FindFirstChild("BonusMomentsRemoteFunction")

            if bonusMomentsRemoteFunction3 then
              bonusMomentsRemoteFunction3:InvokeServer("Archaeologist's Tablet", "ClaimReward")
            end

            local bonusMomentsRemoteEvent2 = v5.Remotes:FindFirstChild("BonusMomentsRemoteEvent")

            if bonusMomentsRemoteEvent2 then
              bonusMomentsRemoteEvent2:FireServer("Archaeologist's Tablet", "ClaimReward")
            end

            local commF2 = v5.Remotes:FindFirstChild("CommF_")

            if commF2 then
              commF2:InvokeServer("ClaimReward", "Archaeologist's Tablet")
            end
          end

          return
        elseif not v735["Sea1/Desert/Rescue Hasan"] then
          local disableMovement = localPlayer.Character:FindFirstChild("DisableMovement")

          if disableMovement then
            disableMovement:Destroy()
          end

          local vector10 = Vector3.new(1320, 25, 4450)
          local v738 = nil
          local enemies6 = v4:FindFirstChild("Enemies")

          if enemies6 then
            for index91, value185 in ipairs(enemies6:GetChildren()) do
              local humanoid22 = value185:FindFirstChildOfClass("Humanoid")

              if humanoid22 and humanoid22.Health > 0 then
                if (value185:GetPivot().Position - vector10).Magnitude <= 200 then
                  v738 = value185
                  break
                end
              end
            end
          end

          if v738 then
            subFunction:Attack(v738, true)
          else
            tweenManager:topos(CFrame.new(1308, 23, 4492))
            local bonusMomentsRemoteEvent3 = v5.Remotes:FindFirstChild("BonusMomentsRemoteEvent")

            if bonusMomentsRemoteEvent3 then
              bonusMomentsRemoteEvent3:FireServer("Rescue Hasan", "StartWaves")
              bonusMomentsRemoteEvent3:FireServer("Rescue Hasan", "Interact")
            end

            bonusMomentsRemoteFunction2 = v5.Remotes:FindFirstChild("BonusMomentsRemoteFunction")

            if bonusMomentsRemoteFunction2 then
              pcall(function()
                bonusMomentsRemoteFunction2:InvokeServer("Rescue Hasan", "StartWaves")
                bonusMomentsRemoteFunction2:InvokeServer("Rescue Hasan", "Interact")
              end)
            end
          end

          return
        elseif not v735["Sea1/Desert/Prickly Harvest"] then
          local cframe16 = CFrame.new(862, 5, 4453)
          local bonusMomentsRemoteFunction4 = v5.Remotes:FindFirstChild("BonusMomentsRemoteFunction")
          local bonusMomentsRemoteEvent4 = v5.Remotes:FindFirstChild("BonusMomentsRemoteEvent")

          if v727 >= 10 then
            tweenManager:topos(cframe16)

            if bonusMomentsRemoteFunction4 then
              bonusMomentsRemoteFunction4:InvokeServer("Prickly Harvest", "Interact")
              bonusMomentsRemoteFunction4:InvokeServer("Prickly Harvest", "ClaimReward")
            end

            if bonusMomentsRemoteEvent4 then
              bonusMomentsRemoteEvent4:FireServer("Prickly Harvest", "ClaimReward")
            end

            local commF3 = v5.Remotes:FindFirstChild("CommF_")

            if commF3 then
              commF3:InvokeServer("ClaimReward", "Prickly Harvest")
            end

            v727 = 0
          else
            if bonusMomentsRemoteFunction4 and v727 == 0 then
              local v739, v740 = bonusMomentsRemoteFunction4:InvokeServer(
                "Prickly Harvest", "Interact"
              )

              if typeof(v740) == "number" then
                v727 = math.max(v727, v740)
              end

              if v739 == "Reward" or v727 >= 10 then
                tweenManager:topos(cframe16)
                return
              end
            end

            local v741 = nil
            local findFirstChild13 = v4:FindFirstChild("Cacti", true)

            if findFirstChild13 then
              for index92, value186 in ipairs(findFirstChild13:GetChildren()) do
                if value186:IsA("Model") then
                  local trunk = value186:FindFirstChild("Trunk")

                  local spike = trunk
                  spike = trunk or value186:FindFirstChild("Spike") or value186.PrimaryPart

                  if spike and spike:IsA("BasePart") and spike.Transparency < 0.9 then
                    v741 = spike
                    break
                  end
                end
              end
            end

            if v741 then
              tweenManager:topos(v741.CFrame * CFrame.new(0, 2, 3))
              f107(v741)
            else
              tweenManager:topos(CFrame.new(1160, 15, 4350))
            end
          end

          return
        elseif not v735["Sea1/Frozen Village/Breaking the Ice"] then
          local bonusMomentsRemoteEvent5 = v5.Remotes:FindFirstChild("BonusMomentsRemoteEvent")

          if bonusMomentsRemoteEvent5 then
            bonusMomentsRemoteEvent5:FireServer("Breaking the Ice", "Init")
            bonusMomentsRemoteEvent5:FireServer("Breaking the Ice", "IcebergHit")
          end

          local findFirstChild14 = v4:FindFirstChild("Iceberg", true)

          if findFirstChild14 then
            local basePart9 = findFirstChild14:IsA("BasePart") and findFirstChild14
              or findFirstChild14.PrimaryPart
              or findFirstChild14:FindFirstChildWhichIsA("BasePart")

            if basePart9 then
              tweenManager:topos(basePart9.CFrame * CFrame.new(0, 2, 3))
              f107(basePart9)
              return
            end
          else
            tweenManager:topos(CFrame.new(1298, 87, -1344))
          end

          return
        elseif not v735["Sea1/Magma Village/Evil Slimes"] then
          local vector11 = Vector3.new(-5472.8, 17.2, 8303.6)
          local v742 = nil
          local huge15 = math.huge
          local enemies7 = v4:FindFirstChild("Enemies")

          if enemies7 then
            for index93, value187 in ipairs(enemies7:GetChildren()) do
              local humanoid23 = value187:FindFirstChildOfClass("Humanoid")

              local humanoidRootPart47 = value187:FindFirstChild("HumanoidRootPart")
                or value187.PrimaryPart

              if humanoid23
                and humanoid23.Health > 0
                and humanoidRootPart47
                and (value187.Name == "Evil Slime"
                  or (humanoidRootPart47.Position - vector11).Magnitude <= 350)
                and localPlayer:DistanceFromCharacter(humanoidRootPart47.Position) <= 15
                and localPlayer:DistanceFromCharacter(humanoidRootPart47.Position) < huge15 then
                huge15 = localPlayer:DistanceFromCharacter(humanoidRootPart47.Position)
                v742 = value187
              end
            end
          end

          if not v742 then
            local bonusMomentsRemoteEvent6 = v5.Remotes:FindFirstChild("BonusMomentsRemoteEvent")

            if bonusMomentsRemoteEvent6 then
              bonusMomentsRemoteEvent6:FireServer("Evil Slimes", "Init")
              bonusMomentsRemoteEvent6:FireServer("Evil Slimes", "Interact")
            end

            local slimeGeyser = v4.Map:FindFirstChild("Magma")
                and v4.Map.Magma:FindFirstChild("BonusMoment_Locations", true)
                and v4.Map.Magma.BonusMoment_Locations:FindFirstChild("SlimeGeyser")
              or v4:FindFirstChild("SlimeGeyser", true)

            local lava001 = slimeGeyser
              and (slimeGeyser:FindFirstChild("Lava.001")
                or slimeGeyser:FindFirstChild("Cube_cell.006"))

            local v743 = lava001
            v743 = lava001 and lava001.CFrame * CFrame.new(0, 3, 0)

            if not lava001 then
              tweenManager:topos(CFrame.new(-5290, 9, 8349))
            else
              tweenManager:topos(v743, true)
              f107(lava001)
            end
          else
            subFunction:Attack(v742, true)
          end

          return
        elseif not v735["Sea1/Jungle/Zipline Repair"] then
          bonusMomentsRemoteFunction = v5.Remotes:FindFirstChild("BonusMomentsRemoteFunction")
          local bonusMomentsRemoteEvent7 = v5.Remotes:FindFirstChild("BonusMomentsRemoteEvent")

          if bonusMomentsRemoteEvent7 then
            bonusMomentsRemoteEvent7:FireServer("Zipline Repair", "Initialize")
          end

          if bonusMomentsRemoteFunction then
            pcall(function()
              bonusMomentsRemoteFunction:InvokeServer("Zipline Repair", "Initialize")
            end)
          end

          local character33 = localPlayer.Character

          local humanoidRootPart48 = character33

          humanoidRootPart48 = character33
            and (localPlayer.Character:FindFirstChild("HumanoidRootPart")
              or localPlayer.Character.PrimaryPart)

          if not humanoidRootPart48 then
            return
          else
            local grapplingHook2 = localPlayer.Character:FindFirstChild("Grappling Hook")
              or localPlayer.Backpack and localPlayer.Backpack:FindFirstChild("Grappling Hook")

            if not grapplingHook2 then
              local findFirstChild15 = v4:FindFirstChild("GroundPickupGrapplingHook") and v4.GroundPickupGrapplingHook:FindFirstChild(
                "hook.001", true
              ) or v4:FindFirstChild("hook.001", true)

              local v744 = findFirstChild15
              v744 = findFirstChild15 and findFirstChild15.CFrame * CFrame.new(0, 0, 2)

              local cframe17 = v744
              cframe17 = v744 or CFrame.new(-1237.5, 0, -287.5)

              tweenManager:topos(cframe17, true)

              if (humanoidRootPart48.Position - cframe17.Position).Magnitude <= 15 then
                local proximityPrompt = findFirstChild15 and findFirstChild15:FindFirstChildWhichIsA("ProximityPrompt") or v4:FindFirstChild("GroundPickupGrapplingHook") and v4.GroundPickupGrapplingHook:FindFirstChildWhichIsA(
                  "ProximityPrompt", true
                )

                if proximityPrompt then
                  fireproximityprompt(proximityPrompt, 0)
                  fireproximityprompt(proximityPrompt)
                end

                if bonusMomentsRemoteEvent7 then
                  bonusMomentsRemoteEvent7:FireServer("Zipline Repair", "PickupTool")
                end

                if bonusMomentsRemoteFunction then
                  pcall(function()
                    bonusMomentsRemoteFunction:InvokeServer("Zipline Repair", "PickupTool")
                  end)
                end
              end
            else
              if grapplingHook2.Parent ~= localPlayer.Character
                and localPlayer.Character:FindFirstChild("Humanoid") then
                localPlayer.Character.Humanoid:EquipTool(grapplingHook2)
              end

              local ziplinePair = v4:FindFirstChild("Map") and v4.Map:FindFirstChild("Jungle")
                  and v4.Map.Jungle:FindFirstChild("ZiplinePair")
                or v6:GetTagged("ZiplinePair")[1]

              local v745 = {}

              if ziplinePair then
                for index94, value188 in ipairs(ziplinePair:GetChildren()) do
                  if value188:IsA("Model") and value188.Name == "zipline" then
                    local primaryPart9 = value188.PrimaryPart
                      or value188:FindFirstChild("Cube.003")
                      or value188:FindFirstChildWhichIsA("BasePart")

                    if primaryPart9 then
                      table.insert(v745, primaryPart9)
                    end
                  end
                end
              end

              local v746 = v745[1]
              local v747 = v745[2]

              cframe15 = v746 and v746.CFrame * CFrame.new(0, 4, 3)
                or CFrame.new(-1280.9, 82, -247.1)

              position47 = v747 and v747.Position or Vector3.new(-1482.8, 78.1, -15.3)
              tweenManager:topos(cframe15, true)

              if (humanoidRootPart48.Position - cframe15.Position).Magnitude <= 15 then
                grapplingHook = localPlayer.Character:FindFirstChild("Grappling Hook")

                if grapplingHook then
                  pcall(function() grapplingHook:Activate() end)
                end

                pcall(function()
                  local v748 = require(v5.Util.Trajectory).getArcAim(
                    cframe15.Position, position47
                  )

                  if bonusMomentsRemoteFunction then
                    bonusMomentsRemoteFunction:InvokeServer(
                      "Zipline Repair", "Throw", "Grappling Hook", v748
                    )
                  end
                end)
              end
            end

            return
          end
        elseif not v735["Sea1/Prison/Don Megalo"] then
          local bonusMomentsRemoteFunction5 = v5.Remotes:FindFirstChild("BonusMomentsRemoteFunction")
          local bonusMomentLocations = v4.Map.Prison:FindFirstChild("BonusMoment_Locations")

          if bonusMomentsRemoteFunction5 then
            bonusMomentsRemoteFunction5:InvokeServer("Don Megalo", "Init")
          end

          local key82 = bonusMomentLocations
          key82 = bonusMomentLocations and bonusMomentLocations:FindFirstChild("Key")

          local megaloGate = bonusMomentLocations

          megaloGate = bonusMomentLocations
            and bonusMomentLocations:FindFirstChild("MegaloGate")

          local sharkCape = bonusMomentLocations
          sharkCape = bonusMomentLocations and bonusMomentLocations:FindFirstChild("SharkCape")

          local rootPart2 = sharkCape
            and (sharkCape:FindFirstChild("RootPart")
              or sharkCape:FindFirstChildWhichIsA("BasePart", true))

          local function f109(p246)
            local findFirstChildWhichIsA5 = p246
              and p246:FindFirstChildWhichIsA("ProximityPrompt", true)

            return findFirstChildWhichIsA5 ~= nil and findFirstChildWhichIsA5.Enabled
          end

          local v749 = not key82 or not f109(key82)
          local v750 = not megaloGate or not f109(megaloGate)

          if not v749 then
            tweenManager:topos(key82.CFrame, true)

            if bonusMomentsRemoteFunction5 then
              bonusMomentsRemoteFunction5:InvokeServer("Don Megalo", "TakeKey")
            end
          elseif not v750 then
            tweenManager:topos(megaloGate.CFrame * CFrame.new(0, 0, 3), true)

            if bonusMomentsRemoteFunction5 then
              bonusMomentsRemoteFunction5:InvokeServer("Don Megalo", "Unlock")
            end
          elseif utilities:CheckMon("Megalo Guard") then
            local megaloGuard = utilities:GetEnemies("Megalo Guard")

            if megaloGuard then
              subFunction:Attack(megaloGuard, true)
            end
          elseif utilities:CheckMon("Don Megalo") then
            local donMegalo = utilities:GetEnemies("Don Megalo")

            if donMegalo then
              subFunction:Attack(donMegalo, true)
            end
          elseif rootPart2 and sharkCape and sharkCape.Parent then
            tweenManager:topos(rootPart2.CFrame * CFrame.new(0, 0, 2), true)

            if bonusMomentsRemoteFunction5 then
              bonusMomentsRemoteFunction5:InvokeServer("Don Megalo", "TakeCape")
            end
          elseif rootPart2 then
            tweenManager:topos(rootPart2.CFrame * CFrame.new(0, 0, 2), true)

            if bonusMomentsRemoteFunction5 then
              bonusMomentsRemoteFunction5:InvokeServer("Don Megalo", "ClaimCape")
            end
          else
            tweenManager:topos(CFrame.new(5351, 8, 1100))
          end
        elseif not v735["Sea1/Prison/Escape from Alcatraz"] then
          local bonusMomentsRemoteFunction6 = v5.Remotes:FindFirstChild("BonusMomentsRemoteFunction")

          if bonusMomentsRemoteFunction6 then
            bonusMomentsRemoteFunction6:InvokeServer(
              "Escape from Alcatraz", "Provoke", "Puncher"
            )

            bonusMomentsRemoteFunction6:InvokeServer(
              "Escape from Alcatraz", "Provoke", "Digger"
            )

            bonusMomentsRemoteFunction6:InvokeServer("Escape from Alcatraz", "Provoke", "Raft")
            bonusMomentsRemoteFunction6:InvokeServer("Escape from Alcatraz", "Provoke", 1)
          end

          local v751 = nil
          local enemies8 = v4:FindFirstChild("Enemies")

          if enemies8 then
            for index95, value189 in ipairs(enemies8:GetChildren()) do
              if value189.Name:find("Prisoner") then
                local humanoid24 = value189:FindFirstChildOfClass("Humanoid")

                if humanoid24 and humanoid24.Health > 0 then
                  v751 = value189
                  break
                end
              end
            end
          end

          if v751 then
            subFunction:Attack(v751, true)
          else
            tweenManager:topos(CFrame.new(5351, 8, 1100))
          end
        elseif not v735["Sea1/Fountain/Fountain Pipe Repair"] then
          local findFirstChild16 = v4:FindFirstChild("FountainPipeNodes", true)
          local v752 = nil

          if findFirstChild16 then
            for index96, value190 in ipairs(findFirstChild16:GetChildren()) do
              if value190:IsA("BasePart") and not value190.CanCollide then
                v752 = value190
                break
              end
            end
          end

          if v752 then
            tweenManager:topos(v752.CFrame * CFrame.new(0, 0, 2))
            f107(v752)
          else
            local grandBrigade = v4:FindFirstChild("Grand Brigade")

            local fakeVehicleSeat = grandBrigade
            fakeVehicleSeat = grandBrigade and grandBrigade:FindFirstChild("FakeVehicleSeat")

            if fakeVehicleSeat then
              tweenManager:topos(fakeVehicleSeat.CFrame * CFrame.new(0, 0, 2), true)
            else
              tweenManager:topos(CFrame.new(5616, 402, 4478), true)
            end

            local bonusMomentsRemoteFunction7 = v5.Remotes:FindFirstChild("BonusMomentsRemoteFunction")

            if bonusMomentsRemoteFunction7 then
              bonusMomentsRemoteFunction7:InvokeServer("Fountain Pipe Repair", "TurnIn")
            end
          end
        elseif not v735["Sea1/Colosseum/King's Apprentice"] then
          kingSApprentice = v4:FindFirstChild("King's Apprentice")

          local startMatchHitbox = kingSApprentice
            and kingSApprentice:FindFirstChild("StartMatchHitbox")

          local vector12 = Vector3.new(-1726.6, 9.87, -3250.5)

          pcall(function()
            if kingSApprentice then
              v6565 = kingSApprentice:GetAttribute("MatchActive") == true
            end
          end)

          local v753 = nil
          local huge16 = math.huge
          local enemies9 = v4:FindFirstChild("Enemies")

          if enemies9 then
            for index97, value191 in ipairs(enemies9:GetChildren()) do
              local humanoid25 = value191:FindFirstChildOfClass("Humanoid")

              local humanoidRootPart49 = value191:FindFirstChild("HumanoidRootPart")
                or value191.PrimaryPart

              if humanoid25
                and humanoid25.Health > 0
                and humanoidRootPart49
                and ((humanoidRootPart49.Position - vector12).Magnitude <= 350
                  or value191.Name == "Gladiator")
                and localPlayer:DistanceFromCharacter(humanoidRootPart49.Position) <= 15
                and localPlayer:DistanceFromCharacter(humanoidRootPart49.Position) < huge16 then
                huge16 = localPlayer:DistanceFromCharacter(humanoidRootPart49.Position)
                v753 = value191
              end
            end
          end

          if not v753 then
            pcall(function()
              local bonusMomentsGuide = require(v5.Modules.Net):RemoteFunction("BonusMomentsGuide")

              if bonusMomentsGuide then
                bonusMomentsGuide:InvokeServer("InteractQuestGiver", "ColosseumEmperor")
              end
            end)

            local bonusMomentsRemoteEvent8 = v5.Remotes:FindFirstChild("BonusMomentsRemoteEvent")

            if bonusMomentsRemoteEvent8 then
              bonusMomentsRemoteEvent8:FireServer("King's Apprentice", "Interact")
            end

            task.wait(0.5)

            tweenManager:topos(startMatchHitbox and startMatchHitbox.CFrame * CFrame.new(0, 2, 0)
              or CFrame.new(-1726.6, 12, -3250.5), true)
          else
            subFunction:Attack(v753, true)
          end
        else
          tweenManager:topos(CFrame.new(-688, 15, 1585))

          if v33 and v33.SendNotify then
            v33:SendNotify("Secret Quests", "All Secret Quests Completed!", 5)
          end
        end
      end
    end, v24)

    f106("AutoUnlockSaber", function()
      if data.Level.Value >= 200 then
        if v4.Map.Jungle.Final.Part.CanCollide then
          if v4.Map.Jungle.QuestPlates.Door.CanCollide then
            local v754, v755 = v4.Map.Jungle.QuestPlates:GetChildren()

            for key83, value192 in next, v754, v755 do
              if value192:FindFirstChild("Button")
                and value192.Button:FindFirstChild("TouchInterest") then
                tweenManager:topos(value192.Button.CFrame)
              end
            end

            return
          elseif not v4.Map.Desert.Burn.Part.CanCollide then
            if commF:InvokeServer("ProQuestProgress", "RichSon") ~= 0
              and commF:InvokeServer("ProQuestProgress", "RichSon") ~= 1 then
              if not utilities:CheckToolName("Cup") then
                if (localPlayer.Character.HumanoidRootPart.Position
                    - CFrame.new(1112, 5, 4365).Position).Magnitude
                  < 5 then
                  tweenManager:topos(CFrame.new(1114, 8, 4365))

                  firetouchinterest(
                    v4.Map.Desert.Cup, localPlayer.Character.HumanoidRootPart, 0
                  )

                  firetouchinterest(
                    v4.Map.Desert.Cup, localPlayer.Character.HumanoidRootPart, 1
                  )

                  return
                end

                tweenManager:topos(CFrame.new(1112, 5, 4365))
                return
              end

              utilities:EquipTool("Cup")

              if utilities:CheckToolName("Cup")
                and utilities:CheckToolName("Cup").Handle:FindFirstChild("TouchInterest") then
                commF:InvokeServer(
                  "ProQuestProgress", "FillCup", localPlayer.Character:FindFirstChild("Cup")
                )

                commF:InvokeServer("ProQuestProgress", "SickMan")
              end

              return
            elseif commF:InvokeServer("ProQuestProgress", "RichSon") == 0 then
              local mobLeader = utilities:GetEnemies("Mob Leader")

              if mobLeader then
                return subFunction:Attack(mobLeader)
              end

              return
            elseif commF:InvokeServer("ProQuestProgress", "RichSon") == 1 then
              if not utilities:CheckToolName("Relic") then
                if (localPlayer.Character.HumanoidRootPart.Position - CFrame.new(-1404, 30, 5)).Magnitude
                  > 8 then
                  tweenManager:topos(CFrame.new(-1404, 30, 5))
                else
                  commF:InvokeServer("ProQuestProgress", "RichSon")
                end
              else
                utilities:EquipTool("Relic")
                tweenManager:topos(CFrame.new(-1405, 30, 5))
              end
            end
          else
            if not utilities:CheckToolName("Torch") and v4.Map.Desert.Burn.Part.CanCollide then
              tweenManager:topos(v4.Map.Jungle.Torch.CFrame)
              return
            end

            utilities:EquipTool("Torch")

            if (localPlayer.Character.HumanoidRootPart.Position
                - CFrame.new(1115, 5, 4349).Position).Magnitude
              < 5 then
              tweenManager:topos(CFrame.new(1115, 5, 4351))

              firetouchinterest(localPlayer.Character.Torch.Handle, v4.Map.Desert.Burn.Fire, 0)
              firetouchinterest(localPlayer.Character.Torch.Handle, v4.Map.Desert.Burn.Fire, 1)

              return
            end

            tweenManager:topos(CFrame.new(1115, 5, 4349))
            return
          end
        else
          local saberExpert = utilities:GetEnemies("Saber Expert")

          if saberExpert then
            return subFunction:Attack(saberExpert)
          end

          return
        end
      else
        return
      end
    end, v24)

    f106("AutoBartiloQuest", function()
      if level.Value >= 850 then
        if commF:InvokeServer("BartiloQuestProgress", "Bartilo") == 0 then
          if VerifyQuest("Swan Pirates") and VerifyQuest("50")
            and localPlayer.PlayerGui.Main.Quest.Visible then
            local swanPirate = utilities:GetEnemies("Swan Pirate")

            if swanPirate then
              return subFunction:Attack(swanPirate, true)
            end

            utilities:MobsNextSpawn("Swan Pirate")
            return
          end

          if (localPlayer.Character.HumanoidRootPart.Position
              - CFrame.new(-456.28952, 73.0200958, 299.895966).Position).Magnitude
            > 8 then
            tweenManager:topos(CFrame.new(-456.28952, 73.0200958, 299.895966))
          else
            commF:InvokeServer("StartQuest", "BartiloQuest", 1)
          end

          return
        elseif commF:InvokeServer("BartiloQuestProgress", "Bartilo") == 1 then
          if utilities:CheckMon("Jeremy") then
            local jeremy = utilities:GetEnemies("Jeremy")

            if jeremy then
              return subFunction:Attack(jeremy)
            end
          else
            v33:SendNotify("Bartilo Quest", "boss jeremy, not spawned", 8)
          end

          return
        elseif commF:InvokeServer("BartiloQuestProgress", "Bartilo") == 2 then
          if (localPlayer.Character.HumanoidRootPart.Position
              - Vector3.new(-1835.65, 10.4325, 1679.75)).Magnitude
            > 100 then
            tweenManager:topos(CFrame.new(-1835.65, 10.4325, 1679.75))
          else
            localPlayer.Character.HumanoidRootPart.CFrame = map.Dressrosa.BartiloPlates[gameData:PlatesBartilo()].CFrame
            task.wait()

            firetouchinterest(
              map.Dressrosa.BartiloPlates[gameData:PlatesBartilo()],
              localPlayer.Character.HumanoidRootPart, 0
            )

            firetouchinterest(
              map.Dressrosa.BartiloPlates[gameData:PlatesBartilo()],
              localPlayer.Character.HumanoidRootPart, 1
            )
          end
        elseif commF:InvokeServer("BartiloQuestProgress", "Bartilo") == 3 then
          v33:SendNotify("Bartilo Quest", "Quest Completed", 8)
        end
      else
        return
      end
    end, v25)

    local v756 = 0

    f106("AutoChest", function()
      local detectChest = gameData:DetectChest()

      if not detectChest then
        gameData.CurrentChest = nil

        if v19.AutoHopChest then
          if v756 >= (tonumber(v19.ChestHopCount) or 10) then
            v756 = 0
            local v757 = tonumber(v19.HopDelay) or 10

            v33:SendNotify(
              "Chest Farm", "Target reached. Hopping in " .. math.floor(v757) .. "s...",
              math.min(math.floor(v757), 5)
            )

            utilities:ServerHop(v757)
            task.wait(v757 + 5)
          end
        end

        return
      else
        local character34 = localPlayer.Character

        local humanoidRootPart50 = character34

        humanoidRootPart50 = character34
          and localPlayer.Character:FindFirstChild("HumanoidRootPart")

        if not humanoidRootPart50 then
          return
        else
          if gameData.CurrentChest ~= detectChest then
            gameData.CurrentChest = detectChest
            gameData.ChestTargetTime = tick()
            gameData.ChestNearTime = 0
          end

          local cframe18 = detectChest:IsA("BasePart") and detectChest.CFrame
            or detectChest:IsA("Model")
              and (detectChest.PrimaryPart and detectChest.PrimaryPart.CFrame
                or detectChest:GetPivot())

          if not cframe18 then
            return
          else
            local magnitude19 = (humanoidRootPart50.Position - cframe18.Position).Magnitude

            if magnitude19 <= 15 then
              if detectChest:GetAttribute("IsDisabled") == true
                or detectChest:GetAttribute("Collected") == true
                or not detectChest:FindFirstChildWhichIsA("TouchTransmitter", true)
                or not detectChest:IsDescendantOf(workspace) then
                gameData.BlacklistChest(detectChest, 90)
                gameData.VisitedChests[detectChest] = true

                v756 = v756 + 1

                gameData.CurrentChest = nil
                gameData.ChestNearTime = 0
                gameData.ChestTargetTime = 0

                tweenManager:StopTween()
                task.wait(0.15)
                return
              end

              if gameData.ChestNearTime == 0 then
                gameData.ChestNearTime = tick()
              elseif tick() - gameData.ChestNearTime > 2 then
                gameData.BlacklistChest(detectChest, 60)
                gameData.CurrentChest = nil
                gameData.ChestNearTime = 0
                gameData.ChestTargetTime = 0

                tweenManager:StopTween()
              end

              return
            else
              local v758 = math.max(30, magnitude19 / 140 + 10)

              if tick() - gameData.ChestTargetTime > v758 then
                gameData.BlacklistChest(detectChest, 60)
                gameData.CurrentChest = nil
                gameData.ChestTargetTime = 0

                tweenManager:StopTween()
                return
              end

              tweenManager:topos(cframe18 * CFrame.new(0, 1.5, 0), true)
              task.wait(0.1)

              if v19.StopChest or v19.StopHopChestIfChalice then
                if utilities:CheckToolName("God's Chalice")
                  or utilities:CheckToolName("Fist of Darkness")
                  or utilities:CheckToolName("Sweet Chalice") then
                  v19.AutoChest = false
                  v19.AutoHopChest = false
                end
              end

              return
            end
          end
        end
      end
    end, true)

    f106("AutoFactoryRaid", function()
      if utilities:CheckMon("Core") then
        local core = utilities:GetEnemies("Core")

        if core then
          return subFunction:Attack(core)
        end

        return
      end
    end, v25)

    f106("AutoFarmPirateRaid", function()
      local enemies10 = v4.Enemies
      local v759

      for key84, value193 in pairs(enemies10:GetChildren()) do
        if value193.Name ~= "rip_indra True Form" then
          local humanoid26 = value193:FindFirstChild("Humanoid")

          if humanoid26 and humanoid26.Health > 0 then
            if value193
              and value193.PrimaryPart
              and (value193.PrimaryPart.Position - Vector3.new(-5556, 314, -2988)).Magnitude
                < 700 then
              v759 = value193
            end
          end
        end
      end

      if v759 then
        return subFunction:Attack(v759, true)
      end
    end, v26)

    f106("AutoSoulReaper", function()
      local soulReaper = utilities:GetEnemies("Soul Reaper")

      if soulReaper then
        return subFunction:Attack(soulReaper)
      end

      if utilities:CheckToolName("Hallow Essence") then
        utilities:EquipTool("Hallow Essence")
        return tweenManager:topos(CFrame.new(-8932.322265625, 146.83154296875, 6062.55078125))
      end
    end, v26)

    f106("AutoGreybeard", function()
      if utilities:CheckMon("Greybeard") then
        local greybeard = utilities:GetEnemies("Greybeard")

        if greybeard then
          return subFunction:Attack(greybeard)
        end

        return
      end
    end, v24)

    f106("AutoDarkbeard", function()
      if utilities:CheckMon("Darkbeard") then
        local darkbeard = utilities:GetEnemies("Darkbeard")

        if darkbeard then
          return subFunction:Attack(darkbeard)
        end
      end

      if utilities:CheckToolName("Fist of Darkness") then
        utilities:EquipTool("Fist of Darkness")
        return tweenManager:topos(CFrame.new(3777, 14, -3499))
      end
    end, v25)

    f106("AutoCursedCaptain", function()
      if utilities:CheckMon("Cursed Captain") then
        local cursedCaptain = utilities:GetEnemies("Cursed Captain")

        if cursedCaptain then
          return subFunction:Attack(cursedCaptain)
        end

        return
      end
    end, v25)

    f106("AutoRipIndra", function()
      if utilities:CheckMon("rip_indra True Form") then
        local ripIndraTrueForm = utilities:GetEnemies("rip_indra True Form")

        if ripIndraTrueForm then
          return subFunction:Attack(ripIndraTrueForm)
        end

        if utilities:CheckToolName("God's Chalice") then
          utilities:EquipTool("God's Chalice")
          return tweenManager:topos(CFrame.new(-5561, 314, -2663))
        end

        return
      end

      return tweenManager:topos(CFrame.new(-5333, 424, -2673))
    end, v26)

    f106("AutoFarmObservation", function()
      if not v6:HasTag(localPlayer.Character, "Ken") then
        return nil
      else
        if localPlayer:GetAttribute("KenDodgesLeft") > 1 then
          remotes.CommE:FireServer("Ken", true)
        end

        local visionRadius = localPlayer:FindFirstChild("VisionRadius")
        local kenMaxDodges2 = localPlayer:GetAttribute("KenMaxDodges") or 8
        local kenDodgesLeft2 = localPlayer:GetAttribute("KenDodgesLeft") or 0

        if visionRadius and not (kenDodgesLeft2 <= 0) then
          local cframe19 = nil
          local getEnemies17 = nil

          if v24 then
            getEnemies17 = utilities:GetEnemies({ "Galley Captain" })
            cframe19 = CFrame.new(5533, 88, 4852)
          elseif v25 then
            getEnemies17 = utilities:GetEnemies({ "Lava Pirate" })
            cframe19 = CFrame.new(-5478, 16, -5247)
          elseif v26 then
            getEnemies17 = utilities:GetEnemies({ "Venomous Assailant" })
            cframe19 = CFrame.new(4731.2719, 1090.178, 1078.1713)
          end

          if getEnemies17 and getEnemies17:FindFirstChild("HumanoidRootPart") then
            if kenDodgesLeft2 >= 1 then
              tweenManager:topos(
                getEnemies17.HumanoidRootPart.CFrame * CFrame.new(3, 0, 0), true
              )
            else
              tweenManager:topos(
                getEnemies17.HumanoidRootPart.CFrame * CFrame.new(0, 50, 10), true
              )

              if kenDodgesLeft2 == 0.5 and v19.StartObsHop then
                v5.__ServerBrowser:InvokeServer(
                  "teleport", v5.__ServerBrowser:InvokeServer("getjob")
                )
              end
            end

            if kenDodgesLeft2 <= 0.5 then
              remotes.CommE:FireServer("Ken", true)

              v33:SendNotify(
                "Observation", "Dodges low! (" .. kenDodgesLeft2 .. "/" .. kenMaxDodges2 .. ")",
                10
              )
            end
          else
            tweenManager:topos(cframe19, true)
          end
        else
          v33:SendNotify("Observation", "Max Vision reached!", 10)
        end

        return
      end
    end, true)

    f106("DummyTraining", function()
      if not VerifyQuest("Training Dummy")
        and not localPlayer.PlayerGui.Main:FindFirstChild("Quest").Visible then
        return commF:InvokeServer("ArenaTrainer")
      else
        local trainingDummy = utilities:GetEnemies("Training Dummy")

        if trainingDummy then
          return subFunction:Attack(trainingDummy)
        end

        utilities:MobsNextSpawn("Training Dummy")
        return
      end
    end, v26)

    f106("AutoStartRaceV2", function()
      if not data.Race:FindFirstChild("Evolved") then
        local invokeServer9 = commF:InvokeServer("Alchemist", "1")

        if invokeServer9 == 0 or invokeServer9 == 2 then
          if localPlayer:DistanceFromCharacter(Vector3.new(-2777, 73, -3570)) <= 4 then
            commF:InvokeServer("Alchemist", invokeServer9 == 0 and "2" or "3")
          else
            tweenManager:topos(CFrame.new(-2777, 73, -3570))
          end

          return
        end

        if invokeServer9 == 1 then
          local v760 = { "Flower 1", "Flower 2", "Flower 3" }

          for index98, value194 in ipairs(v760) do
            if not utilities:CheckToolName(value194) then
              if index98 == 3 then
                local flower1 = v4:FindFirstChild("Flower1")
                local flower2 = v4:FindFirstChild("Flower2")
                local v761 = not flower1 or flower1.Transparency == 1

                local v762 = v761
                v762 = v761 and (not flower2 or flower2.Transparency == 1)

                local flower12 = utilities:CheckToolName("Flower 1")
                local flower22 = flower12
                local v763 = v762

                if flower12 then
                  flower22 = utilities:CheckToolName("Flower 2")
                end

                if flower22 or v763 then
                  local swanPirate2 = utilities:GetEnemies("Swan Pirate")

                  if swanPirate2 then
                    subFunction:Attack(swanPirate2, true)
                  else
                    utilities:MobsNextSpawn("Swan Pirate")
                  end

                  return
                end
              else
                local findFirstChild17 = v4:FindFirstChild("Flower" .. index98)

                if findFirstChild17 and findFirstChild17.Transparency ~= 1 then
                  tweenManager:topos(findFirstChild17.CFrame)
                  task.wait(0.5)
                  return
                else
                  local v764 = false

                  for i34 = index98 + 1, 2 do
                    if not utilities:CheckToolName(v760[i34]) then
                      local findFirstChild18 = v4:FindFirstChild("Flower" .. i34)

                      if findFirstChild18 and findFirstChild18.Transparency ~= 1 then
                        v764 = true
                        break
                      end
                    end
                  end

                  if not v764 then
                    tweenManager:topos(CFrame.new(-382, 73, 290))
                    v33:SendNotify("Race V1-V2 Quest", "Waiting for night time", 8)
                    return
                  end
                end
              end
            end
          end

          return
        end

        return
      end
    end, v25)

    f106("AutoStartRaceV3", function()
      local race = data.Race
      local v765, v766

      if not race:FindFirstChild("Evolved") then
        return nil
      else
        local invokeServer10 = commF:InvokeServer("Wenlocktoad", "1")

        if invokeServer10 == 0 or invokeServer10 == 2 then
          if localPlayer:DistanceFromCharacter(Vector3.new(-1992, 125, -73)) <= 4 then
            commF:InvokeServer("Wenlocktoad", invokeServer10 == 0 and "2" or "3")
          else
            tweenManager:topos(Vector3.new(-1992, 125, -73))
          end

          return
        elseif invokeServer10 == 1 then
          if data.Race.Value == "Mink" then
            functions.AutoChest.Call()
            return
          elseif data.Race.Value == "Human" then
            if checkv3boss() then
              local getEnemies18 = utilities:GetEnemies({ "Diamond", "Orbitus", "Jeremy" })

              if getEnemies18 then
                return subFunction:Attack(getEnemies18)
              end
            else
              tweenManager:topos(CFrame.new(-382, 73, 290))

              v33:SendNotify(
                "Human V3 Quest", "Diamond, Orbitus, or Jeremy not currently spawned.", 8
              )
            end

            return
          elseif data.Race.Value == "Ghoul" then
            local v767 = nil
            local huge17 = math.huge

            for key85, value195 in pairs(v3:GetChildren()) do
              if value195.Name ~= localPlayer.Name
                and not value195:GetAttribute("IslandRaiding")
                and not value195:GetAttribute("PvpDisabled") then
                local findFirstChild19 = v4.Characters:FindFirstChild(value195.Name)

                if findFirstChild19 then
                  local humanoidRootPart51 = findFirstChild19:FindFirstChild("HumanoidRootPart")
                  local humanoid27 = findFirstChild19:FindFirstChildOfClass("Humanoid")

                  if humanoidRootPart51 and humanoid27 and humanoid27.Health > 0 then
                    local v768 = value195.Data.Level.Value - localPlayer.Data.Level.Value

                    if v768 < 500 and v768 > -500 then
                      if not f19(findFirstChild19) then
                        local magnitude20 = (humanoidRootPart51.Position
                          - localPlayer.Character.HumanoidRootPart.Position).Magnitude

                        if magnitude20 < huge17 then
                          huge17 = magnitude20
                          v767 = humanoidRootPart51
                        end
                      end
                    end
                  end
                end
              end
            end

            if v767 then
              local parent5 = v767.Parent
              local humanoid28 = parent5:FindFirstChildOfClass("Humanoid")
              local v769 = v767

              repeat
                task.wait()

                utilities:AutoHaki()
                utilities:EquipWeapon()

                tweenManager:topos(v767.CFrame * CFrame.new(0, 8, 0)
                  * CFrame.Angles(math.rad(-45), 0, 0), true)

                if v769 and v769.Parent and humanoid28 and humanoid28.Health > 0 then
                  AimbotTargetInstance = parent5
                  Aimbot = v769.Position
                  f3()
                  local v770 = not v19.AutoStartRaceV3

                  v766 = v770
                  v766 = v770 or not humanoid28 or humanoid28.Health <= 0 or not v767.Parent
                else
                  AimbotTargetInstance = nil
                  Aimbot = nil
                  break
                end
              until v766

              AimbotTargetInstance = nil
              Aimbot = nil
            end
          elseif data.Race.Value == "Skypiea" then
            local v771 = nil
            local huge18 = math.huge

            for key86, value196 in pairs(v3:GetChildren()) do
              if value196.Name ~= localPlayer.Name
                and not value196:GetAttribute("IslandRaiding")
                and not value196:GetAttribute("PvpDisabled")
                and tostring(value196.Data.Race.Value) == "Skypiea" then
                local findFirstChild20 = v4.Characters:FindFirstChild(value196.Name)

                if findFirstChild20 then
                  local humanoidRootPart52 = findFirstChild20:FindFirstChild("HumanoidRootPart")
                  local humanoid29 = findFirstChild20:FindFirstChildOfClass("Humanoid")

                  if humanoidRootPart52 and humanoid29 and humanoid29.Health > 0 then
                    local v772 = value196.Data.Level.Value - localPlayer.Data.Level.Value

                    if v772 < 500 and v772 > -500 then
                      if not f19(findFirstChild20) then
                        local magnitude21 = (humanoidRootPart52.Position
                          - localPlayer.Character.HumanoidRootPart.Position).Magnitude

                        if magnitude21 < huge18 then
                          huge18 = magnitude21
                          v771 = humanoidRootPart52
                        end
                      end
                    end
                  end
                end
              end
            end

            if v771 then
              local parent6 = v771.Parent
              local humanoid30 = parent6:FindFirstChildOfClass("Humanoid")
              local v773 = v771

              repeat
                task.wait()

                utilities:AutoHaki()
                utilities:EquipWeapon()

                tweenManager:topos(v771.CFrame * CFrame.new(0, 8, 0)
                  * CFrame.Angles(math.rad(-45), 0, 0), true)

                if v773 and v773.Parent and humanoid30 and humanoid30.Health > 0 then
                  AimbotTargetInstance = parent6
                  Aimbot = v773.Position
                  f3()
                  local v774 = not v19.AutoStartRaceV3

                  v765 = v774
                  v765 = v774 or not humanoid30 or humanoid30.Health <= 0 or not v771.Parent
                else
                  AimbotTargetInstance = nil
                  Aimbot = nil
                  break
                end
              until v765

              AimbotTargetInstance = nil
              Aimbot = nil
            end
          else
            v33:SendNotify(
              "Supports Rabbit/Human/Sky V3",
              "wait for me to update all v3, love from flazhy...", 8
            )
          end
        else
          return
        end
      end
    end, v25)

    f106("AutoRaidFull", function()
      if v19.Autostopraid then
        if fragments.Value >= (tonumber(v19.FragsCap) or 10000) then
          v33._AutoRaidToggle.Update(false)
          return
        end
      end

      if localPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
        and localPlayer:GetAttribute("IslandRaiding") then
        local v775 = {}

        for index99, value197 in ipairs(v4.Enemies:GetChildren()) do
          if value197:FindFirstChild("Humanoid") and value197:FindFirstChild("HumanoidRootPart")
            and value197.Humanoid.Health > 0
            and localPlayer:DistanceFromCharacter(value197.HumanoidRootPart.Position) < 500 then
            table.insert(v775, value197)
          end
        end

        if #v775 > 0 then
          local getCurrentRaidIslandIndex = gameData:GetCurrentRaidIslandIndex()

          if v19.InstantKillLateIslands and getCurrentRaidIslandIndex
            and (getCurrentRaidIslandIndex == 4 or getCurrentRaidIslandIndex == 5) then
            f15(v775)
            task.wait(0.2)
          else
            local v776 = v775[1]

            if v776 then
              subFunction:Attack(v776, true)
            end
          end
        else
          local getRaidIslands2 = gameData:GetRaidIslands()

          if getRaidIslands2 then
            tweenManager:topos(
              CFrame.new(getRaidIslands2.Position + Vector3.new(0, 80, 0)), true
            )
          end
        end
      end

      if utilities:CheckToolName("Special Microchip")
        and not localPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
        and not gameData:GetRaidIslands() and not localPlayer:GetAttribute("IslandRaiding") then
        if v25 then
          local vector13 = Vector3.new(-6522, 308, -4658)
          tweenManager:topos(CFrame.new(vector13))

          if (waitForChild2.Position - vector13).Magnitude <= 5 then
            fireclickdetector(map.CircleIsland.RaidSummon2.Button.Main.ClickDetector)
          end
        elseif v26 then
          local vector14 = Vector3.new(-5073, 315, -3153)
          tweenManager:topos(CFrame.new(vector14))

          if (waitForChild2.Position - vector14).Magnitude <= 5 then
            fireclickdetector(map["Boat Castle"].RaidSummon2.Button.Main.ClickDetector)
          end
        end
      elseif v19.SelectRaid and v19.AutoBuyChip
        and not utilities:CheckToolName("Special Microchip") then
        if v19.AutoUnstoreBelowFruit and not utilities:Checkfruit()
          and not localPlayer:GetAttribute("IslandRaiding") then
          local getLowestFruit2 = utilities:GetLowestFruit()

          if getLowestFruit2 then
            commF:InvokeServer("LoadFruit", getLowestFruit2.StorageKey or getLowestFruit2.Name)
            task.wait(0.5)
            local checkfruit4 = utilities:Checkfruit()

            if checkfruit4 and localPlayer.Character
              and localPlayer.Character:FindFirstChildOfClass("Humanoid") then
              local findFirstChild21 = localPlayer.Backpack:FindFirstChild(checkfruit4)

              if findFirstChild21 then
                localPlayer.Character.Humanoid:EquipTool(findFirstChild21)
              end
            end
          end
        elseif not localPlayer:GetAttribute("IslandRaiding") then
          local checkfruit5 = utilities:Checkfruit()

          if checkfruit5 and localPlayer.Character
            and localPlayer.Character:FindFirstChildOfClass("Humanoid") then
            local findFirstChild22 = localPlayer.Backpack:FindFirstChild(checkfruit5)

            if findFirstChild22 then
              localPlayer.Character.Humanoid:EquipTool(findFirstChild22)
            end
          end

          commF:InvokeServer("RaidsNpc", "Select", v19.SelectRaid)
          task.wait(1)
        else
          task.wait(1)
        end
      end
    end, v25 or v26)

    local v777 = 0

    f106("AutoDungeonFull", function()
      local dungeon2 = map:FindFirstChild("Dungeon")
      local v778

      if not dungeon2 then
        return
      else
        local function f110()
          local huge19 = math.huge
          local v779 = 0
          local position48 = waitForChild2.Position
          local v780

          for i35 = 1, 100 do
            local findFirstChild23 = dungeon2:FindFirstChild(tostring(i35))

            if findFirstChild23 then
              local position49 = findFirstChild23:GetPivot().Position

              local v781 = math.sqrt((position48.X - position49.X) ^ 2
                + (position48.Z - position49.Z) ^ 2)

              local getExtentsSize2 = findFirstChild23:GetExtentsSize()

              if v781 < math.max(getExtentsSize2.X, getExtentsSize2.Z) / 2 + 300
                and v781 < huge19 then
                huge19 = v781
                v780 = findFirstChild23
                v779 = i35
              end
            end
          end

          return v780, v779
        end

        local v782, v783 = f110()

        local function f111(p247)
          local v784 = {}

          if not p247 then
            return v784
          else
            local getExtentsSize3 = p247:GetExtentsSize()
            local v785 = math.max(getExtentsSize3.X, getExtentsSize3.Z) / 2 + 300
            local position50 = p247:GetPivot().Position

            for index100, value198 in ipairs(v4.Enemies:GetChildren()) do
              if value198:IsDescendantOf(v4) and value198:FindFirstChild("Humanoid")
                and value198.Humanoid.Health > 0 and value198:FindFirstChild("HumanoidRootPart")
                and value198.Name ~= "Blank Buddy"
                and not string.find(string.lower(value198.Name), "shadow") then
                local position51 = value198.HumanoidRootPart.Position

                if math.sqrt((position50.X - position51.X) ^ 2
                    + (position50.Z - position51.Z) ^ 2)
                  < v785 then
                  table.insert(v784, value198)
                end
              end
            end

            return v784
          end
        end

        local v786 = f111(v782)

        if v19.AutoDungeonShrine and v783 == v777 then
          local getDungeonProps = gameData:GetDungeonProps(v782)

          if getDungeonProps then
            local position52 = getDungeonProps:GetPivot().Position

            if localPlayer:DistanceFromCharacter(position52) > 10 then
              tweenManager:topos(CFrame.new(position52 + Vector3.new(0, 5, 0)), true)
            else
              f3()
            end

            return
          end
        end

        if #v786 == 0 then
          local v787 = tick()

          repeat
            task.wait(0.5)

            local v788
            v788, v783 = f110()

            v782 = v788
            v786 = f111(v782)
            v778 = #v786 > 0 or tick() - v787 > 2
          until v778
        end

        if #v786 > 0 then
          v777 = v783
          local v789 = v786[1]
          local tool8 = localPlayer.Character:FindFirstChildOfClass("Tool")

          local position53 = v789

          position53 = v789 and v789:FindFirstChild("HumanoidRootPart")
            and v789.HumanoidRootPart.Position

          local position54 = v782
          position54 = v782 and v782:GetPivot().Position

          local zero2 = position54
          zero2 = position54 or position53 or Vector3.zero

          local doubleAttack = v789 and position53 and position53.Y > zero2.Y + 100 and 0
            or v19.DoubleAttack and 20
            or tool8 and tool8.ToolTip == "Blox Fruit" and tool8.Name ~= "Ice-Ice"
              and tool8.Name ~= "Light-Light" and 20
            or 30

          if v789 and v789.Parent and v789:FindFirstChild("HumanoidRootPart") then
            tweenManager:topos(CFrame.new(v789.HumanoidRootPart.Position
              + Vector3.new(0, doubleAttack, 0)), true)

            utilities:EquipWeapon()
            utilities:AutoHaki()
            utilities:BringEnemies(v789)

            subFunction:Attack(v789, true)
          end
        elseif v783 <= v777 then
          local getDungeonIslands = gameData:GetDungeonIslands()

          if getDungeonIslands
            and localPlayer:DistanceFromCharacter(getDungeonIslands.Position) > 20 then
            tweenManager:topos(
              CFrame.new(getDungeonIslands.Position + Vector3.new(0, 10, 0)), true
            )

            task.wait(1)
          end
        end

        return
      end
    end, true)

    f106("AutoUnlockDifficulties", function()
      if map:FindFirstChild("Dungeon") then
        return
      end

      pcall(function()
        game.ReplicatedStorage.DungeonShared.DataRemote:InvokeServer(
          "TryUnlockDifficulty", "Simulation", "Hard"
        )
      end)

      pcall(function()
        game.ReplicatedStorage.DungeonShared.DataRemote:InvokeServer(
          "TryUnlockDifficulty", "Simulation", "Challenge"
        )
      end)

      pcall(function() net["RF/DungeonNPCNetworkFunction"]:InvokeServer("UnlockDifficulty") end)
      pcall(function() net["RF/DungeonNPCNetworkFunction"]:InvokeServer("UnlockNext") end)
      pcall(function() net["RF/DungeonNPCNetworkFunction"]:InvokeServer("Unlock") end)

      task.wait(5)
    end, true, true)

    f106("AutoBuyTrinkets", function()
      pcall(function() v5.Remotes.AccessoryInteract:InvokeServer("d") end)
      task.wait(1.5)
    end, true, true)

    f106("AutoFuseTrinkets", function()
      local v790 = {}

      local v791, v792 = pcall(function()
        return v29:RemoteFunction("GetAllItemValues"):InvokeServer()
      end)

      if v791 and v792 then
        for key87, value199 in next, v792, nil do
          if value199.Key == "AccessoryType" and value199.Value == "Trinket"
            or value199.Key == "Type" and value199.Value == "Trinket" then
            if value199.NetworkedUID then
              table.insert(v790, value199.NetworkedUID)
            end
          end
        end
      end

      if #v790 >= 3 then
        pcall(function()
          v5.Remotes.AccessoryInteract:InvokeServer("a", v790[1], v790[2], v790[3])
        end)
      end

      task.wait(2)
    end, true, true)

    f106("AutoRefineTrinkets", function()
      local v793 = {}

      local v794, v795 = pcall(function()
        return v29:RemoteFunction("GetAllItemValues"):InvokeServer()
      end)

      if v794 and v795 then
        for key88, value200 in next, v795, nil do
          if value200.Key == "AccessoryType" and value200.Value == "Trinket"
            or value200.Key == "Type" and value200.Value == "Trinket" then
            if value200.NetworkedUID then
              table.insert(v793, value200.NetworkedUID)
            end
          end
        end
      end

      if #v793 >= 1 then
        pcall(function() v5.Remotes.AccessoryInteract:InvokeServer("c", v793[1]) end)
      end

      task.wait(2)
    end, true, true)

    f106("AutoScrapTrinkets", function()
      local getPlayerTrinketUIDs = GetPlayerTrinketUIDs and GetPlayerTrinketUIDs() or {}
      local v796

      if #getPlayerTrinketUIDs > 3 then
        v796 = {}

        for i36 = 4, math.min(#getPlayerTrinketUIDs, 10) do
          table.insert(v796, getPlayerTrinketUIDs[i36])
        end

        if #v796 > 0 then
          pcall(function() v5.Remotes.AccessoryInteract:InvokeServer("b", v796) end)
        end
      end

      task.wait(3)
    end, true, true)

    f106("AutoOpenColorsTask", function()
      if localPlayer.Character and localPlayer.Character.PrimaryPart then
        for key89, value201 in next, {
          { pos = Vector3.new(-5415, 314, -2212), color = "Pure Red" },
          { pos = Vector3.new(-4972, 336, -3720), color = "Snow White" },
          { pos = Vector3.new(-5420, 1089, -2667), color = "Winter Sky" },
        }, nil do
          if localPlayer:DistanceFromCharacter(value201.pos) < 5 then
            v5.Modules.Net["RF/FruitCustomizerRF"]:InvokeServer({
              StorageName = value201.color,
              Type = "AuraSkin",
              Context = "Equip",
            })

            break
          end
        end
      end

      if not v19.AutoFarm and not v19.AutoFarmBones and not v19.AutoFarmPrince then
        local getPathButton = gameData:GetPathButton()

        if getPathButton then
          tweenManager:topos(getPathButton.CFrame)
        elseif not v19.AutoRipIndra then
          tweenManager:topos(CFrame.new(-5119, 315, -2964))
        end
      end
    end, v26)

    f106("AutoVolcanicEvent", function()
      local prehistoricIsland = map:FindFirstChild("PrehistoricIsland")
      local v797, position55, tool9

      if not prehistoricIsland then
        return
      else
        local core2 = prehistoricIsland:FindFirstChild("Core")

        if not core2 then
          return
        else
          local interiorLava = core2:FindFirstChild("InteriorLava")

          if interiorLava then
            local parent7 = interiorLava.Parent
            interiorLava:Destroy()

            if parent7 and parent7 ~= core2 then
              parent7:Destroy()
            end
          end

          local volcanoRocks = core2:FindFirstChild("VolcanoRocks")

          if volcanoRocks and prehistoricIsland then
            for index101, value202 in ipairs(prehistoricIsland:GetDescendants()) do
              local v798 = value202
              local v799 = string.lower(v798.Name)

              if v799:find("lava") or v799:find("beam") then
                pcall(function() v798:Destroy() end)
              end
            end
          end

          local activationPrompt = core2:FindFirstChild("ActivationPrompt")

          local proximityPrompt2 = activationPrompt

          proximityPrompt2 = activationPrompt
            and activationPrompt:FindFirstChildOfClass("ProximityPrompt")

          if proximityPrompt2 and proximityPrompt2.Enabled then
            if localPlayer:DistanceFromCharacter(activationPrompt.CFrame.Position) <= 50 then
              fireproximityprompt(activationPrompt.ProximityPrompt, math.huge)
            else
              tweenManager:topos(activationPrompt.CFrame)
            end

            return
          else
            if utilities:CheckMon("Lava Golem") then
              local lavaGolem = utilities:GetEnemies("Lava Golem")

              if lavaGolem then
                local humanoidRootPart53 = lavaGolem:FindFirstChild("HumanoidRootPart")
                local humanoid31 = lavaGolem:FindFirstChildOfClass("Humanoid")

                if humanoidRootPart53 then
                  humanoidRootPart53.Velocity = Vector3.zero
                  humanoidRootPart53.AssemblyLinearVelocity = Vector3.zero
                end

                if humanoid31 then
                  humanoid31.WalkSpeed = 0
                  humanoid31.JumpPower = 0
                end

                return subFunction:Attack(lavaGolem, true)
              end
            end

            if volcanoRocks then
              for key90, value203 in pairs(volcanoRocks:GetChildren()) do
                if value203:FindFirstChild("VFXLayer")
                  and value203.VFXLayer.At0.Glow.Enabled == true then
                  position55 = value203.VFXLayer.CFrame.Position

                  local findFirstChild24 = prehistoricIsland:FindFirstChild(
                    "Meshes/volcanoisland_Plane.005", true
                  )

                  local unit = findFirstChild24
                    and (position55 - findFirstChild24.Position).Unit

                  local v800 = position55 + unit * 30

                  if findFirstChild24 and (v800 - findFirstChild24.Position).Magnitude < 40 then
                    local v801 = math.atan(unit.Z, unit.X) + tick() * 0.5
                    v797 = position55 + Vector3.new(math.cos(v801) * 30, 5, math.sin(v801) * 30)
                  else
                    v797 = v800
                  end

                  tweenManager:topos(CFrame.new(v797), true)

                  if localPlayer:DistanceFromCharacter(position55) <= 150 then
                    if v19.ShootGunVolcano then
                      local selectGunVolcano = v19.SelectGunVolcano or "Skull Guitar"

                      if not localPlayer.Character:FindFirstChild(selectGunVolcano) then
                        local findFirstChild25 = localPlayer.Backpack:FindFirstChild(selectGunVolcano)

                        local skullGuitar2 = findFirstChild25

                        skullGuitar2 = findFirstChild25
                          or localPlayer.Backpack:FindFirstChild("Skull Guitar")

                        if skullGuitar2 and localPlayer.Character:FindFirstChild("Humanoid") then
                          localPlayer.Character.Humanoid:EquipTool(skullGuitar2)
                        else
                          commF:InvokeServer("LoadItem", selectGunVolcano)
                        end

                        task.wait(0.2)
                      end

                      utilities:EquipWeapon("Gun")
                      task.wait(0.15)
                      customShoot(position55)
                      tool9 = localPlayer.Character:FindFirstChildOfClass("Tool")

                      if tool9 and tool9:FindFirstChild("RemoteEvent") then
                        pcall(function() tool9.RemoteEvent:FireServer("TAP", position55) end)
                      end
                    else
                      Aimbot = position55
                      f3()
                      Aimbot = nil
                    end
                  end

                  return
                end
              end
            end

            local prehistoricRelic = core2:FindFirstChild("PrehistoricRelic")

            if prehistoricRelic and prehistoricRelic:FindFirstChild("Shield") then
              tweenManager:topos(prehistoricRelic.Shield.CFrame + Vector3.new(0, 3, 0), true)
              return
            end

            return
          end
        end
      end
    end, v26)

    f106("AutoWhiteBelt", function()
      if localPlayer:DistanceFromCharacter(Vector3.new(5867, 1208, 870)) <= 5 then
        net["RF/InteractDragonQuest"]:InvokeServer({
          NPC = "Dojo Trainer",
          Command = "ClaimQuest",
        })

        task.wait(1)

        net["RF/InteractDragonQuest"]:InvokeServer({
          NPC = "Dojo Trainer",
          Command = "RequestQuest",
        })

        task.wait(1)
      else
        tweenManager:topos(CFrame.new(5867, 1208, 870))
      end

      local getEnemies19 = utilities:GetEnemies(CheckQuest()[2])

      if getEnemies19 then
        return subFunction:Attack(getEnemies19)
      end

      utilities:MobsNextSpawn(CheckQuest()[2])
    end, v26)

    f106("AutoPurpleBelt", function()
      if localPlayer:DistanceFromCharacter(Vector3.new(5867, 1208, 870)) <= 5 then
        net["RF/InteractDragonQuest"]:InvokeServer({
          NPC = "Dojo Trainer",
          Command = "ClaimQuest",
        })

        task.wait(1)

        net["RF/InteractDragonQuest"]:InvokeServer({
          NPC = "Dojo Trainer",
          Command = "RequestQuest",
        })

        task.wait(1)
      else
        tweenManager:topos(CFrame.new(5867, 1208, 870))
      end

      functions.AutoTaskEliteHunter.Call()
    end, v26)

    f106("AutoCollectBones", function()
      if localPlayer:GetAttribute("PrehistoricIslandParticipant") then
        if v4:FindFirstChild("DinoBone") then
          for key91, value204 in pairs(v4:GetChildren()) do
            if value204.Name == "DinoBone" then
              tweenManager:topos(value204.CFrame)
            end
          end
        end
      end
    end, v26)

    f106("AutoCollectEgg", function()
      local prehistoricIsland2 = map:FindFirstChild("PrehistoricIsland")

      if prehistoricIsland2 then
        local core3 = prehistoricIsland2:FindFirstChild("Core")

        if core3 then
          core3 = core3:FindFirstChild("SpawnedDragonEggs")
        end

        if core3 and #core3:GetChildren() > 0 then
          local v802, v803 = core3:GetChildren()

          for key92, value205 in next, v802, v803 do
            if value205.Name == "DragonEgg" then
              local molten = value205:FindFirstChild("Molten")

              if molten and molten:FindFirstChild("ProximityPrompt") then
                local proximityPrompt3 = molten.ProximityPrompt

                if proximityPrompt3.Enabled then
                  tweenManager:topos(molten.CFrame)
                  fireproximityprompt(proximityPrompt3)
                end
              end
            end
          end
        end
      end
    end, v26)

    local v804 = 1
    local v805 = tick()

    f106("AutoQuestBlaze", function()
      local emberTemplate = v4:FindFirstChild("EmberTemplate")

      if emberTemplate and emberTemplate:FindFirstChild("Part")
        and emberTemplate.Part.Position.Y > 10 then
        tweenManager:topos(emberTemplate.Part.CFrame * CFrame.new(0, 3, 0), true)
        return
      end

      if not gameData.CurrentQuest or gameData:TaskDone() then
        local v806, mobs, progress, questType = gameData:CheckQuestStatus()

        gameData.CurrentQuest = v806 and {
          HasQuest = v806,
          Mobs = mobs,
          Progress = progress,
          QuestType = questType,
        } or nil
      end

      if not gameData.CurrentQuest then
        tweenManager:topos(CFrame.new(5864, 1209, 808))
        return
      end

      if gameData.CurrentQuest.QuestType == 1
        and (gameData.CurrentQuest.Mobs == "Hydra Enforcer"
          or gameData.CurrentQuest.Mobs == "Venomous Assailant") then
        local getEnemies20 = utilities:GetEnemies(gameData.CurrentQuest.Mobs)

        if getEnemies20 then
          return subFunction:Attack(getEnemies20, true)
        end

        utilities:MobsNextSpawn(gameData.CurrentQuest.Mobs)
        return
      elseif gameData.CurrentQuest.QuestType == 2 then
        local v807 = {
          Vector3.new(5326, 1000.5, 441.52), Vector3.new(5344.88, 1000.5, 359.94),
          Vector3.new(5260.73, 1000.5, 345.5), Vector3.new(5237.99, 1000.5, 429.64),
        }

        if tick() - v805 >= 2 then
          v804 = v804 % #v807 + 1
          v805 = tick()
        end

        local v808 = v807[v804]
        local character35 = localPlayer.Character

        local humanoidRootPart54 = character35

        humanoidRootPart54 = character35
          and localPlayer.Character:FindFirstChild("HumanoidRootPart")

        if not humanoidRootPart54 then
          return
        end

        tweenManager:topos(CFrame.new(v808 + Vector3.new(0, 15, 0)), true)

        if (humanoidRootPart54.Position - v808).Magnitude > 150 then
          return
        else
          local selectGunBlaze = v19.SelectGunBlaze or "Skull Guitar"

          if not localPlayer.Character:FindFirstChild(selectGunBlaze)
            and not (localPlayer.Character:FindFirstChildOfClass("Tool")
              and localPlayer.Character:FindFirstChildOfClass("Tool").ToolTip == "Gun") then
            if localPlayer.Backpack:FindFirstChild("Skull Guitar")
              and localPlayer.Character:FindFirstChild("Humanoid") then
              localPlayer.Character.Humanoid:EquipTool(toolInBp)
            else
              commF:InvokeServer("LoadItem", selectGunBlaze)
            end

            task.wait(0.05)
          end

          utilities:EquipWeapon("Gun")
          customShoot(v808)

          if not v19.ShootGunBlaze then
            Aimbot = v808
            f3()
            Aimbot = nil
          end

          return
        end
      else
        return
      end
    end, v26)

    f106("AutoCollectFireFlowers", function()
      local fireFlowers = v4:FindFirstChild("FireFlowers")

      if fireFlowers then
        local getChildren15 = fireFlowers:GetChildren()

        for i37 = 1, #getChildren15 do
          local v809 = getChildren15[i37]
          local model = v809:IsA("Model")

          if model then
            model = v809.PrimaryPart or v809:FindFirstChildOfClass("MeshPart")
          end

          if model then
            if localPlayer:DistanceFromCharacter(model.Position) > 3 then
              tweenManager:topos(model.CFrame)
            else
              fireproximityprompt(v809.ProximityPrompt, math.huge)
              task.wait(0.5)
            end

            return
          end
        end
      end

      local forestPirate = utilities:GetEnemies("Forest Pirate")

      if forestPirate then
        return subFunction:Attack(forestPirate, true)
      end

      utilities:MobsNextSpawn("Forest Pirate")
    end, v26)

    f106("AutoTrainGear", function()
      if localPlayer.Character:FindFirstChild("RaceEnergy")
        and localPlayer.Character:FindFirstChild("RaceTransformed") then
        if localPlayer.Character.RaceEnergy.Value >= 1
          and not localPlayer.Character.RaceTransformed.Value then
          localPlayer.Backpack.Awakening.RemoteFunction:InvokeServer({ [1] = true })
        end
      end

      if data.Race.Value == "Draco" then
        commF:InvokeServer("UpgradeRace", "Buy", 2)
      else
        commF:InvokeServer("UpgradeRace", "Buy")
      end

      if v19.TrainMethod == "Bones" then
        local getEnemies21 = utilities:GetEnemies(v33.DataList.BonesList)

        if getEnemies21 then
          return subFunction:Attack(getEnemies21, true)
        end

        utilities:MobsNextSpawn("Reborn Skeleton")
        return
      elseif v19.TrainMethod == "Cakes" then
        local getEnemies22 = utilities:GetEnemies(v33.DataList.CakesList)

        if getEnemies22 then
          return subFunction:Attack(getEnemies22, true)
        end

        utilities:MobsNextSpawn("Baking Staff")
        return
      else
        return
      end
    end, v26)

    f106("TweenMGear", function()
      local mysticIsland = map:FindFirstChild("MysticIsland")

      if mysticIsland then
        local v810, v811 = mysticIsland:GetChildren()

        for key93, value206 in next, v810, v811 do
          if value206.Name == "Part" and value206:IsA("MeshPart") then
            tweenManager:topos(value206.CFrame)
          end
        end
      end
    end, v26)

    f106("AutoGetGhoulRace", function()
      if localPlayer.Data.Race.Value == "Ghoul" then
        return nil
      elseif utilities:CheckInventory("Material", "Ectoplasm") < 100 then
        local getEnemies23 = utilities:GetEnemies({
          "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer",
        })

        if getEnemies23 then
          return subFunction:Attack(getEnemies23, true)
        end

        return utilities:MobsNextSpawn("Ship Deckhand")
      elseif utilities:CheckToolName("Hellfire Torch") then
        if localPlayer:DistanceFromCharacter(Vector3.new(921, 125, 33453)) < 10 then
          commF:InvokeServer("Ectoplasm", "BuyCheck", 4)
          task.wait()
          commF:InvokeServer("Ectoplasm", "Buy", 4)
        else
          tweenManager:topos(CFrame.new(921, 125, 33453))
        end

        return
      elseif utilities:CheckMon("Cursed Captain") then
        local cursedCaptain2 = utilities:GetEnemies("Cursed Captain")

        if cursedCaptain2 then
          return subFunction:Attack(cursedCaptain2)
        end

        return utilities:MobsNextSpawn("Cursed Captain")
      else
        f6("CursedCaptain", 5)
        return
      end
    end, v25)

    f106("AutoGetCyborgRace", function()
      if data.Race.Value == "Cyborg" and commF:InvokeServer("CyborgTrainer", "Check") == 2 then
        return nil
      end

      if commF:InvokeServer("CyborgTrainer", "Check") == 1
        or map.CircleIsland and map.CircleIsland:FindFirstChild("RaidSummon")
          and map.CircleIsland.RaidSummon:FindFirstChild("Button")
          and map.CircleIsland.RaidSummon.Button:FindFirstChild("Main")
          and not map.CircleIsland.RaidSummon.Button.Main.CanCollide then
        if fragments.Value >= 2500 then
          commF:InvokeServer("CyborgTrainer", "Buy")
        else
          v33:SendNotify("Auto Cyborg Race", "Not enough fragments to buy Cyborg", 10)
        end

        return
      else
        local v812 = "Quantum Onyx Hub/" .. localPlayer.Name .. "CyborgRace.json"

        if isfolder and makefolder and not isfolder("Quantum Onyx Hub") then
          makefolder("Quantum Onyx Hub")
        end

        local v813 = nil

        if isfile and isfile(v812) then
          local v814, v815 = pcall(readfile, v812)

          if v814 and v815 and v815 ~= "" then
            v813 = v815
          end
        end

        local vector15 = Vector3.new(-5544, 229, -5938)

        if utilities:CheckToolName("Core Brain") then
          local coreBrain = localPlayer.Backpack:FindFirstChild("Core Brain")
            or localPlayer.Character and localPlayer.Character:FindFirstChild("Core Brain")

          if coreBrain and coreBrain.Parent == localPlayer.Backpack
            and localPlayer.Character:FindFirstChildOfClass("Humanoid") then
            localPlayer.Character.Humanoid:EquipTool(coreBrain)
          end

          tweenManager:topos(CFrame.new(vector15))

          if (waitForChild2.Position - vector15).Magnitude <= 8 then
            fireclickdetector(map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
            task.wait(0.5)
          end

          return
        end

        if v813 == nil and not utilities:CheckToolName("Fist of Darkness") then
          tweenManager:topos(CFrame.new(vector15))

          if (waitForChild2.Position - vector15).Magnitude <= 8 then
            fireclickdetector(map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
            task.wait(0.5)

            if localPlayer.PlayerGui:FindFirstChild("Notifications") then
              for index102, value207 in ipairs(localPlayer.PlayerGui.Notifications:GetChildren()) do
                if value207:IsA("TextLabel") and value207.Text and value207.Text ~= "" then
                  local v816 = string.lower(value207.Text)

                  if v816:find("core brain") or v816:find("supply a <core brain>")
                    or v816:find("has been processed") then
                    break
                  elseif v816:find("microchip not found") then
                    break
                  end
                end
              end
            end
          end

          return
        else
          if localPlayer.PlayerGui:FindFirstChild("Notifications") then
            for index103, value208 in ipairs(localPlayer.PlayerGui.Notifications:GetChildren()) do
              if value208:IsA("TextLabel") and value208.Text and value208.Text ~= "" then
                local v817 = string.lower(value208.Text)

                if v817:find("core brain") or v817:find("supply a <core brain>")
                  or v817:find("has been processed") then
                  v813 = "Unlocked"
                end
              end
            end
          end

          local circleIsland = map.CircleIsland

          local secretLabDoors = circleIsland
          secretLabDoors = circleIsland and map.CircleIsland:FindFirstChild("SecretLabDoors")

          if not (v813 == "Unlocked"
            or secretLabDoors and secretLabDoors:FindFirstChild("colormodel")
              and secretLabDoors.colormodel.Color.G > secretLabDoors.colormodel.Color.R) then
            if not utilities:CheckToolName("Fist of Darkness") then
              functions.AutoChest.Call()
            else
              local fistOfDarkness = localPlayer.Backpack:FindFirstChild("Fist of Darkness")
                or localPlayer.Character
                  and localPlayer.Character:FindFirstChild("Fist of Darkness")

              if fistOfDarkness and fistOfDarkness.Parent == localPlayer.Backpack
                and localPlayer.Character:FindFirstChildOfClass("Humanoid") then
                localPlayer.Character.Humanoid:EquipTool(fistOfDarkness)
              end

              tweenManager:topos(CFrame.new(vector15))

              if (waitForChild2.Position - vector15).Magnitude <= 8 then
                fireclickdetector(map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
                task.wait(0.5)
              end
            end

            return
          elseif utilities:CheckMon("Order") then
            local order = utilities:GetEnemies("Order")

            if order then
              return subFunction:Attack(order)
            end

            tweenManager:topos(CFrame.new(-6300, 16, -4997))
            return
          elseif utilities:CheckToolName("Microchip") then
            local microchip = localPlayer.Backpack:FindFirstChild("Microchip")
              or localPlayer.Character and localPlayer.Character:FindFirstChild("Microchip")

            if microchip and microchip.Parent == localPlayer.Backpack
              and localPlayer.Character:FindFirstChildOfClass("Humanoid") then
              localPlayer.Character.Humanoid:EquipTool(microchip)
            end

            tweenManager:topos(CFrame.new(vector15))

            if (waitForChild2.Position - vector15).Magnitude <= 8 then
              fireclickdetector(map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
              task.wait(1)
            end
          elseif fragments.Value >= 1000 then
            commF:InvokeServer("BlackbeardReward", "Microchip", "2")
            task.wait(1)
          else
            v33:SendNotify("Auto Cyborg Race", "Not enough fragments to buy Microchip", 10)
          end
        end
      end
    end, v25)

    f106("AutoLawRaid", function()
      if utilities:CheckMon("Order") then
        local order2 = utilities:GetEnemies("Order")

        if order2 then
          subFunction:Attack(order2)
        else
          tweenManager:topos(CFrame.new(-6300, 16, -4997))
        end

        return
      end

      if not utilities:CheckMon("Order") and not utilities:CheckToolName("Microchip") then
        commF:InvokeServer("BlackbeardReward", "Microchip", "2")
      elseif not utilities:CheckMon("Order") and utilities:CheckToolName("Microchip") then
        local vector16 = Vector3.new(-5544, 229, -5938)
        tweenManager:topos(CFrame.new(vector16))

        if (waitForChild2.Position - vector16).Magnitude <= 5 then
          fireclickdetector(map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
        end
      elseif not commF:InvokeServer("BlackbeardReward", "Microchip", "1") then
        v33:SendNotify("Auto Law Raid", "Not Enough Frags", 8)
      end
    end, v25)

    f106("AutoBuyMelee", function()
      local v818 = v35 and v35[v19.SelectMelee]

      if not v818 then
        return
      else
        local v819 = v24 and 1 or v25 and 2 or v26 and 3 or 1

        if v818.Sea and v818.Sea ~= v819 then
          return
        else
          local humanoidRootPart55 = localPlayer.Character
            and localPlayer.Character:FindFirstChild("HumanoidRootPart")

          if not humanoidRootPart55 then
            return
          else
            local v820 = DetectNpc(v818.Npc)

            if not v820 then
              return
            else
              local humanoidRootPart56 = v820:FindFirstChild("HumanoidRootPart")
                or v820.PrimaryPart or v820:FindFirstChildWhichIsA("BasePart")

              if not humanoidRootPart56 then
                return
              end

              if (humanoidRootPart55.Position - humanoidRootPart56.Position).Magnitude > 15 then
                tweenManager:topos(humanoidRootPart56.CFrame * CFrame.new(0, 0, -4), true)
              else
                local remote = v818.Remote

                if remote then
                  if typeof(remote[1]) == "table" then
                    for key94, value209 in next, remote, nil do
                      commF:InvokeServer(unpack(value209))
                      task.wait(0.15)
                    end
                  else
                    commF:InvokeServer(unpack(remote))
                  end
                end

                task.wait(0.5)
              end

              return
            end
          end
        end
      end
    end, true)

    f106("Auto_Fishing", function()
      local selectedRod = v19.SelectedRod
      local fishingRequest

      if not selectedRod then
        return
      else
        if not utilities:CheckToolName(selectedRod) then
          pcall(function()
            net:FindFirstChild("RF/JobsRemoteFunction"):InvokeServer(
              "FishingNPC", "FirstTimeFreeRod"
            )
          end)

          commF:InvokeServer("LoadItem", selectedRod, { "Gear" })
        end

        if v19.AutoCraftBait and v19.SelectedBait then
          local v821 = false

          local v822, v823 = pcall(function()
            return v29:RemoteFunction("GetAllItemValues"):InvokeServer()
          end)

          if v822 and v823 then
            local v824 = {}

            for key95, value210 in next, v823, nil do
              local v825 = tostring(value210.ItemId) .. "_" .. tostring(value210.NetworkedUID)
              v824[v825] = v824[v825] or { ItemId = value210.ItemId, Attributes = {} }

              if value210.Value ~= nil then
                v824[v825].Attributes[value210.Key] = value210.Value
              end
            end

            for key96, value211 in next, v824, nil do
              local v826 = value211
              local v827 = nil
              local v828, v829 = pcall(function() return v30.match(v826.ItemId) end)

              if v828 and v829 and v829:isOk() then
                local unwrap4 = v829:unwrap()

                if unwrap4 and unwrap4.Index and unwrap4.Index.DebugLabel then
                  v827 = tostring(unwrap4.Index.DebugLabel)
                end
              end

              local s4 = v827
              s4 = v827 and (v827:match("^(.-)%s*%[") or v827)

              local attributes3 = v826.Attributes

              if s4 == v19.SelectedBait and attributes3.IsOwned == true
                and (attributes3.Quantity or 0) > 0 then
                commF:InvokeServer("LoadItem", s4, { "Usables" })
                v821 = true
                task.wait(0.5)
                break
              end
            end
          end

          if not v821 then
            if net["RF/Craft"] and net["RF/Craft"]:InvokeServer("Check", v19.SelectedBait) then
              net["RF/Craft"]:InvokeServer("Craft", v19.SelectedBait, 1, {})
              task.wait(1.5)
              commF:InvokeServer("LoadItem", v19.SelectedBait, { "Usables" })
              task.wait(0.5)
            end
          end
        end

        utilities:EquipTool(selectedRod)
        local character36 = localPlayer.Character or character

        local humanoidRootPart57 = character36
        humanoidRootPart57 = character36 and character36:FindFirstChild("HumanoidRootPart")

        if not humanoidRootPart57 then
          return
        else
          local v830 = v28(humanoidRootPart57.Position)
          local v831 = require(v5.FishReplicated.FishingClient.Config)
          local maxLaunchDistance = v831 and v831.Rod and v831.Rod.MaxLaunchDistance or 150
          local lookVector = humanoidRootPart57.CFrame.LookVector
          local position56 = character36:FindFirstChild("Head") and character36.Head.Position

          local v832 = position56
          v832 = position56 or humanoidRootPart57.Position + Vector3.new(0, 2, 0)

          local v833, v834 = v4:FindPartOnRayWithIgnoreList(Ray.new(v832, lookVector * maxLaunchDistance
            * 0.99751243781095), {
            character36, v4.Characters, v4.Enemies,
          })

          local v835, v836 = v4:FindPartOnRayWithIgnoreList(Ray.new((v834
              or humanoidRootPart57.Position + lookVector * 40)
            + Vector3.new(0, 3, 0), Vector3.new(0, -500, 0)), {
            character36, v4.Characters, v4.Enemies,
          })

          v19.LastCastLocation = Vector3.new(v834 and v834.X
            or (humanoidRootPart57.Position + lookVector * 40).X, math.max(v836 and v836.Y or v830, v830), v834 and v834.Z
            or (humanoidRootPart57.Position + lookVector * 40).Z)

          local findFirstChild26 = character36:FindFirstChild(selectedRod)

          if not findFirstChild26 then
            return
          else
            local serverState = findFirstChild26:GetAttribute("ServerState")
            local state2 = findFirstChild26:GetAttribute("State")
            local fishingReeling = localPlayer.PlayerGui:FindFirstChild("Fishing_Reeling")
            local v837 = serverState == "Biting" or state2 == "Biting"

            if fishingReeling and fishingReeling.Enabled then
              local minigame = fishingReeling:FindFirstChild("Minigame")

              local container5 = minigame
              container5 = minigame and minigame:FindFirstChild("Container")

              local reelZone = container5
              reelZone = container5 and container5:FindFirstChild("ReelZone")

              local fish = container5
              fish = container5 and container5:FindFirstChild("Fish")

              local treasure = container5
              treasure = container5 and container5:FindFirstChild("Treasure")

              local visible = v19.AutoGetChest and treasure and treasure.Visible and treasure
                or fish

              if reelZone and visible and visible.Visible then
                local v838 = visible.Position.X.Scale + visible.Size.X.Scale * 0.5
                  - (reelZone.Position.X.Scale + reelZone.Size.X.Scale * 0.5)

                if v838 > 0.03 then
                  v9:SendMouseButtonEvent(0, 0, 0, true, game, 1)
                elseif v838 < -0.03 then
                  v9:SendMouseButtonEvent(0, 0, 0, false, game, 1)
                else
                  v9:SendMouseButtonEvent(0, 0, 0, true, game, 1)
                  task.wait(0.02)
                  v9:SendMouseButtonEvent(0, 0, 0, false, game, 1)
                end
              else
                v9:SendMouseButtonEvent(0, 0, 0, true, game, 1)
                task.wait(0.05)
                v9:SendMouseButtonEvent(0, 0, 0, false, game, 1)
              end

              fishingRequest = v5:FindFirstChild("FishReplicated")
                and v5.FishReplicated:FindFirstChild("FishingRequest")

              if fishingRequest then
                if v19.AutoGetChest then
                  pcall(function() fishingRequest:InvokeServer("Catch", 1, 1) end)
                else
                  pcall(function() fishingRequest:InvokeServer("Catch", 1) end)
                end
              end
            elseif v837 then
              v9:SendMouseButtonEvent(0, 0, 0, true, game, 1)
              task.wait(0.08)
              v9:SendMouseButtonEvent(0, 0, 0, false, game, 1)
              task.wait(0.15)
            elseif state2 == "ReeledIn" or serverState == "ReeledIn" or not serverState
              or serverState == "Waiting" then
              v9:SendMouseButtonEvent(0, 0, 0, true, game, 1)
              local v839 = tick()

              repeat
                task.wait(0.015)

                local fishingCastMeter = localPlayer.Character
                    and localPlayer.Character:FindFirstChild("Fishing_Cast Meter")
                  or v4:FindFirstChild("Fishing_Cast Meter")

                local bar = fishingCastMeter and fishingCastMeter:FindFirstChild("CastMeter")
                  and fishingCastMeter.CastMeter:FindFirstChild("Bar")

                local frame4 = bar
                frame4 = bar and bar:FindFirstChild("Frame")

                if frame4 and frame4.Size.Y.Scale >= 0.95 then
                  break
                end

                continue -- Experimental: unresolved original VM jump
              until tick() - v839 >= 1.2

              v9:SendMouseButtonEvent(0, 0, 0, false, game, 1)
              task.wait(0.3)
            end

            return
          end
        end
      end
    end, true)

    local v840 = 0

    f106("AutoSlap", function()
      local fishSlapMinigame = localPlayer.PlayerGui:FindFirstChild("FishSlapMinigame")

      if fishSlapMinigame and fishSlapMinigame.Enabled then
        local bar2 = fishSlapMinigame:FindFirstChild("Bar")
        local greenZone = bar2 and bar2:FindFirstChild("GreenZone")
        local v841 = bar2 and bar2:FindFirstChild("Tick")
        local v842 = greenZone
        local slapButton = fishSlapMinigame:FindFirstChild("SlapButton")

        if greenZone then
          v842 = v841 and slapButton and tick() - v840 >= 0.1
        end

        if v842 then
          if math.abs(v841.AbsolutePosition.Y + v841.AbsoluteSize.Y * 0.5
              - (greenZone.AbsolutePosition.Y + greenZone.AbsoluteSize.Y * 0.5))
            <= greenZone.AbsoluteSize.Y * 0.45 then
            v840 = tick()

            if firesignal then
              firesignal(slapButton.Activated)
            end
          end
        end
      end
    end, true)

    f106("AutoMasterySwords", function()
      local v843, v844 = pcall(function()
        return v29:RemoteFunction("GetAllItemValues"):InvokeServer()
      end)

      if not v843 or not v844 then
        return
      else
        local v845 = {}

        for key97, value212 in next, v844, nil do
          local v846 = tostring(value212.ItemId) .. "_" .. tostring(value212.NetworkedUID)
          v845[v846] = v845[v846] or { ItemId = value212.ItemId, Attributes = {} }

          if value212.Value ~= nil then
            v845[v846].Attributes[value212.Key] = value212.Value
          end
        end

        local v847 = {}

        for key98, value213 in next, v845, nil do
          local v848 = value213
          local attributes4 = v848.Attributes

          if attributes4.IsOwned == true and attributes4.Mastery ~= nil then
            local v849, v850 = pcall(function() return v30.match(v848.ItemId) end)

            if v849 and v850 and v850:isOk() then
              local v851 = tostring(v850:unwrap().Index.DebugLabel)
              local s5 = v851:match("^(.-)%s*%[") or v851
              local v852 = swordData[s5]

              if v852 then
                table.insert(v847, {
                  Name = s5,
                  Mastery = attributes4.Mastery,
                  Order = v852.Order,
                })
              end
            end
          end
        end

        table.sort(v847, function(p248, p249)
          if p248.Order == p249.Order then
            return p248.Mastery < p249.Mastery
          end

          return p248.Order < p249.Order
        end)

        for key99, value214 in next, v847, nil do
          if utilities:CheckToolName(value214.Name) then
            if value214.Mastery < (v19.SelectSwordMastery or 600) then
              return
            end
          end
        end

        for key100, value215 in next, v847, nil do
          if value215.Mastery < (v19.SelectSwordMastery or 600) then
            if not utilities:CheckToolName(value215.Name) then
              commF:InvokeServer("LoadItem", value215.Name)
              task.wait(0.5)
            end

            return
          end
        end

        return
      end
    end, true, true)

    local v853 = {
      CFrame.new(-4602, 16, -2881), CFrame.new(-6126, 16, -2250), CFrame.new(3911, 7, -2582),
      CFrame.new(-426, 11, 5301),
    }

    f106("GetRainbowHaki", function()
      for index104, value216 in ipairs({
        "Stone", "Hydra Leader", "Kilo Admiral", "Captain Elephant", "Beautiful Pirate",
      }) do
        if VerifyQuest(value216) then
          local getEnemies24 = utilities:GetEnemies(value216)

          if getEnemies24 then
            return subFunction:Attack(getEnemies24)
          end

          utilities:MobsNextSpawn(value216)
          return
        end
      end

      if localPlayer:DistanceFromCharacter(HornedQuest.Position) <= 10 then
        commF:InvokeServer("HornedMan", "Bet")
      else
        tweenManager:topos(HornedQuest)
      end
    end, v26)

    f106("CompleteCitizenQuest", function()
      local citizenQuestProgress = commF:InvokeServer("CitizenQuestProgress")

      if citizenQuestProgress then
        local killedBandits = citizenQuestProgress.KilledBandits
        local killedBoss = citizenQuestProgress.KilledBoss

        if citizenQuestProgress.FoundTreasure then
          return nil
        elseif killedBoss then
          tweenManager:topos(CFrame.new(-12512, 340, -9872))
          return true
        elseif not killedBandits then
          local forestPirate2 = VerifyQuest("Forest Pirate")

          if forestPirate2 then
            forestPirate2 = VerifyQuest("50")
          end

          if forestPirate2 then
            local forestPirate3 = utilities:GetEnemies("Forest Pirate")

            if forestPirate3 then
              return subFunction:Attack(forestPirate3, true)
            end

            tweenManager:topos(CFrame.new(-13497, 391, -7909))
            return
          end

          if localPlayer:DistanceFromCharacter(Vector3.new(-12445, 332, -7676)) <= 8 then
            commF:InvokeServer("StartQuest", "CitizenQuest", 1)
          else
            tweenManager:topos(CFrame.new(-12445, 332, -7676))
          end

          return
        else
          local captainElephant = utilities:GetEnemies("Captain Elephant")

          if VerifyQuest("Captain Elephant") then
            if captainElephant then
              return subFunction:Attack(captainElephant)
            end

            tweenManager:topos(CFrame.new(-13382, 367, -8539))
          elseif localPlayer:DistanceFromCharacter(Vector3.new(-12445, 332, -7676)) <= 8 then
            commF:InvokeServer("CitizenQuestProgress", "Citizen")
          else
            tweenManager:topos(CFrame.new(-12445, 332, -7676))
          end

          return
        end
      else
        return
      end
    end, v26)

    f106("AutoKenV2", function()
      if not commF:InvokeServer("CitizenQuestProgress").FoundTreasure then
        functions.CompleteCitizenQuest.Call()
      end

      if not utilities:CheckToolName("Fruit Bowl") then
        if not utilities:CheckToolName("Apple") then
          for key101, value217 in pairs(v4:GetChildren()) do
            if value217.Name == "Apple" then
              tweenManager:topos(CFrame.new(value217.Handle.Position))
              task.wait()
            end
          end
        elseif not utilities:CheckToolName("Banana") then
          for key102, value218 in pairs(v4:GetChildren()) do
            if value218.Name == "Banana" then
              tweenManager:topos(CFrame.new(value218.Handle.Position))
              task.wait()
            end
          end
        elseif not utilities:CheckToolName("Pineapple") then
          for key103, value219 in pairs(v4:GetChildren()) do
            if value219.Name == "Pineapple" then
              tweenManager:topos(CFrame.new(value219.Handle.Position))
            end
          end
        end

        if utilities:CheckToolName("Banana") and utilities:CheckToolName("Apple")
          and utilities:CheckToolName("Pineapple") then
          tweenManager:topos(CFrame.new(-12445, 332, -7673))
          commF:InvokeServer("CitizenQuestProgress", "Citizen")
        end
      end

      if utilities:CheckToolName("Fruit Bowl") then
        tweenManager:topos(CFrame.new(-10920, 624, -10267))
        task.wait(0.5)
        commF:InvokeServer("KenTalk2", "Start")
        task.wait(0.1)
        commF:InvokeServer("KenTalk2", "Buy")
      end
    end, v26)

    f106("AutoDeathStep", function()
      if utilities:CheckToolName("Death Step") then
        return
      else
        local blackLeg = utilities:CheckToolName("Black Leg")

        if not blackLeg or blackLeg.Level.Value < 400 then
          v19.SelectMelee = "Black Leg"
          functions.AutoBuyMelee.Call()

          if blackLeg and blackLeg.Level.Value < 400 then
            local getEnemies25 = utilities:GetEnemies({ "Arctic Warrior", "Snow Lurker" })

            if getEnemies25 then
              return subFunction:Attack(getEnemies25)
            end

            utilities:MobsNextSpawn("Arctic Warrior")
            return
          end

          return
        end

        v19.SelectMelee = "Death Step"
        functions.AutoBuyMelee.Call()

        if v4.Map.IceCastle.Hall.LibraryDoor.PhoeyuDoor.Transparency == 0 then
          if utilities:CheckToolName("Library Key") then
            tweenManager:topos(CFrame.new(6371, 297, -6841))
            task.wait(0.3)
            commF:InvokeServer("BuyDeathStep")
            return
          else
            local awakenedIceAdmiral = utilities:GetEnemies("Awakened Ice Admiral")

            if awakenedIceAdmiral then
              return subFunction:Attack(awakenedIceAdmiral)
            end

            tweenManager:topos(CFrame.new(5669, 29, -6483))
            return
          end
        else
          return
        end
      end
    end, v25)

    f106("AutoSharkmanKarate", function()
      if utilities:CheckToolName("Sharkman Karate") then
        return
      else
        local fishmanKarate = utilities:CheckToolName("Fishman Karate")

        if not fishmanKarate or fishmanKarate.Level.Value < 400 then
          v19.SelectMelee = "Fishman Karate"
          functions.AutoBuyMelee.Call()

          if fishmanKarate and fishmanKarate.Level.Value < 400 then
            local waterFighter = utilities:GetEnemies("Water Fighter")

            if waterFighter then
              return subFunction:Attack(waterFighter)
            end

            utilities:MobsNextSpawn("Water Fighter")
            return
          end

          return
        else
          local buySharkmanKarate = commF:InvokeServer("BuySharkmanKarate")

          if type(buySharkmanKarate) == "string" and buySharkmanKarate:find("keys") then
            if utilities:CheckToolName("Water Key") then
              tweenManager:topos(CFrame.new(-2605, 239, -10315))
              task.wait(0.3)
              commF:InvokeServer("BuySharkmanKarate")
              return
            else
              local tideKeeper = utilities:GetEnemies("Tide Keeper")

              if tideKeeper then
                return subFunction:Attack(tideKeeper)
              end

              tweenManager:topos(CFrame.new(-3054, 237, -10145))
              return
            end
          else
            v19.SelectMelee = "Sharkman Karate"
            functions.AutoBuyMelee.Call()
            return
          end
        end
      end
    end, v25)

    f106("AutoElectricClaw", function()
      if utilities:CheckToolName("Electric Claw") then
        return
      else
        local electro = utilities:CheckToolName("Electro")

        if not electro or electro.Level.Value < 400 then
          v19.SelectMelee = "Electro"
          functions.AutoBuyMelee.Call()

          if electro and electro.Level.Value < 400 then
            local fishmanRaider = utilities:GetEnemies("Fishman Raider")

            if fishmanRaider then
              return subFunction:Attack(fishmanRaider)
            end

            utilities:MobsNextSpawn("Fishman Raider")
            return
          end

          return
        end

        if commF:InvokeServer("BuyElectricClaw", "Start") == nil then
          tweenManager:topos(CFrame.new(-12548, 337, -7481))
          task.wait(0.3)
        else
          v19.SelectMelee = "Electric Claw"
          functions.AutoBuyMelee.Call()
        end

        return
      end
    end, v26)

    f106("AutoDragonTalon", function()
      if utilities:CheckToolName("Dragon Talon") then
        return
      else
        local dragonClaw = utilities:CheckToolName("Dragon Claw")

        if not dragonClaw or dragonClaw.Level.Value < 400 then
          v19.SelectMelee = "Dragon Claw"
          functions.AutoBuyMelee.Call()

          if dragonClaw and dragonClaw.Level.Value < 400 then
            local rebornSkeleton = utilities:GetEnemies("Reborn Skeleton")

            if rebornSkeleton then
              return subFunction:Attack(rebornSkeleton, true)
            end

            utilities:MobsNextSpawn("Reborn Skeleton")
            return
          end

          return
        end

        if not utilities:CheckToolName("Fire Essence") then
          commF:InvokeServer("Bones", "Buy", 1, 1)
          task.wait(0.1)
        else
          v19.SelectMelee = "Dragon Talon"
          functions.AutoBuyMelee.Call()
        end

        return
      end
    end, v26)

    f106("Tweenfruit", function()
      local huge20 = math.huge
      local v854

      for index105, value220 in ipairs(v4:GetChildren()) do
        if value220:IsA("Model") and value220.Name:find("Fruit") and value220.Name ~= "Fruit1" then
          local handle4 = value220:FindFirstChild("Handle")

          local basePart10 = handle4
          basePart10 = handle4 or value220:FindFirstChildWhichIsA("BasePart")

          if basePart10 then
            local magnitude22 = waitForChild2
                and (basePart10.Position - waitForChild2.Position).Magnitude
              or 0

            if magnitude22 < huge20 then
              huge20 = magnitude22
              v854 = basePart10
            end
          end
        end
      end

      if v854 then
        tweenManager:topos(v854.CFrame)
      elseif v19.HopIfNoFruit then
        utilities:ServerHop()
      end
    end, true)

    local v855 = nil

    f106("AutoBerrySafe", function()
      local huge21 = math.huge
      local v856, v857, v858

      for index106, value221 in ipairs(v6:GetTagged("BerryBush")) do
        local parent8 = value221.Parent

        if parent8 and parent8:IsDescendantOf(v4) then
          local cframe20 = parent8:GetAttribute("CFrame")
            or parent8:IsA("Model") and parent8:GetPivot()

          for key104, value222 in pairs(value221:GetAttributes()) do
            if type(value222) == "string" and #value222 > 0
              and key104:sub(1, 12) == "_BerryCFrame" then
              local toWorldSpace2 = cframe20
              local getAttribute2 = parent8:GetAttribute(key104)

              if cframe20 then
                toWorldSpace2 = getAttribute2 and cframe20:ToWorldSpace(getAttribute2)
              end

              if toWorldSpace2 then
                local magnitude23 = waitForChild2
                    and (toWorldSpace2.Position - waitForChild2.Position).Magnitude
                  or 0

                if magnitude23 < huge21 then
                  huge21 = magnitude23
                  v856 = toWorldSpace2
                  v857 = parent8
                  v858 = key104
                end
              end
            end
          end
        end
      end

      if v857 and v858 and v856 then
        v855 = nil
        tweenManager:topos(v856)

        if waitForChild2 and (v856.Position - waitForChild2.Position).Magnitude <= 60 then
          spawn(function()
            local rfClaimBerry = net:FindFirstChild("RF/ClaimBerry")

            if rfClaimBerry then
              rfClaimBerry:InvokeServer(v857.Name, v858)
            end
          end)
        end
      elseif v19.HopIfNoBerries then
        if not v855 then
          v855 = tick()
        elseif tick() - v855 >= 5 then
          local v859 = v19 and tonumber(v19.HopDelay) or 10

          if v33 and v33.SendNotify then
            v33:SendNotify("Berry Farm", "No Berries found in server. Hopping in "
              .. tostring(math.floor(v859)) .. "s...", math.min(math.floor(v859), 5))
          end

          utilities:ServerHop(v859)
          task.wait(v859 + 5)
        end
      else
        v855 = nil
      end
    end, true)

    f106("AutoSail", function()
      local character37 = localPlayer.Character
      local humanoid32 = character37 and character37:FindFirstChildOfClass("Humanoid")

      local humanoidRootPart58 = character37
        and (character37:FindFirstChild("HumanoidRootPart") or character37.PrimaryPart)

      local v860 = not character37 or not humanoid32 or humanoid32.Health <= 0
        or not humanoidRootPart58

      local cframe21

      if v860 then
        return
      else
        local v861 = GetSelectedBoat()

        if not v861 or not IsBoatAlive(v861) then
          local tikiOutpost2 = worldOrigin.Locations:FindFirstChild("Tiki Outpost")

          local position57 = tikiOutpost2 and tikiOutpost2.Position
            or Vector3.new(-16641.5, 213.3, 435.4)

          if (humanoidRootPart58.Position - position57).Magnitude > 3000 then
            tweenManager:StopBoatTween()

            if character37:FindFirstChild("Head") then
              character37.Head:Destroy()
            else
              humanoid32.Health = 0
            end

            return
          end
        end

        local getSeaEventTargets = gameData:GetSeaEventTargets()

        local v862 = getSeaEventTargets
        v862 = getSeaEventTargets or {}

        local v863 = nil
        local v864 = nil
        local v865 = v862

        if v19.AutoFarmSeaEvents and #v865 > 0 then
          if table.find(v865, "SeaBeast") ~= nil or table.find(v865, "Sea Beast") ~= nil then
            for index107, value223 in ipairs(seaBeasts:GetChildren()) do
              if v33:IsReady(value223) then
                local humanoidRootPart59 = value223:FindFirstChild("HumanoidRootPart")

                local basePart11 = humanoidRootPart59
                basePart11 = humanoidRootPart59 or value223:FindFirstChildWhichIsA("BasePart")

                if basePart11 and localPlayer:DistanceFromCharacter(basePart11.Position) <= 1500 then
                  v864 = "SeaBeast"
                  v863 = value223
                  break
                end
              end
            end
          end

          if not v863 then
            for index108, value224 in ipairs(enemies:GetChildren()) do
              if v33:IsReady(value224) then
                for index109, value225 in ipairs(v865) do
                  if value225 ~= "SeaBeast"
                    and (string.find(value224.Name, value225)
                      or value225 == "FishBoat" and value224.Name:find("FishBoat")) then
                    local humanoidRootPart60 = value224:FindFirstChild("HumanoidRootPart")
                      or value224:FindFirstChild("Engine")
                      or value224:FindFirstChildWhichIsA("BasePart")

                    if humanoidRootPart60
                      and localPlayer:DistanceFromCharacter(humanoidRootPart60.Position) <= 1500 then
                      v863 = value224
                      v864 = value225
                      break
                    end
                  end
                end

                if v863 then
                  break
                end
              end
            end
          end
        end

        if v863 then
          tweenManager:StopBoatTween()
          local v866 = GetSelectedBoat()

          if v19.ProtectBoat and v866 then
            f18(v866, 450)
          end

          if waitForChild and waitForChild.Sit then
            waitForChild.Sit = false
            task.wait(0.05)
          end

          utilities:AutoHaki()

          if v864 == "SeaBeast" then
            if v19.UseDragonSforSeabeasts then
              utilities:EquipWeapon("Gun")
            else
              utilities:EquipWeapon()
            end

            local humanoidRootPart61 = v863:FindFirstChild("HumanoidRootPart")

            local basePart12 = humanoidRootPart61
            basePart12 = humanoidRootPart61 or v863:FindFirstChildWhichIsA("BasePart")

            if basePart12 then
              local waterBasePlane2 = workspace.Map:FindFirstChild("WaterBase-Plane")
              local y = waterBasePlane2 and waterBasePlane2.Position.Y or 0
              local dodgeSeabeast = v19.DodgefSeabeast and gameData:DodgeSeabeast()
              local v867 = dodgeSeabeast and 400 or 250
              local v868 = dodgeSeabeast and 20 or 2

              if (Vector3.new(0, basePart12.Position.Y, 0) - Vector3.new(0, y, 0)).Magnitude
                <= 175 then
                tweenManager:topos(basePart12.CFrame * CFrame.new(0, v867, v868), true)
              else
                tweenManager:topos(CFrame.new(
                  basePart12.Position.X, y + v867, basePart12.Position.Z
                ), true)
              end

              if v19.UseDragonSforSeabeasts then
                if fastAttack and fastAttack.AttackManager then
                  fastAttack.AttackManager.CurrentTarget = v863
                end

                shootGun()
              else
                f3()
              end
            end
          elseif v864 == "PirateBrigade" or v864 == "Pirate Grand Brigade"
            or v864 == "Ghost Ship" or v864 == "FishBoat" or v863:FindFirstChild("Engine") then
            local health5 = v863:FindFirstChild("Health")
            local humanoid33 = v863:FindFirstChildOfClass("Humanoid")

            local humanoid34 = humanoid33
            humanoid34 = humanoid33 or v863:FindFirstChild("Humanoid")

            local valueBase = health5
                and (health5:IsA("ValueBase") and health5.Value <= 0
                  or type(health5.Value) == "number" and health5.Value <= 0)
              or humanoid34
                and (humanoid34:IsA("Humanoid") and humanoid34.Health <= 0
                  or humanoid34:IsA("ValueBase") and humanoid34.Value <= 0)
              or v863:GetAttribute("Dead") == true
              or v863:GetAttribute("Sunk") == true

            local engine2 = v863:FindFirstChild("Engine") or v863.PrimaryPart
              or v863:FindFirstChildWhichIsA("BasePart")

            if engine2 and engine2.Position.Y < -15 then
              valueBase = true
            end

            if not valueBase and engine2 then
              if v19.UseDragonSforSeabeasts then
                utilities:EquipWeapon("Gun")

                if fastAttack and fastAttack.AttackManager then
                  fastAttack.AttackManager.CurrentTarget = v863
                end

                shootGun()
              else
                utilities:EquipWeapon()
              end

              tweenManager:topos(engine2.CFrame * CFrame.new(0, 25, 0), true)
              Aimbot = engine2.Position
              f3()
              Aimbot = nil
            end
          else
            local humanoidRootPart62 = v863:FindFirstChild("HumanoidRootPart")
              or v863.PrimaryPart

            if humanoidRootPart62 then
              if v864 == "Terror Shark" or v864 == "Terrorshark" or v863.Name:find("Terror") then
                task.wait()

                utilities:AutoHaki()
                utilities:EquipWeapon()

                if humanoidRootPart62.CFrame.Y > -3 then
                  cframe21 = CFrame.new(0, 250, 0)
                elseif gameData:TerrorDodge() then
                  cframe21 = CFrame.new(0, 150, 30)
                else
                  cframe21 = CFrame.new(0, 40, 0)
                end

                tweenManager:topos(humanoidRootPart62.CFrame * cframe21, true)
                subFunction:Attack(v863)
              else
                utilities:EquipWeapon()
                tweenManager:topos(humanoidRootPart62.CFrame * CFrame.new(0, 20, 0), true)
                subFunction:Attack(v863)
              end
            end
          end
        else
          GetSelectedBoat()
          subFunction:AutoBoatSail()
          task.wait(0.4)
        end

        return
      end
    end, v25 or v26)

    f106("AutoFindMirageIsland", function()
      if map:FindFirstChild("MysticIsland")
        or worldOrigin.Locations:FindFirstChild("Mirage Island") then
        tweenManager:StopBoatTween()
      else
        subFunction:AutoBoatSail(CFrame.new(-10000000, 31, 37016.25))
      end
    end, v26)

    f106("AutoFindKitsuneIsland", function()
      if map:FindFirstChild("KitsuneIsland")
        or worldOrigin.Locations:FindFirstChild("Kitsune Island") then
        tweenManager:StopBoatTween()

        if waitForChild.Sit then
          waitForChild.Sit = false
        end
      else
        subFunction:AutoBoatSail(CFrame.new(-10000000, 31, 37016.25))
      end
    end, v26)

    f106("AutoFindPrehistoricIsland", function()
      if map:FindFirstChild("PrehistoricIsland")
        or worldOrigin.Locations:FindFirstChild("Prehistoric Island") then
        tweenManager:StopBoatTween()

        if waitForChild.Sit then
          waitForChild.Sit = false
        end

        v33._FindPrehistoricIsland.Update(false)
      else
        subFunction:AutoBoatSail(CFrame.new(-10000000, 31, 37016.25))
      end
    end, v26)

    f106("CollectAzure", function()
      local emberTemplate2 = v4:FindFirstChild("EmberTemplate")

      if emberTemplate2 and emberTemplate2:FindFirstChild("Part") then
        tweenManager:topos(emberTemplate2.Part.CFrame)
      end
    end, v26)

    f106("AutoFinishTrial", function()
      if v19 and v19.AutoCompleteDracoTrial then
        return
      else
        local value226 = data.Race.Value

        if value226 == "Draco" or not v44[value226] then
          return
        end

        if localPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
          if value226 == "Mink" and map:FindFirstChild("MinkTrial") then
            local ceiling = map.MinkTrial.Ceiling

            if (ceiling.Position - localPlayer.Character.HumanoidRootPart.Position).Magnitude
              <= 500 then
              tweenManager:topos(ceiling.CFrame * CFrame.new(0, -5, 0))
            end
          elseif value226 == "Human" and map:FindFirstChild("HumanTrial") then
            if (localPlayer.Character.HumanoidRootPart.Position
                - map.HumanTrial.BossSpawn.Position).Magnitude
              <= 250 then
              for index110, value227 in ipairs(enemies:GetChildren()) do
                if value227:FindFirstChild("HumanoidRootPart") and value227.Humanoid.Health > 0 then
                  if (value227.HumanoidRootPart.Position - map.HumanTrial.BossSpawn.Position).Magnitude
                    <= 200 then
                    subFunction:Attack(value227)
                    break
                  end
                end
              end
            end
          elseif value226 == "Ghoul" and map:FindFirstChild("GhoulTrial") then
            if (localPlayer.Character.HumanoidRootPart.Position
                - map.GhoulTrial.BossSpawn.Position).Magnitude
              <= 250 then
              for index111, value228 in ipairs(enemies:GetChildren()) do
                if value228:FindFirstChild("HumanoidRootPart") and value228.Humanoid.Health > 0 then
                  if (value228.HumanoidRootPart.Position - map.GhoulTrial.BossSpawn.Position).Magnitude
                    <= 200 then
                    subFunction:Attack(value228, true)
                    break
                  end
                end
              end
            end
          elseif value226 == "Cyborg" and map:FindFirstChild("CyborgTrial") then
            if (localPlayer.Character.HumanoidRootPart.Position - map.CyborgTrial.Floor.Position).Magnitude
              <= 250 then
              tweenManager:topos(map.CyborgTrial.Floor.CFrame * CFrame.new(0, -70, 0), true)
            end
          elseif value226 == "Skypiea" and map:FindFirstChild("SkyTrial") then
            local finishPart = map.SkyTrial.Model.FinishPart

            if (finishPart.Position - localPlayer.Character.HumanoidRootPart.Position).Magnitude
              <= 1000 then
              tweenManager:topos(finishPart.CFrame, true)
            end
          elseif value226 == "Fishman" and map:FindFirstChild("FishmanTrial") then
            local fishmanTrial = map.FishmanTrial

            if (localPlayer.Character.HumanoidRootPart.Position
                - fishmanTrial:GetPivot().Position).Magnitude
              < 1000 then
              local trialOfWater = worldOrigin.Locations:FindFirstChild("Trial of Water")

              if trialOfWater then
                local v869, v870 = v4.SeaBeasts:GetChildren()

                for key105, value229 in next, v869, v870 do
                  if string.find(value229.Name, "SeaBeast")
                    and value229:FindFirstChild("HumanoidRootPart") then
                    if (value229.HumanoidRootPart.Position - trialOfWater.Position).Magnitude
                      <= 1500 then
                      if value229.Health.Value > 0 then
                        utilities:AutoHaki()
                        utilities:EquipWeapon()

                        local v871 = 5
                        local v872 = 150

                        if v19.DodgefSeabeast and gameData:DodgeSeabeast() then
                          v871 = math.random(-30, 30)
                          v872 = 400
                        end

                        tweenManager:topos(value229.HumanoidRootPart.CFrame
                          * CFrame.new(0, v872, v871), true)

                        Aimbot = value229.HumanoidRootPart.CFrame.Position
                        f3()
                        Aimbot = nil
                        break
                      end
                    end
                  end
                end
              end
            end
          end
        elseif v44[value226] then
          tweenManager:topos(v44[value226], true)
        end

        return
      end
    end, v26)

    f106("AutoKillPlayerinTrial", function()
      if localPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
        for key106, value230 in pairs(workspace.Characters:GetChildren()) do
          if value230.Name ~= localPlayer.Name and value230:FindFirstChild("HumanoidRootPart")
            and value230:FindFirstChild("Humanoid") and value230.Humanoid.Health > 0 then
            if (value230.HumanoidRootPart.Position
                - localPlayer.Character.HumanoidRootPart.Position).Magnitude
              < 300 then
              tweenManager:topos(value230.HumanoidRootPart.CFrame * CFrame.new(0, 20, 10), true)

              utilities:EquipWeapon()
              utilities:AutoHaki()

              break
            end
          end
        end
      end
    end, v26)

    f106("AutoChooseGear", function()
      local v873, v874 = pcall(function() return commF:InvokeServer("TempleClock", "Check") end)

      if v873 and v874 and v874.HadPoint == true or not v874 then
        for index112, value231 in ipairs({
          {}, { "Gear1" }, { "Gear2", "Omega" }, { "Gear2", "Alpha" }, { "Gear2", true },
          { "Gear2", false }, { "Gear3", "Alpha" }, { "Gear3", "Omega" }, { "Gear3", true },
          { "Gear3", false },
          {
            "Gear4",
            v874 and v874.RaceDetails and v874.RaceDetails.B == 2 and "Omega" or "Alpha",
          },
          { "Gear4", true }, { "Gear4", false }, { "Gear5", "Default" }, { "Gear5", true },
          { "Gear5", false },
        }) do
          local v875 = value231

          pcall(function()
            commF:InvokeServer("TempleClock", "SpendPoint", table.unpack(v875))
          end)
        end
      end
    end, v26)

    f106("AutoRepairBoat", function() subFunction:AutoRepairBoat() end, true)

    f106("AutoTrialDracoTP", function()
      local trialTeleport = map.PrehistoricIsland:FindFirstChild("TrialTeleport")

      if trialTeleport and trialTeleport:IsA("Part")
        and (waitForChild2.Position - trialTeleport.Position).Magnitude <= 10 then
        v33._AutoTrialDracoToggle.Update(false)
        return
      end

      if trialTeleport and trialTeleport:IsA("Part") then
        tweenManager:topos(
          CFrame.new(trialTeleport:GetPivot().Position + Vector3.new(0, 0, 0)), true
        )
      end
    end, v26)

    f106("AutoTTK", function()
      v16.ActiveSword = nil

      for index113, value232 in ipairs(v16.SwordList) do
        local checkInventory = utilities:CheckInventory("Moveset", value232)

        if checkInventory ~= nil and checkInventory > 0 and checkInventory < 300 then
          v16.ActiveSword = value232
          break
        end
      end

      if v16.ActiveSword then
        if not localPlayer.Character:FindFirstChild(v16.ActiveSword) then
          commF:InvokeServer("LoadItem", v16.ActiveSword)
        end

        utilities:EquipWeapon("Sword")
        local getEnemies26 = utilities:GetEnemies({ "Water Fighter", "Sea Soldier" })

        if getEnemies26 then
          return subFunction:Attack(getEnemies26, true)
        end

        return utilities:MobsNextSpawn("Water Fighter")
      else
        local checkInventory2 = utilities:CheckInventory("Moveset", "Shizu")
        local checkInventory3 = utilities:CheckInventory("Moveset", "Saishi")
        local checkInventory4 = utilities:CheckInventory("Moveset", "Oroshi")

        if checkInventory2 and checkInventory2 >= 300 and checkInventory3
          and checkInventory3 >= 300 and checkInventory4 and checkInventory4 >= 300 then
          commF:InvokeServer("MysteriousMan", "2")
        elseif commF:InvokeServer("LegendarySwordDealer", "1") then
          print("Buy")
          commF:InvokeServer("LegendarySwordDealer", "2")
        else
          print("Hop")
          f6("legendarysword", 2)
        end

        return
      end
    end, v25)

    f106("AutoCollectPumpkin", function()
      local humanoidRootPart63 = localPlayer.Character
        and localPlayer.Character:FindFirstChild("HumanoidRootPart")

      if not humanoidRootPart63 then
        return
      else
        utilities:AutoHaki()
        utilities:EquipWeapon()

        local getEnemies27 = utilities:GetEnemies({ "Pumpkin Snowman", "Jack o' Lantern" })

        local humanoidRootPart64 = getEnemies27
          and getEnemies27:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart64
          and (humanoidRootPart63.Position - humanoidRootPart64.Position).Magnitude <= 500 then
          subFunction:Attack(getEnemies27)
          return task.wait(0.05)
        else
          local getPumpkins2 = v33:GetPumpkins()

          if #getPumpkins2 == 0 then
            return task.wait(0.5)
          end

          for index114, value233 in ipairs(getPumpkins2) do
            if not v19.AutoCollectPumpkin then
              break
            end

            if value233 and value233.Parent then
              local getEnemies28 = utilities:GetEnemies({ "Pumpkin Snowman", "Jack o' Lantern" })

              local humanoidRootPart65 = getEnemies28

              humanoidRootPart65 = getEnemies28
                and getEnemies28:FindFirstChild("HumanoidRootPart")

              if humanoidRootPart65
                and (humanoidRootPart63.Position - humanoidRootPart65.Position).Magnitude <= 500 then
                subFunction:Attack(getEnemies28)
                return task.wait(0.05)
              end

              tweenManager:topos(
                CFrame.new(value233:GetPivot().Position + Vector3.new(0, 3, 0)), true
              )

              while v19.AutoCollectPumpkin and value233 and value233.Parent
                and (humanoidRootPart63.Position - value233:GetPivot().Position).Magnitude > 25 do
                tweenManager:topos(
                  CFrame.new(value233:GetPivot().Position + Vector3.new(0, 3, 0)), true
                )

                task.wait()
              end

              if v19.AutoCollectPumpkin and value233 and value233.Parent then
                local v876 = tick() + 3

                while v19.AutoCollectPumpkin and value233 and value233.Parent and tick() < v876 do
                  local pumpkinState4 = value233:GetAttribute("PumpkinState")

                  if pumpkinState4 == "Burst" then
                    break
                  elseif pumpkinState4 == "Awakening" then
                    local v877 = tick() + 6

                    while tick() < v877 and v19.AutoCollectPumpkin do
                      local getEnemies29 = utilities:GetEnemies({
                        "Pumpkin Snowman", "Jack o' Lantern",
                      })

                      local humanoidRootPart66 = getEnemies29

                      humanoidRootPart66 = getEnemies29
                        and getEnemies29:FindFirstChild("HumanoidRootPart")

                      if humanoidRootPart66
                        and (humanoidRootPart63.Position - humanoidRootPart66.Position).Magnitude
                          <= 500 then
                        subFunction:Attack(getEnemies29)
                      end

                      if not getEnemies29 or not getEnemies29.Parent then
                        task.wait(0.05)
                      else
                        task.wait()
                      end
                    end

                    break
                  else
                    subFunction:AttackTarget(value233)
                    task.wait()
                  end
                end
              end
            end
          end

          return
        end
      end
    end, true)

    f106("AutoTrickOrTreat", function()
      v33.SkippedDoors = v33.SkippedDoors or {}

      local f112, f113, f114, f115, halloweenEvent2, enemies11, v878, v879, v880, v881, f116,
        f117, v882, v883, func

      if not v33:IsHalloweenEventRunning() then
        if tweenManager and tweenManager.StopTween then
          tweenManager:StopTween()
        end

        return task.wait(1)
      else
        halloweenEvent2 = remotes:FindFirstChild("HalloweenEvent")

        local halloweenFunction = remotes:FindFirstChild("HalloweenFunction")
          or remotes:FindFirstChild("Func")

        enemies11 = workspace:FindFirstChild("Enemies")

        v878 = {
          "play matching", "play", "trick or treat", "trick", "treat", "candy", "oni", "yes",
          "confirm", "accept", "enter", "okay", "just a candy", "next", "continue", "give me",
          "reward",
        }

        local v884
        v884, v879 = pcall(require, v5:FindFirstChild("DialogueController"))

        if not v884 then
          v879 = nil
        end

        local v885, v886 = pcall(function()
          local controllers = v5:FindFirstChild("Controllers")
          local ui = controllers and controllers:FindFirstChild("UI")
          return require(ui and ui:FindFirstChild("ConcentrationGame"))
        end)

        v880 = v886

        if not v885 or not v880 or not v880.IsInitialized then
          v880 = nil
        end

        v881 = nil

        function f112()
          if not f116() then
            return false
          else
            local v887, v888 = pcall(v879.getActiveDialogue)

            if not v887 or not v888 then
              return false
            else
              local pageStack = v888._pageStack
              local v889 = pageStack and pageStack[#pageStack]

              if not v889 then
                return false
              else
                local options = v889._options or {}

                if #options == 0 then
                  pcall(v879.advance)
                  return true
                else
                  local v890 = nil

                  for index115, value234 in ipairs(v878) do
                    for index116, value235 in ipairs(options) do
                      if string.lower(type(value235._text) == "table"
                          and table.concat(value235._text, " ")
                        or tostring(value235._text or "")):find(
                        value234, 1, true
                      ) then
                        v890 = value235
                        break
                      end
                    end

                    if v890 then
                      break
                    end
                  end

                  return true
                end
              end
            end
          end
        end

        function f116()
          return v879 and v879.Active
        end

        local function f118()
          local dapperJackGateway3 = workspace:FindFirstChild("DapperJackGateway")
            or workspace:FindFirstChild("Map")
              and workspace.Map:FindFirstChild("DapperJackGateway")

          if dapperJackGateway3 then
            local findFirstChildWhichIsA6 = dapperJackGateway3:FindFirstChildWhichIsA(
              "ProximityPrompt", true
            )

            local parent9 = findFirstChildWhichIsA6 and findFirstChildWhichIsA6.Parent
                and findFirstChildWhichIsA6.Parent:IsA("BasePart")
                and findFirstChildWhichIsA6.Parent
              or dapperJackGateway3:FindFirstChildWhichIsA("BasePart", true)
              or dapperJackGateway3

            if parent9 then
              return parent9, findFirstChildWhichIsA6
            end
          end

          local dapperJackGateway4 = workspace:GetAttribute("DapperJackGateway")

          if typeof(dapperJackGateway4) == "Vector3"
            and workspace:GetAttribute("DapperJackActive") == true then
            return dapperJackGateway4, nil
          end

          return nil, nil
        end

        function f113()
          local playerGui6 = localPlayer and localPlayer:FindFirstChild("PlayerGui")

          if not playerGui6 then
            return false
          else
            local dialogue = playerGui6:FindFirstChild("Dialogue")
              or playerGui6:FindFirstChild("DialogueGui")
              or playerGui6:FindFirstChild("Conversation")

            if dialogue and dialogue.Enabled then
              for index117, value236 in ipairs(dialogue:GetDescendants()) do
                if value236:IsA("TextButton") and value236.Visible then
                  local lower13 = value236.Text:lower()

                  for index118, value237 in ipairs(v878) do
                    if lower13:find(value237, 1, true) then
                      utilities:ClickButton(value236)
                      return true
                    end
                  end

                  utilities:ClickButton(value236)
                  return true
                end
              end

              return false
            end

            return false
          end
        end

        function f114(p250, p251)
          if not enemies11 then
            return nil
          end

          for index119, value238 in ipairs(enemies11:GetChildren()) do
            local humanoidRootPart67 = value238:FindFirstChild("HumanoidRootPart")
              or value238.PrimaryPart

            local humanoid35 = value238:FindFirstChild("Humanoid")

            if humanoidRootPart67 and humanoid35 and humanoid35.Health > 0
              and (humanoidRootPart67.Position - p250).Magnitude <= p251 then
              return value238
            end
          end
        end

        function f115(p252)
          local v891

          if not v880 then
            return false
          else
            local v892 = tick()

            while not v880:IsOpen() and tick() - v892 < 3 do
              task.wait(0.1)
            end

            if not v880:IsOpen() then
              return false
            end

            if firesignal then
              pcall(firesignal, v880.OnComplete)
              task.wait(0.3)

              if not v880:IsOpen() then
                return true
              end
            end

            v891 = false
            local connect3 = v880.OnComplete:Connect(function() v891 = true end)
            local v893 = tick() + (p252 or 20)

            while not v891 and tick() < v893 do
              local playerGui7 = localPlayer and localPlayer:FindFirstChild("PlayerGui")

              if playerGui7 then
                local v894 = nil

                for index120, value239 in ipairs(playerGui7:GetChildren()) do
                  if value239:IsA("ScreenGui") and value239.Enabled then
                    local lower14 = value239.Name:lower()

                    if lower14:find("concentration") or lower14:find("card")
                      or lower14:find("match") then
                      v894 = value239
                      break
                    end
                  end
                end

                if v894 then
                  local v895 = {}

                  for index121, value240 in ipairs(v894:GetDescendants()) do
                    if (value240:IsA("ImageButton") or value240:IsA("TextButton"))
                      and value240.Visible then
                      local lower15 = value240.Name:lower()

                      if lower15:find("card") or lower15:find("slot") or lower15:find("tile") then
                        v895[#v895 + 1] = value240
                      end
                    end
                  end

                  for index122, value241 in ipairs(v895) do
                    utilities:ClickButton(value241)
                    task.wait(0.12)

                    if v891 then
                      break
                    end
                  end
                end
              end

              task.wait(0.25)
            end

            connect3:Disconnect()

            if v880:IsOpen() then
              pcall(function() v880:Close() end)
            end

            return v891
          end
        end

        local function f119(p253)
          local v896 = tick()
          local v897 = false
          task.wait(0.2)

          while tick() - v896 < (p253 or 6) do
            task.wait(0.2)

            if f116() then
              f112()
              v897 = true
            elseif f113() then
              v897 = true
            elseif v897 then
              break
            end
          end

          if f116() then
            pcall(v879.close)
          end

          return v897
        end

        function f117(p254)
          local character38 = localPlayer and localPlayer.Character

          local humanoidRootPart68 = character38
            and (character38:FindFirstChild("HumanoidRootPart") or character38.PrimaryPart)

          if not humanoidRootPart68 then
            return false
          else
            local v898 = f114(humanoidRootPart68.Position, p254 or 45)

            if not (v898 and v898.Parent) then
              return false
            else
              local humanoidRootPart69 = v898:FindFirstChild("HumanoidRootPart")
                or v898.PrimaryPart

              if not humanoidRootPart69 then
                return false
              end

              tweenManager:topos(CFrame.new(humanoidRootPart69.Position + Vector3.new(0, 3, 0)))

              utilities:AutoHaki()
              utilities:EquipWeapon()

              subFunction:Attack(v898)
              return true
            end
          end
        end

        local v899
        v899, v882 = f118()

        local function f120(p255, p256)
          local parent10 = p255 and p255.Parent
          local v900

          if not parent10 then
            return
          else
            local v901 = os.clock()

            repeat
              task.wait(0.25)

              if f117(45) then
                task.wait(0.1)
              end

              if f116() then
                f112()
              end

              if v880 and v880:IsOpen() then
                f115(20)
              end

              local v902 = not (p255 and p255.Parent and p255:GetAttribute("DoorOpen") == true)

              v900 = v902
              v900 = v902 or os.clock() - v901 > (p256 or 12)
            until v900

            return
          end
        end

        if v899 then
          local position58 = typeof(v899) == "Vector3" and v899 or v899.Position
          local getDistance = utilities:GetDistance(position58)

          if not getDistance or getDistance > 12 then
            tweenManager:topos(CFrame.new(position58 + Vector3.new(0, 3, 0)), true)
            return task.wait(0.2)
          end

          if v882 then
            pcall(function()
              v882.Enabled = true
              v882.HoldDuration = 0
            end)

            if fireproximityprompt then
              pcall(fireproximityprompt, v882, math.huge)
              pcall(fireproximityprompt, v882)
            end
          end

          if halloweenEvent2 then
            pcall(function() halloweenEvent2:FireServer("DapperJackArenaEnter") end)
          end

          return task.wait(0.5)
        else
          local v903 = nil

          if enemies11 then
            for index123, value242 in ipairs(enemies11:GetChildren()) do
              local humanoid36 = value242:FindFirstChild("Humanoid")

              if (value242.Name == "Hellfire Gas" or value242.Name == "Unbound Werewolf"
                  or value242.Name == "Jack o' Lantern" or value242.Name == "Dapper Jack")
                and humanoid36
                and humanoid36.Health > 0 then
                v903 = value242
                break
              end
            end
          end

          if v903 and v903.Parent then
            utilities:AutoHaki()
            utilities:EquipWeapon()

            subFunction:Attack(v903)
            return task.wait(0.1)
          else
            local ghostChase2 = workspace:FindFirstChild("GhostChase")

            local model2 = ghostChase2
            model2 = ghostChase2 and ghostChase2:FindFirstChildOfClass("Model")

            if model2 and model2.Parent then
              local character39 = localPlayer and localPlayer.Character

              local humanoidRootPart70 = character39

              humanoidRootPart70 = character39
                and character39:FindFirstChild("HumanoidRootPart")

              if v881 and humanoidRootPart70 and halloweenEvent2 then
                local pickup = v881.REACH and v881.REACH.Pickup
                local v904 = nil
                local v905 = pickup or 6
                local huge22 = math.huge
                local v906, v907 = v33:GetHalloweenDoors()

                for index124, value243 in ipairs(v907 or {}) do
                  if value243 and value243.Parent then
                    if (v881.readState and v881.readState(value243)) == "Fleeing" then
                      for key107, value244 in pairs(value243:GetAttributes()) do
                        if typeof(value244) == "Vector3" and v881.isCandyAttribute
                          and v881.isCandyAttribute(key107) then
                          local candyId = v881.candyId and v881.candyId(key107)

                          if candyId then
                            local magnitude24 = (humanoidRootPart70.Position - value244).Magnitude

                            if magnitude24 <= v905 then
                              pcall(function()
                                halloweenEvent2:FireServer(v881.COMMANDS.Candy, candyId)
                              end)
                            elseif magnitude24 < huge22 then
                              huge22 = magnitude24
                              v904 = value244
                            end
                          end
                        end
                      end
                    end
                  end
                end

                if v904 then
                  tweenManager:topos(CFrame.new(v904 + Vector3.new(0, 2, 0)), true)
                  return task.wait(0.3)
                end
              end

              local position59 = model2:GetPivot().Position
              local getDistance2 = utilities:GetDistance(position59)

              if not getDistance2 or getDistance2 > 10 then
                tweenManager:topos(CFrame.new(position59 + Vector3.new(0, 2, 0)), true)
                return task.wait(0.3)
              end

              utilities:AutoHaki()
              utilities:EquipWeapon()

              subFunction:AttackTarget(model2)
              return task.wait(0.1)
            else
              local v908, v909 = v33:GetHalloweenDoors()

              if #v908 > 0 then
                v883 = v908[1]

                if not (v883 and v883.Parent) then
                  return task.wait(0.1)
                else
                  local v910 = f14(v883)

                  if not v910 then
                    local v911 = workspace
                    v33.SkippedDoors[v883] = v911:GetServerTimeNow() + 8
                    return task.wait(0.1)
                  elseif v883:GetAttribute("DoorOpen") == true then
                    f120(v883, 15)
                    local v912 = workspace
                    v33.SkippedDoors[v883] = v912:GetServerTimeNow() + 10
                    return task.wait(0.3)
                  else
                    local proximity4 = v883:FindFirstChild("Proximity")

                    if not (proximity4 and proximity4:FindFirstChildWhichIsA("ProximityPrompt")) then
                      v883:FindFirstChildWhichIsA("ProximityPrompt", true)
                    end

                    local getDistance3 = utilities:GetDistance(v910)

                    if not getDistance3 or getDistance3 > 12 then
                      tweenManager:topos(CFrame.new(v910 + Vector3.new(0, 1.5, 0)), true)
                      return task.wait(0.25)
                    else
                      local v913 = f114(v910, 45)

                      if v913 then
                        utilities:AutoHaki()
                        utilities:EquipWeapon()

                        subFunction:Attack(v913)
                        task.wait(0.15)
                      end

                      local v914 = false

                      if halloweenFunction then
                        local v915, v916 = pcall(function()
                          return halloweenFunction:InvokeServer(v883)
                        end)

                        if v915 and v916 ~= false then
                          v914 = true
                        end
                      end

                      func = remotes:FindFirstChild("Func")

                      if func and func ~= halloweenFunction then
                        local v917, v918 = pcall(function() return func:InvokeServer(v883) end)

                        if v917 and v918 ~= false then
                          v914 = true
                        end
                      end

                      pcall(function() commF:InvokeServer("HalloweenDoor", v883) end)
                      local v919 = f119(6)

                      if v880 and v880:IsOpen() then
                        f115(20)
                      end

                      if halloweenEvent2 then
                        pcall(function() halloweenEvent2:FireServer("AcceptReward") end)
                        task.wait(0.15)
                        pcall(function() halloweenEvent2:FireServer("TreatDialogueClosed") end)
                      end

                      if v19.AutoRecallDoorMobs ~= false and halloweenEvent2 then
                        task.wait(0.2)
                        pcall(function() halloweenEvent2:FireServer("RecallDoorMobs", v883) end)
                      end

                      if v883:GetAttribute("DoorOpen") == true then
                        f120(v883, 15)
                      end

                      local cooldownUntil2 = v883:GetAttribute("DoorOpen") == true
                        or v883:GetAttribute("CooldownUntil")

                      local skippedDoors = v33.SkippedDoors

                      skippedDoors[v883] = workspace:GetServerTimeNow()
                        + ((cooldownUntil2 or v919 or v914) and 10 or 8)

                      return task.wait(0.4)
                    end
                  end
                end
              else
                if tweenManager and tweenManager.StopTween then
                  tweenManager:StopTween()
                end

                task.wait(0.5)
                return
              end
            end
          end
        end
      end
    end, true)
  end

  function v33.CoreSetup(p257)
    if p257.SetupData then
      p257:SetupData()
    end
  end

  function v33.CombatHooks(p258)
    if p258.LoadFunctions then
      p258:LoadFunctions()
    end
  end

  function v33.RuntimeServices(p259)
    if p259.LoadLoops then
      p259:LoadLoops()
    end
  end

  local function f121(p260, ...)
    local v920 = tick()
    local v921 = v33[p260]

    if v921 then
      v921(v33, ...)
    end

    print(string.format("[PersianJJS] %s initialized in %.4fs", p260, tick() - v920))
  end

  f121("CoreSetup")
  f121("CombatHooks")
  f121("RuntimeServices")

  spawn(f121, "LoadLibrary")

  spawn(function()
    task.wait(1.5)

    v33:SendNotify(
      "PersianJJS Fully Loaded", "All Functions, Modules, Dependencies, Successfully loaded.", 8
    )

    task.wait(1)
    v33:SendNotify("PersianJJS (INFO)", "PersianJJS Script is 100% Free and Keyless", 8)

    pcall(function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/flazhy/QuantumOnyx/refs/heads/main/Util/BloxFruitModule/Preload/Weebo.lua"))()
    end)
  end)

  return
end
