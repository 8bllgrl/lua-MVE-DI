local M = {}
M.state = nil
M.logger = nil 

function M.init(deps)
    M.state = deps.state
    M.logger = deps.logger
end

function M.handle_buy_event(cost)
    if M.state.gold >= cost then
        M.state.gold = M.state.gold - cost
        M.state.player_health = M.state.player_health + 10 
        M.logger.log_info(string.format("Purchased item for %d gold. Health +10.", cost)) 
        print(string.format("Bought item for %d gold. Health +10.", cost))
    else
        M.logger.log_error(string.format("Failed purchase: Insufficient funds (Need %d, have %d).", cost, M.state.gold))
        print(string.format("Insufficient funds. Need %d, have %d.", cost, M.state.gold))
    end
end

return M