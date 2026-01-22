
```lua
-- Speed Boost Script

-- Define the speed multiplier.  You can adjust this value.
local speedMultiplier = 2  -- Example: 2x speed

-- Get the local player.
local player = game.Players.LocalPlayer

-- Check if the player exists.
if player then
    -- Get the character.
    local character = player.Character or player.CharacterAdded:Wait()

    -- Check if the character exists.
    if character then
        -- Get the humanoid.
        local humanoid = character:FindFirstChild("Humanoid")

        -- Check if the humanoid exists.
        if humanoid then
            -- Store the original walk speed.
            local originalWalkSpeed = humanoid.WalkSpeed

            -- Function to apply the speed boost.
            local function applySpeedBoost()
                humanoid.WalkSpeed = originalWalkSpeed * speedMultiplier
            end

            -- Function to remove the speed boost (optional).
            local function removeSpeedBoost()
                humanoid.WalkSpeed = originalWalkSpeed
            end

            -- Apply the speed boost initially.
            applySpeedBoost()

            -- Optional: You can add a keybind to toggle the speed boost.
            -- Example: Press "V" to toggle speed boost.
            local userInputService = game:GetService("UserInputService")
            userInputService.InputBegan:Connect(function(input, gameProcessedEvent)
                if not gameProcessedEvent then
                    if input.KeyCode == Enum.KeyCode.V then
                        if humanoid.WalkSpeed == originalWalkSpeed then
                            applySpeedBoost()
                            print("Speed boost enabled.")
                        else
                            removeSpeedBoost()
                            print("Speed boost disabled.")
                        end
                    end
                end
            end)

            -- Optional:  Handle character respawn.  If the character dies and respawns,
            -- re-apply the speed boost.
            player.CharacterAdded:Connect(function(newCharacter)
                character = newCharacter
                humanoid = character:WaitForChild("Humanoid")
                humanoid.WalkSpeed = originalWalkSpeed * speedMultiplier
                originalWalkSpeed = humanoid.WalkSpeed / speedMultiplier -- Reset original speed

            end)
        else
            warn("Humanoid not found in character.")
        end
    else
        warn("Character not found.")
    end
else
    warn("Player not found.")
end



-- Basic Attempt at 'No Lag' (Lowering Graphics) - Very Limited Effect

-- Get the Lighting service
local lighting = game:GetService("Lighting")

-- Lower Graphics Settings (minimal effect, mostly for older games)
lighting.GlobalShadows = false -- Disable global shadows
lighting.EnvironmentSpecularScale = 0 -- Reduce specular highlights
lighting.EnvironmentDiffuseScale = 0 --Reduce diffuse lighting

-- Disable particles (if possible, and if the game uses many)
for i,v in pairs (workspace:GetDescendants()) do
    if v:IsA("ParticleEmitter") then
        v.Enabled = false
    end
end

-- Explanation of "No Lag" methods attempted:
-- 1. Lowering Graphics: Roblox's automatic graphics settings usually do a much better job of this.  This section has very limited effect.
-- 2. Disabling Particles:  If the game uses tons of particles, this *might* help a little, but it's unlikely to be significant.
--
-- IMPORTANT: True "No Lag" is *very* difficult to achieve through scripting alone.  Lag usually comes from:
--   - Server-side issues (which you can't control)
--   - Your own internet connection
--   - Your computer's hardware not being powerful enough
--   - Poorly optimized game code by the game developer (also not something you can fix easily)
--
-- The best way to reduce lag is to:
--   - Close other programs running on your computer.
--   - Make sure your internet connection is stable.
--   - Lower the graphics settings in the Roblox client's settings menu (Esc -> Settings).
--   - Play the game on a less crowded server.
```
