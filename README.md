# EZPZ Banking
A simple, yet elegant solution to banking!\
Only on Steam's Workshop at: https://steamcommunity.com/sharedfiles/filedetails/?id=3624100352 \
If found elsewhere, please report.

## What This Mod Does
* Adds functional ATMs.
* Adds an ATM hacking minigame.
* Adds new professions.
* Adds new traits.
* Integrates with [Hacking Skill](https://steamcommunity.com/sharedfiles/filedetails/?id=3539339798) and [Mail Order Catalogs](https://steamcommunity.com/sharedfiles/filedetails/?id=3555453653).

Please check the Steam Workshop page for full details.

This is built as a **framework**. You can easily add new ATMs that will gain automatic functionality for EZPZ Banking.

### API for Modders
These are the **official functions** your mod can call to interact with EZPZ Banking.
You do **not** need to repack or include this mod to use them. \
Bank account transactions are multiplayer compatible and handled by the server. EZPZ Banking handles the necessary inventory and bank account adjustments. \
If your mod depends on EZPZ Banking to function, you should declare it as a dependency. If you are only providing optional compatibility, you can use defensive checks instead.

The API supports both physical cash transactions and direct bank account transactions. Physical cash transactions can be requested from the client or performed directly on the server. Direct bank account transactions through `deposit()` and `withdraw()` must be performed server-side or in singleplayer.

### Available Functions
``` lua
EZPZBanking_API.registerATM(spriteName, facingDirection)
-- Registers a custom ATM sprite for use with EZPZ Banking.
-- spriteName: The name of the ATM sprite.
-- facingDirection: 0 = North, 1 = East, 2 = South, 3 = West.

EZPZBanking_API.deposit(player, amount, requireCard, useInventory) -> boolean
-- Deposits money into the player's bank account.
-- amount must be a positive number.
-- requireCard is optional and defaults to false.
-- useInventory is optional and defaults to true.
-- If requireCard is true, the player must have their bank card in their inventory.
-- If useInventory is true, physical money is removed from the player's inventory.
-- If useInventory is false, money is deposited directly without modifying inventory.
-- Physical cash transactions require whole numbers.
-- Physical cash deposits may deposit less than the requested amount if insufficient cash is available.
-- Returns true if the transaction succeeded.
-- Returns false if the transaction failed.

EZPZBanking_API.withdraw(player, amount, requireCard, useInventory) -> boolean
-- Withdraws money from the player's bank account.
-- amount must be a positive number.
-- requireCard is optional and defaults to false.
-- useInventory is optional and defaults to true.
-- If requireCard is true, the player must have their bank card in their inventory.
-- If useInventory is true, physical money is added to the player's inventory.
-- If useInventory is false, money is withdrawn directly without modifying inventory.
-- Physical cash transactions require whole numbers.
-- Withdrawals require sufficient funds for the full requested amount.
-- Returns true if the transaction succeeded.
-- Returns false if the transaction failed.

EZPZBanking_API.giveMoney(player, amount)
-- Adds money directly to the player's bank account.
-- Does not remove physical money from any inventory.
-- Does not require the player to have a bank card.
-- amount must be a positive number.

EZPZBanking_API.takeMoney(player, amount)
-- Removes money directly from the player's bank account.
-- Does not add physical money to any inventory.
-- Does not require the player to have a bank card.
-- amount must be a positive number.

EZPZBanking_API.getPIN(player) -> string | nil
-- Returns the PIN associated with the player's own bank account.
-- Returns nil if no account exists (should not occur during normal gameplay).
-- Does not require the player to have a bank card.

EZPZBanking_API.getBalance(player) -> number | nil
-- Returns the current balance of the player's own bank account.
-- Returns nil if no account exists (should not occur during normal gameplay).
-- Does not require the player to have a bank card.
```

### Usage Examples

#### Physical Cash Transactions
These create or remove physical money.
```lua
-- Deposit $100 from the player's inventory.
EZPZBanking_API.deposit(player, 100)

-- Deposit $100 from inventory, requiring a bank card.
EZPZBanking_API.deposit(player, 100, true)

-- Withdraw $100 into the player's inventory.
EZPZBanking_API.withdraw(player, 100)

-- Withdraw $100 into inventory, requiring a bank card.
EZPZBanking_API.withdraw(player, 100, true)
```

#### Direct Bank Account Transactions
These do not create or remove physical money.
```lua
-- Deposit $100 directly into a bank account.
EZPZBanking_API.deposit(player, 100, false, false)

-- Deposit $100 directly, requiring a bank card.
EZPZBanking_API.deposit(player, 100, true, false)

-- Withdraw $100 directly from a bank account.
EZPZBanking_API.withdraw(player, 100, false, false)

-- Withdraw $100 directly, requiring a bank card.
EZPZBanking_API.withdraw(player, 100, true, false)
```

The calling mod is responsible for validating and managing its own transactions, including item ownership, pricing, item transfers, and rewards. EZPZ Banking only handles the requested banking transaction.

### Optional Support
You don't need to declare EZPZ Banking as a dependency.
Wrap your API calls to check if EZPZ Banking is present, to keep compatibility for players without the mod:
```lua
-- Safely deposit $100 if EZPZ Banking is installed.
if EZPZBanking_API then
    EZPZBanking_API.deposit(player, 100)
end
```

### Announce you support EZPZ Banking!
> This mod includes optional support for EZPZ Banking. If EZPZ Banking is installed, supported transactions will be handled directly through the player's bank account. EZPZ Banking is not required to use this mod.

For Steam Workshop descriptions, you can replace "EZPZ Banking" with `[url=https://steamcommunity.com/sharedfiles/filedetails/?id=3624100352]EZPZ Banking[/url]` to provide a quick link.

## 🌐 Translation Progress
<!-- AUTO-GENERATED-TABLE:START -->
| Language                | Progress      | Completed | Status        |
|-------------------------|---------------|-----------|---------------|
| 🇺🇸 English              | ██████████ 100% | 63/63     | ✅ Done      |
| 🇦🇷 Argentina            | ░░░░░░░░░░ 0% | 0/63     | ❌ Not Started |
| 🏴 Catalan             | ░░░░░░░░░░ 0% | 0/63     | ❌ Not Started |
| 🇹🇼 Traditional Chinese  | ████████░░ 81% | 51/63     | 🔃 In Progress |
| 🇨🇳 Simplified Chinese   | ████████░░ 81% | 51/63     | 🔃 In Progress |
| 🇨🇿 Czech                | ░░░░░░░░░░ 0% | 0/63     | ❌ Not Started |
| 🇩🇰 Danish               | ░░░░░░░░░░ 0% | 0/63     | ❌ Not Started |
| 🇩🇪 German               | ████████░░ 81% | 51/63     | 🔃 In Progress |
| 🇪🇸 Spanish              | ████████░░ 81% | 51/63     | 🔃 In Progress |
| 🇫🇮 Finnish              | ░░░░░░░░░░ 0% | 0/63     | ❌ Not Started |
| 🇫🇷 French               | ██████████ 100% | 63/63     | ✅ Done      |
| 🇭🇺 Hungarian            | ░░░░░░░░░░ 0% | 0/63     | ❌ Not Started |
| 🇮🇩 Indonesian           | ░░░░░░░░░░ 0% | 0/63     | ❌ Not Started |
| 🇮🇹 Italian              | ████████░░ 81% | 51/63     | 🔃 In Progress |
| 🇯🇵 Japanese             | ████████░░ 81% | 51/63     | 🔃 In Progress |
| 🇰🇷 Korean               | ████████░░ 84% | 53/63     | 🔃 In Progress |
| 🇳🇱 Dutch                | ████████░░ 81% | 51/63     | 🔃 In Progress |
| 🇳🇴 Norwegian            | ░░░░░░░░░░ 0% | 0/63     | ❌ Not Started |
| 🇵🇭 Filipino             | ░░░░░░░░░░ 0% | 0/63     | ❌ Not Started |
| 🇵🇱 Polish               | ░░░░░░░░░░ 0% | 0/63     | ❌ Not Started |
| 🇵🇹 Portuguese           | ████████░░ 81% | 51/63     | 🔃 In Progress |
| 🇧🇷 Brazilian Portuguese | ████████░░ 81% | 51/63     | 🔃 In Progress |
| 🇷🇴 Romanian             | ░░░░░░░░░░ 0% | 0/63     | ❌ Not Started |
| 🇷🇺 Russian              | ████████░░ 81% | 51/63     | 🔃 In Progress |
| 🇹🇭 Thai                 | ░░░░░░░░░░ 0% | 0/63     | ❌ Not Started |
| 🇹🇷 Turkish              | ░░░░░░░░░░ 0% | 0/63     | ❌ Not Started |
| 🇺🇦 Ukrainian            | ████████░░ 81% | 51/63     | 🔃 In Progress |
<!-- AUTO-GENERATED-TABLE:END -->

### Translation Notice
Translations are provided by AI for your benefit. There are bound to be some errors. If you would like to contribute, please reach out to me; I will happily replace AI-generated translations.

## Translation Credits
A hearty thank you to everyone who contributed to translations for EZPZ Banking.\
🇫🇷 French: [Mastodonte](https://steamcommunity.com/id/MastodonteX/)\
🇰🇷 Korean: [NEOGURI](https://steamcommunity.com/id/dyg8653)

## Support
Come find me on discord! Be sure to grab the Project Zomboid Modding Role once you arrive.\
[![Discord](https://raw.githubusercontent.com/Jusblazm/pz-archive/refs/heads/main/_imgs/discordinvite.png)](https://discord.gg/gCqrVTBHSQ)

A simple like and a favorite is more than enough, but if you would like to do more:\
[![Ko-fi](https://i.imgur.com/vs8dr3R.png)](https://ko-fi.com/jusblazm)
