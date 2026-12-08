-- EZPZBanking_API
EZPZBanking_API = {}

--- registers a new ATM sprite
-- @param spriteName (string) The sprite name, e.g., "my_custom_atm_sprite"
-- @param facingDirection (number) The facing direction: 0 = North, 1 = East, 2 = South, 3 = West
function EZPZBanking_API.registerATM(spriteName, facingDirection)
    if not spriteName or type(spriteName) ~= "string" then
        print("[EZPZBanking] Error: Invalid spriteName passed to registerATM")
        return
    end
    if type(facingDirection) ~= "number" or facingDirection < 0 or facingDirection > 3 then
        print("[EZPZBanking] Error: Invalid facingDirection passed to registerATM (must be 0=North, 1=East, 2=South, 3=West)")
        return
    end

    -- insert into ATM tables
    EZPZBanking_Utils.validATMSprites[spriteName] = true
    EZPZBanking_Utils.ATMFacingDirections[spriteName] = facingDirection
end

--- deposit money into a player's bank account
-- @param player (IsoPlayer) the player object
-- @param amount (number) amount of money to deposit
-- @param requireCard (boolean, optional) whether a bank card is required (default: false)
-- @param useInventory (boolean, optional) whether to remove physical money from inventory (default: true)
-- @return (boolean) whether the transaction succeeded
function EZPZBanking_API.deposit(player, amount, requireCard, useInventory)
    requireCard = requireCard == true
    useInventory = useInventory ~= false

    if not player then
        print("[EZPZBanking] Error: Invalid player passed to deposit")
        return false
    end
    if type(amount) ~= "number" or amount <= 0 or amount == math.huge or amount ~= amount then
        print("[EZPZBanking] Error: Invalid amount passed to deposit")
        return false
    end

    if useInventory and amount % 1 ~= 0 then
        print("[EZPZBanking] Error: Physical cash transactions require whole numbers")
        return false
    end

    if isClient() and not useInventory then
        print("[EZPZBanking] Error: Direct deposits must be performed server-side")
        return false
    end

    local card = EZPZBanking_Utils.getPlayerCard(player)
    local accountID

    if card then
        accountID = card:getModData().accountID
    elseif requireCard then
        print("[EZPZBanking] Error: Player does not have the required bank card")
        return false
    else
        local account = EZPZBanking_BankServer.getAccountByPlayer(player)
        if account then
            accountID = account.accountID
        end
    end

    if not accountID then
        print("[EZPZBanking] Error: No account found for player")
        return false
    end

    if useInventory then
        if isClient() then
            sendClientCommand(player, "EZPZBanking", "DepositMoney", {
                accountID = accountID,
                amount = amount
            })

            return true
        end

        return EZPZBanking_BankServer.depositFromInventory(player, accountID, amount)
    end

    return EZPZBanking_BankServer.deposit(accountID, amount)
end

--- withdraw money from a player's bank account
-- @param player (IsoPlayer) the player object
-- @param amount (number) amount of money to withdraw
-- @param requireCard (boolean, optional) whether a bank card is required (default: false)
-- @param useInventory (boolean, optional) whether to add physical money to inventory (default: true)
-- @return (boolean) whether the transaction succeeded
function EZPZBanking_API.withdraw(player, amount, requireCard, useInventory)
    requireCard = requireCard == true
    useInventory = useInventory ~= false

    if not player then
        print("[EZPZBanking] Error: Invalid player passed to withdraw")
        return false
    end
    if type(amount) ~= "number" or amount <= 0 or amount == math.huge or amount ~= amount then
        print("[EZPZBanking] Error: Invalid amount passed to withdraw")
        return false
    end

    if useInventory and amount % 1 ~= 0 then
        print("[EZPZBanking] Error: Physical cash transactions require whole numbers")
        return false
    end

    if isClient() and not useInventory then
        print("[EZPZBanking] Error: Direct withdrawals must be performed server-side")
        return false
    end

    local card = EZPZBanking_Utils.getPlayerCard(player)
    local accountID

    if card then
        accountID = card:getModData().accountID
    elseif requireCard then
        print("[EZPZBanking] Error: Player does not have the required bank card")
        return false
    else
        local account = EZPZBanking_BankServer.getAccountByPlayer(player)
        if account then
            accountID = account.accountID
        end
    end

    if not accountID then
        print("[EZPZBanking] Error: No account found for player")
        return false
    end

    if useInventory then
        if isClient() then
            sendClientCommand(player, "EZPZBanking", "WithdrawMoney", {
                accountID = accountID,
                amount = amount
            })

            return true
        end

        return EZPZBanking_BankServer.withdrawToInventory(player, accountID, amount)
    end

    return EZPZBanking_BankServer.withdraw(accountID, amount)
end

--- gets the player's PIN
-- @param player (IsoPlayer) the player object
function EZPZBanking_API.getPIN(player)
    if not player then return nil end

    local account = EZPZBanking_BankServer.getAccountByPlayer(player)
    if not account then return nil end

    return account.pin
end

--- gets the player's balance
-- @param player (IsoPlayer) the player object
function EZPZBanking_API.getBalance(player)
    if not player then return nil end

    local account = EZPZBanking_BankServer.getAccountByPlayer(player)
    if not account then return nil end

    return account.balance
end

--- gives money directly to a player's bank account
-- @param player (IsoPlayer) the player object
-- @param amount (number) amount of money to deposit (must be positive)
function EZPZBanking_API.giveMoney(player, amount)
    if not player then
        print("[EZPZBanking] Error: Invalid player passed to giveMoney")
        return
    end
    if type(amount) ~= "number" or amount <= 0 then
        print("[EZPZBanking] Error: Invalid amount passed to giveMoney")
        return
    end

    local account = EZPZBanking_BankServer.getAccountByPlayer(player)
    if not account then return end

    sendClientCommand("EZPZBanking", "AdminAccountControl", {
        accountID = account.accountID,
        amount = amount,
        action = "deposit"
    })
end

--- takes money directly from a player's bank account
-- @param player (IsoPlayer) the player object
-- @param amount (number) amount of money to withdraw (must be positive)
function EZPZBanking_API.takeMoney(player, amount)
    if not player then
        print("[EZPZBanking] Error: Invalid player passed to takeMoney")
        return
    end
    if type(amount) ~= "number" or amount <= 0 then
        print("[EZPZBanking] Error: Invalid amount passed to takeMoney")
        return
    end

    local account = EZPZBanking_BankServer.getAccountByPlayer(player)
    if not account then return end

    sendClientCommand("EZPZBanking", "AdminAccountControl", {
        accountID = account.accountID,
        amount = amount,
        action = "withdraw"
    })
end