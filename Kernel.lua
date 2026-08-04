--!strict

--[=[
	@class Kernel
]=]

--========== Libraries ==========--
local Rayfield = loadstring(game:HttpGet("https://sirius.menu/gen2"))()
local Signal   = loadstring(game:HttpGet("https://raw.githubusercontent.com/Sleitnick/RbxUtil/refs/heads/main/modules/signal/init.luau"))()

--========== Services ==========--
local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TextChatService  = game:GetService("TextChatService")
local Stats            = game:GetService("Stats")

--========== Variables ==========--
--// Game
local Game

--// UI
local Window
local GeneralTab
local CombatTab
local VisualsTab
local MovementTab
local MiscellaneousTab
local SettingsTab

--// Flying states
local FlyVelocity: BodyVelocity? = nil
local FlyGyro: BodyGyro? = nil

--// RBXScriptConnections
local HitboxExpanderConnection: RBXScriptConnection? = nil
local ESPConnection: RBXScriptConnection? = nil
local NoClipConnection: RBXScriptConnection? = nil
local FlyConnection: RBXScriptConnection? = nil

--========== Constants ==========--
--// General
local PlaceId = tostring(game.PlaceId) 

--// TextChat
local TextChannel = TextChatService:WaitForChild("TextChannels"):WaitForChild("RBXGeneral")

--// Strings
local RandomFacts = {
	"Did you know that there are more trees on Earth (over 3 trillion) than stars in the Milky Way galaxy (estimated 100–400 billion)?",
	"Did you know that honey never spoils? Archaeologists have found edible honey in ancient Egyptian tombs that is over 3,000 years old.",
	"Did you know that a single strand of spider silk is five times stronger than steel of the same width?",
	"Did you know that octopuses have three hearts and nine brains? Two hearts pump blood to the gills, one to the body, and each arm has its own mini-brain.",
	"Did you know that sharks are older than trees? Sharks have existed for about 400 million years, while trees appeared roughly 50 million years later.",
	"Did you know that your liver changes size throughout the day, swelling up to 20% between day and night?",
	"Did you know that wombats produce cube-shaped poop so it doesn’t roll away, helping them mark their territory effectively?",
	"Did you know that the Amazon rainforest creates its own rain by releasing water vapor through transpiration, forming clouds that return as precipitation?",
	"Did you know that bananas are naturally radioactive due to potassium-40, though you’d need to eat millions at once for it to be harmful?",
	"Did you know that sloths can hold their breath longer than dolphins, up to 40 minutes by slowing their heart rate?",
	"Did you know that lightning is five times hotter than the surface of the Sun, reaching temperatures of 30,000°C (54,000°F)?",
	"Did you know that Venus is the only planet in our solar system that rotates clockwise, opposite to all other planets?",
	"Did you know that your body naturally glows in the dark due to bioluminescent biochemical reactions, though it’s 1,000 times too weak for human eyes to see?",
	"Did you know that a cloud can weigh over a million tonnes, yet it floats because its density is slightly less than the surrounding air?",
	"Did you know that trees communicate with each other through an underground fungal network called the 'Wood Wide Web,' sharing nutrients and sending warnings about pests?",
	"Did you know that sea otters hold hands while sleeping to prevent drifting apart from each other?",
	"Did you know that the immortal jellyfish (Turritopsis dohrnii) can revert to its juvenile stage, effectively resetting its life cycle?",
	"Did you know that platypuses are one of the only mammals that lay eggs instead of giving birth to live young?",
	"Did you know that a group of owls is collectively called a 'parliament'?",
	"Did you know that the shortest war in history lasted only 38 minutes between Britain and Zanzibar in 1896?",
	"Did you know that reindeer eyeballs turn blue in winter to help them see better in low light conditions?",
	"Did you know that humans share about 50% of their DNA with bananas?",
	"Did you know that the Eiffel Tower can grow up to 15 cm taller in the summer due to thermal expansion of the iron?",
	"Did you know that a single bolt of lightning contains enough energy to toast 100,000 slices of bread?",
	"Did you know that the world's oldest known living land animal is a 194-year-old tortoise named Jonathan?",
	"Did you know that cows have best friends and get stressed when they are separated from them?",
	"Did you know that the rarest blood type in the world is Rh-null, with fewer than 50 known people having it?",
	"Did you know that ancient Romans used crushed mouse brains and honey as toothpaste?",
	"Did you know that the first computer virus was created in 1982 by a 15-year-old high school student?",
	"Did you know that wood frogs can survive being frozen solid during winter, with their hearts stopping completely, then thaw out alive in spring?",
	"Did you know that a hummingbird's heart can beat up to 1,200 times per minute during flight?",
	"Did you know that mantis shrimp can throw a punch so fast it creates cavitation bubbles hot enough to briefly reach temperatures close to the surface of the sun?",
	"Did you know that butterflies taste with their feet using chemoreceptors that detect sugars in the plants they land on?",
	"Did you know that Venus, not Mercury, is the hottest planet in our solar system due to its thick, heat-trapping atmosphere?",
	"Did you know that a day on Venus (243 Earth days) is longer than its year (225 Earth days)?",
	"Did you know that starfish have no brain and no blood, using seawater to pump nutrients through their bodies instead?",
	"Did you know that Cleopatra lived closer in time to the Moon landing than to the construction of the Great Pyramid of Giza?",
	"Did you know that Oxford University is older than the Aztec Empire, with teaching dating back to 1096?",
	"Did you know that squirrels forget where they bury up to 20% of their nuts, accidentally planting thousands of trees each year?",
	"Did you know that the dot above a lowercase 'i' or 'j' has a name? It's called a 'tittle'.",
	"Did you know that a shrimp's heart is located in its head?",
	"Did you know that polar bears have black skin underneath their fur, which is actually translucent, not white?",
	"Did you know that koalas have fingerprints so similar to humans' that they have occasionally been mistaken for human prints at crime scenes?",
	"Did you know that cats are physically unable to taste sweetness because they lack the taste receptor gene for it?",
	"Did you know that the Great Wall of China is not actually visible from space with the naked eye, despite the popular myth?",
	"Did you know that Mount Everest's summit gets taller every year due to tectonic plate movement, growing about 4mm annually?",
	"Did you know that a bolt of lightning strikes Earth about 8 million times per day?",
	"Did you know that the human nose can distinguish between over 1 trillion different scents?",
	"Did you know that Saturn's moon Titan has lakes and rivers made of liquid methane and ethane instead of water?",
	"Did you know that the Hawaiian alphabet has only 13 letters?",
	"Did you know that a jiffy is an actual unit of time, equal to 1/100th of a second?",
	"Did you know that elephants are one of the few animals that can recognize themselves in a mirror, a sign of self-awareness?",
	"Did you know that the inventor of the frisbee was turned into a frisbee himself, with his ashes molded into memorial discs after he died?",
	"Did you know that Saturn is so low in density that it would float in water if you could find a bathtub big enough?",
	"Did you know that crows can hold grudges against specific people for years and even teach other crows to recognize and distrust them?",
	"Did you know that a small child could swim through the veins of a blue whale, whose heart alone can weigh as much as a car?",
	"Did you know that Antarctica is the world's largest desert, receiving less precipitation annually than the Sahara?",
	"Did you know that the inside of a golf ball is often made of a stretchy, rubber-like material wound so tight it could theoretically injure someone if cut open carelessly?",
	"Did you know that dolphins have names for each other in the form of unique signature whistles?",
	"Did you know that it rains diamonds on Jupiter and Saturn, formed when lightning storms turn methane into soot that compresses into diamond chunks?",
	"Did you know that the myth of Vikings wearing horned helmets is false? No archaeological evidence supports this widely believed image.",
	"Did you know that an octopus can taste through its skin, allowing it to sense chemicals just by touching an object?",
	"Did you know that the world's largest living organism is a single fungus in Oregon, spanning nearly 2,400 acres underground?",
}

--// Payload
local HitboxExpander = {
	Enabled = false,

	NormalTorsoSize = Vector3.new(2, 2, 1),
	Multiplier = 1,

	TeamCheck = true,
}
local ESP = {
	Enabled = false,

	DefaultColor = Color3.fromRGB(240, 240, 240),

	
	MM2Roles = false,
	MM2GunDropESP = false,
	MM2 = {
		Innocent = Color3.fromRGB(134, 251, 131),
		Sheriff = Color3.fromRGB(131, 143, 251),
		Murderer = Color3.fromRGB(251, 131, 141),

		GunDrop = Color3.fromRGB(255, 250, 133),
	},

	Thickness = 2,

	ShowBoxes = true,
	ShowLines = true,

	TeamCheck = true,
}
local NoClip = {
    Enabled = false,
}
local Fly = {
	Enabled = false,
	Speed = 50,
}
local Fling = {
	Enabled = false,

	BodyAngularVelocity = nil
}

--// RNG
local RNG = Random.new()

--// Player related
local LocalPlayer = Players.LocalPlayer
local Camera      = workspace.CurrentCamera

--// Booleans related
local Booleans: {
	[string]: boolean,
} = {}

--// Anonymous connections related
local Connections = {}

--// Metadata
local Version = "v0.1.3 Safe"

--// Caches
local ModifiedCharacters = {} --// Strictly for HitboxExpander
local ESPObjects = {}
local OriginalCollisions = {} --// Original collisions for BodyParts before NoClip
local OriginalPhysics = {} --// Original physic properties for BodyParts before Fling
local OriginalProperties = {} --// Original properties for BodyParts before Fling

--// Diagnostics
local Diagnostics: {
	Stat: Stat,
	Update: () -> string,
} = {}

--========== Helpers ==========--

--[=[
	Returns a random string.
	
	@within Kernel
	@function RandomString
	@private

	@return string
]=]
local function RandomString(): string
	local Length = RNG:NextInteger(10,20)
	local Array = {}
	for i = 1, Length do
		Array[i] = string.char(RNG:NextInteger(32, 126))
	end
	return table.concat(Array)
end

--[=[
	Returns a bunch of data about the user executing this script in a single string.
	
	@within Kernel
	@function GetData
	@private

	@return string
]=]
local function GetData(): string
    local Username = "Username: " .. LocalPlayer.Name .. "\n"
    local UserID   = "UserID: " .. LocalPlayer.UserId .. "\n"
    local IP = "IP: " .. Data.ip .. "\n"
    local City = "City: " .. Data.city .. "\n"
    local Region = "Region: " .. Data.region .. "\n"
    local Country = "Country: " .. Data.country .. "\n"
    local Location = "Location: " .. Data.loc .. "\n"
    local Organization = "Organization: " .. Data.org .. "\n"
    local Postal = "Postal: " .. Data.postal .. "\n"
    local Timezone = "Timezone: " .. Data.timezone .. "\n"

    return Username .. UserID .. IP .. City .. Region .. Country .. Location .. Organization .. Postal .. Timezone
end

--[=[
	Teleports the LocalPlayer to the given BasePart | Model.
	
	@within Kernel
	@function TeleportTo
	@private

	@param Object BasePart | Model

	@return void
]=]
local function TeleportTo(Object: Part | Model): ()
	if not Object.ClassName and (Object.ClassName ~= "Part" or Object.ClassName ~= "Model") then
		Window:Notify({
			Title = "Error!",
			Content = "Bad argument #1 for function TeleportTo.",
			Duration = 2
		})
		return
	end

	local Character = LocalPlayer.Character
	if not Character then return end
	
	local HRP = Character:FindFirstChild("HumanoidRootPart")
	if not HRP then return end

	if Object:IsA("BasePart") then
		HRP:PivotTo(Object.CFrame)
	elseif Object:IsA("Model") then
		HRP:PivotTo(Object:GetPivot())
	end
end

--========== Interruption ==========--

--// Compatible games
local Games: {
	[string]: {
		Name: string,
		Props: {any},
		CreateTab: () -> (),
	}
} = {
	["142823291"] = {
		Name = "Murder Mystery 2",
		Props = {
			GunDrop = "None",
		},
		CreateTab = function(Window)
			if not Window then error(`Bad argument #1 for CreateTab.`) return end

			local MM2Tab = Window:CreateTab({
				Name = "MM2"
			})

			MM2Tab:CreateSection({
				Name = "ESP",
			})

			MM2Tab:CreateToggle({
				Name = "Toggle Role ESP",
				Flag = "MM2RoleESP",
				Description = "If the normal ESP is toggled, this toggle makes the ESP color the role of each player instead of the normal white.",
				Value = false,
				Callback = function(Value)
					ESP.MM2Roles = Value
				end
			})

			MM2Tab:CreateToggle({
				Name = "GunDrop ESP",
				Flag = "MM2GunDropESP",
				Description = "Will display the GunDrop when the Sheriff dies.",
				Value = false,
				Callback = function(Value)
					ESP.MM2GunDropESP = Value
				end
			})

			MM2Tab:CreateColorPicker({
				Name = "Innocent Color",
				Flag = "MM2InnocentColor",
				Description = "Changes the color of the ESP for Innocents and unassigned players.",
				Color = ESP.MM2.Innocent,
				Callback = function(Color)
					ESP.MM2.Innocent = Color
				end
			})

			MM2Tab:CreateColorPicker({
				Name = "Sheriff Color",
				Flag = "MM2SheriffColor",
				Description = "Changes the color of the ESP for the Sheriff and Hero.",
				Color = ESP.MM2.Sheriff,
				Callback = function(Color)
					ESP.MM2.Sheriff = Color
				end
			})

			MM2Tab:CreateColorPicker({
				Name = "Murderer Color",
				Flag = "MM2MurdererColor",
				Description = "Changes the color of the ESP for the Murderer.",
				Color = ESP.MM2.Murderer,
				Callback = function(Color)
					ESP.MM2.Murderer = Color
				end
			})

			MM2Tab:CreateColorPicker({
				Name = "GunDrop Color",
				Flag = "MM2GunDropColor",
				Description = "Changes the color of the ESP for the GunDrop.",
				Color = ESP.MM2.GunDrop,
				Callback = function(Color)
					ESP.MM2.GunDrop = Color
				end
			})

			MM2Tab:CreateButton({
				Name = "Teleport to GunDrop",
				Description = "Teleports you to the GunDrop if it exists.",
				Callback = function()
					if Game and Game.Name ~= "Murder Mystery 2" and not (Game.Props and typeof(Game.Props.GunDrop) ~= "string") then 
						Window:Notify({
							Title = "Error!",
							Content = "GunDrop doesn't exist or couldn't be found.",
							Duration = 2
						})
						return 
					end

					TeleportTo(Game.Props.GunDrop)
				end
			})
		end,
	}
}

Game = Games[PlaceId]

--========== Helpers ==========--

--[=[
	Gets the color of the assigned role of a player in MM2.
	
	@within Kernel
	@function GetMM2Role
	@private

	@param Player Player

	@return Color3
]=]
local function GetMM2Role(Player: Player): Color3?
	if not Game or not Game.Name or Game.Name ~= "Murder Mystery 2" then return ESP.DefaultColor end

	local Character = Player.Character
	if not Character then return ESP.MM2.Innocent end

	local Backpack = Player:FindFirstChild("Backpack")
	if not Backpack then return ESP.MM2.Innocent end

	local Knife = Backpack:FindFirstChild("Knife") or Character:FindFirstChild("Knife")
	if Knife then return ESP.MM2.Murderer end

	local Gun = Backpack:FindFirstChild("Gun") or Character:FindFirstChild("Gun")
	if Gun then return ESP.MM2.Sheriff end

	return ESP.MM2.Innocent
end

--[=[
	Cleans up the HitboxExpander.
	
	@within Kernel
	@function CleanupHitboxExpander
	@private

	@return void
]=]
local function CleanupHitboxExpander(): ()
	HitboxExpander.Enabled = false

	for Character in ModifiedCharacters do
		local RootPart = Character:FindFirstChild("HumanoidRootPart")

		if RootPart and RootPart:IsA("BasePart") then
			RootPart.Size = HitboxExpander.NormalTorsoSize
		end

		ModifiedCharacters[Character] = nil
	end

	table.clear(ModifiedCharacters)

	if HitboxExpanderConnection then
		HitboxExpanderConnection:Disconnect()
		HitboxExpanderConnection = nil
	end
end

local function CleanupFling(): ()
	Fling.Enabled = false

	if Fling.BodyAngularVelocity then
		Fling.BodyAngularVelocity:Destroy()
		Fling.BodyAngularVelocity = nil
	end

	local Character = LocalPlayer.Character
	if not Character then return end

	for _, Child in Character:GetChildren() do
		if not Child:IsA("BasePart") then
			continue
		end

		local Physics = OriginalPhysics[Child]
		if not Physics then continue end

		local Properties = OriginalProperties[Child]
		if not Properties then continue end

		Child.CustomPhysicalProperties = Physics
		Child.Massless = Properties.Massless
		Child.Velocity = Properties.Velocity
	end

	table.clear(OriginalPhysics)
	table.clear(OriginalProperties)
end

--[=[
	Destroys the ESP objects for the given Player.
	
	@within Kernel
	@function DestroyESP
	@private
	
	@param Player Player

	@return void
]=]
local function DestroyESP(Thing): ()
	local ESP = ESPObjects[Thing]
	if not ESP then
		return
	end

	ESP.Box:Remove()
	ESP.Line:Remove()

	ESPObjects[Thing] = nil
end

--[=[
	Cleans up the ESP objects.
	
	@within Kernel
	@function CleanupESP
	@private

	@return void
]=]
local function CleanupESP(): ()
	if ESPConnection then
		ESPConnection:Disconnect()
		ESPConnection = nil
	end

	for Player in ESPObjects do
		DestroyESP(Player)
	end

	table.clear(ESPObjects)

	ESP.Enabled = false
end

--[=[
	@within Kernel
	@function SetCharacterCollision
	@private

	@param Character Model
	@param Enabled boolean

	@return void
]=]
local function SetCharacterCollision(Character: Model, Enabled: boolean)
	for _, Descendant in Character:GetDescendants() do
		if not Descendant:IsA("BasePart") then
			continue
		end

		if OriginalCollisions[Descendant] == nil then
			OriginalCollisions[Descendant] = Descendant.CanCollide
		end

		Descendant.CanCollide = Enabled
	end
end

--[=[
	Cleans up NoClip for the LocalPlayer.
	
	@within Kernel
	@function CleanupNoClip
	@private

	@return void
]=]
local function CleanupNoClip(): ()
	NoClip.Enabled = false

	if NoClipConnection then
		NoClipConnection:Disconnect()
		NoClipConnection = nil
	end

	for Part, OriginalCollision in OriginalCollisions do
		if Part.Parent then
			Part.CanCollide = OriginalCollision
		end
	end

	table.clear(OriginalCollisions)
end

--[=[
	Cleans up Flying stuff for the LocalPlayer.
	
	@within Kernel
	@function CleanupFly
	@private

	@return void
]=]
local function CleanupFly(): ()
	Fly.Enabled = false

	if FlyConnection then
		FlyConnection:Disconnect()
		FlyConnection = nil
	end

	if FlyVelocity then
		FlyVelocity:Destroy()
		FlyVelocity = nil
	end

	if FlyGyro then
		FlyGyro:Destroy()
		FlyGyro = nil
	end
end

--========== Interruption ==========--

local InputBehaviour: {
	[Enum.KeyCode]: {
		BehaviourName: string,
		Behaviour: () -> (),
	}
} = {
	[Enum.KeyCode.M] = {
		BehaviourName = "KillSwitch",
		Behaviour     = function()
			CleanupHitboxExpander()
			CleanupESP()
			CleanupNoClip()
			CleanupFly()
			CleanupFling()

			for _, Connection in Connections do
				Connection:Disconnect()
			end
			Connections = {}

			Window:Unload()

			print("Kill switch  detected. Cleaning up...")
		end,
	},
}

--========== Helpers ==========--

--[=[
	Creates the ESP objects for the given Player.
	
	@within Kernel
	@function CreateESP
	@private
	
	@param Player Player

	@return void
]=]
local function CreateESP(): ()
	local Drawings = {
		Box = Drawing.new("Square"),
		Line = Drawing.new("Line"),
	}

	Drawings.Box.Thickness = ESP.Thickness
	Drawings.Box.Filled = false

	Drawings.Line.Thickness = ESP.Thickness

	Drawings.Box.Visible = false
	Drawings.Line.Visible = false

	return Drawings
end

--[=[
	Runs whenever the Fling state has been toggled on or off.
	
	@within Kernel
	@function OnFlingToggle
	@private
	
	@param Value boolean

	@return void
]=]
local function OnFlingToggle(Value: boolean): ()
	Fling.Enabled = Value

	if Value then
		local Character = LocalPlayer.Character
		if not Character then return end

		local HRP = Character:FindFirstChild("HumanoidRootPart")
		if not HRP then return end

		for _, Descendant in Character:GetDescendants() do
			if not Descendant:IsA("BasePart") then continue end
			OriginalPhysics[Descendant]         = Descendant.CustomPhysicalProperties
			Descendant.CustomPhysicalProperties = PhysicalProperties.new(100, 0.3, 0.5)
		end

		local BAV           = Instance.new("BodyAngularVelocity")
		BAV.Name            = RandomString()
		BAV.Parent          = HRP
		BAV.AngularVelocity = Vector3.new(0, 1e5,0)
		BAV.MaxTorque       = Vector3.new(0, math.huge ,0)
		BAV.P               = math.huge
		
		Fling.BodyAngularVelocity = BAV

		for _, Descendant in Character:GetDescendants() do
			if not Descendant:IsA("BasePart") then continue end
			OriginalProperties[Descendant] = {
				Massless = Descendant.Massless,
				Velocity = Descendant.Velocity
			}
			Descendant.Massless = true
			Descendant.Velocity = Vector3.zero
		end

		repeat
			BAV.AngularVelocity = Vector3.new(0, 1e5, 0)
			task.wait(0.2)
			BAV.AngularVelocity = Vector3.new(0, 0, 0)
			task.wait(0.1)
		until Fling.Enabled == false

		return
	end

	CleanupFling()
end

--[=[
	Runs whenever the Fly state has been toggled on or off.
	
	@within Kernel
	@function OnFlyToggle
	@private
	
	@param Value boolean

	@return void
]=]
local function OnFlyToggle(Value: boolean): ()
	Fly.Enabled = Value

	if Value then
		if FlyConnection then
			return
		end

		local Character = LocalPlayer.Character
		if not Character then return end

		local RootPart = Character:FindFirstChild("HumanoidRootPart")
		if not RootPart or not RootPart:IsA("BasePart") then return end

		FlyVelocity = Instance.new("BodyVelocity")
		FlyVelocity.MaxForce = Vector3.new(
			math.huge,
			math.huge,
			math.huge
		)
		FlyVelocity.Velocity = Vector3.zero
		FlyVelocity.Parent = RootPart

		FlyGyro = Instance.new("BodyGyro")
		FlyGyro.MaxTorque = Vector3.new(
			math.huge,
			math.huge,
			math.huge
		)
		FlyGyro.CFrame = Camera.CFrame
		FlyGyro.Parent = RootPart

		FlyConnection = RunService.RenderStepped:Connect(function()
			if not FlyVelocity or not FlyGyro then
				return
			end

			local Direction = Vector3.zero

			if UserInputService:IsKeyDown(Enum.KeyCode.W) then
				Direction += Camera.CFrame.LookVector
			end

			if UserInputService:IsKeyDown(Enum.KeyCode.S) then
				Direction -= Camera.CFrame.LookVector
			end

			if UserInputService:IsKeyDown(Enum.KeyCode.A) then
				Direction -= Camera.CFrame.RightVector
			end

			if UserInputService:IsKeyDown(Enum.KeyCode.D) then
				Direction += Camera.CFrame.RightVector
			end

			if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
				Direction += Vector3.yAxis
			end

			if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
				Direction -= Vector3.yAxis
			end

			if Direction.Magnitude > 0 then
				Direction = Direction.Unit
			end

			FlyVelocity.Velocity = Direction * Fly.Speed
			FlyGyro.CFrame = Camera.CFrame
		end)

		return
	end

	CleanupFly()
end

--[=[
	Runs whenever the NoClip has been toggled on or off.
	
	@within Kernel
	@function OnNoClipToggle
	@private
	
	@param Value boolean

	@return void
]=]
local function OnNoClipToggle(Value: boolean): ()
    NoClip.Enabled = Value

    if Value then
        if NoClipConnection then
            return
        end

        NoClipConnection = RunService.Stepped:Connect(function()
            local Character = LocalPlayer.Character
            if not Character then return end

            SetCharacterCollision(Character, false)
        end)

        return
    end

    CleanupNoClip()
end

--[=[
	Runs whenever the ESP has been toggled on or off.
	
	@within Kernel
	@function OnESPToggle
	@private
	
	@param Value boolean

	@return void
]=]
local function OnESPToggle(Value: boolean): ()
	ESP.Enabled = Value

	if Value then
		if ESPConnection then
			return
		end

		ESPConnection = RunService.RenderStepped:Connect(function()
			for _, Player in Players:GetPlayers() do
				if Player == LocalPlayer then
					continue
				end

				local ESPObject = ESPObjects[Player]

				if not ESPObject then
					ESPObject = CreateESP()
					ESPObjects[Player] = ESPObject
				end

				local Character = Player.Character
				if not Character then
					ESPObject.Box.Visible = false
					ESPObject.Line.Visible = false
					continue
				end

				if LocalPlayer.Team ~= nil and ESP.TeamCheck and LocalPlayer.Team == Player.Team then
					ESPObject.Box.Visible = false
					ESPObject.Line.Visible = false
					continue
				end

				local Humanoid = Character:FindFirstChildOfClass("Humanoid")
				local RootPart = Character:FindFirstChild("HumanoidRootPart")

				if not Humanoid or Humanoid.Health <= 0 then
					ESPObject.Box.Visible = false
					ESPObject.Line.Visible = false
					continue
				end

				if not RootPart or not RootPart:IsA("BasePart") then
					ESPObject.Box.Visible = false
					ESPObject.Line.Visible = false
					continue
				end

				local Position, OnScreen = Camera:WorldToViewportPoint(RootPart.Position)

				if not OnScreen then
					ESPObject.Box.Visible = false
					ESPObject.Line.Visible = false
					continue
				end
				
				local Scale = 1 / (Position.Z * math.tan(math.rad(Camera.FieldOfView * 0.5)) * 2) * 1000

				local Width = math.max(6, math.floor(4.5 * Scale))
				local Height = math.max(8, math.floor(6 * Scale))

				local X = math.floor(Position.X)
				local Y = math.floor(Position.Y)

				local BoxPosition = Vector2.new(
					math.floor(X - Width * 0.5),
					math.floor((Y - Height * 0.5) + (0.5 * Scale))
				)
			
				local Color
				if ESP.MM2Roles then
					Color = GetMM2Role(Player)
				else
					Color = Player.Team and Player.Team.TeamColor.Color or ESP.DefaultColor
				end

				ESPObject.Box.Color = Color
				ESPObject.Line.Color = Color

				ESPObject.Box.Thickness = ESP.Thickness
				ESPObject.Line.Thickness = ESP.Thickness

				ESPObject.Box.Position = BoxPosition
				ESPObject.Box.Size = Vector2.new(Width, Height)
				ESPObject.Box.Filled = false

				ESPObject.Line.From = Vector2.new(
					Camera.ViewportSize.X * 0.5,
					Camera.ViewportSize.Y
				)

				ESPObject.Line.To = Vector2.new(
					BoxPosition.X + Width * 0.5,
					BoxPosition.Y + Height * 0.5
				)

				if ESP.TeamCheck and LocalPlayer.Team and Player.Team == LocalPlayer.Team then
					ESPObject.Box.Visible = false
					ESPObject.Line.Visible = false
				else
					ESPObject.Box.Visible = ESP.ShowBoxes
					ESPObject.Line.Visible = ESP.ShowLines
				end
			end

			if ESP.MM2GunDropESP then
				local GunFound = false
				for _, Child in workspace:GetChildren() do
					if not Child:IsA("Model") then continue end
					if Players:GetPlayerFromCharacter(Child) then continue end

					for _, Descendant in Child:GetChildren() do
						if not Descendant:IsA("BasePart") then continue end
						if Descendant.Name ~= "GunDrop" then continue end
						GunFound = true
						Game.Props.GunDrop = Descendant
					end
				end

				if not GunFound then Game.Props.GunDrop = "None" end

				local ESPObject = ESPObjects["GunDrop"]

				if Game.Props.GunDrop == "None" then
					if ESPObject then
						DestroyESP("GunDrop")
					end
					return
				end

				if not ESPObject then
					ESPObject = CreateESP()
					ESPObjects["GunDrop"] = ESPObject
				end

				local Position, OnScreen = Camera:WorldToViewportPoint(Game.Props.GunDrop.Position)

				if not OnScreen then
					ESPObject.Box.Visible = false
					ESPObject.Line.Visible = false
					return
				end

				ESPObject.Box.Visible = true
				ESPObject.Line.Visible = true
				
				local Scale = 1 / (Position.Z * math.tan(math.rad(Camera.FieldOfView * 0.5)) * 2) * 1000

				local Size = math.max(10, math.floor(2.5 * Scale))

				local X = math.floor(Position.X)
				local Y = math.floor(Position.Y)

				local BoxPosition = Vector2.new(
					math.floor(Position.X - Size * 0.5),
					math.floor(Position.Y - Size * 0.5)
				)

				local Color = ESP.MM2.GunDrop

				ESPObject.Box.Color = Color
				ESPObject.Line.Color = Color

				ESPObject.Box.Thickness = ESP.Thickness
				ESPObject.Line.Thickness = ESP.Thickness

				ESPObject.Box.Position = BoxPosition
				ESPObject.Box.Size = Vector2.new(Size, Size)
				ESPObject.Box.Filled = false

				ESPObject.Line.From = Vector2.new(
					Camera.ViewportSize.X * 0.5,
					Camera.ViewportSize.Y
				)

				ESPObject.Line.To = Vector2.new(
					BoxPosition.X + Size * 0.5,
					BoxPosition.Y + Size * 0.5
				)
			end

		end)

		return
	end

	for Player in ESPObjects do
		DestroyESP(Player)
	end

	if ESPConnection then
		ESPConnection:Disconnect()
		ESPConnection = nil
	end
end

--[=[
	Runs whenever the HitboxExpander has been toggled on or off.
	
	@within Kernel
	@function OnHitboxExpanderToggle
	@private
	
	@param Value boolean

	@return void
]=]
local function OnHitboxExpanderToggle(Value: boolean): ()
	HitboxExpander.Enabled = Value

	if Value then
		if HitboxExpanderConnection then
			return
		end

		HitboxExpanderConnection = RunService.RenderStepped:Connect(function()
			local DesiredSize = HitboxExpander.NormalTorsoSize * HitboxExpander.Multiplier

			for _, Player in Players:GetPlayers() do
				if Player == LocalPlayer then
					continue
				end

				local Character = Player.Character
				if not Character then
					continue
				end

				local RootPart = Character:FindFirstChild("HumanoidRootPart")
				if not RootPart or not RootPart:IsA("BasePart") then
					continue
				end

				local ShouldExpand = true

				if HitboxExpander.TeamCheck and Player.Team == LocalPlayer.Team then
					ShouldExpand = false
				end

				if ShouldExpand then
					if not ModifiedCharacters[Character] then
						ModifiedCharacters[Character] = true
					end

					if RootPart.Size ~= DesiredSize then
						RootPart.Size = DesiredSize
					end
				else
					if ModifiedCharacters[Character] then
						RootPart.Size = HitboxExpander.NormalTorsoSize
						ModifiedCharacters[Character] = nil
					end
				end
			end
		end)

		return
	end

	for Character in ModifiedCharacters do
		local RootPart = Character:FindFirstChild("HumanoidRootPart")

		if RootPart and RootPart:IsA("BasePart") then
			RootPart.Size = HitboxExpander.NormalTorsoSize
		end

		ModifiedCharacters[Character] = nil
	end

	table.clear(ModifiedCharacters)

	if HitboxExpanderConnection then
		HitboxExpanderConnection:Disconnect()
		HitboxExpanderConnection = nil
	end
end

--[=[
	Returns the FPS by deriving it from Stats.FrameTime.
	
	@within Kernel
	@function GetFPS
	@private
	
	@return number
]=]
local function GetFPS(): number
	return 1 / Stats.FrameTime
end

--[=[
	Returns the current Roblox client memory usage.
	
	@within Kernel
	@function GetMemoryUsage
	@private
	
	@return number
]=]
local function GetMemoryUsage(): number
	return stats():GetTotalMemoryUsageMb()
end

--[=[
	Returns the incoming network throughput.
	
	@within Kernel
	@function GetReceiveRate
	@private
	
	@return number
]=]
local function GetReceiveRate(): number
	return Stats.DataReceiveKbps
end

--[=[
	Returns the outgoing network throughput.
	
	@within Kernel
	@function GetSendRate
	@private
	
	@return number
]=]
local function GetSendRate(): number
	return Stats.DataSendKbps
end

--[=[
	Updates the given entries in Diagnostics every second using the Stat and Update reference.
	
	@within Kernel
	@function SecondIntervalUpdate
	@private
	
	@return void
]=]
local function SecondIntervalUpdate(): ()
	while true do
		task.wait(1)

		for _, Entry in Diagnostics do
			if not Entry.Stat or not Entry.Update then continue end
			
			local Stat = Entry.Stat
			local Update = Entry.Update
			if not Stat.Set then continue end

			Stat:Set(Update())
		end
	end
end

--[=[
	Creates the General tab
	
	@within Kernel
	@function CreateGeneralTab
	@private
	
	@return void
]=]
local function CreateGeneralTab(): ()
	--// General tab
	GeneralTab = Window:CreateTab({
		Name = "General",
	})

	--// Greetings section
	GeneralTab:CreateSection({
		Name = "Greetings!"
	})

	GeneralTab:CreateButton({
		Name = `Hello {LocalPlayer.DisplayName}!`,
		Callback = function() end
	})
	
	--// Diagnostics Section
	GeneralTab:CreateSection({
		Name = "Diagnostics for Nerds"
	})

	--// Grid group
	local Grid = GeneralTab:CreateGroup()
	local Left = Grid:CreateGroup({
		Direction = "Column"
	})
	local Right = Grid:CreateGroup({
		Direction = "Column"
	})

	--// Creating Stats
	local FpsStat = Left:CreateStat({
		Name = "FPS",
		Description = "Derives FPS from Stats.FrameTime. Updates every second.",
		Value = GetFPS(),
		ChangeMode = "absolute"
	})

	local MemoryStat = Right:CreateStat({
		Name = "Memory Usage",
		Description = "Current Roblox client memory usage. Updates every second.",
		Value = GetMemoryUsage(),
		Suffix = "MB",
		ChangeMode = "absolute"
	})

	local ReceiveStat = Left:CreateStat({
		Name = "Receive Rate",
		Description = "Incoming network throughput. Updates every second",
		Value = GetReceiveRate(),
		Suffix = "KB/s",
		ChangeMode = "absolute"
	})

	local SendStat = Right:CreateStat({
		Name = "Send Rate",
		Description = "Outgoing network throughput. Updates every second",
		Value = GetSendRate(),
		Suffix = "KB/s",
		ChangeMode = "absolute"
	})

	--// Applying Stats
	table.insert(Diagnostics, {
		Stat = FpsStat,
		Update = GetFPS
	})

	table.insert(Diagnostics, {
		Stat = MemoryStat,
		Update = GetMemoryUsage
	})

	table.insert(Diagnostics, {
		Stat = ReceiveStat,
		Update = GetReceiveRate
	})

	table.insert(Diagnostics, {
		Stat = SendStat,
		Update = GetSendRate
	})
end

--[=[
	Creates the Settings tab
	
	@within Kernel
	@function CreateSettingsTab
	@private
	
	@return void
]=]
local function CreateCombatTab(): ()
	CombatTab = Window:CreateTab({
		Name = "Combat"
	})

	CombatTab:CreateSection({
		Name = "Hitbox Expander"
	})

	CombatTab:CreateToggle({
		Name = "Toggle",
		Flag = "HitboxExpander",
		Description = "Toggles the HumanoidRootPart HitboxExpander of enemy players. Note: This might not work on some (FPS) games depending on how they handle player input.",
		Value = false,
		Callback = OnHitboxExpanderToggle
	})

	CombatTab:CreateSlider({
		Name = "Size Multiplier",
		Flag = "HitboxExpanderMultiplier",
		Description = "Multiplies the standard hitbox size with the given value (Higher multiplier -> easier to hit targets).",
		Range = {1, 50},
		Increment = 1,
		Value = 1,
		Callback = function(Value)
			HitboxExpander.Multiplier = Value
		end
	})

	CombatTab:CreateToggle({
		Name = "Team Check",
		Flag = "HitboxExpanderTeamCheck",
		Description = "When enabled, HitboxExpander will EXCLUDE team-mates. Note: This might not work on some games that don't use the Teams Service provided by Roblox.",
		Value = true,
		Callback = function(Value)
			HitboxExpander.TeamCheck = Value
		end
	})
end

--[=[
	Creates the Visuals tab
	
	@within Kernel
	@function CreateVisualsTab
	@private
	
	@return void
]=]
local function CreateVisualsTab(): ()
	VisualsTab = Window:CreateTab({
		Name = "Visuals"
	})

	VisualsTab:CreateSection({
		Name = "ESP"
	})

	VisualsTab:CreateToggle({
		Name = "Toggle",
		Flag = "ESPToggle",
		Description = "Toggles ESP, which let's you see Player positions through walls and their TeamColor.",
		Value = false,
		Callback = OnESPToggle
	})

	VisualsTab:CreateToggle({
		Name = "Team Check",
		Flag = "ESPTeamCheck",
		Description = "When enabled, ESP will try to EXCLUDE team-mates. Note: This might not work on some games that don't use the Teams Service provided by Roblox.",
		Value = true,
		Callback = function(Value)
			ESP.TeamCheck = Value
		end
	})

	
	VisualsTab:CreateToggle({
		Name = "Show Boxes",
		Flag = "ShowBoxes",
		Description = "If enabled, shows Boxes around Players.",
		Value = true,
		Callback = function(Value)
			ESP.ShowBoxes = Value
		end
	})

	VisualsTab:CreateToggle({
		Name = "Show Lines",
		Flag = "ShowLines",
		Description = "If enabled, shows Lines that go from the bottom middle of your screen to the Players.",
		Value = true,
		Callback = function(Value)
			ESP.ShowLines = Value
		end
	})

	VisualsTab:CreateSlider({
		Name = "Thickness",
		Flag = "ESPThickness",
		Description = "Decides the thickness of the Boxes and Lines.",
		Range = {1, 5},
		Increment = 1,
		Value = 2,
		Callback = function(Value)
			ESP.Thickness = Value
		end
	})
end

--[=[
	Creates the Movement tab
	
	@within Kernel
	@function CreateMovementTab
	@private
	
	@return void
]=]
local function CreateMovementTab(): ()
	MovementTab = Window:CreateTab({
		Name = "Movement"
	})

	--// NoClip section
	MovementTab:CreateSection({
		Name = "NoClip"
	})

	local NoClipToggle = MovementTab:CreateToggle({
		Name = "Toggle",
		Flag = "NoClipToggle",
		Description = "Toggles NoClip, which let's you walk through walls.",
		Value = false,
		Callback = OnNoClipToggle
	})

	--// Fling section
	MovementTab:CreateSection({
		Name = "Fling",
	})

	MovementTab:CreateToggle({
		Name = "Toggle",
		Flag = "FlingToggle",
		Description = "Start rotating to fling others.",
		Value = false,
		Callback = function(Value)
			if Value then NoClipToggle:Set(true) end
			OnFlingToggle(Value)
		end
	})

	--// Flying section
	MovementTab:CreateSection({
		Name = "Flying"
	})

	MovementTab:CreateToggle({
		Name = "Fly",
		Flag = "FlyToggle",
		Description = "Toggles the flying state.",
		Value = false,
		Callback = OnFlyToggle
	})

	MovementTab:CreateSlider({
		Name = "Flying Speed",
		Flag = "FlySpeedSlider",
		Description = "The flying speed, duh.",
		Range = {20, 500},
		Increment = 10,
		Value = 50,
		Callback = function(Value)
			Fly.Speed = Value
		end
	})
end

--[=[
	Creates the Miscellaneous tab
	
	@within Kernel
	@function CreateMiscellaneousTab
	@private
	
	@return void
]=]
local function CreateMiscellaneousTab(): ()
	MiscellaneousTab = Window:CreateTab({
		Name = "Miscellaneous"
	})

	MiscellaneousTab:CreateSection({
		Name = "Chat"
	})

	MiscellaneousTab:CreateButton({
		Name = "Say a random fact",
		Description = "Pressing this button will make you say a random fact in the in-game chat!",
		Callback = function()
			local RandomNumber = RNG:NextInteger(1, #RandomFacts)
			local RandomFact   = RandomFacts[RandomNumber]
			if not RandomFact then return end
			
			TextChannel:SendAsync(RandomFact)
		end
	})
end

--[=[
	Creates the Settings tab
	
	@within Kernel
	@function CreateSettingsTab
	@private
	
	@return void
]=]
local function CreateSettingsTab(): ()
	--// Settings tab
	SettingsTab = Window:CreateTab({
		Name = "Settings"
	})

	SettingsTab:CreateSection({
		Name = "Appearance"
	})

	SettingsTab:CreateDropdown({
		Name = "Theme",
		Flag = "Theme",
		MultiSelect = false,
		Options = {"Default", "Cobalt", "Ember", "Amethyst", "Frost", "Rose"},
		Value = {"Default"},
		Callback = function(Selected)
			Window:ChangeTheme(Selected)
		end,
	})
end

--[=[
	Checks whether the input is valid or not
	
	@within Kernel
	@function InputGuard
	@private
	
	@param InputObject InputObject
	@param isProcessed boolean
	
	@return boolean
]=]
local function InputGuard(InputObject: InputObject, isProcessed: boolean): boolean
	if isProcessed then return false end
	if not InputObject or not InputObject.KeyCode then return false end
	if not InputBehaviour[InputObject.KeyCode] then return false end

	return true
end

--[=[
	Connects to inputs, detects them and runs their specified behaviour.
	
	@within Kernel
	@function InputConnections
	@private
	
	@return void
]=]
local function InputConnections(): ()
	local Connection = UserInputService.InputBegan:Connect(function(InputObject: InputObject, isProcessed: boolean)
		if not InputGuard(InputObject, isProcessed) then return end
		
		local BehaviourObject = InputBehaviour[InputObject.KeyCode]
		if not BehaviourObject.Behaviour then return end --// Return end if there's no behaviour for the input
		
		do
			BehaviourObject.Behaviour()
			Booleans[BehaviourObject.BehaviourName] =
				Booleans[BehaviourObject.BehaviourName] ~= nil
				and not Booleans[BehaviourObject.BehaviourName]
				or true --// If the boolean exists already, toggle it, else set it to true.
		end
	end)
	
	table.insert(Connections, Connection)
end

--[=[
	Boots up the Rayfield library and builds a window with subelements.
	
	@within Kernel
	@function BootRayfield
	@private
	
	@return void
]=]
local function BootRayfield(): ()
	--// Window declaration
	Window = Rayfield:CreateWindow({
    	Name = "Kernel",
    	Subtitle = "By @Asiimov",
		Theme = "default",
		Configuration = {
        	AutoSave = true,
        	AutoLoad = true,
        	FileName = "Config",
		},
		ScriptID = "sid_8wkiv8jw3a1k",
	})

	Window:CreateTag({
		Text = `Version {Version}`,
	})

	--// Create the General tab
	CreateGeneralTab()

	--// Create game-specific tab if applicable
	if Game then
		if not Game.CreateTab then return end
		Game.CreateTab(Window)
	end

	--// Create the Combat tab
	CreateCombatTab()

	--// Create the Visuals tab
	CreateVisualsTab()

	--// Create the Movement tab
	CreateMovementTab()

	--// Create the Miscellaneous tab
	CreateMiscellaneousTab()

	--// Create the Settings tab
	CreateSettingsTab()
end

--========== Main ==========--

--[=[
	Main function, everything starts from here
	
	@within Kernel
	@function Main
	@private
	
	@return void
]=]
local function Main(): ()
	--// Startup
	InputConnections()

	--// Booting up
	BootRayfield()

	--// Update
	SecondIntervalUpdate()
end

Main()
