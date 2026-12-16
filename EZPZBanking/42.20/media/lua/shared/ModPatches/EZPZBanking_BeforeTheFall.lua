-- EZPZBanking_BeforeTheFall

if not getActivatedMods():contains("BeforeTheFall") then return end

require "BTF/JobDefs"

local defs = BTF.JobDefs

defs.TASKS.EZPZBanking_review_accounts = { t = "site", n = 2, at = "work", anim = "Read", time = 160 }
defs.TASKS.EZPZBanking_reconcile_ledger = { t = "site", n = 1, at = "work", anim = "Read", time = 180 }
defs.TASKS.EZPZBanking_file_records = { t = "site", n = 2, at = "work", anim = "Loot", time = 120 }

defs.JOBS.bankmanager = {
    kinds = { "office" },
    start = 9,
    finish = 17,
    pay = 60,
    normal = { "EZPZBanking_review_accounts", "EZPZBanking_reconcile_ledger", "EZPZBanking_file_records" },
    alarm = { "EZPZBanking_reconcile_ledger", "EZPZBanking_file_records", "paperwork" },
    quarantine = { "EZPZBanking_file_records", "supply_drops", "evac_notices" },
}

BTF.JobScenes.PERKS.bankmanager = "Lightfoot"

defs.TASKS.EZPZBanking_watch_entrances = { t = "patrol", n = 3, at = "work" }
defs.TASKS.EZPZBanking_sort_lifted_wallets = { t = "site", n = 2, at = "work", anim = "Loot", time = 120 }
defs.TASKS.EZPZBanking_pack_card_drops = { t = "site", n = 2, at = "work", anim = "Loot", time = 120 }

defs.JOBS.pickpocket = {
    kinds = { "store", "restaurant", "warehouse" },
    start = 18,
    finish = 2,
    pay = 45,
    normal = { "EZPZBanking_watch_entrances", "EZPZBanking_sort_lifted_wallets", "EZPZBanking_pack_card_drops" },
    alarm = { "EZPZBanking_watch_entrances", "EZPZBanking_pack_card_drops" },
    quarantine = { "supply_drops", "evac_notices" },
}

BTF.JobScenes.PERKS.pickpocket = "Sneak"