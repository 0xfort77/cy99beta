local place_id = 126509999114328


local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local _Version = "Cyan-99jungle v1-beta"

local Window = Rayfield:CreateWindow({
   Name = _Version,
   Icon = 0, -- Icon in Topbar. Can use Lucide Icons (string) or Roblox Image (number). 0 to use no icon (default).
   LoadingTitle = "Cyan Hubs",
   LoadingSubtitle = "by 4NTHOcyan",
   ShowText = "Rayfield", -- for mobile users to unhide Rayfield, change if you'd like
   Theme = "Green", -- Check https://docs.sirius.menu/rayfield/configuration/themes

   ToggleUIKeybind = "K", -- The keybind to toggle the UI visibility (string like "K" or Enum.KeyCode)

   DisableRayfieldPrompts = true,
   DisableBuildWarnings = false, -- Prevents Rayfield from emitting warnings when the script has a version mismatch with the interface.

   ConfigurationSaving = {
      Enabled = false,
      FolderName = nil, -- Create a custom folder for your hub/game
      FileName = "Big Hub"
   },

   Discord = {
      Enabled = false, -- Prompt the user to join your Discord server if their executor supports it
      Invite = "noinvitelink", -- The Discord invite code, do not include Discord.gg/. E.g. Discord.gg/ ABCD would be ABCD
      RememberJoins = true -- Set this to false to make them join the Discord every time they load it up
   },

   KeySystem = false, -- Set this to true to use our key system
   KeySettings = {
      Title = "Untitled",
      Subtitle = "Key System",
      Note = "No method of obtaining the key is provided", -- Use this to tell the user how to get a key
      FileName = "Key", -- It is recommended to use something unique, as other scripts using Rayfield may overwrite your key file
      SaveKey = true, -- The user's key will be saved, but if you change the key, they will be unable to use your script
      GrabKeyFromSite = false, -- If this is true, set Key below to the RAW site you would like Rayfield to get the key from
      Key = {"Hello"} -- List of keys that the system will accept, can be RAW file links (pastebin, github, etc.) or simple strings ("hello", "key22")
   }
})

--// Local VARs
local items = workspace.Items

local my_head = game.Players.LocalPlayer.Character.Head 

local skull_podium_flag = false

local jungle_key1 = workspace.Map.Landmarks["Jungle Temple"].Functional.Podiums:GetChildren()[1]["Jungle Key"].Main
local jungle_key2 = workspace.Map.Landmarks["Jungle Temple"].Functional.Podiums:GetChildren()[2]["Jungle Key"].Main
local jungle_key3 = workspace.Map.Landmarks["Jungle Temple"].Functional.Podiums:GetChildren()[3]["Jungle Key"].Main
local jungle_key4 = workspace.Map.Landmarks["Jungle Temple"].Functional.Podiums:GetChildren()[4]["Jungle Key"].Main


----------------------------------------
Rayfield:Notify({
    Title = "Welcome!",
    Content = "Thanks for using CyanHub by 4NTHOcyan",
    Duration = 6.5,
    Image = 4483362458,
})

local SkullTab = Window:CreateTab("Skulls", 4483362458) -- Title, Image

local Paragraph1 = SkullTab:CreateParagraph({Title = "Thanks for trying CyanHubs by 4NTHO!", Content = "This is a small feature of a work-in-progress solo project for 99 Nights in the Forest *New* Jungle Biome. A complete CyanHubs 'Cyan-99' will be available soon."})

local Section1 = SkullTab:CreateSection("Produce Crystal Skull Keys:")

local SkullPodiumToggle = SkullTab:CreateToggle({
    Name = "[Auto] Skulls",
    CurrentValue = false,
    Flag = "SkullToggle1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Value)
        skull_podium_flag = Value
        if skull_podium_flag then
            Rayfield:Notify({
                Title = "Notification",
                Content = "Skull > Podium enabled",
                Duration = 6.5,
                Image = 4483362458,
            })
        end

        local index = 1

        while skull_podium_flag do
            print("flag on")

            for _, skull in pairs(workspace.Items:GetChildren()) do

                if skull:IsA("Model") and string.find(skull.Name, "Crystal Skull Key") then

                    if index == 1 then

                        print("index 1")
                        index = index + 1

                        local args = {
                            skull
                        }
                        game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(args))
                        task.wait()

                        local args = {
                            skull
                        }
                        game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(args))
                    
                        skull:PivotTo(jungle_key1.CFrame * CFrame.new(0,1,0))
                        task.wait(1)
                    
                    elseif index == 2 then
                        print("index 2")
                        index = index + 1

                        local args = {
                            skull
                        }
                        game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(args))
                        task.wait()

                        local args = {
                            skull
                        }
                        game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(args))
                    
                        skull:PivotTo(jungle_key2.CFrame * CFrame.new(0,1,0))
                        task.wait(1)
                    elseif index == 3 then
                        print("index 3")
                        index = index + 1

                        local args = {
                            skull
                        }
                        game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(args))
                        task.wait()

                        local args = {
                            skull
                        }
                        game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(args))
                    
                        skull:PivotTo(jungle_key3.CFrame * CFrame.new(0,1,0))
                        task.wait(1)
                    elseif index == 4 then
                        print("index 4")
                        index = index + 1

                        local args = {
                            skull
                        }
                        game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(args))
                        task.wait()

                        local args = {
                            skull
                        }
                        game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(args))
                    
                        skull:PivotTo(jungle_key4.CFrame * CFrame.new(0,1,0))
                        task.wait(1)
                    else
                        break
                    end

                end

            end
            task.wait(310)
            index = 1

        end

    end,
})
local Label = SkullTab:CreateLabel("Auto brings Skull Keys to the Jungle Temple podiums")
local Label = SkullTab:CreateLabel("every 5:00 minutes")
local Paragraph = SkullTab:CreateParagraph({Title = "Important Notice", Content = "If Crystal skulls do not produce, you will need to turn OFF Auto Skulls and wait for the podiums to refresh completely before reactivating."})







