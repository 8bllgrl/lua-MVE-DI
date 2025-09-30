local M = {}
M.state = nil

function M.init(deps)
    M.state = deps.state
end

-- EVENT HANDLER for the 'hit' command
function M.handle_hit_event(damage)
    M.state.player_health = M.state.player_health - damage
    print(string.format("⚔️ Hit: Took %d damage. Current health: %d", damage, M.state.player_health))

    if M.state.player_health <= 0 then
        print("☠️ GAME OVER! Health reached zero.")
        -- Here signal main.lua to stop running
        M.state.is_running = false
    end
end

return M