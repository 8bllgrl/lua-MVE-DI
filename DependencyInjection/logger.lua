local M = {}
M.state = nil -- Placeholder for the injected dependency

local LOG_FILE_NAME = "mod_log.txt"

local function get_timestamp()
    -- Formats time as YYYY-MM-DD HH:MM:SS
    return os.date("[%Y-%m-%d %H:%M:%S] ")
end

local function write_to_file(level, message)
    local file, err = io.open(LOG_FILE_NAME, "a") 
    
    if file then
        local log_line = get_timestamp() .. level .. ": " .. tostring(message) .. "\n"
        file:write(log_line)
        file:close()
    else
        print("ERROR: Could not open log file for writing: " .. tostring(err))
        print(get_timestamp() .. level .. ": " .. tostring(message))
    end
end

function M.init(deps)
    M.state = deps.state
    
    local file = io.open(LOG_FILE_NAME, "w") 
    if file then
        file:write("--- New Mod Session Started ---\n")
        file:close()
    end

    if M.state and M.state.is_debug_mode then
        write_to_file("INIT", "Logger initialized. Debug mode is ON.")
    end
end

function M.log_info(message)
    if M.state and M.state.is_debug_mode then
        write_to_file("INFO", message)
    end
end

function M.log_error(message)
    write_to_file("ERROR", message)
end

function M.display_stats_event()
    local stats = string.format(
        "Health: %d, Gold: %d", 
        M.state.player_health, 
        M.state.gold
    )
    M.log_info("STATS: " .. stats) 
    print("Stats written to " .. LOG_FILE_NAME) 
end

return M