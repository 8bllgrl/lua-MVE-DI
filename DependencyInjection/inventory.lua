local M = {}
M.state = nil

function M.init(deps)
    M.state = deps.state
end

-- EVENT HANDLER for the 'buy' command
function M.handle_buy_event(cost)
    if M.state.gold >= cost then
        M.state.gold = M.state.gold - cost
        M.state.player_health = M.state.player_health + 10 -- Reward health!
        print(string.format("Bought item for %d gold. Health +10.", cost))
    else
        print(string.format("Insufficient funds. Need %d, have %d.", cost, M.state.gold))
    end
end

return M