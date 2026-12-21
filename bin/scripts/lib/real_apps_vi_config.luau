-- Real Apps VI v1.1.0 - Phone App Rebrand Configuration
-- Toggle any app or custom home-screen icons on/off below. Save while running to hot-reload.

local Config = {}

Config.icons_enabled = true  -- Set false to keep stock GTA VI home-screen icons (text-only mode)

Config.enabled = {
    uber = true,       -- RydeMe -> Uber
    cashapp = true,    -- BuckMe -> Cash App
    whatsapp = true,   -- WhatUp -> WhatsApp
    instagram = true,  -- Snapmatic -> Instagram
    chatgpt = true,    -- WAiNK -> ChatGPT
}

Config.apps = {
    -- RydeMe -> Uber
    uber = {
        { hash = 0x2AA4BEB8, text = "Uber", orig = "RydeMe" },
        { hash = 0x603D2DCF, text = "Uber", orig = "RydeMe" },
        { hash = 0x78BD0218, text = "Uber", orig = "RydeMe" },
        { hash = 0xD6BAEA7D, text = "Book an Uber", orig = "Book a RydeMe" },
        { hash = 0x5EA28566, text = "~BLIP_APP_TAXI~ Uber & Taxis", orig = "~BLIP_APP_TAXI~ RydeMe & Taxis" },
        { hash = 0xA5447B7B, text = "Uber Trips", orig = "RydeMe Trips" },
        { hash = 0x4511A5CD, text = "Uber Trips Paid For", orig = "RydeMe Trips Paid For" },
        { hash = 0x6F5D7253, text = "20% off all Uber rides", orig = "20% off all RydeMe journeys" },
        { hash = 0xDDC7283B, text = "You can use the ~b~Uber~b~ app ~BLIP_APP_TAXI~ to order a ride.", orig = "You can use the ~b~RydeMe~b~ app ~BLIP_APP_TAXI~ to order a ride." },
    },
    -- BuckMe -> Cash App
    cashapp = {
        { hash = 0x507D7316, text = "Cash App", orig = "BuckMe" },
        { hash = 0x657D1C6D, text = "Cash App", orig = "BuckMe" },
        { hash = 0x7FF52330, text = "Cash App", orig = "BuckMe" },
        { hash = 0xCD5A5627, text = "Cash App", orig = "BuckMe" },
        { hash = 0xE7149948, text = "Cash App", orig = "BuckMe" },
        { hash = 0x084A7955, text = "Cash App Earned", orig = "BuckMe Earned" },
        { hash = 0xB011A8DF, text = "Cash App Earned", orig = "BuckMe Earned" },
        { hash = 0x478A484E, text = "Total Cash App Funds Lost", orig = "Total BuckMe Funds Lost" },
        { hash = 0x2BF49BCB, text = "Complete the Cash App Offer", orig = "Complete the BuckMe Offer" },
        { hash = 0xC4FB7318, text = "Complete the Cash App Offer", orig = "Complete the BuckMe Offer" },
        { hash = 0x23E56D11, text = "Cash App Family Savings Account Deposits", orig = "BuckMe Family Savings Account Deposits" },
        { hash = 0x299E374B, text = "Cash App Family Savings Account Interest", orig = "BuckMe Family Savings Account Interest" },
        { hash = 0x43F70218, text = "Cash App Tier: Buckin' Broke", orig = "BuckMe Tier: Buckin' Broke" },
        { hash = 0x2FB35991, text = "Cash App Tier: Decently Bucked", orig = "BuckMe Tier: Decently Bucked" },
        { hash = 0x0B31908E, text = "Cash App Tier: Rich as Buck", orig = "BuckMe Tier: Rich as Buck" },
        { hash = 0x1652A148, text = "You've hit your Cash App ~BLIP_APP_PAYMENT~ account balance limit.", orig = "You've hit your BuckMe ~BLIP_APP_PAYMENT~ account balance limit." },
        { hash = 0x1B1B3789, text = "Make room in your Cash App ~BLIP_APP_PAYMENT~ account to receive the full payment.", orig = "Make room in your BuckMe ~BLIP_APP_PAYMENT~ account to receive the full payment." },
        { hash = 0x45C13AF4, text = "Deposit some pocket or stashed cash into your Cash App account at an ATM.", orig = "Deposit some pocket or stashed cash into your BuckMe account at an ATM." },
        { hash = 0xAC3043FA, text = "Deposit some pocket or stashed cash into your Cash App account at an ATM.", orig = "Deposit some pocket or stashed cash into your BuckMe account at an ATM." },
        { hash = 0x01441537, text = "Complete the introductory Cash App offer to increase your balance limit.", orig = "Complete the introductory BuckMe offer to increase your balance limit." },
        { hash = 0xA7F81E3C, text = "Complete the introductory Cash App offer to increase your balance limit.", orig = "Complete the introductory BuckMe offer to increase your balance limit." },
    },
    -- WhatUp -> WhatsApp
    whatsapp = {
        { hash = 0x0B981EB8, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0x0BDCC349, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0x0D291C77, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0x2017EB6A, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0x26AEB1E5, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0x32ED6F78, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0x34C28D7E, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0x4F3FF967, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0x50174756, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0x85991D64, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0x9694A80E, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0xAFB350CD, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0xB5CAA4DE, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0xE56D0467, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0x728A2DAC, text = "Open WhatsApp", orig = "Open WhatUp" },
        { hash = 0x160EB246, text = "Open in WhatsApp", orig = "Open in WhatUp" },
        { hash = 0x2F7C3C18, text = "WhatsApp message sent.", orig = "WhatUp message sent." },
    },
    -- Snapmatic -> Instagram
    instagram = {
        { hash = 0x05D93905, text = "Instagram", orig = "Snapmatic" },
        { hash = 0x34B5A344, text = "Instagram", orig = "Snapmatic" },
        { hash = 0x543D4174, text = "Open Instagram", orig = "Open Snapmatic" },
        { hash = 0x3E5F0C51, text = "Open in Instagram", orig = "Open in Snapmatic" },
        { hash = 0xA08F7ED2, text = "Instagram Animals", orig = "Snapmatic Animals" },
    },
    -- WAiNK -> ChatGPT
    chatgpt = {
        { hash = 0x037D2F90, text = "ChatGPT", orig = "WAiNK" },
        { hash = 0x4B0C05D9, text = "ChatGPT", orig = "WAiNK" },
        { hash = 0x58AE89A5, text = "ChatGPT", orig = "WAiNK" },
        { hash = 0xBC92A1E4, text = "ChatGPT", orig = "WAiNK" },
        { hash = 0xF7BD72DC, text = "~BLIP_APP_AI_ASSISTANT~ ChatGPT", orig = "~BLIP_APP_AI_ASSISTANT~ WAiNK" },
        { hash = 0xB01EB973, text = "ChatGPT IT", orig = "WAiNK IT" },
        { hash = 0xF375E1F2, text = "ChatGPT Location", orig = "WAiNK Location" },
        { hash = 0x47B73E78, text = "ChatGPT Locations", orig = "WAiNK Locations" },
    },
}

-- Verified GTA VI 1.0.2.1 stock phone icon asset keys (from data/ttdb/ui/ttdb_ui.ttpf)
-- Each app overrides both its 128x128 home-screen tile icon and 64x64 small header/notification icon.
Config.icons = {
    uber = {
        { asset_key = "0xDA894B11C537CEA3", file = "real_apps_vi_icons/uber.png",       name = "real_apps_vi_uber" },       -- app_icon_taxi (128x128)
        { asset_key = "0x5258A6679AD39175", file = "real_apps_vi_icons/uber_small.png", name = "real_apps_vi_uber_small" }, -- app_icon_taxi_small (64x64)
    },
    cashapp = {
        { asset_key = "0x156F0D13148B5B28", file = "real_apps_vi_icons/cashapp.png",       name = "real_apps_vi_cashapp" },       -- app_icon_payment (128x128)
        { asset_key = "0xB0D6B9AC7C0A906E", file = "real_apps_vi_icons/cashapp_small.png", name = "real_apps_vi_cashapp_small" }, -- app_icon_payment_small (64x64)
    },
    whatsapp = {
        { asset_key = "0xCD6D915AFE40B53A", file = "real_apps_vi_icons/whatsapp.png",       name = "real_apps_vi_whatsapp" },       -- app_icon_text_messenger (128x128)
        { asset_key = "0x3656CF6A2E116706", file = "real_apps_vi_icons/whatsapp_small.png", name = "real_apps_vi_whatsapp_small" }, -- app_icon_text_messenger_small (64x64)
    },
    instagram = {
        { asset_key = "0x2F76EE0DE2C140A5", file = "real_apps_vi_icons/instagram.png",       name = "real_apps_vi_instagram" },       -- app_icon_social_media (128x128)
        { asset_key = "0x7F9823C73700F193", file = "real_apps_vi_icons/instagram_small.png", name = "real_apps_vi_instagram_small" }, -- app_icon_social_media_small (64x64)
    },
    chatgpt = {
        { asset_key = "0xF697BDD61881D527", file = "real_apps_vi_icons/chatgpt.png",       name = "real_apps_vi_chatgpt" },       -- app_icon_ai_assistant (128x128)
        { asset_key = "0x6F2F359F5D2F6DF1", file = "real_apps_vi_icons/chatgpt_small.png", name = "real_apps_vi_chatgpt_small" }, -- app_icon_ai_assistant_small (64x64)
    },
}

return Config
