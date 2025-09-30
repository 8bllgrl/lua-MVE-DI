-- minimal viable example (MVE) by 8bllgrl
local version = "0.0.1" -- September 30 2025
-- ----------------------------------------
local GAME_STATE = {
    player_name = "Zagreus",
    player_health = 100,
    is_debug_mode = true,
    gold = 500,
    is_running = true, 
}
-- Imports ----------------------------------------
local logger = require('logger')
local inventory = require('inventory')
local combat = require('combat') 

-- Dependency Injection ----------------------------------------

logger.init({ state = GAME_STATE }) 
inventory.init({ state = GAME_STATE }) -- This must be called before the loop starts
combat.init({ state = GAME_STATE }) 

-- -----------------------------------------------------------------
-- GAME LOOP
-- -----------------------------------------------------------------
print("\n--- Console Event-Based Program Started ---")
print("Enter a command (e.g., 'buy 150', 'hit 20', 'stats', 'exit'):")

while GAME_STATE.is_running do
    io.write(">> ")
    local input = io.read()
    
    -- Safety check for EOF/nil input
    if not input then 
        GAME_STATE.is_running = false 
        break 
    end
    
    -- Parse the command and arguments (e.g., "buy 150")
    local parts = {}
    for part in string.gmatch(input, "%S+") do
        table.insert(parts, part)
    end
    
    local command = parts[1] or ""
    local arg1 = tonumber(parts[2]) or parts[2] -- Try to convert argument to number
    
    -- EVENT DISPATCHER 
    if command == "exit" then
        GAME_STATE.is_running = false
        logger.log_info("Exiting program.")
    
    elseif command == "buy" then
        if arg1 then
            inventory.handle_buy_event(arg1)
        else
            print("Error: Usage 'buy [cost]'")
        end
        
    elseif command == "hit" then
        if arg1 then
            combat.handle_hit_event(arg1)
        else
            print("Error: Usage 'hit [damage]'")
        end
    
    elseif command == "stats" then
        logger.display_stats_event()
        
    else
        print("Unknown command: " .. command)
    end
end
print("--- Program Ended ---")