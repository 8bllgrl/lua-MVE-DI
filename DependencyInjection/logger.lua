local M = {}
M.state = nil -- Placeholder for the injected dependency

local LOG_FILE_NAME = "mod_log.txt"

local function get_timestamp()
    -- Formats time as YYYY-MM-DD HH:MM:SS
    return os.date("[%Y-%m-%d %H:%M:%S] ")
end

-- Utility function to handle the actual file write operation
local function write_to_file(level, message)
    -- 'a' mode means append (it will create the file if it doesn't exist)
    local file, err = io.open(LOG_FILE_NAME, "a") 
    
    if file then
        local log_line = get_timestamp() .. level .. ": " .. tostring(message) .. "\n"
        file:write(log_line)
        file:close()
    else
        -- Fallback: print to console if file writing fails
        print("ERROR: Could not open log file for writing: " .. tostring(err))
        print(get_timestamp() .. level .. ": " .. tostring(message))
    end
end

-- The DI function: Receives and stores the reference to the dependency
function M.init(deps)
    M.state = deps.state
    
    -- OPTIONAL: Clear the log file on startup for a fresh run
    local file = io.open(LOG_FILE_NAME, "w") -- 'w' mode overwrites existing content
    if file then
        file:write("--- New Mod Session Started ---\n")
        file:close()
    end

    if M.state and M.state.is_debug_mode then
        write_to_file("INIT", "Logger initialized. Debug mode is ON.")
    end
end

-- Public logging function (writes to file if in debug mode)
function M.log_info(message)
    if M.state and M.state.is_debug_mode then
        write_to_file("INFO", message)
    end
end

-- Public logging function (always writes to file, regardless of debug mode)
function M.log_error(message)
    -- Errors should generally be logged regardless of debug settings
    write_to_file("ERROR", message)
end

-- EVENT HANDLER for the 'stats' command (now uses file logging)
function M.display_stats_event()
    local stats = string.format(
        "Health: %d, Gold: %d", 
        M.state.player_health, 
        M.state.gold
    )
    M.log_info("STATS: " .. stats) -- Logs stats to file
    print("Stats written to " .. LOG_FILE_NAME) -- Prints only confirmation to console
end

return M